// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'l10n.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class SDe extends S {
  SDe([String locale = 'de']) : super(locale);

  @override
  String get unsavedResultsTitle => 'nicht gespeicherte Fotos';

  @override
  String get unsavedResultsExit =>
      'Nicht gespeicherte komprimierte Fotos belassen und löschen?';

  @override
  String get stay => 'bleiben';

  @override
  String get leaveWithoutSaving => 'ohne speichern verlassen';

  @override
  String get leave => 'verlassen';

  @override
  String get appName => 'minimo (photo)';

  @override
  String get madeByKhlebobul => 'von khlebobul';

  @override
  String get skip => 'überspringen';

  @override
  String get next => 'weiter';

  @override
  String get getStarted => 'loslegen';

  @override
  String get onboardingPickTitle => 'Fotos auswählen';

  @override
  String get onboardingPickDescription =>
      'Wählen Sie ein oder mehrere Fotos aus. Minimo arbeitet mit lokalen Dateien und lässt die Originale unberührt';

  @override
  String get onboardingQualityTitle => 'änderungen auswählen';

  @override
  String get onboardingQualityDescription =>
      'Wählen Sie eine Qualitätsvoreinstellung oder passen Sie Abmessungen und Metadaten manuell an';

  @override
  String get onboardingSaveTitle => 'standardmäßig privat';

  @override
  String get onboardingSaveDescription =>
      'Die Komprimierung erfolgt auf Ihrem Gerät. Fotos werden nirgendwo hochgeladen; Speichern Sie die kleinere Kopie, wenn Ihnen das Ergebnis gefällt';

  @override
  String get todo => 'todo';

  @override
  String get about => 'über die app';

  @override
  String get aboutStory =>
      'minimo (Foto) entstand aus einer einfachen Frustration.\n\nDieses Projekt bietet jedem eine bequeme und kostenlose Möglichkeit, Fotos direkt auf einem mobilen Gerät zu komprimieren, Speicherplatz zu sparen und die wichtigen Momente festzuhalten.';

  @override
  String get howCompressionWorksTitle => 'wie das Foto kleiner wird';

  @override
  String get howCompressionWorksBody =>
      'minimo erstellt eine neue Kopie Ihres Fotos und speichert es effizienter. Dies kann die Bildqualität oder -abmessungen verringern, während das Ergebnis brauchbar bleibt.\n\nEine geringere Qualität speichert weniger kleine Details, die schwer zu erkennen sind. Kleinere Abmessungen verbrauchen weniger Pixel. Beide reduzieren die Dateigröße.\n\nIhr Originalfoto bleibt unberührt und die Komprimierung erfolgt auf Ihrem Gerät.';

  @override
  String get openSourceNote =>
      'minimo (Foto) ist Open Source. Entdecken Sie den Code, verfolgen Sie das Projekt oder nehmen Sie Kontakt mit uns auf';

  @override
  String get rateTheApp => 'app bewerten';

  @override
  String get shareWithFriends => 'mit freunden teilen';

  @override
  String get reportBug => 'fehler melden';

  @override
  String get bugReportBody =>
      'Beschreibe, was passiert ist und wie sich der Fehler reproduzieren lässt.';

  @override
  String shareAppText(String url) {
    return 'Probieren Sie Minimo (Foto) aus – eine einfache App zum Verkleinern von Fotos auf Ihrem Telefon: $url';
  }

  @override
  String changelogTitle(String version) {
    return 'neu in $version';
  }

  @override
  String get changelogSubtitle =>
      'änderungen aus updates, die du noch nicht gesehen hast';

  @override
  String get changelogDone => 'verstanden';

  @override
  String get projectWebsite => 'projektwebsite';

  @override
  String get githubRepository => 'github-repository';

  @override
  String get xTwitter => 'x (twitter)';

  @override
  String get myWebsite => 'meine website';

  @override
  String get myOtherApps => 'meine anderen apps';

  @override
  String get githubStarPrompt =>
      'Unterstütze minimo mit einem Stern auf GitHub';

  @override
  String get videoAppPromptTitle => 'auch Videos komprimieren?';

  @override
  String get videoAppDescription =>
      'Verkleinern Sie Videos direkt auf Ihrem Telefon';

  @override
  String get website => 'webseite';

  @override
  String get email => 'e-mail';

  @override
  String get emailCopied => 'e-mail kopiert';

  @override
  String get settings => 'einstellungen';

  @override
  String addPrefix(String prefix) {
    return 'präfix \"$prefix\" hinzufügen';
  }

  @override
  String addPrefixDescription(String prefix) {
    return 'fügt \"$prefix\" vor dem ursprünglichen dateinamen ein. deaktivieren behält den originalnamen';
  }

  @override
  String get showOverheatWarning => 'überhitzungswarnung anzeigen';

  @override
  String get showOverheatWarningDescription =>
      'zeigt während der komprimierung einen kleinen hinweis, wenn das gerät langsamer werden kann';

  @override
  String get savePhotosToAlbum => 'Fotos im Album speichern';

  @override
  String savePhotosToAlbumDescription(String album) {
    return 'fügt komprimierte Fotos automatisch zum Album $album hinzu';
  }

  @override
  String get saveOptionsTitle => 'speicherart';

  @override
  String get saveAsNew => 'als neu speichern';

  @override
  String get saveAsNewDescription =>
      'Behalten Sie das Original und speichern Sie ein neues Galeriefoto';

  @override
  String get saveBesideOriginal => 'neben original speichern';

  @override
  String get saveBesideOriginalDescription =>
      'behält das Original und übernimmt nach Möglichkeit Aufnahmedatum und Metadaten aus der Mediathek';

  @override
  String get photoSizeHelpTitle => 'warum weicht die größe ab?';

  @override
  String get photoSizeHelpBody =>
      'minimo zeigt die größe der ausgewählten bildversion an. nach dem zuschneiden oder anderen änderungen kann sie von der originalgröße abweichen.';

  @override
  String get livePhotoSizeHelp =>
      'bei live photos misst und komprimiert minimo nur das standbild. speichere eine kopie, ohne das original zu ersetzen, um video und ton zu behalten.';

  @override
  String get replaceOriginal => 'original ersetzen';

  @override
  String get replaceOriginalDescription =>
      'übernimmt nach Möglichkeit Aufnahmedatum und Metadaten aus der Mediathek. Fotos fragt vor dem Löschen des Originals nach';

  @override
  String get preventScreenSleep => 'bildschirm aktiv halten';

  @override
  String get preventScreenSleepDescription =>
      'Verhindert, dass der Bildschirm in den Ruhezustand wechselt, während Fotos geladen oder komprimiert werden';

  @override
  String get clearCache => 'cache leeren';

  @override
  String get clearCacheDescription =>
      'Entfernt temporäre App-Dateien. In Ihrer Galerie gespeicherte Fotos bleiben davon unberührt';

  @override
  String get holdToClearCache => 'taste halten, um den cache zu leeren';

  @override
  String get cacheCleared => 'cache geleert';

  @override
  String get cacheClearFailed => 'cache konnte nicht geleert werden';

  @override
  String get language => 'sprache';

  @override
  String get languageDescription => 'sprache der app auswählen';

  @override
  String get darkTheme => 'dunkles design';

  @override
  String get darkThemeDescription => 'dunkle darstellung verwenden';

  @override
  String get removeLocation => 'standort entfernen';

  @override
  String get removeLocationDescription =>
      'standort aus gespeicherten fotos entfernen, andere metadaten behalten';

  @override
  String get system => 'system';

  @override
  String get english => 'english';

  @override
  String get russian => 'русский';

  @override
  String get overheatWarning =>
      'die komprimierung kann langsamer werden, wenn dein gerät heiß wird';

  @override
  String get backgroundCompressionWarning =>
      'Halten Sie Minimo offen, bis die Komprimierung abgeschlossen ist. Ihr Telefon pausiert möglicherweise die App, wenn Sie wegschalten';

  @override
  String get quality => 'qualität';

  @override
  String get resolution => 'auflösung';

  @override
  String get high => 'hoch';

  @override
  String get good => 'gut';

  @override
  String get medium => 'mittel';

  @override
  String get low => 'niedrig';

  @override
  String get small => 'klein';

  @override
  String get resolutionDescription =>
      'abmessungen für die größte platzersparnis reduzieren';

  @override
  String get detailLevel => 'Fotoqualität';

  @override
  String get detailLevelDescription =>
      'Legen Sie eine Zielqualität fest oder lassen Sie sie von der Qualitätsvoreinstellung auswählen';

  @override
  String get automatic => 'auto';

  @override
  String get resize => 'Bildabmessungen';

  @override
  String get resizeDescription =>
      'Begrenzen Sie die längste Bildseite. kleinere Abmessungen sparen mehr Platz';

  @override
  String get outputFormat => 'Ausgabeformat';

  @override
  String get outputFormatDescription =>
      'JPEG funktioniert überall; heic kann kleiner sein, kann aber auf JPEG zurückgreifen';

  @override
  String get metadataMode => 'Metadatenmodus';

  @override
  String get metadataModeDescription =>
      'Behalten Sie Kamera- und EXIF-Informationen bei, sofern diese unterstützt werden, oder entfernen Sie sie';

  @override
  String get keepMetadataLegacy => 'Metadaten behalten';

  @override
  String get stripMetadata => 'Metadaten entfernen';

  @override
  String get original => 'original';

  @override
  String get compressed => 'komprimiert';

  @override
  String get simpleOptions => 'einfach';

  @override
  String get advancedOptions => 'erweitert';

  @override
  String get qualityReducedDescription =>
      'Die Qualität wird reduziert, um Platz zu sparen';

  @override
  String get resolutionReducedHdDescription =>
      'die auflösung wird auf hd reduziert';

  @override
  String get resolutionReducedSdDescription =>
      'die auflösung wird auf sd reduziert';

  @override
  String get better => 'besser';

  @override
  String get smaller => 'kleiner';

  @override
  String get noSavingsHint =>
      'versuche einen anderen modus – dieser verkleinert die datei nicht';

  @override
  String get compress => 'komprimieren';

  @override
  String get compressing => 'wird komprimiert...';

  @override
  String get cancel => 'abbrechen';

  @override
  String get holdToCancelCompression =>
      'taste halten, um die komprimierung abzubrechen';

  @override
  String get compressionCancelled => 'komprimierung abgebrochen';

  @override
  String get estimatingTimeRemaining => 'restzeit wird geschätzt...';

  @override
  String secondsRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'noch etwa $count sekunden',
      one: 'noch etwa 1 sekunde',
    );
    return '$_temp0';
  }

  @override
  String minutesRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'noch etwa $count minuten',
      one: 'noch etwa 1 minute',
    );
    return '$_temp0';
  }

  @override
  String get pickFromGallery => 'aus galerie';

  @override
  String get pickFromFiles => 'aus dateien';

  @override
  String get loadingPhotos => 'Fotos werden geladen...';

  @override
  String get loadingManyPhotosHint =>
      'Das Herunterladen aus dem Cloud-Speicher oder das Kopieren großer Dateien kann länger dauern';

  @override
  String get failedToPickPhotos => 'Wählen Sie eine Fotodatei';

  @override
  String get compressionComplete => 'komprimierung abgeschlossen';

  @override
  String get compressionCompleted => 'komprimierung abgeschlossen';

  @override
  String get compressionFailed => 'komprimierung fehlgeschlagen';

  @override
  String get compressionFailedDescription =>
      'Wir konnten dieses Foto nicht komprimieren. Versuchen Sie es erneut oder wählen Sie ein anderes.';

  @override
  String get alreadyOptimized => 'keine sinnvollen Einsparungen';

  @override
  String get alreadyOptimizedDescription =>
      'Durch diese Einstellungen wurde die Datei nicht um mindestens 10 % verkleinert. Versuchen Sie es mit geringerer Qualität oder geringeren Abmessungen.';

  @override
  String get tryAgain => 'erneut versuchen';

  @override
  String youSavedSize(String size) {
    return 'du hast $size gespart';
  }

  @override
  String get share => 'teilen';

  @override
  String get shareOrSave => 'teilen oder speichern unter…';

  @override
  String get comparePhotos => 'vergleichen';

  @override
  String get originalPhoto => 'vor';

  @override
  String get compressedPhoto => 'danach';

  @override
  String get formatFallbackNotice =>
      'heic war nicht verfügbar, daher wurde dieses Foto als JPEG gespeichert';

  @override
  String get photoPreviewUnavailable => 'Vorschau nicht verfügbar';

  @override
  String get save => 'speichern';

  @override
  String get saved => 'gespeichert';

  @override
  String get holdToDeleteOriginals => 'taste halten, um originale zu löschen';

  @override
  String get failedToShare =>
      'konnte die Fotos nicht teilen. Versuchen Sie es noch einmal';

  @override
  String savedPhotosAndDeletedOriginals(int saved, int deleted) {
    return 'gespeicherte(s) $saved-Foto(s) und gelöschte(s) $deleted-Original(e)';
  }

  @override
  String savedButOriginalsNotDeleted(String error) {
    return 'Fotos gespeichert, aber einige Originale konnten nicht gelöscht werden: $error';
  }

  @override
  String savedWithWarnings(String error) {
    return 'Fotos mit einigen Problemen gespeichert: $error';
  }

  @override
  String get metadataPreservationIncomplete =>
      'einige galeriemetadaten konnten nicht kopiert werden';

  @override
  String get originalDeletionFailed =>
      'einige originale konnten nicht gelöscht werden';

  @override
  String get waiting => 'wartet';

  @override
  String get failed => 'fehlgeschlagen';

  @override
  String photoProgress(int current, int total) {
    return 'Foto $current von $total';
  }

  @override
  String photosCompressed(int completed, int total) {
    return '$completed von $total Fotos komprimiert';
  }

  @override
  String savePhotos(int count) {
    return 'Speichern Sie $count-Fotos';
  }

  @override
  String savedPhotosToGallery(int count) {
    return '$count-Fotos in der Galerie gespeichert';
  }

  @override
  String get failedToSave =>
      'Die Fotos konnten nicht gespeichert werden. Versuchen Sie es noch einmal';

  @override
  String get photoQualityHighDescription =>
      'Behalten Sie Details und Originalmaße bei';

  @override
  String get photoQualityMediumDescription =>
      'ausgewogene Qualität und Dateigröße';

  @override
  String get photoQualityLowDescription => 'kleinere Dateien zum Teilen';

  @override
  String get photoQualityDescription =>
      'Bei höherer Qualität bleiben mehr Details erhalten und es entsteht eine größere Datei';

  @override
  String get maximumDimension => 'maximale Dimension';

  @override
  String get maximumDimensionDescription =>
      'Begrenzen Sie die längste Bildseite. Kleinere Werte sparen mehr Platz';

  @override
  String get keepMetadata => 'Metadaten';

  @override
  String get keepMetadataDescription =>
      'Behalten Sie Kamera- und Exif-Informationen bei, sofern dies unterstützt wird';

  @override
  String get keepExif => 'Exif-Metadaten behalten';

  @override
  String get statistics => 'statistik';

  @override
  String get photosCompressedStat => 'Fotos komprimiert';

  @override
  String get spaceSavedStat => 'speicher gespart';

  @override
  String get statisticsSinceVersion =>
      'Statistiken werden lokal auf diesem Gerät gespeichert.';

  @override
  String shareStatisticsText(int count, String size) {
    return 'Mein Ergebnis mit minimo (photo): komprimierte Fotos — $count, gesparter Speicherplatz — $size. Mehr Platz für neue Erinnerungen!\n\nProbiere minimo (photo) aus und schaffe Platz auf deinem Handy: https://minimo-photo.vercel.app';
  }

  @override
  String get failedToShareStatistics =>
      'statistik konnte nicht geteilt werden. versuche es erneut';

  @override
  String get editTargetSize => 'Limit ändern';

  @override
  String get targetSize => 'zielgröße';

  @override
  String get perPhoto => 'Limit pro Foto';

  @override
  String skipWithinLimit(int count, int total) {
    return 'wir überspringen $count von $total Fotos, die das Limit bereits einhalten.';
  }

  @override
  String get allWithinLimit =>
      'alle Fotos liegen bereits im Limit. wähle zum Komprimieren ein kleineres Limit.';

  @override
  String get smallerTarget => 'kleinere Größe wählen';

  @override
  String get targetUnreachable =>
      'das Foto ist zu groß für dieses Limit. wähle eine größere Zielgröße.';

  @override
  String get positiveTarget => 'Größe über null eingeben';
}
