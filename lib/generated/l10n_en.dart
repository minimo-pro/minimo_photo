// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'l10n.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class SEn extends S {
  SEn([String locale = 'en']) : super(locale);

  @override
  String get unsavedResultsTitle => 'unsaved photos';

  @override
  String get unsavedResultsExit =>
      'leave and delete unsaved compressed photos?';

  @override
  String get stay => 'stay';

  @override
  String get leaveWithoutSaving => 'leave without saving';

  @override
  String get leave => 'leave';

  @override
  String get appName => 'minimo (photo)';

  @override
  String get madeByKhlebobul => 'by khlebobul';

  @override
  String get skip => 'skip';

  @override
  String get next => 'next';

  @override
  String get getStarted => 'get started';

  @override
  String get onboardingPickTitle => 'pick photos';

  @override
  String get onboardingPickDescription =>
      'choose one or several photos. minimo works with local files and keeps the originals untouched';

  @override
  String get onboardingQualityTitle => 'choose what changes';

  @override
  String get onboardingQualityDescription =>
      'choose a quality preset or adjust dimensions and metadata manually';

  @override
  String get onboardingSaveTitle => 'private by default';

  @override
  String get onboardingSaveDescription =>
      'compression happens on your device. photos are not uploaded anywhere; save the smaller copy when you like the result';

  @override
  String get todo => 'todo';

  @override
  String get about => 'about';

  @override
  String get aboutStory =>
      'minimo (photo) was born from a simple frustration.\n\nthis project gives everyone a convenient and free way to compress photos directly on a mobile device, save storage and keep the moments that matter.';

  @override
  String get howCompressionWorksTitle => 'how photo gets smaller';

  @override
  String get howCompressionWorksBody =>
      'minimo makes a new copy of your photo and stores it more efficiently. it can reduce image quality or dimensions while keeping the result useful.\n\nlower quality stores fewer tiny details that are hard to notice. smaller dimensions use fewer pixels. both reduce file size.\n\nyour original photo stays untouched, and compression happens on your device.';

  @override
  String get openSourceNote =>
      'minimo (photo) is open source. explore the code, follow the project or get in touch';

  @override
  String get rateTheApp => 'rate the app';

  @override
  String get shareWithFriends => 'share with friends';

  @override
  String get reportBug => 'report a bug';

  @override
  String get bugReportBody =>
      'Please describe what happened and how to reproduce it.';

  @override
  String shareAppText(String url) {
    return 'try minimo (photo) — a simple app for making photos smaller on your phone: $url';
  }

  @override
  String changelogTitle(String version) {
    return 'what\'s new in $version';
  }

  @override
  String get changelogSubtitle => 'changes from updates you have not seen yet';

  @override
  String get changelogDone => 'got it';

  @override
  String get projectWebsite => 'project website';

  @override
  String get githubRepository => 'github repository';

  @override
  String get xTwitter => 'x (twitter)';

  @override
  String get myWebsite => 'my website';

  @override
  String get myOtherApps => 'my other apps';

  @override
  String get githubStarPrompt => 'Support minimo with a star on GitHub?';

  @override
  String get videoAppPromptTitle => 'compress videos too?';

  @override
  String get videoAppDescription => 'make videos smaller, right on your phone';

  @override
  String get website => 'website';

  @override
  String get email => 'email';

  @override
  String get emailCopied => 'email copied';

  @override
  String get settings => 'settings';

  @override
  String addPrefix(String prefix) {
    return 'add \"$prefix\" prefix';
  }

  @override
  String addPrefixDescription(String prefix) {
    return 'adds \"$prefix\" before the original file name. disabling keeps the original file name';
  }

  @override
  String get showOverheatWarning => 'show overheat warning';

  @override
  String get showOverheatWarningDescription =>
      'shows a small banner during compression when the device may slow down';

  @override
  String get savePhotosToAlbum => 'save photos to album';

  @override
  String savePhotosToAlbumDescription(String album) {
    return 'automatically adds compressed photos to the $album album';
  }

  @override
  String get saveOptionsTitle => 'how to save';

  @override
  String get saveAsNew => 'save as new';

  @override
  String get saveAsNewDescription =>
      'keep the original and save a new gallery photo';

  @override
  String get saveBesideOriginal => 'save beside original';

  @override
  String get saveBesideOriginalDescription =>
      'keeps the original and copies its date and gallery metadata when possible';

  @override
  String get photoSizeHelpTitle => 'why is the size different?';

  @override
  String get photoSizeHelpBody =>
      'minimo shows the size of the selected version of the image. after cropping or other edits, this may differ from the original size.';

  @override
  String get livePhotoSizeHelp =>
      'for live photos, minimo measures and compresses only the still image. to keep the video and sound, save a copy without replacing the original.';

  @override
  String get replaceOriginal => 'replace original';

  @override
  String get replaceOriginalDescription =>
      'copies the date and gallery metadata when possible. Photos asks before deleting the original';

  @override
  String get preventScreenSleep => 'keep screen awake';

  @override
  String get preventScreenSleepDescription =>
      'prevents the screen from sleeping while photos are loading or compressing';

  @override
  String get clearCache => 'clear cache';

  @override
  String get clearCacheDescription =>
      'removes temporary app files. photos saved to your gallery remain untouched';

  @override
  String get holdToClearCache => 'hold the button to clear cache';

  @override
  String get cacheCleared => 'cache cleared';

  @override
  String get cacheClearFailed => 'failed to clear cache';

  @override
  String get language => 'language';

  @override
  String get languageDescription => 'select the language for the app';

  @override
  String get darkTheme => 'dark theme';

  @override
  String get darkThemeDescription => 'use the dark appearance';

  @override
  String get removeLocation => 'remove location';

  @override
  String get removeLocationDescription =>
      'remove location from saved photos while keeping other metadata';

  @override
  String get system => 'system';

  @override
  String get english => 'english';

  @override
  String get russian => 'русский';

  @override
  String get overheatWarning =>
      'compression can slow down if your device gets hot';

  @override
  String get backgroundCompressionWarning =>
      'keep minimo open until compression finishes. your phone may pause the app if you switch away';

  @override
  String get quality => 'quality';

  @override
  String get resolution => 'resolution';

  @override
  String get high => 'high';

  @override
  String get good => 'good';

  @override
  String get medium => 'medium';

  @override
  String get low => 'low';

  @override
  String get small => 'small';

  @override
  String get resolutionDescription =>
      'reduce dimensions for the biggest size savings';

  @override
  String get detailLevel => 'photo quality';

  @override
  String get detailLevelDescription =>
      'set a target quality or let the quality preset choose it';

  @override
  String get automatic => 'auto';

  @override
  String get resize => 'image dimensions';

  @override
  String get resizeDescription =>
      'limit the longest image side; smaller dimensions save more space';

  @override
  String get outputFormat => 'output format';

  @override
  String get outputFormatDescription =>
      'jpeg works everywhere; heic can be smaller but may fall back to jpeg';

  @override
  String get metadataMode => 'metadatamode';

  @override
  String get metadataModeDescription =>
      'keep camera and EXIF information when supported, or remove it';

  @override
  String get keepMetadataLegacy => 'keep metadata';

  @override
  String get stripMetadata => 'strip metadata';

  @override
  String get original => 'original';

  @override
  String get compressed => 'compressed';

  @override
  String get simpleOptions => 'simple';

  @override
  String get advancedOptions => 'advanced';

  @override
  String get qualityReducedDescription =>
      'quality will be reduced to save space';

  @override
  String get resolutionReducedHdDescription =>
      'resolution will be reduced to hd';

  @override
  String get resolutionReducedSdDescription =>
      'resolution will be reduced to sd';

  @override
  String get better => 'better';

  @override
  String get smaller => 'smaller';

  @override
  String get noSavingsHint => 'try another mode — this won\'t make it smaller';

  @override
  String get compress => 'compress';

  @override
  String get compressing => 'compressing...';

  @override
  String get cancel => 'cancel';

  @override
  String get holdToCancelCompression => 'hold the button to cancel compression';

  @override
  String get compressionCancelled => 'compression cancelled';

  @override
  String get estimatingTimeRemaining => 'estimating time remaining...';

  @override
  String secondsRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'about $count seconds left',
      one: 'about 1 second left',
    );
    return '$_temp0';
  }

  @override
  String minutesRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'about $count minutes left',
      one: 'about 1 minute left',
    );
    return '$_temp0';
  }

  @override
  String get pickFromGallery => 'from gallery';

  @override
  String get pickFromFiles => 'from files';

  @override
  String get loadingPhotos => 'loading photos...';

  @override
  String get loadingManyPhotosHint =>
      'downloading from cloud storage or copying large files may take longer';

  @override
  String get failedToPickPhotos => 'choose a photo file';

  @override
  String get compressionComplete => 'compression complete';

  @override
  String get compressionCompleted => 'compression completed';

  @override
  String get compressionFailed => 'compression failed';

  @override
  String get compressionFailedDescription =>
      'we couldn\'t compress this photo. try again or choose another one.';

  @override
  String get alreadyOptimized => 'no useful savings';

  @override
  String get alreadyOptimizedDescription =>
      'these settings did not reduce the file by at least 10%. try lower quality or dimensions.';

  @override
  String get tryAgain => 'try again';

  @override
  String youSavedSize(String size) {
    return 'you saved $size';
  }

  @override
  String get share => 'share';

  @override
  String get shareOrSave => 'share or save to…';

  @override
  String get comparePhotos => 'compare';

  @override
  String get originalPhoto => 'before';

  @override
  String get compressedPhoto => 'after';

  @override
  String get formatFallbackNotice =>
      'heic wasn\'t available, so this photo was saved as jpeg';

  @override
  String get photoPreviewUnavailable => 'preview unavailable';

  @override
  String get save => 'save';

  @override
  String get saved => 'saved';

  @override
  String get holdToDeleteOriginals => 'hold the button to delete originals';

  @override
  String get failedToShare => 'couldn\'t share the photos. try again';

  @override
  String savedPhotosAndDeletedOriginals(int saved, int deleted) {
    return 'saved $saved photo(s) and deleted $deleted original(s)';
  }

  @override
  String savedButOriginalsNotDeleted(String error) {
    return 'photos saved, but some originals could not be deleted: $error';
  }

  @override
  String savedWithWarnings(String error) {
    return 'photos saved with some issues: $error';
  }

  @override
  String get metadataPreservationIncomplete =>
      'some gallery metadata could not be copied';

  @override
  String get originalDeletionFailed => 'some originals could not be deleted';

  @override
  String get waiting => 'waiting';

  @override
  String get failed => 'failed';

  @override
  String photoProgress(int current, int total) {
    return 'photo $current of $total';
  }

  @override
  String photosCompressed(int completed, int total) {
    return '$completed of $total photos compressed';
  }

  @override
  String savePhotos(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'save $count photos',
      one: 'save 1 photo',
    );
    return '$_temp0';
  }

  @override
  String savedPhotosToGallery(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'saved $count photos to gallery',
      one: 'saved 1 photo to gallery',
    );
    return '$_temp0';
  }

  @override
  String get failedToSave => 'couldn\'t save the photos. try again';

  @override
  String get photoQualityHighDescription =>
      'keep detail and original dimensions';

  @override
  String get photoQualityMediumDescription => 'balanced quality and file size';

  @override
  String get photoQualityLowDescription => 'smaller files for sharing';

  @override
  String get photoQualityDescription =>
      'higher quality keeps more detail and creates a larger file';

  @override
  String get maximumDimension => 'maximum dimension';

  @override
  String get maximumDimensionDescription =>
      'limit the longest image side; smaller values save more space';

  @override
  String get keepMetadata => 'metadata';

  @override
  String get keepMetadataDescription =>
      'preserve camera and exif information when supported';

  @override
  String get keepExif => 'keep exif metadata';

  @override
  String get statistics => 'statistics';

  @override
  String get photosCompressedStat => 'photos compressed';

  @override
  String get spaceSavedStat => 'space saved';

  @override
  String get statisticsSinceVersion =>
      'statistics are stored locally on this device.';

  @override
  String shareStatisticsText(int count, String size) {
    return 'My results in minimo (photo): photos compressed — $count, space saved — $size. More room for new memories!\n\nTry minimo (photo) and free up space on your phone: https://minimo-photo.vercel.app';
  }

  @override
  String get failedToShareStatistics => 'couldn\'t share statistics. try again';

  @override
  String get editTargetSize => 'change limit';

  @override
  String get targetSize => 'target size';

  @override
  String get perPhoto => 'limit per photo';

  @override
  String skipWithinLimit(int count, int total) {
    return 'we’ll skip $count of $total photos already within the limit.';
  }

  @override
  String get allWithinLimit =>
      'all photos are already within the limit. enter a smaller size to compress them.';

  @override
  String get smallerTarget => 'enter a smaller size';

  @override
  String get targetUnreachable =>
      'couldn’t fit this photo within the limit. try a larger size.';

  @override
  String get positiveTarget => 'enter a positive size';
}
