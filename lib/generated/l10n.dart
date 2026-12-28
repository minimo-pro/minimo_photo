import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'l10n_de.dart';
import 'l10n_en.dart';
import 'l10n_es.dart';
import 'l10n_fr.dart';
import 'l10n_hi.dart';
import 'l10n_it.dart';
import 'l10n_ja.dart';
import 'l10n_ko.dart';
import 'l10n_nl.dart';
import 'l10n_pt.dart';
import 'l10n_ru.dart';
import 'l10n_tr.dart';
import 'l10n_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of S
/// returned by `S.of(context)`.
///
/// Applications need to include `S.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/l10n.dart';
///
/// return MaterialApp(
///   localizationsDelegates: S.localizationsDelegates,
///   supportedLocales: S.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the S.supportedLocales
/// property.
abstract class S {
  S(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static S of(BuildContext context) {
    return Localizations.of<S>(context, S)!;
  }

  static const LocalizationsDelegate<S> delegate = _SDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('de'),
    Locale('es'),
    Locale('fr'),
    Locale('hi'),
    Locale('it'),
    Locale('ja'),
    Locale('ko'),
    Locale('nl'),
    Locale('pt'),
    Locale('ru'),
    Locale('tr'),
    Locale('zh'),
  ];

  /// No description provided for @unsavedResultsTitle.
  ///
  /// In en, this message translates to:
  /// **'unsaved photos'**
  String get unsavedResultsTitle;

  /// No description provided for @unsavedResultsExit.
  ///
  /// In en, this message translates to:
  /// **'leave and delete unsaved compressed photos?'**
  String get unsavedResultsExit;

  /// No description provided for @stay.
  ///
  /// In en, this message translates to:
  /// **'stay'**
  String get stay;

  /// No description provided for @leaveWithoutSaving.
  ///
  /// In en, this message translates to:
  /// **'leave without saving'**
  String get leaveWithoutSaving;

  /// No description provided for @leave.
  ///
  /// In en, this message translates to:
  /// **'leave'**
  String get leave;

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'minimo (photo)'**
  String get appName;

  /// No description provided for @madeByKhlebobul.
  ///
  /// In en, this message translates to:
  /// **'by khlebobul'**
  String get madeByKhlebobul;

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'skip'**
  String get skip;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'next'**
  String get next;

  /// No description provided for @getStarted.
  ///
  /// In en, this message translates to:
  /// **'get started'**
  String get getStarted;

  /// No description provided for @onboardingPickTitle.
  ///
  /// In en, this message translates to:
  /// **'pick photos'**
  String get onboardingPickTitle;

  /// No description provided for @onboardingPickDescription.
  ///
  /// In en, this message translates to:
  /// **'choose one or several photos. minimo works with local files and keeps the originals untouched'**
  String get onboardingPickDescription;

  /// No description provided for @onboardingQualityTitle.
  ///
  /// In en, this message translates to:
  /// **'choose what changes'**
  String get onboardingQualityTitle;

  /// No description provided for @onboardingQualityDescription.
  ///
  /// In en, this message translates to:
  /// **'choose a quality preset or adjust dimensions and metadata manually'**
  String get onboardingQualityDescription;

  /// No description provided for @onboardingSaveTitle.
  ///
  /// In en, this message translates to:
  /// **'private by default'**
  String get onboardingSaveTitle;

  /// No description provided for @onboardingSaveDescription.
  ///
  /// In en, this message translates to:
  /// **'compression happens on your device. photos are not uploaded anywhere; save the smaller copy when you like the result'**
  String get onboardingSaveDescription;

  /// No description provided for @todo.
  ///
  /// In en, this message translates to:
  /// **'todo'**
  String get todo;

  /// No description provided for @about.
  ///
  /// In en, this message translates to:
  /// **'about'**
  String get about;

  /// No description provided for @aboutStory.
  ///
  /// In en, this message translates to:
  /// **'minimo (photo) was born from a simple frustration.\n\nthis project gives everyone a convenient and free way to compress photos directly on a mobile device, save storage and keep the moments that matter.'**
  String get aboutStory;

  /// No description provided for @howCompressionWorksTitle.
  ///
  /// In en, this message translates to:
  /// **'how photo gets smaller'**
  String get howCompressionWorksTitle;

  /// No description provided for @howCompressionWorksBody.
  ///
  /// In en, this message translates to:
  /// **'minimo makes a new copy of your photo and stores it more efficiently. it can reduce image quality or dimensions while keeping the result useful.\n\nlower quality stores fewer tiny details that are hard to notice. smaller dimensions use fewer pixels. both reduce file size.\n\nyour original photo stays untouched, and compression happens on your device.'**
  String get howCompressionWorksBody;

  /// No description provided for @openSourceNote.
  ///
  /// In en, this message translates to:
  /// **'minimo (photo) is open source. explore the code, follow the project or get in touch'**
  String get openSourceNote;

  /// No description provided for @rateTheApp.
  ///
  /// In en, this message translates to:
  /// **'rate the app'**
  String get rateTheApp;

  /// No description provided for @shareWithFriends.
  ///
  /// In en, this message translates to:
  /// **'share with friends'**
  String get shareWithFriends;

  /// No description provided for @reportBug.
  ///
  /// In en, this message translates to:
  /// **'report a bug'**
  String get reportBug;

  /// No description provided for @bugReportBody.
  ///
  /// In en, this message translates to:
  /// **'Please describe what happened and how to reproduce it.'**
  String get bugReportBody;

  /// No description provided for @shareAppText.
  ///
  /// In en, this message translates to:
  /// **'try minimo (photo) — a simple app for making photos smaller on your phone: {url}'**
  String shareAppText(String url);

  /// No description provided for @changelogTitle.
  ///
  /// In en, this message translates to:
  /// **'what\'s new in {version}'**
  String changelogTitle(String version);

  /// No description provided for @changelogSubtitle.
  ///
  /// In en, this message translates to:
  /// **'changes from updates you have not seen yet'**
  String get changelogSubtitle;

  /// No description provided for @changelogDone.
  ///
  /// In en, this message translates to:
  /// **'got it'**
  String get changelogDone;

  /// No description provided for @projectWebsite.
  ///
  /// In en, this message translates to:
  /// **'project website'**
  String get projectWebsite;

  /// No description provided for @githubRepository.
  ///
  /// In en, this message translates to:
  /// **'github repository'**
  String get githubRepository;

  /// No description provided for @xTwitter.
  ///
  /// In en, this message translates to:
  /// **'x (twitter)'**
  String get xTwitter;

  /// No description provided for @myWebsite.
  ///
  /// In en, this message translates to:
  /// **'my website'**
  String get myWebsite;

  /// No description provided for @myOtherApps.
  ///
  /// In en, this message translates to:
  /// **'my other apps'**
  String get myOtherApps;

  /// No description provided for @githubStarPrompt.
  ///
  /// In en, this message translates to:
  /// **'Support minimo with a star on GitHub?'**
  String get githubStarPrompt;

  /// No description provided for @videoAppPromptTitle.
  ///
  /// In en, this message translates to:
  /// **'compress videos too?'**
  String get videoAppPromptTitle;

  /// No description provided for @videoAppDescription.
  ///
  /// In en, this message translates to:
  /// **'make videos smaller, right on your phone'**
  String get videoAppDescription;

  /// No description provided for @website.
  ///
  /// In en, this message translates to:
  /// **'website'**
  String get website;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'email'**
  String get email;

  /// No description provided for @emailCopied.
  ///
  /// In en, this message translates to:
  /// **'email copied'**
  String get emailCopied;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'settings'**
  String get settings;

  /// No description provided for @addPrefix.
  ///
  /// In en, this message translates to:
  /// **'add \"{prefix}\" prefix'**
  String addPrefix(String prefix);

  /// No description provided for @addPrefixDescription.
  ///
  /// In en, this message translates to:
  /// **'adds \"{prefix}\" before the original file name. disabling keeps the original file name'**
  String addPrefixDescription(String prefix);

  /// No description provided for @showOverheatWarning.
  ///
  /// In en, this message translates to:
  /// **'show overheat warning'**
  String get showOverheatWarning;

  /// No description provided for @showOverheatWarningDescription.
  ///
  /// In en, this message translates to:
  /// **'shows a small banner during compression when the device may slow down'**
  String get showOverheatWarningDescription;

  /// No description provided for @savePhotosToAlbum.
  ///
  /// In en, this message translates to:
  /// **'save photos to album'**
  String get savePhotosToAlbum;

  /// No description provided for @savePhotosToAlbumDescription.
  ///
  /// In en, this message translates to:
  /// **'automatically adds compressed photos to the {album} album'**
  String savePhotosToAlbumDescription(String album);

  /// No description provided for @saveOptionsTitle.
  ///
  /// In en, this message translates to:
  /// **'how to save'**
  String get saveOptionsTitle;

  /// No description provided for @saveAsNew.
  ///
  /// In en, this message translates to:
  /// **'save as new'**
  String get saveAsNew;

  /// No description provided for @saveAsNewDescription.
  ///
  /// In en, this message translates to:
  /// **'keep the original and save a new gallery photo'**
  String get saveAsNewDescription;

  /// No description provided for @saveBesideOriginal.
  ///
  /// In en, this message translates to:
  /// **'save beside original'**
  String get saveBesideOriginal;

  /// No description provided for @saveBesideOriginalDescription.
  ///
  /// In en, this message translates to:
  /// **'keeps the original and copies its date and gallery metadata when possible'**
  String get saveBesideOriginalDescription;

  /// No description provided for @photoSizeHelpTitle.
  ///
  /// In en, this message translates to:
  /// **'why is the size different?'**
  String get photoSizeHelpTitle;

  /// No description provided for @photoSizeHelpBody.
  ///
  /// In en, this message translates to:
  /// **'minimo shows the size of the selected version of the image. after cropping or other edits, this may differ from the original size.'**
  String get photoSizeHelpBody;

  /// No description provided for @livePhotoSizeHelp.
  ///
  /// In en, this message translates to:
  /// **'for live photos, minimo measures and compresses only the still image. to keep the video and sound, save a copy without replacing the original.'**
  String get livePhotoSizeHelp;

  /// No description provided for @replaceOriginal.
  ///
  /// In en, this message translates to:
  /// **'replace original'**
  String get replaceOriginal;

  /// No description provided for @replaceOriginalDescription.
  ///
  /// In en, this message translates to:
  /// **'copies the date and gallery metadata when possible. Photos asks before deleting the original'**
  String get replaceOriginalDescription;

  /// No description provided for @preventScreenSleep.
  ///
  /// In en, this message translates to:
  /// **'keep screen awake'**
  String get preventScreenSleep;

  /// No description provided for @preventScreenSleepDescription.
  ///
  /// In en, this message translates to:
  /// **'prevents the screen from sleeping while photos are loading or compressing'**
  String get preventScreenSleepDescription;

  /// No description provided for @clearCache.
  ///
  /// In en, this message translates to:
  /// **'clear cache'**
  String get clearCache;

  /// No description provided for @clearCacheDescription.
  ///
  /// In en, this message translates to:
  /// **'removes temporary app files. photos saved to your gallery remain untouched'**
  String get clearCacheDescription;

  /// No description provided for @holdToClearCache.
  ///
  /// In en, this message translates to:
  /// **'hold the button to clear cache'**
  String get holdToClearCache;

  /// No description provided for @cacheCleared.
  ///
  /// In en, this message translates to:
  /// **'cache cleared'**
  String get cacheCleared;

  /// No description provided for @cacheClearFailed.
  ///
  /// In en, this message translates to:
  /// **'failed to clear cache'**
  String get cacheClearFailed;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'language'**
  String get language;

  /// No description provided for @languageDescription.
  ///
  /// In en, this message translates to:
  /// **'select the language for the app'**
  String get languageDescription;

  /// No description provided for @darkTheme.
  ///
  /// In en, this message translates to:
  /// **'dark theme'**
  String get darkTheme;

  /// No description provided for @darkThemeDescription.
  ///
  /// In en, this message translates to:
  /// **'use the dark appearance'**
  String get darkThemeDescription;

  /// No description provided for @removeLocation.
  ///
  /// In en, this message translates to:
  /// **'remove location'**
  String get removeLocation;

  /// No description provided for @removeLocationDescription.
  ///
  /// In en, this message translates to:
  /// **'remove location from saved photos while keeping other metadata'**
  String get removeLocationDescription;

  /// No description provided for @system.
  ///
  /// In en, this message translates to:
  /// **'system'**
  String get system;

  /// No description provided for @english.
  ///
  /// In en, this message translates to:
  /// **'english'**
  String get english;

  /// No description provided for @russian.
  ///
  /// In en, this message translates to:
  /// **'русский'**
  String get russian;

  /// No description provided for @overheatWarning.
  ///
  /// In en, this message translates to:
  /// **'compression can slow down if your device gets hot'**
  String get overheatWarning;

  /// No description provided for @backgroundCompressionWarning.
  ///
  /// In en, this message translates to:
  /// **'keep minimo open until compression finishes. your phone may pause the app if you switch away'**
  String get backgroundCompressionWarning;

  /// No description provided for @quality.
  ///
  /// In en, this message translates to:
  /// **'quality'**
  String get quality;

  /// No description provided for @resolution.
  ///
  /// In en, this message translates to:
  /// **'resolution'**
  String get resolution;

  /// No description provided for @high.
  ///
  /// In en, this message translates to:
  /// **'high'**
  String get high;

  /// No description provided for @good.
  ///
  /// In en, this message translates to:
  /// **'good'**
  String get good;

  /// No description provided for @medium.
  ///
  /// In en, this message translates to:
  /// **'medium'**
  String get medium;

  /// No description provided for @low.
  ///
  /// In en, this message translates to:
  /// **'low'**
  String get low;

  /// No description provided for @small.
  ///
  /// In en, this message translates to:
  /// **'small'**
  String get small;

  /// No description provided for @resolutionDescription.
  ///
  /// In en, this message translates to:
  /// **'reduce dimensions for the biggest size savings'**
  String get resolutionDescription;

  /// No description provided for @detailLevel.
  ///
  /// In en, this message translates to:
  /// **'photo quality'**
  String get detailLevel;

  /// No description provided for @detailLevelDescription.
  ///
  /// In en, this message translates to:
  /// **'set a target quality or let the quality preset choose it'**
  String get detailLevelDescription;

  /// No description provided for @automatic.
  ///
  /// In en, this message translates to:
  /// **'auto'**
  String get automatic;

  /// No description provided for @resize.
  ///
  /// In en, this message translates to:
  /// **'image dimensions'**
  String get resize;

  /// No description provided for @resizeDescription.
  ///
  /// In en, this message translates to:
  /// **'limit the longest image side; smaller dimensions save more space'**
  String get resizeDescription;

  /// No description provided for @outputFormat.
  ///
  /// In en, this message translates to:
  /// **'output format'**
  String get outputFormat;

  /// No description provided for @outputFormatDescription.
  ///
  /// In en, this message translates to:
  /// **'jpeg works everywhere; heic can be smaller but may fall back to jpeg'**
  String get outputFormatDescription;

  /// No description provided for @metadataMode.
  ///
  /// In en, this message translates to:
  /// **'metadatamode'**
  String get metadataMode;

  /// No description provided for @metadataModeDescription.
  ///
  /// In en, this message translates to:
  /// **'keep camera and EXIF information when supported, or remove it'**
  String get metadataModeDescription;

  /// No description provided for @keepMetadataLegacy.
  ///
  /// In en, this message translates to:
  /// **'keep metadata'**
  String get keepMetadataLegacy;

  /// No description provided for @stripMetadata.
  ///
  /// In en, this message translates to:
  /// **'strip metadata'**
  String get stripMetadata;

  /// No description provided for @original.
  ///
  /// In en, this message translates to:
  /// **'original'**
  String get original;

  /// No description provided for @compressed.
  ///
  /// In en, this message translates to:
  /// **'compressed'**
  String get compressed;

  /// No description provided for @simpleOptions.
  ///
  /// In en, this message translates to:
  /// **'simple'**
  String get simpleOptions;

  /// No description provided for @advancedOptions.
  ///
  /// In en, this message translates to:
  /// **'advanced'**
  String get advancedOptions;

  /// No description provided for @qualityReducedDescription.
  ///
  /// In en, this message translates to:
  /// **'quality will be reduced to save space'**
  String get qualityReducedDescription;

  /// No description provided for @resolutionReducedHdDescription.
  ///
  /// In en, this message translates to:
  /// **'resolution will be reduced to hd'**
  String get resolutionReducedHdDescription;

  /// No description provided for @resolutionReducedSdDescription.
  ///
  /// In en, this message translates to:
  /// **'resolution will be reduced to sd'**
  String get resolutionReducedSdDescription;

  /// No description provided for @better.
  ///
  /// In en, this message translates to:
  /// **'better'**
  String get better;

  /// No description provided for @smaller.
  ///
  /// In en, this message translates to:
  /// **'smaller'**
  String get smaller;

  /// No description provided for @noSavingsHint.
  ///
  /// In en, this message translates to:
  /// **'try another mode — this won\'t make it smaller'**
  String get noSavingsHint;

  /// No description provided for @compress.
  ///
  /// In en, this message translates to:
  /// **'compress'**
  String get compress;

  /// No description provided for @compressing.
  ///
  /// In en, this message translates to:
  /// **'compressing...'**
  String get compressing;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'cancel'**
  String get cancel;

  /// No description provided for @holdToCancelCompression.
  ///
  /// In en, this message translates to:
  /// **'hold the button to cancel compression'**
  String get holdToCancelCompression;

  /// No description provided for @compressionCancelled.
  ///
  /// In en, this message translates to:
  /// **'compression cancelled'**
  String get compressionCancelled;

  /// No description provided for @estimatingTimeRemaining.
  ///
  /// In en, this message translates to:
  /// **'estimating time remaining...'**
  String get estimatingTimeRemaining;

  /// No description provided for @secondsRemaining.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{about 1 second left} other{about {count} seconds left}}'**
  String secondsRemaining(int count);

  /// No description provided for @minutesRemaining.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{about 1 minute left} other{about {count} minutes left}}'**
  String minutesRemaining(int count);

  /// No description provided for @pickFromGallery.
  ///
  /// In en, this message translates to:
  /// **'from gallery'**
  String get pickFromGallery;

  /// No description provided for @pickFromFiles.
  ///
  /// In en, this message translates to:
  /// **'from files'**
  String get pickFromFiles;

  /// No description provided for @loadingPhotos.
  ///
  /// In en, this message translates to:
  /// **'loading photos...'**
  String get loadingPhotos;

  /// No description provided for @loadingManyPhotosHint.
  ///
  /// In en, this message translates to:
  /// **'downloading from cloud storage or copying large files may take longer'**
  String get loadingManyPhotosHint;

  /// No description provided for @failedToPickPhotos.
  ///
  /// In en, this message translates to:
  /// **'choose a photo file'**
  String get failedToPickPhotos;

  /// No description provided for @compressionComplete.
  ///
  /// In en, this message translates to:
  /// **'compression complete'**
  String get compressionComplete;

  /// No description provided for @compressionCompleted.
  ///
  /// In en, this message translates to:
  /// **'compression completed'**
  String get compressionCompleted;

  /// No description provided for @compressionFailed.
  ///
  /// In en, this message translates to:
  /// **'compression failed'**
  String get compressionFailed;

  /// No description provided for @compressionFailedDescription.
  ///
  /// In en, this message translates to:
  /// **'we couldn\'t compress this photo. try again or choose another one.'**
  String get compressionFailedDescription;

  /// No description provided for @alreadyOptimized.
  ///
  /// In en, this message translates to:
  /// **'no useful savings'**
  String get alreadyOptimized;

  /// No description provided for @alreadyOptimizedDescription.
  ///
  /// In en, this message translates to:
  /// **'these settings did not reduce the file by at least 10%. try lower quality or dimensions.'**
  String get alreadyOptimizedDescription;

  /// No description provided for @tryAgain.
  ///
  /// In en, this message translates to:
  /// **'try again'**
  String get tryAgain;

  /// No description provided for @youSavedSize.
  ///
  /// In en, this message translates to:
  /// **'you saved {size}'**
  String youSavedSize(String size);

  /// No description provided for @share.
  ///
  /// In en, this message translates to:
  /// **'share'**
  String get share;

  /// No description provided for @shareOrSave.
  ///
  /// In en, this message translates to:
  /// **'share or save to…'**
  String get shareOrSave;

  /// No description provided for @comparePhotos.
  ///
  /// In en, this message translates to:
  /// **'compare'**
  String get comparePhotos;

  /// No description provided for @originalPhoto.
  ///
  /// In en, this message translates to:
  /// **'before'**
  String get originalPhoto;

  /// No description provided for @compressedPhoto.
  ///
  /// In en, this message translates to:
  /// **'after'**
  String get compressedPhoto;

  /// No description provided for @formatFallbackNotice.
  ///
  /// In en, this message translates to:
  /// **'heic wasn\'t available, so this photo was saved as jpeg'**
  String get formatFallbackNotice;

  /// No description provided for @photoPreviewUnavailable.
  ///
  /// In en, this message translates to:
  /// **'preview unavailable'**
  String get photoPreviewUnavailable;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'save'**
  String get save;

  /// No description provided for @saved.
  ///
  /// In en, this message translates to:
  /// **'saved'**
  String get saved;

  /// No description provided for @holdToDeleteOriginals.
  ///
  /// In en, this message translates to:
  /// **'hold the button to delete originals'**
  String get holdToDeleteOriginals;

  /// No description provided for @failedToShare.
  ///
  /// In en, this message translates to:
  /// **'couldn\'t share the photos. try again'**
  String get failedToShare;

  /// No description provided for @savedPhotosAndDeletedOriginals.
  ///
  /// In en, this message translates to:
  /// **'saved {saved} photo(s) and deleted {deleted} original(s)'**
  String savedPhotosAndDeletedOriginals(int saved, int deleted);

  /// No description provided for @savedButOriginalsNotDeleted.
  ///
  /// In en, this message translates to:
  /// **'photos saved, but some originals could not be deleted: {error}'**
  String savedButOriginalsNotDeleted(String error);

  /// No description provided for @savedWithWarnings.
  ///
  /// In en, this message translates to:
  /// **'photos saved with some issues: {error}'**
  String savedWithWarnings(String error);

  /// No description provided for @metadataPreservationIncomplete.
  ///
  /// In en, this message translates to:
  /// **'some gallery metadata could not be copied'**
  String get metadataPreservationIncomplete;

  /// No description provided for @originalDeletionFailed.
  ///
  /// In en, this message translates to:
  /// **'some originals could not be deleted'**
  String get originalDeletionFailed;

  /// No description provided for @waiting.
  ///
  /// In en, this message translates to:
  /// **'waiting'**
  String get waiting;

  /// No description provided for @failed.
  ///
  /// In en, this message translates to:
  /// **'failed'**
  String get failed;

  /// No description provided for @photoProgress.
  ///
  /// In en, this message translates to:
  /// **'photo {current} of {total}'**
  String photoProgress(int current, int total);

  /// No description provided for @photosCompressed.
  ///
  /// In en, this message translates to:
  /// **'{completed} of {total} photos compressed'**
  String photosCompressed(int completed, int total);

  /// No description provided for @savePhotos.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{save 1 photo} other{save {count} photos}}'**
  String savePhotos(int count);

  /// No description provided for @savedPhotosToGallery.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{saved 1 photo to gallery} other{saved {count} photos to gallery}}'**
  String savedPhotosToGallery(int count);

  /// No description provided for @failedToSave.
  ///
  /// In en, this message translates to:
  /// **'couldn\'t save the photos. try again'**
  String get failedToSave;

  /// No description provided for @photoQualityHighDescription.
  ///
  /// In en, this message translates to:
  /// **'keep detail and original dimensions'**
  String get photoQualityHighDescription;

  /// No description provided for @photoQualityMediumDescription.
  ///
  /// In en, this message translates to:
  /// **'balanced quality and file size'**
  String get photoQualityMediumDescription;

  /// No description provided for @photoQualityLowDescription.
  ///
  /// In en, this message translates to:
  /// **'smaller files for sharing'**
  String get photoQualityLowDescription;

  /// No description provided for @photoQualityDescription.
  ///
  /// In en, this message translates to:
  /// **'higher quality keeps more detail and creates a larger file'**
  String get photoQualityDescription;

  /// No description provided for @maximumDimension.
  ///
  /// In en, this message translates to:
  /// **'maximum dimension'**
  String get maximumDimension;

  /// No description provided for @maximumDimensionDescription.
  ///
  /// In en, this message translates to:
  /// **'limit the longest image side; smaller values save more space'**
  String get maximumDimensionDescription;

  /// No description provided for @keepMetadata.
  ///
  /// In en, this message translates to:
  /// **'metadata'**
  String get keepMetadata;

  /// No description provided for @keepMetadataDescription.
  ///
  /// In en, this message translates to:
  /// **'preserve camera and exif information when supported'**
  String get keepMetadataDescription;

  /// No description provided for @keepExif.
  ///
  /// In en, this message translates to:
  /// **'keep exif metadata'**
  String get keepExif;

  /// No description provided for @statistics.
  ///
  /// In en, this message translates to:
  /// **'statistics'**
  String get statistics;

  /// No description provided for @photosCompressedStat.
  ///
  /// In en, this message translates to:
  /// **'photos compressed'**
  String get photosCompressedStat;

  /// No description provided for @spaceSavedStat.
  ///
  /// In en, this message translates to:
  /// **'space saved'**
  String get spaceSavedStat;

  /// No description provided for @statisticsSinceVersion.
  ///
  /// In en, this message translates to:
  /// **'statistics are stored locally on this device.'**
  String get statisticsSinceVersion;

  /// No description provided for @shareStatisticsText.
  ///
  /// In en, this message translates to:
  /// **'My results in minimo (photo): photos compressed — {count}, space saved — {size}. More room for new memories!\n\nTry minimo (photo) and free up space on your phone: https://minimo-photo.vercel.app'**
  String shareStatisticsText(int count, String size);

  /// No description provided for @failedToShareStatistics.
  ///
  /// In en, this message translates to:
  /// **'couldn\'t share statistics. try again'**
  String get failedToShareStatistics;

  /// No description provided for @editTargetSize.
  ///
  /// In en, this message translates to:
  /// **'change limit'**
  String get editTargetSize;

  /// No description provided for @targetSize.
  ///
  /// In en, this message translates to:
  /// **'target size'**
  String get targetSize;

  /// No description provided for @perPhoto.
  ///
  /// In en, this message translates to:
  /// **'limit per photo'**
  String get perPhoto;

  /// No description provided for @skipWithinLimit.
  ///
  /// In en, this message translates to:
  /// **'we’ll skip {count} of {total} photos already within the limit.'**
  String skipWithinLimit(int count, int total);

  /// No description provided for @allWithinLimit.
  ///
  /// In en, this message translates to:
  /// **'all photos are already within the limit. enter a smaller size to compress them.'**
  String get allWithinLimit;

  /// No description provided for @smallerTarget.
  ///
  /// In en, this message translates to:
  /// **'enter a smaller size'**
  String get smallerTarget;

  /// No description provided for @targetUnreachable.
  ///
  /// In en, this message translates to:
  /// **'couldn’t fit this photo within the limit. try a larger size.'**
  String get targetUnreachable;

  /// No description provided for @positiveTarget.
  ///
  /// In en, this message translates to:
  /// **'enter a positive size'**
  String get positiveTarget;
}

class _SDelegate extends LocalizationsDelegate<S> {
  const _SDelegate();

  @override
  Future<S> load(Locale locale) {
    return SynchronousFuture<S>(lookupS(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'de',
    'en',
    'es',
    'fr',
    'hi',
    'it',
    'ja',
    'ko',
    'nl',
    'pt',
    'ru',
    'tr',
    'zh',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_SDelegate old) => false;
}

S lookupS(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de':
      return SDe();
    case 'en':
      return SEn();
    case 'es':
      return SEs();
    case 'fr':
      return SFr();
    case 'hi':
      return SHi();
    case 'it':
      return SIt();
    case 'ja':
      return SJa();
    case 'ko':
      return SKo();
    case 'nl':
      return SNl();
    case 'pt':
      return SPt();
    case 'ru':
      return SRu();
    case 'tr':
      return STr();
    case 'zh':
      return SZh();
  }

  throw FlutterError(
    'S.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
