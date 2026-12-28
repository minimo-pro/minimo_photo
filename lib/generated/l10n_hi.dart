// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'l10n.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class SHi extends S {
  SHi([String locale = 'hi']) : super(locale);

  @override
  String get unsavedResultsTitle => 'सहेजे न गए फ़ोटो';

  @override
  String get unsavedResultsExit =>
      'सहेजे न गए संपीड़ित फ़ोटो को छोड़ें और हटाएं?';

  @override
  String get stay => 'रुकें';

  @override
  String get leaveWithoutSaving => 'बिना सेव जाएँ';

  @override
  String get leave => 'बाहर निकलें';

  @override
  String get appName => 'minimo (photo)';

  @override
  String get madeByKhlebobul => 'khlebobul द्वारा';

  @override
  String get skip => 'छोड़ें';

  @override
  String get next => 'अगला';

  @override
  String get getStarted => 'शुरू करें';

  @override
  String get onboardingPickTitle => 'तस्वीरें चुनें';

  @override
  String get onboardingPickDescription =>
      'एक या अनेक फ़ोटो चुनें. मिनिमो स्थानीय फ़ाइलों के साथ काम करता है और मूल फ़ाइलों को अछूता रखता है';

  @override
  String get onboardingQualityTitle => 'क्या बदलना है चुनें';

  @override
  String get onboardingQualityDescription =>
      'एक गुणवत्ता प्रीसेट चुनें या आयाम और मेटाडेटा को मैन्युअल रूप से समायोजित करें';

  @override
  String get onboardingSaveTitle => 'डिफ़ॉल्ट रूप से निजी';

  @override
  String get onboardingSaveDescription =>
      'आपके डिवाइस पर संपीड़न होता है. तस्वीरें कहीं भी अपलोड नहीं की जाती हैं; परिणाम पसंद आने पर छोटी प्रति सहेजें';

  @override
  String get todo => 'कार्य करना';

  @override
  String get about => 'ऐप के बारे में';

  @override
  String get aboutStory =>
      'मिनिमो (फोटो) का जन्म एक साधारण निराशा से हुआ था।\n\nयह प्रोजेक्ट हर किसी को सीधे मोबाइल डिवाइस पर फोटो कंप्रेस करने, स्टोरेज बचाने और महत्वपूर्ण क्षणों को सहेजने का एक सुविधाजनक और मुफ्त तरीका देता है।';

  @override
  String get howCompressionWorksTitle => 'फोटो छोटी कैसे हो जाती है';

  @override
  String get howCompressionWorksBody =>
      'मिनिमो आपके फोटो की एक नई प्रतिलिपि बनाता है और इसे अधिक कुशलता से संग्रहीत करता है। यह परिणाम को उपयोगी बनाए रखते हुए छवि गुणवत्ता या आयाम को कम कर सकता है।\n\nनिम्न गुणवत्ता में कम छोटे विवरण संग्रहीत होते हैं जिन पर ध्यान देना कठिन होता है। छोटे आयाम कम पिक्सेल का उपयोग करते हैं। दोनों फ़ाइल का आकार कम करते हैं।\n\nआपकी मूल फ़ोटो अछूती रहती है, और आपके डिवाइस पर संपीड़न होता है।';

  @override
  String get openSourceNote =>
      'मिनिमो (फोटो) खुला स्रोत है। कोड का अन्वेषण करें, प्रोजेक्ट का अनुसरण करें या संपर्क करें';

  @override
  String get rateTheApp => 'ऐप को रेट करें';

  @override
  String get shareWithFriends => 'दोस्तों के साथ शेयर करें';

  @override
  String get reportBug => 'समस्या की रिपोर्ट करें';

  @override
  String get bugReportBody =>
      'बताएँ कि क्या हुआ और समस्या को दोबारा कैसे देखा जा सकता है।';

  @override
  String shareAppText(String url) {
    return 'मिनिमो (फोटो) आज़माएँ - आपके फ़ोन पर फ़ोटो को छोटा बनाने के लिए एक सरल ऐप: $url';
  }

  @override
  String changelogTitle(String version) {
    return '$version में नया';
  }

  @override
  String get changelogSubtitle => 'अनदेखे अपडेट के बदलाव';

  @override
  String get changelogDone => 'समझ गया';

  @override
  String get projectWebsite => 'प्रोजेक्ट वेबसाइट';

  @override
  String get githubRepository => 'github रिपॉज़िटरी';

  @override
  String get xTwitter => 'x (twitter)';

  @override
  String get myWebsite => 'मेरी वेबसाइट';

  @override
  String get myOtherApps => 'मेरे अन्य ऐप';

  @override
  String get githubStarPrompt => 'GitHub पर स्टार देकर minimo का समर्थन करें';

  @override
  String get videoAppPromptTitle => 'वीडियो भी संपीड़ित करें?';

  @override
  String get videoAppDescription => 'सीधे अपने फ़ोन पर वीडियो छोटे बनाएं';

  @override
  String get website => 'वेबसाइट';

  @override
  String get email => 'ईमेल';

  @override
  String get emailCopied => 'ईमेल कॉपी हुआ';

  @override
  String get settings => 'सेटिंग्स';

  @override
  String addPrefix(String prefix) {
    return '\"$prefix\" प्रीफ़िक्स जोड़ें';
  }

  @override
  String addPrefixDescription(String prefix) {
    return 'मूल फ़ाइल नाम से पहले \"$prefix\" जोड़ता है। बंद करने पर मूल नाम रहता है';
  }

  @override
  String get showOverheatWarning => 'ओवरहीट चेतावनी दिखाएँ';

  @override
  String get showOverheatWarningDescription =>
      'डिवाइस धीमा हो सकने पर कंप्रेशन के दौरान छोटा बैनर दिखाता है';

  @override
  String get savePhotosToAlbum => 'फ़ोटो को एल्बम में सहेजें';

  @override
  String savePhotosToAlbumDescription(String album) {
    return 'कंप्रेस की गई फ़ोटो अपने आप $album एल्बम में जोड़ता है';
  }

  @override
  String get saveOptionsTitle => 'कैसे सेव करें';

  @override
  String get saveAsNew => 'नया सेव करें';

  @override
  String get saveAsNewDescription => 'मूल रखें और एक नई गैलरी फ़ोटो सहेजें';

  @override
  String get saveBesideOriginal => 'मूल के पास सेव करें';

  @override
  String get saveBesideOriginalDescription =>
      'मूल फ़ोटो रखता है और जहाँ संभव हो, गैलरी से तारीख और मेटाडेटा कॉपी करता है';

  @override
  String get photoSizeHelpTitle => 'आकार अलग क्यों है?';

  @override
  String get photoSizeHelpBody =>
      'minimo तस्वीर के चुने गए संस्करण का आकार दिखाता है। क्रॉप करने या दूसरे बदलावों के बाद यह मूल तस्वीर के आकार से अलग हो सकता है।';

  @override
  String get livePhotoSizeHelp =>
      'live photo के लिए minimo सिर्फ़ स्थिर तस्वीर का आकार मापता है और उसे कंप्रेस करता है। वीडियो और आवाज़ बनाए रखने के लिए मूल फ़ोटो को बदले बिना एक कॉपी सेव करें।';

  @override
  String get replaceOriginal => 'मूल बदलें';

  @override
  String get replaceOriginalDescription =>
      'जहाँ संभव हो, गैलरी से तारीख और मेटाडेटा कॉपी करता है। मूल फ़ोटो हटाने से पहले फ़ोटो ऐप पुष्टि मांगेगा';

  @override
  String get preventScreenSleep => 'स्क्रीन चालू रखें';

  @override
  String get preventScreenSleepDescription =>
      'फ़ोटो लोड होने या संपीड़ित होने के दौरान स्क्रीन को निष्क्रिय होने से रोकता है';

  @override
  String get clearCache => 'कैश साफ़ करें';

  @override
  String get clearCacheDescription =>
      'अस्थायी ऐप फ़ाइलें हटा देता है। आपकी गैलरी में सहेजी गई तस्वीरें अछूती रहती हैं';

  @override
  String get holdToClearCache => 'कैश साफ़ करने के लिए बटन दबाए रखें';

  @override
  String get cacheCleared => 'कैश साफ़';

  @override
  String get cacheClearFailed => 'कैश साफ़ नहीं हुआ';

  @override
  String get language => 'भाषा';

  @override
  String get languageDescription => 'ऐप की भाषा चुनें';

  @override
  String get darkTheme => 'डार्क थीम';

  @override
  String get darkThemeDescription => 'गहरा रूप इस्तेमाल करें';

  @override
  String get removeLocation => 'लोकेशन हटाएं';

  @override
  String get removeLocationDescription =>
      'अन्य मेटाडेटा रखते हुए सेव की गई फ़ोटो से लोकेशन हटाएं';

  @override
  String get system => 'सिस्टम';

  @override
  String get english => 'english';

  @override
  String get russian => 'русский';

  @override
  String get overheatWarning => 'डिवाइस गरम होने पर कंप्रेशन धीमा हो सकता है';

  @override
  String get backgroundCompressionWarning =>
      'संपीड़न पूरा होने तक minimo खुला रखें। दूसरे ऐप पर जाने से आपका फ़ोन minimo को रोक सकता है';

  @override
  String get quality => 'क्वालिटी';

  @override
  String get resolution => 'रिज़ॉल्यूशन';

  @override
  String get high => 'उच्च';

  @override
  String get good => 'अच्छी';

  @override
  String get medium => 'मध्यम';

  @override
  String get low => 'कम';

  @override
  String get small => 'छोटा';

  @override
  String get resolutionDescription =>
      'सबसे ज़्यादा स्पेस बचाने के लिए आकार घटाएँ';

  @override
  String get detailLevel => 'फोटो गुणवत्ता';

  @override
  String get detailLevelDescription =>
      'एक लक्ष्य गुणवत्ता निर्धारित करें या गुणवत्ता पूर्व निर्धारित को इसे चुनने दें';

  @override
  String get automatic => 'ऑटो';

  @override
  String get resize => 'छवि आयाम';

  @override
  String get resizeDescription =>
      'छवि के सबसे लंबे पक्ष को सीमित करें; छोटे आयाम अधिक स्थान बचाते हैं';

  @override
  String get outputFormat => 'आउटपुट स्वरूप';

  @override
  String get outputFormatDescription =>
      'जेपीईजी हर जगह काम करता है; heic छोटा हो सकता है लेकिन वापस jpeg पर आ सकता है';

  @override
  String get metadataMode => 'मेटाडेटामोड';

  @override
  String get metadataModeDescription =>
      'समर्थित होने पर कैमरा और EXIF जानकारी रखें, या हटा दें';

  @override
  String get keepMetadataLegacy => 'मेटाडेटा रखें';

  @override
  String get stripMetadata => 'मेटाडेटा स्ट्रिप करें';

  @override
  String get original => 'मूल';

  @override
  String get compressed => 'कंप्रेस्ड';

  @override
  String get simpleOptions => 'सरल';

  @override
  String get advancedOptions => 'उन्नत';

  @override
  String get qualityReducedDescription =>
      'जगह बचाने के लिए गुणवत्ता कम की जाएगी';

  @override
  String get resolutionReducedHdDescription => 'रिज़ॉल्यूशन hd होगा';

  @override
  String get resolutionReducedSdDescription => 'रिज़ॉल्यूशन sd होगा';

  @override
  String get better => 'बेहतर';

  @override
  String get smaller => 'छोटा';

  @override
  String get noSavingsHint => 'दूसरा मोड आज़माएँ — यह छोटा नहीं करेगा';

  @override
  String get compress => 'कंप्रेस करें';

  @override
  String get compressing => 'कंप्रेस हो रहा है...';

  @override
  String get cancel => 'रद्द करें';

  @override
  String get holdToCancelCompression => 'कंप्रेशन रोकने के लिए बटन दबाए रखें';

  @override
  String get compressionCancelled => 'कंप्रेशन रद्द';

  @override
  String get estimatingTimeRemaining => 'बचा समय आँक रहे हैं...';

  @override
  String secondsRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'लगभग $count सेकंड बाक़ी',
      one: 'लगभग 1 सेकंड बाक़ी',
    );
    return '$_temp0';
  }

  @override
  String minutesRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'लगभग $count मिनट बाक़ी',
      one: 'लगभग 1 मिनट बाक़ी',
    );
    return '$_temp0';
  }

  @override
  String get pickFromGallery => 'गैलरी से';

  @override
  String get pickFromFiles => 'फ़ाइलों से';

  @override
  String get loadingPhotos => 'फ़ोटो लोड हो रहा है...';

  @override
  String get loadingManyPhotosHint =>
      'क्लाउड स्टोरेज से डाउनलोड करने या बड़ी फ़ाइलों की प्रतिलिपि बनाने में अधिक समय लग सकता है';

  @override
  String get failedToPickPhotos => 'एक फोटो फ़ाइल चुनें';

  @override
  String get compressionComplete => 'कंप्रेशन पूरा';

  @override
  String get compressionCompleted => 'कंप्रेशन पूरा हुआ';

  @override
  String get compressionFailed => 'कंप्रेशन असफल';

  @override
  String get compressionFailedDescription =>
      'हम इस फ़ोटो को संपीड़ित नहीं कर सके. पुनः प्रयास करें या कोई अन्य चुनें।';

  @override
  String get alreadyOptimized => 'कोई उपयोगी बचत नहीं';

  @override
  String get alreadyOptimizedDescription =>
      'इन सेटिंग्स ने फ़ाइल को कम से कम 10% तक कम नहीं किया। निम्न गुणवत्ता या आयाम आज़माएँ.';

  @override
  String get tryAgain => 'फिर कोशिश करें';

  @override
  String youSavedSize(String size) {
    return 'आपने $size बचाया';
  }

  @override
  String get share => 'शेयर';

  @override
  String get shareOrSave => 'शेयर या सेव…';

  @override
  String get comparePhotos => 'तुलना करें';

  @override
  String get originalPhoto => 'पहले';

  @override
  String get compressedPhoto => 'के बाद';

  @override
  String get formatFallbackNotice =>
      'heic उपलब्ध नहीं था, इसलिए इस फ़ोटो को jpeg के रूप में सहेजा गया था';

  @override
  String get photoPreviewUnavailable => 'पूर्वावलोकन अनुपलब्ध';

  @override
  String get save => 'सेव';

  @override
  String get saved => 'सेव हुआ';

  @override
  String get holdToDeleteOriginals => 'मूल हटाने के लिए बटन दबाए रखें';

  @override
  String get failedToShare => 'फ़ोटो साझा नहीं कर सके. पुनः प्रयास करें';

  @override
  String savedPhotosAndDeletedOriginals(int saved, int deleted) {
    return '$saved फोटो सहेजे गए और $deleted मूल हटा दिए गए';
  }

  @override
  String savedButOriginalsNotDeleted(String error) {
    return 'तस्वीरें सहेजी गईं, लेकिन कुछ मूल हटाई नहीं जा सकीं: $error';
  }

  @override
  String savedWithWarnings(String error) {
    return 'कुछ समस्याओं के साथ तस्वीरें सहेजी गईं: $error';
  }

  @override
  String get metadataPreservationIncomplete =>
      'कुछ गैलरी मेटाडेटा कॉपी नहीं हुआ';

  @override
  String get originalDeletionFailed => 'कुछ मूल नहीं हटे';

  @override
  String get waiting => 'इंतज़ार';

  @override
  String get failed => 'असफल';

  @override
  String photoProgress(int current, int total) {
    return '$total का फोटो $current';
  }

  @override
  String photosCompressed(int completed, int total) {
    return '$total फ़ोटो में से $completed संपीड़ित';
  }

  @override
  String savePhotos(int count) {
    return '$count फ़ोटो सहेजें';
  }

  @override
  String savedPhotosToGallery(int count) {
    return 'गैलरी में $count तस्वीरें सहेजी गईं';
  }

  @override
  String get failedToSave => 'तस्वीरें सहेजी नहीं जा सकीं. पुनः प्रयास करें';

  @override
  String get photoQualityHighDescription => 'विवरण और मूल आयाम रखें';

  @override
  String get photoQualityMediumDescription => 'संतुलित गुणवत्ता और फ़ाइल आकार';

  @override
  String get photoQualityLowDescription => 'साझा करने के लिए छोटी फ़ाइलें';

  @override
  String get photoQualityDescription =>
      'उच्च गुणवत्ता अधिक विवरण रखती है और एक बड़ी फ़ाइल बनाती है';

  @override
  String get maximumDimension => 'अधिकतम आयाम';

  @override
  String get maximumDimensionDescription =>
      'छवि के सबसे लंबे पक्ष को सीमित करें; छोटे मान अधिक स्थान बचाते हैं';

  @override
  String get keepMetadata => 'मेटाडेटा';

  @override
  String get keepMetadataDescription =>
      'समर्थित होने पर कैमरा और एक्सिफ़ जानकारी को सुरक्षित रखें';

  @override
  String get keepExif => 'एक्सिफ़ मेटाडेटा रखें';

  @override
  String get statistics => 'आँकड़े';

  @override
  String get photosCompressedStat => 'तस्वीरें संपीड़ित';

  @override
  String get spaceSavedStat => 'बचाया गया स्थान';

  @override
  String get statisticsSinceVersion =>
      'इस उपकरण पर आँकड़े स्थानीय रूप से संग्रहीत किए जाते हैं।';

  @override
  String shareStatisticsText(int count, String size) {
    return 'minimo (photo) में मेरे नतीजे: संपीड़ित फ़ोटो — $count, बचाई गई जगह — $size। नई यादों के लिए ज़्यादा जगह!\n\nminimo (photo) आज़माएँ और अपने फ़ोन में जगह खाली करें: https://minimo-photo.vercel.app';
  }

  @override
  String get failedToShareStatistics =>
      'आँकड़े साझा नहीं किए जा सके। फिर से कोशिश करें';

  @override
  String get editTargetSize => 'सीमा बदलें';

  @override
  String get targetSize => 'फ़ाइल का आकार';

  @override
  String get perPhoto => 'हर फ़ोटो की सीमा';

  @override
  String skipWithinLimit(int count, int total) {
    return '$total में से $count फ़ोटो पहले से सीमा के अंदर हैं। इन्हें छोड़ दिया जाएगा।';
  }

  @override
  String get allWithinLimit =>
      'सभी फ़ोटो पहले से सीमा के अंदर हैं। कंप्रेस करने के लिए सीमा घटाएँ।';

  @override
  String get smallerTarget => 'छोटा आकार चुनें';

  @override
  String get targetUnreachable =>
      'फ़ोटो इस सीमा में नहीं आ सकी। बड़ा आकार चुनें।';

  @override
  String get positiveTarget => 'शून्य से बड़ा आकार दर्ज करें';
}
