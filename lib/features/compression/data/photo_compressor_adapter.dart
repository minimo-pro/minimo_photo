import 'dart:io';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:flutter/services.dart';
import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';

import '../../../services/app_settings_service.dart';
import '../domain/compression_result.dart';
import '../domain/compression_settings.dart';
import '../domain/picked_photo.dart';

class PhotoCompressorAdapter {
  static const _photosChannel = MethodChannel('minimo_photo/photos');
  var _cancelGeneration = 0;

  Future<CompressionResult> compress(
    String inputPath,
    String originalName,
    CompressionSettings settings, {
    bool addMinimoPrefix = true,
    void Function(double progress)? onProgress,
  }) async {
    final generation = _cancelGeneration;
    final stopwatch = Stopwatch()..start();
    final input = File(inputPath);
    final originalSize = await input.length();
    final target = settings.targetBytes;
    if (target != null && originalSize <= target) {
      return CompressionResult(success: false, originalSize: originalSize);
    }
    final format = _formatFor(originalName);
    final outputPath = await _createOutputPath(
      originalName,
      format: format,
      addMinimoPrefix: addMinimoPrefix,
    );
    onProgress?.call(0);

    try {
      final outputFile = File(outputPath);
      final outputSize = await _encode(
        inputPath,
        outputPath,
        format,
        settings,
        limit: target == null ? null : math.min(target, originalSize * 9 ~/ 10),
        isCancelled: () => generation != _cancelGeneration,
      );
      onProgress?.call(1);
      final success = isUsefulCompression(originalSize, outputSize);
      if (!success) {
        await outputFile.delete();
        await outputFile.parent.delete();
      }
      return CompressionResult(
        success: success,
        originalSize: originalSize,
        outputSize: outputSize,
        outputPath: success ? outputFile.path : null,
        durationMs: stopwatch.elapsedMilliseconds,
      );
    } catch (_) {
      final partial = File(outputPath);
      if (await partial.exists()) await partial.delete();
      await partial.parent.delete(recursive: true);
      rethrow;
    }
  }

  Future<void> cancelCompression() async => _cancelGeneration++;

  Future<int?> estimateCompressedSize(
    Iterable<PickedPhoto> photos,
    CompressionSettings settings, {
    bool Function()? isCancelled,
  }) async {
    // Target mode previews the per-photo cap without running the encoder.
    if (settings.targetBytes != null) {
      return settings.targetTotal(photos.map((photo) => photo.size));
    }
    var total = 0;
    for (final photo in photos) {
      if (isCancelled?.call() == true) return null;
      final format = _formatFor(photo.name);
      final directory = await _createWorkDirectory();
      final outputPath = path.join(
        directory.path,
        'photo.${_extensionFor(format)}',
      );
      try {
        final originalSize = await File(photo.path).length();
        final outputSize = await _encode(
          photo.path,
          outputPath,
          format,
          settings,
          isCancelled: isCancelled,
        );
        if (isCancelled?.call() == true) return null;
        total += isUsefulCompression(originalSize, outputSize)
            ? outputSize
            : photo.size;
      } catch (_) {
        return null;
      } finally {
        await directory.delete(recursive: true);
      }
    }
    return total;
  }

  Future<String?> createThumbnail(String inputPath) async => inputPath;

  static bool isUsefulCompression(int originalSize, int outputSize) {
    return originalSize > 0 && outputSize * 10 <= originalSize * 9;
  }

  static CompressFormat _formatFor(String name) {
    final extension = path.extension(name).toLowerCase();
    if (extension == '.png') return CompressFormat.png;
    if ((extension == '.heic' || extension == '.heif') && !Platform.isAndroid) {
      return CompressFormat.heic;
    }
    return CompressFormat.jpeg;
  }

  static String _extensionFor(CompressFormat format) => switch (format) {
    CompressFormat.png => 'png',
    CompressFormat.heic => 'heic',
    CompressFormat.webp => 'webp',
    CompressFormat.jpeg => 'jpg',
  };

  Future<(int, int)?> _dimensions(String inputPath) async {
    try {
      final buffer = await ui.ImmutableBuffer.fromFilePath(inputPath);
      try {
        final descriptor = await ui.ImageDescriptor.encoded(buffer);
        try {
          return (descriptor.width, descriptor.height);
        } finally {
          descriptor.dispose();
        }
      } finally {
        buffer.dispose();
      }
    } on Exception {
      // Native codec may support formats that Flutter cannot inspect.
      return null;
    }
  }

  Future<int> _encode(
    String inputPath,
    String outputPath,
    CompressFormat format,
    CompressionSettings settings, {
    int? limit,
    bool Function()? isCancelled,
  }) async {
    final dimensions = limit != null || settings.maxDimension != null
        ? await _dimensions(inputPath)
        : null;
    final (width, height) = dimensions ?? (100000, 100000);
    final longest = math.max(width, height);
    var side = limit == null ? settings.maxDimension ?? longest : longest;
    var quality = limit == null ? settings.quality : 90;
    final file = File(outputPath);
    for (var attempt = 0; attempt < 8; attempt++) {
      if (isCancelled?.call() == true) {
        throw StateError('Photo compression cancelled');
      }
      final resize = dimensions != null && side < longest;
      final output = await FlutterImageCompress.compressAndGetFile(
        inputPath,
        outputPath,
        quality: quality,
        minWidth: resize ? math.max(1, width * side ~/ longest) : 100000,
        minHeight: resize ? math.max(1, height * side ~/ longest) : 100000,
        format: format,
        keepExif: settings.keepExif,
        autoCorrectionAngle: true,
      );
      if (output == null) throw StateError('Photo compression failed');
      if (path.normalize(output.path) != path.normalize(outputPath)) {
        throw StateError('Photo compression returned an unowned path');
      }
      if (isCancelled?.call() == true) {
        throw StateError('Photo compression cancelled');
      }
      if ((Platform.isIOS || Platform.isAndroid) &&
          AppSettingsService.instance.removeLocation &&
          settings.keepExif) {
        await _photosChannel.invokeMethod<void>('removeLocation', outputPath);
      }
      final size = await file.length();
      if (size == 0) throw StateError('Empty photo output');
      if (limit == null || size <= limit) return size;
      await file.delete();

      // Always retry from the original. PNG quality can be ignored by the codec.
      if (format != CompressFormat.png && quality > 70) {
        quality -= 10;
      } else {
        if (dimensions == null || side <= 1) break;
        // File size roughly follows pixel count. Leave room for metadata.
        side = math.max(1, (side * math.sqrt(limit / size) * 0.94).floor());
      }
    }
    throw const TargetSizeUnreachable();
  }

  Future<Directory> _createWorkDirectory() async {
    final root = Directory(
      path.join((await getTemporaryDirectory()).path, 'minimo_photo'),
    );
    await root.create(recursive: true);
    return root.createTemp('operation_');
  }

  Future<String> _createOutputPath(
    String originalName, {
    required CompressFormat format,
    required bool addMinimoPrefix,
  }) async {
    final outputDirectory = await _createWorkDirectory();

    final appPrefix = AppSettingsService.appPrefix;
    final rawBaseName = path.basenameWithoutExtension(originalName);
    final originalBaseName =
        addMinimoPrefix && rawBaseName.startsWith(appPrefix)
        ? rawBaseName.substring(appPrefix.length)
        : rawBaseName;
    final safeBaseName = originalBaseName
        .replaceAll(RegExp(r'[<>:"/\\|?*\x00-\x1F]'), '_')
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();
    final baseName = safeBaseName.isEmpty ? 'photo' : safeBaseName;
    final prefix = addMinimoPrefix ? appPrefix : '';
    final extension = _extensionFor(format);
    return path.join(outputDirectory.path, '$prefix$baseName.$extension');
  }
}
