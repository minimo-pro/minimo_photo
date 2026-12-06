package com.khlebobul.minimo_photo

import android.Manifest
import android.content.Intent
import android.content.pm.PackageManager
import android.net.Uri
import android.os.Build
import android.provider.MediaStore
import android.provider.OpenableColumns
import androidx.exifinterface.media.ExifInterface
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.io.File
import java.util.UUID

class MainActivity : FlutterActivity() {
    private lateinit var photosChannel: MethodChannel
    private lateinit var externalPhotosChannel: MethodChannel
    private val pendingExternalUris = mutableListOf<Uri>()
    private var pendingPickResult: MethodChannel.Result? = null
    @Volatile private var activePickId: Long? = null
    private var pickImport: PhotoImportSession? = null
    private var notificationPermissionAction: (() -> Unit)? = null
    private var engineDetached = false

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        engineDetached = false
        photosChannel = MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "minimo_photo/photos")
        photosChannel.setMethodCallHandler { call, result ->
            when (call.method) {
                "getDeviceInfo" -> result.success(mapOf(
                    "systemName" to "Android",
                    "systemVersion" to Build.VERSION.RELEASE,
                    "model" to Build.MODEL,
                ))
                "pickPhotos" -> pickPhotos(call.arguments, result)
                "cancelPhotoPick" -> cancelPhotoPick(result)
                "removeLocation" -> removeLocation(call.arguments as? String, result)
                else -> result.notImplemented()
            }
        }
        externalPhotosChannel = MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "minimo_photo/external_photos")
        externalPhotosChannel.setMethodCallHandler { call, result ->
            when (call.method) {
                "consumeExternalPhotos" -> consumeExternalPhotos(result)
                else -> result.notImplemented()
            }
        }
        val compressionChannel = MethodChannel(flutterEngine.dartExecutor.binaryMessenger,
            "minimo_photo/background_compression")
        PhotoProcessingService.compressionChannel = compressionChannel
        compressionChannel.setMethodCallHandler { call, result ->
            val args = call.arguments as? Map<*, *> ?: emptyMap<Any, Any>()
            val token = (args["token"] as? String)?.toLongOrNull()
            if (token == null) {
                result.error("invalid_args", "Missing task token", null)
                return@setMethodCallHandler
            }
            val service = Intent(this, PhotoProcessingService::class.java)
                .setAction(call.method).putExtra("token", token)
            try {
                when (call.method) {
                    "start" -> {
                        service.putExtra("compression", true)
                        withNotificationPermission {
                            if (engineDetached) result.success(false)
                            else try {
                                if (Build.VERSION.SDK_INT >= 26) startForegroundService(service) else startService(service)
                                result.success(true)
                            } catch (error: Exception) {
                                result.error("background_failed", error.message, null)
                            }
                        }
                    }
                    "update" -> {
                        val progress = (args["progress"] as? Number)?.toDouble() ?: 0.0
                        require(progress.isFinite()) { "Invalid progress" }
                        service.putExtra("progress", (progress.coerceIn(0.0, 1.0) * 1000).toInt())
                            .putExtra("processed", (args["index"] as? Number)?.toInt() ?: 0)
                            .putExtra("total", (args["count"] as? Number)?.toInt() ?: 0)
                        startService(service)
                        result.success(null)
                    }
                    "finish" -> { startService(service); result.success(null) }
                    else -> result.notImplemented()
                }
            } catch (error: Exception) {
                result.error("background_failed", error.message, null)
            }
        }
        PhotoProcessingService.onImportCancelled = { token ->
            if (activePickId == token) cancelPick()
        }
        importExternalIntent(intent)
    }

    override fun cleanUpFlutterEngine(flutterEngine: FlutterEngine) {
        engineDetached = true
        cancelPick()
        val waiting = notificationPermissionAction
        notificationPermissionAction = null
        waiting?.invoke()
        PhotoProcessingService.onImportCancelled = null
        PhotoProcessingService.compressionChannel = null
        super.cleanUpFlutterEngine(flutterEngine)
    }

    private fun removeLocation(path: String?, result: MethodChannel.Result) {
        if (path == null) {
            result.error("metadata_failed", "photo path is missing", null)
            return
        }
        Thread {
            try {
                val exif = ExifInterface(path)
                listOf(
                    ExifInterface.TAG_GPS_VERSION_ID, ExifInterface.TAG_GPS_LATITUDE,
                    ExifInterface.TAG_GPS_LATITUDE_REF, ExifInterface.TAG_GPS_LONGITUDE,
                    ExifInterface.TAG_GPS_LONGITUDE_REF, ExifInterface.TAG_GPS_ALTITUDE,
                    ExifInterface.TAG_GPS_ALTITUDE_REF, ExifInterface.TAG_GPS_TIMESTAMP,
                    ExifInterface.TAG_GPS_DATESTAMP, ExifInterface.TAG_GPS_SATELLITES,
                    ExifInterface.TAG_GPS_STATUS, ExifInterface.TAG_GPS_MEASURE_MODE,
                    ExifInterface.TAG_GPS_DOP, ExifInterface.TAG_GPS_SPEED,
                    ExifInterface.TAG_GPS_SPEED_REF, ExifInterface.TAG_GPS_TRACK,
                    ExifInterface.TAG_GPS_TRACK_REF, ExifInterface.TAG_GPS_IMG_DIRECTION,
                    ExifInterface.TAG_GPS_IMG_DIRECTION_REF, ExifInterface.TAG_GPS_MAP_DATUM,
                    ExifInterface.TAG_GPS_DEST_LATITUDE, ExifInterface.TAG_GPS_DEST_LATITUDE_REF,
                    ExifInterface.TAG_GPS_DEST_LONGITUDE, ExifInterface.TAG_GPS_DEST_LONGITUDE_REF,
                    ExifInterface.TAG_GPS_DEST_BEARING, ExifInterface.TAG_GPS_DEST_BEARING_REF,
                    ExifInterface.TAG_GPS_DEST_DISTANCE, ExifInterface.TAG_GPS_DEST_DISTANCE_REF,
                    ExifInterface.TAG_GPS_PROCESSING_METHOD, ExifInterface.TAG_GPS_AREA_INFORMATION,
                    ExifInterface.TAG_GPS_DIFFERENTIAL, ExifInterface.TAG_GPS_H_POSITIONING_ERROR,
                ).forEach { exif.setAttribute(it, null) }
                exif.saveAttributes()
                runOnUiThread { result.success(null) }
            } catch (error: Exception) {
                runOnUiThread { result.error("metadata_failed", error.message, null) }
            }
        }.start()
    }

    override fun onNewIntent(intent: Intent) {
        super.onNewIntent(intent)
        setIntent(intent)
        importExternalIntent(intent)
    }

    private fun importExternalIntent(intent: Intent?) {
        val externalIntent = intent ?: return
        if (externalIntent.action !in setOf(Intent.ACTION_SEND, Intent.ACTION_SEND_MULTIPLE)) return
        val uris = buildList {
            if (Build.VERSION.SDK_INT >= 33) {
                externalIntent.getParcelableExtra(Intent.EXTRA_STREAM, Uri::class.java)?.let(::add)
                externalIntent.getParcelableArrayListExtra(Intent.EXTRA_STREAM, Uri::class.java)?.let(::addAll)
            } else {
                @Suppress("DEPRECATION")
                externalIntent.getParcelableExtra<Uri>(Intent.EXTRA_STREAM)?.let(::add)
                @Suppress("DEPRECATION")
                externalIntent.getParcelableArrayListExtra<Uri>(Intent.EXTRA_STREAM)?.let(::addAll)
            }
            externalIntent.clipData?.let { clip ->
                for (index in 0 until clip.itemCount) add(clip.getItemAt(index).uri)
            }
        }.distinct().take(50)
        if (uris.isEmpty()) return
        pendingExternalUris.addAll(uris.filterNot(pendingExternalUris::contains))
        externalPhotosChannel.invokeMethod("externalPhotosAvailable", null)
    }

    private fun consumeExternalPhotos(result: MethodChannel.Result) {
        val uris = pendingExternalUris.toList()
        if (uris.isEmpty()) return result.success(null)
        Thread {
            val photos = uris.mapNotNull { uri -> runCatching { copyPickedPhoto(uri) }.getOrNull() }
            runOnUiThread {
                pendingExternalUris.removeAll(uris.toSet())
                result.success(if (photos.isEmpty()) null else mapOf("files" to photos))
            }
        }.start()
    }

    private fun pickPhotos(arguments: Any?, result: MethodChannel.Result) {
        if (pendingPickResult != null) {
            result.error("pick_in_progress", "photo picker is already open", null)
            return
        }
        pendingPickResult = result
        val pickId = System.nanoTime()
        activePickId = pickId
        val source = (arguments as? Map<*, *>)?.get("source") as? String ?: "gallery"
        val intent = if (source == "files") {
            Intent(Intent.ACTION_OPEN_DOCUMENT).apply {
                addCategory(Intent.CATEGORY_OPENABLE)
                type = "image/*"
                putExtra(Intent.EXTRA_ALLOW_MULTIPLE, true)
                addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION)
            }
        } else if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
            Intent(MediaStore.ACTION_PICK_IMAGES).apply {
                type = "image/*"
                putExtra(MediaStore.EXTRA_PICK_IMAGES_MAX, MediaStore.getPickImagesMaxLimit())
            }
        } else {
            Intent(Intent.ACTION_GET_CONTENT).apply {
                addCategory(Intent.CATEGORY_OPENABLE)
                type = "image/*"
                putExtra(Intent.EXTRA_ALLOW_MULTIPLE, true)
            }
        }
        withNotificationPermission {
            if (activePickId == pickId && pendingPickResult === result) {
                try {
                    startActivityForResult(intent, PICK_PHOTOS_REQUEST)
                } catch (error: Exception) {
                    pendingPickResult = null
                    activePickId = null
                    result.error("pick_failed", error.message, null)
                }
            }
        }
    }

    private fun withNotificationPermission(action: () -> Unit) {
        val preferences = getPreferences(MODE_PRIVATE)
        if (Build.VERSION.SDK_INT >= 33 &&
            checkSelfPermission(Manifest.permission.POST_NOTIFICATIONS) != PackageManager.PERMISSION_GRANTED &&
            !preferences.getBoolean("processing_notification_permission_requested", false)
        ) {
            preferences.edit().putBoolean("processing_notification_permission_requested", true).apply()
            notificationPermissionAction = action
            try {
                requestPermissions(arrayOf(Manifest.permission.POST_NOTIFICATIONS), NOTIFICATION_REQUEST)
            } catch (_: Exception) {
                notificationPermissionAction = null
                action()
            }
        } else action()
    }

    override fun onRequestPermissionsResult(requestCode: Int, permissions: Array<String>, grantResults: IntArray) {
        super.onRequestPermissionsResult(requestCode, permissions, grantResults)
        if (requestCode != NOTIFICATION_REQUEST) return
        val action = notificationPermissionAction
        notificationPermissionAction = null
        action?.invoke()
    }

    private fun cancelPhotoPick(result: MethodChannel.Result) {
        cancelPick()
        result.success(null)
    }

    private fun cancelPick() {
        val cancelledResult = pendingPickResult
        val token = activePickId
        val cancelledImport = pickImport
        pendingPickResult = null
        activePickId = null
        pickImport = null
        cancelledImport?.cancel()
        token?.let(::finishImportService)
        if (token != null) finishActivity(PICK_PHOTOS_REQUEST)
        cancelledResult?.success(emptyList<Map<String, Any>>())
    }

    @Deprecated("Deprecated in Java")
    override fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?) {
        super.onActivityResult(requestCode, resultCode, data)
        if (requestCode != PICK_PHOTOS_REQUEST) return
        val result = pendingPickResult ?: return
        val pickId = activePickId ?: return
        if (resultCode != RESULT_OK || data == null) {
            pendingPickResult = null
            activePickId = null
            result.success(emptyList<Map<String, Any>>())
            return
        }

        val uris = buildList {
            data.clipData?.let { clip ->
                for (index in 0 until clip.itemCount) add(clip.getItemAt(index).uri)
            }
            data.data?.let(::add)
        }.distinct()
        if (uris.isEmpty()) {
            pendingPickResult = null
            activePickId = null
            result.success(emptyList<Map<String, Any>>())
            return
        }
        try {
            val service = Intent(this, PhotoProcessingService::class.java).setAction("start")
                .putExtra("token", pickId)
            if (Build.VERSION.SDK_INT >= 26) startForegroundService(service) else startService(service)
        } catch (error: Exception) {
            pendingPickResult = null
            activePickId = null
            result.error("pick_failed", error.message, null)
            return
        }
        val session = PhotoImportSession()
        pickImport = session
        sendPickProgress(0, uris.size, pickId)
        Thread {
            val photos = mutableListOf<Map<String, Any>>()
            for ((index, uri) in uris.withIndex()) {
                if (!isImportActive(pickId)) break
                runCatching { copyPickedPhoto(uri, session) }.onSuccess(photos::add)
                sendPickProgress(index + 1, uris.size, pickId)
            }
            runOnUiThread { finishPhotoPick(pickId, session, photos) }
        }.apply { isDaemon = true; start() }
    }

    private fun finishPhotoPick(pickId: Long, session: PhotoImportSession, photos: List<Map<String, Any>>) {
        if (activePickId != pickId || pickImport !== session) return
        val result = pendingPickResult ?: return
        if (!isImportActive(pickId)) {
            cancelPick()
            return
        }
        session.complete()
        finishImportService(pickId)
        pendingPickResult = null
        activePickId = null
        pickImport = null
        result.success(photos)
    }

    private fun sendPickProgress(processed: Int, total: Int, pickId: Long) = runOnUiThread {
        if (isImportActive(pickId)) {
            runCatching {
                startService(Intent(this, PhotoProcessingService::class.java).setAction("update")
                    .putExtra("token", pickId).putExtra("processed", processed).putExtra("total", total))
            }
            photosChannel.invokeMethod("pickProgress", mapOf("processed" to processed, "total" to total))
        }
    }

    private fun isImportActive(pickId: Long) =
        activePickId == pickId && PhotoProcessingService.expiredToken != pickId

    private fun finishImportService(pickId: Long) {
        runCatching {
            startService(Intent(this, PhotoProcessingService::class.java).setAction("finish")
                .putExtra("token", pickId))
        }
    }

    private fun copyPickedPhoto(uri: Uri, session: PhotoImportSession? = null): Map<String, Any> {
        val name = contentResolver.query(uri, arrayOf(OpenableColumns.DISPLAY_NAME), null, null, null)
            ?.use { cursor ->
                if (cursor.moveToFirst()) cursor.getString(0) else null
            }?.substringAfterLast('/') ?: "photo.jpg"
        val directory = File(cacheDir, "picked_photos").apply { mkdirs() }
        val safeName = name.replace(Regex("[\\\\/:*?\"<>|\\p{Cntrl}]"), "_")
        val output = File(directory, "photo_${UUID.randomUUID()}_${safeName}")
        val copy = session ?: PhotoImportSession()
        copy.copy(output) {
            requireNotNull(contentResolver.openInputStream(uri)) { "unable to open selected photo" }
        }
        if (session == null) copy.complete()
        return mapOf("path" to output.absolutePath, "name" to name, "size" to output.length())
    }

    companion object {
        private const val PICK_PHOTOS_REQUEST = 7134
        private const val NOTIFICATION_REQUEST = 7135
    }
}
