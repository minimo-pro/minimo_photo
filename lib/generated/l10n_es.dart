// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'l10n.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class SEs extends S {
  SEs([String locale = 'es']) : super(locale);

  @override
  String get unsavedResultsTitle => 'fotos no guardadas';

  @override
  String get unsavedResultsExit =>
      '¿Dejar y eliminar fotos comprimidas no guardadas?';

  @override
  String get stay => 'quedarse';

  @override
  String get leaveWithoutSaving => 'salir sin guardar';

  @override
  String get leave => 'salir';

  @override
  String get appName => 'minimo (photo)';

  @override
  String get madeByKhlebobul => 'por khlebobul';

  @override
  String get skip => 'omitir';

  @override
  String get next => 'siguiente';

  @override
  String get getStarted => 'empezar';

  @override
  String get onboardingPickTitle => 'escoger fotos';

  @override
  String get onboardingPickDescription =>
      'elige una o varias fotos. minimo trabaja con archivos locales y mantiene los originales intactos';

  @override
  String get onboardingQualityTitle => 'elige qué cambiar';

  @override
  String get onboardingQualityDescription =>
      'elija un ajuste preestablecido de calidad o ajuste las dimensiones y los metadatos manualmente';

  @override
  String get onboardingSaveTitle => 'privado por defecto';

  @override
  String get onboardingSaveDescription =>
      'La compresión ocurre en su dispositivo. las fotos no se cargan en ninguna parte; guarda la copia más pequeña cuando te guste el resultado';

  @override
  String get todo => 'todo';

  @override
  String get about => 'acerca de';

  @override
  String get aboutStory =>
      'minimo (foto) nació de una simple frustración.\n\neste proyecto ofrece a todos una forma cómoda y gratuita de comprimir fotos directamente en un dispositivo móvil, ahorrar almacenamiento y conservar los momentos importantes.';

  @override
  String get howCompressionWorksTitle => 'cómo la foto se hace más pequeña';

  @override
  String get howCompressionWorksBody =>
      'minimo hace una nueva copia de su foto y la almacena de manera más eficiente. puede reducir la calidad o las dimensiones de la imagen y al mismo tiempo mantener el resultado útil.\n\nLa calidad inferior almacena menos detalles pequeños que son difíciles de notar. las dimensiones más pequeñas utilizan menos píxeles. ambos reducen el tamaño del archivo.\n\nsu foto original permanece intacta y la compresión se produce en su dispositivo.';

  @override
  String get openSourceNote =>
      'minimo (foto) es de código abierto. explora el código, sigue el proyecto o ponte en contacto';

  @override
  String get rateTheApp => 'valorar la app';

  @override
  String get shareWithFriends => 'compartir con amigos';

  @override
  String get reportBug => 'informar de un error';

  @override
  String get bugReportBody =>
      'Describe qué ocurrió y cómo reproducir el error.';

  @override
  String shareAppText(String url) {
    return 'prueba minimo (foto): una aplicación sencilla para hacer fotos más pequeñas en tu teléfono: $url';
  }

  @override
  String changelogTitle(String version) {
    return 'novedades de $version';
  }

  @override
  String get changelogSubtitle =>
      'cambios de actualizaciones que aún no has visto';

  @override
  String get changelogDone => 'entendido';

  @override
  String get projectWebsite => 'sitio web del proyecto';

  @override
  String get githubRepository => 'repositorio de github';

  @override
  String get xTwitter => 'x (twitter)';

  @override
  String get myWebsite => 'mi sitio web';

  @override
  String get myOtherApps => 'mis otras apps';

  @override
  String get githubStarPrompt => 'Apoya a minimo con una estrella en GitHub';

  @override
  String get videoAppPromptTitle => '¿también comprime vídeos?';

  @override
  String get videoAppDescription =>
      'haz videos más pequeños, directamente en tu teléfono';

  @override
  String get website => 'sitio web';

  @override
  String get email => 'correo electrónico';

  @override
  String get emailCopied => 'correo copiado';

  @override
  String get settings => 'ajustes';

  @override
  String addPrefix(String prefix) {
    return 'añadir el prefijo \"$prefix\"';
  }

  @override
  String addPrefixDescription(String prefix) {
    return 'añade \"$prefix\" antes del nombre original. al desactivarlo se conserva el nombre original';
  }

  @override
  String get showOverheatWarning => 'mostrar aviso de sobrecalentamiento';

  @override
  String get showOverheatWarningDescription =>
      'muestra un pequeño aviso durante la compresión si el dispositivo puede ralentizarse';

  @override
  String get savePhotosToAlbum => 'guardar fotos en el álbum';

  @override
  String savePhotosToAlbumDescription(String album) {
    return 'añade automáticamente las fotos comprimidas al álbum $album';
  }

  @override
  String get saveOptionsTitle => 'cómo guardar';

  @override
  String get saveAsNew => 'guardar como nuevo';

  @override
  String get saveAsNewDescription =>
      'conservar el original y guardar una nueva foto de la galería';

  @override
  String get saveBesideOriginal => 'guardar junto al original';

  @override
  String get saveBesideOriginalDescription =>
      'conserva el original y copia la fecha y los metadatos de la galería cuando es posible';

  @override
  String get photoSizeHelpTitle => '¿por qué cambia el tamaño?';

  @override
  String get photoSizeHelpBody =>
      'minimo muestra el tamaño de la versión seleccionada de la imagen. si la recortas o la editas, el tamaño puede diferir del original.';

  @override
  String get livePhotoSizeHelp =>
      'en las live photos, minimo solo mide y comprime la imagen fija. para conservar el vídeo y el sonido, guarda una copia sin reemplazar el original.';

  @override
  String get replaceOriginal => 'reemplazar el original';

  @override
  String get replaceOriginalDescription =>
      'copia la fecha y los metadatos de la galería cuando es posible. Fotos pedirá confirmación antes de eliminar el original';

  @override
  String get preventScreenSleep => 'mantener la pantalla encendida';

  @override
  String get preventScreenSleepDescription =>
      'evita que la pantalla entre en suspensión mientras las fotos se cargan o comprimen';

  @override
  String get clearCache => 'borrar caché';

  @override
  String get clearCacheDescription =>
      'elimina archivos temporales de aplicaciones. las fotos guardadas en tu galería permanecen intactas';

  @override
  String get holdToClearCache => 'mantén pulsado el botón para borrar la caché';

  @override
  String get cacheCleared => 'caché borrada';

  @override
  String get cacheClearFailed => 'no se pudo borrar la caché';

  @override
  String get language => 'idioma';

  @override
  String get languageDescription => 'elige el idioma de la app';

  @override
  String get darkTheme => 'tema oscuro';

  @override
  String get darkThemeDescription => 'usar apariencia oscura';

  @override
  String get removeLocation => 'eliminar ubicación';

  @override
  String get removeLocationDescription =>
      'eliminar la ubicación de las fotos guardadas y conservar los demás metadatos';

  @override
  String get system => 'sistema';

  @override
  String get english => 'english';

  @override
  String get russian => 'русский';

  @override
  String get overheatWarning =>
      'la compresión puede ralentizarse si el dispositivo se calienta';

  @override
  String get backgroundCompressionWarning =>
      'Mantenga el mínimo abierto hasta que finalice la compresión. su teléfono puede pausar la aplicación si la desconecta';

  @override
  String get quality => 'calidad';

  @override
  String get resolution => 'resolución';

  @override
  String get high => 'alta';

  @override
  String get good => 'buena';

  @override
  String get medium => 'media';

  @override
  String get low => 'baja';

  @override
  String get small => 'pequeño';

  @override
  String get resolutionDescription =>
      'reduce las dimensiones para ahorrar el máximo espacio';

  @override
  String get detailLevel => 'calidad de la foto';

  @override
  String get detailLevelDescription =>
      'establezca una calidad objetivo o deje que la calidad preestablecida la elija';

  @override
  String get automatic => 'auto';

  @override
  String get resize => 'dimensiones de la imagen';

  @override
  String get resizeDescription =>
      'limitar el lado más largo de la imagen; dimensiones más pequeñas ahorran más espacio';

  @override
  String get outputFormat => 'formato de salida';

  @override
  String get outputFormatDescription =>
      'jpeg funciona en todas partes; heic puede ser más pequeño pero puede volver a ser jpeg';

  @override
  String get metadataMode => 'modo de metadatos';

  @override
  String get metadataModeDescription =>
      'conservar la información EXIF y de la cámara cuando sea compatible, o eliminarla';

  @override
  String get keepMetadataLegacy => 'mantener metadatos';

  @override
  String get stripMetadata => 'eliminar metadatos';

  @override
  String get original => 'original';

  @override
  String get compressed => 'comprimido';

  @override
  String get simpleOptions => 'simple';

  @override
  String get advancedOptions => 'avanzado';

  @override
  String get qualityReducedDescription =>
      'La calidad se reducirá para ahorrar espacio.';

  @override
  String get resolutionReducedHdDescription => 'la resolución se reducirá a hd';

  @override
  String get resolutionReducedSdDescription => 'la resolución se reducirá a sd';

  @override
  String get better => 'mejor';

  @override
  String get smaller => 'menor';

  @override
  String get noSavingsHint => 'prueba otro modo: este no reducirá el tamaño';

  @override
  String get compress => 'comprimir';

  @override
  String get compressing => 'comprimiendo...';

  @override
  String get cancel => 'cancelar';

  @override
  String get holdToCancelCompression =>
      'mantén pulsado el botón para cancelar la compresión';

  @override
  String get compressionCancelled => 'compresión cancelada';

  @override
  String get estimatingTimeRemaining => 'calculando el tiempo restante...';

  @override
  String secondsRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'quedan cerca de $count segundos',
      one: 'queda cerca de 1 segundo',
    );
    return '$_temp0';
  }

  @override
  String minutesRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'quedan cerca de $count minutos',
      one: 'queda cerca de 1 minuto',
    );
    return '$_temp0';
  }

  @override
  String get pickFromGallery => 'desde la galería';

  @override
  String get pickFromFiles => 'desde archivos';

  @override
  String get loadingPhotos => 'cargando fotos...';

  @override
  String get loadingManyPhotosHint =>
      'descargar desde el almacenamiento en la nube o copiar archivos grandes puede tardar más';

  @override
  String get failedToPickPhotos => 'elige un archivo de foto';

  @override
  String get compressionComplete => 'compresión completa';

  @override
  String get compressionCompleted => 'compresión completada';

  @override
  String get compressionFailed => 'falló la compresión';

  @override
  String get compressionFailedDescription =>
      'No pudimos comprimir esta foto. Inténtalo de nuevo o elige otro.';

  @override
  String get alreadyOptimized => 'sin ahorros útiles';

  @override
  String get alreadyOptimizedDescription =>
      'Estas configuraciones no redujeron el archivo en al menos un 10%. Pruebe con menor calidad o dimensiones.';

  @override
  String get tryAgain => 'intentar de nuevo';

  @override
  String youSavedSize(String size) {
    return 'ahorraste $size';
  }

  @override
  String get share => 'compartir';

  @override
  String get shareOrSave => 'compartir o guardar en…';

  @override
  String get comparePhotos => 'comparar';

  @override
  String get originalPhoto => 'antes';

  @override
  String get compressedPhoto => 'después';

  @override
  String get formatFallbackNotice =>
      'heic no estaba disponible, por lo que esta foto se guardó como jpeg.';

  @override
  String get photoPreviewUnavailable => 'vista previa no disponible';

  @override
  String get save => 'guardar';

  @override
  String get saved => 'guardado';

  @override
  String get holdToDeleteOriginals =>
      'mantén pulsado el botón para eliminar los originales';

  @override
  String get failedToShare => 'No pude compartir las fotos. inténtalo de nuevo';

  @override
  String savedPhotosAndDeletedOriginals(int saved, int deleted) {
    return 'Fotos guardadas de $saved y originales de $deleted eliminados';
  }

  @override
  String savedButOriginalsNotDeleted(String error) {
    return 'fotos guardadas, pero algunas originales no se pudieron eliminar: $error';
  }

  @override
  String savedWithWarnings(String error) {
    return 'fotos guardadas con algunos problemas: $error';
  }

  @override
  String get metadataPreservationIncomplete =>
      'no se pudieron copiar algunos metadatos de la galería';

  @override
  String get originalDeletionFailed =>
      'no se pudieron eliminar algunos originales';

  @override
  String get waiting => 'esperando';

  @override
  String get failed => 'fallido';

  @override
  String photoProgress(int current, int total) {
    return 'foto $current de $total';
  }

  @override
  String photosCompressed(int completed, int total) {
    return 'Fotos $completed de $total comprimidas';
  }

  @override
  String savePhotos(int count) {
    return 'guardar fotos $count';
  }

  @override
  String savedPhotosToGallery(int count) {
    return 'guardó fotos $count en la galería';
  }

  @override
  String get failedToSave => 'No pude guardar las fotos. inténtalo de nuevo';

  @override
  String get photoQualityHighDescription =>
      'mantener detalles y dimensiones originales';

  @override
  String get photoQualityMediumDescription =>
      'calidad y tamaño de archivo equilibrados';

  @override
  String get photoQualityLowDescription =>
      'archivos más pequeños para compartir';

  @override
  String get photoQualityDescription =>
      'una mayor calidad mantiene más detalles y crea un archivo más grande';

  @override
  String get maximumDimension => 'dimensión máxima';

  @override
  String get maximumDimensionDescription =>
      'limitar el lado más largo de la imagen; los valores más pequeños ahorran más espacio';

  @override
  String get keepMetadata => 'metadatos';

  @override
  String get keepMetadataDescription =>
      'conservar la información de la cámara y exif cuando sea compatible';

  @override
  String get keepExif => 'mantener metadatos exif';

  @override
  String get statistics => 'estadísticas';

  @override
  String get photosCompressedStat => 'fotos comprimidas';

  @override
  String get spaceSavedStat => 'espacio ahorrado';

  @override
  String get statisticsSinceVersion =>
      'Las estadísticas se almacenan localmente en este dispositivo.';

  @override
  String shareStatisticsText(int count, String size) {
    return 'Mis resultados en minimo (photo): fotos comprimidas — $count, espacio ahorrado — $size. ¡Más espacio para nuevos recuerdos!\n\nPrueba minimo (photo) y libera espacio en tu teléfono: https://minimo-photo.vercel.app';
  }

  @override
  String get failedToShareStatistics =>
      'no se pudieron compartir las estadísticas. inténtalo de nuevo';

  @override
  String get editTargetSize => 'cambiar límite';

  @override
  String get targetSize => 'tamaño final';

  @override
  String get perPhoto => 'límite por foto';

  @override
  String skipWithinLimit(int count, int total) {
    return 'omitiremos $count de $total fotos que ya cumplen el límite.';
  }

  @override
  String get allWithinLimit =>
      'todas las fotos cumplen el límite. redúcelo para comprimirlas.';

  @override
  String get smallerTarget => 'elige un tamaño menor';

  @override
  String get targetUnreachable =>
      'no se pudo alcanzar el límite. elige un tamaño mayor.';

  @override
  String get positiveTarget => 'introduce un tamaño positivo';
}
