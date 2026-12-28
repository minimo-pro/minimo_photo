// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'l10n.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class STr extends S {
  STr([String locale = 'tr']) : super(locale);

  @override
  String get unsavedResultsTitle => 'kaydedilmemiş fotoğraflar';

  @override
  String get unsavedResultsExit =>
      'kaydedilmemiş sıkıştırılmış fotoğrafları bırakıp silmek mi istiyorsunuz?';

  @override
  String get stay => 'kal';

  @override
  String get leaveWithoutSaving => 'kaydetmeden çık';

  @override
  String get leave => 'çık';

  @override
  String get appName => 'minimo (photo)';

  @override
  String get madeByKhlebobul => 'khlebobul tarafından';

  @override
  String get skip => 'atla';

  @override
  String get next => 'ileri';

  @override
  String get getStarted => 'başla';

  @override
  String get onboardingPickTitle => 'fotoğraf seç';

  @override
  String get onboardingPickDescription =>
      'bir veya daha fazla fotoğraf seçin. minimo yerel dosyalarla çalışır ve orijinallere dokunulmaz';

  @override
  String get onboardingQualityTitle => 'neyin değişeceğini seç';

  @override
  String get onboardingQualityDescription =>
      'bir kalite ön ayarı seçin veya boyutları ve meta verileri manuel olarak ayarlayın';

  @override
  String get onboardingSaveTitle => 'varsayılan olarak gizli';

  @override
  String get onboardingSaveDescription =>
      'cihazınızda sıkıştırma gerçekleşir. fotoğraflar hiçbir yere yüklenmez; sonucu beğendiğinizde küçük kopyayı kaydedin';

  @override
  String get todo => 'yapılacak';

  @override
  String get about => 'hakkında';

  @override
  String get aboutStory =>
      'minimo (fotoğraf) basit bir hayal kırıklığından doğdu.\n\nBu proje herkese fotoğrafları doğrudan mobil cihazda sıkıştırmanın, depolama alanından tasarruf etmenin ve önemli anları saklamanın kolay ve ücretsiz bir yolunu sunuyor.';

  @override
  String get howCompressionWorksTitle => 'fotoğraf nasıl küçülür';

  @override
  String get howCompressionWorksBody =>
      'minimo, fotoğrafınızın yeni bir kopyasını oluşturur ve onu daha verimli bir şekilde saklar. sonucu faydalı tutarken görüntü kalitesini veya boyutlarını azaltabilir.\n\ndüşük kalite, fark edilmesi zor olan daha az küçük ayrıntıyı depolar. daha küçük boyutlar daha az piksel kullanır. her ikisi de dosya boyutunu azaltır.\n\norijinal fotoğrafınıza dokunulmaz ve cihazınızda sıkıştırma gerçekleşir.';

  @override
  String get openSourceNote =>
      'minimo (fotoğraf) açık kaynaktır. Kodu inceleyin, projeyi takip edin veya iletişime geçin';

  @override
  String get rateTheApp => 'uygulamayı değerlendir';

  @override
  String get shareWithFriends => 'arkadaşlarla paylaş';

  @override
  String get reportBug => 'hata bildir';

  @override
  String get bugReportBody =>
      'Ne olduğunu ve hatanın nasıl yeniden oluşturulabileceğini açıklayın.';

  @override
  String shareAppText(String url) {
    return 'telefonunuzda fotoğrafları küçültmek için basit bir uygulama olan minimo\'yu (photo) deneyin: $url';
  }

  @override
  String changelogTitle(String version) {
    return '$version sürümündeki yenilikler';
  }

  @override
  String get changelogSubtitle =>
      'henüz görmediğin güncellemelerdeki değişiklikler';

  @override
  String get changelogDone => 'anladım';

  @override
  String get projectWebsite => 'proje web sitesi';

  @override
  String get githubRepository => 'github deposu';

  @override
  String get xTwitter => 'x (twitter)';

  @override
  String get myWebsite => 'web sitem';

  @override
  String get myOtherApps => 'diğer uygulamalarım';

  @override
  String get githubStarPrompt =>
      'GitHub’da bir yıldız vererek minimo’yu destekleyin';

  @override
  String get videoAppPromptTitle => 'videoları da sıkıştırın mı?';

  @override
  String get videoAppDescription => 'videoları doğrudan telefonunuzda küçültün';

  @override
  String get website => 'web sitesi';

  @override
  String get email => 'e-posta';

  @override
  String get emailCopied => 'e-posta kopyalandı';

  @override
  String get settings => 'ayarlar';

  @override
  String addPrefix(String prefix) {
    return '\"$prefix\" önekini ekle';
  }

  @override
  String addPrefixDescription(String prefix) {
    return 'orijinal dosya adının önüne \"$prefix\" ekler. kapatıldığında orijinal ad korunur';
  }

  @override
  String get showOverheatWarning => 'aşırı ısınma uyarısını göster';

  @override
  String get showOverheatWarningDescription =>
      'cihaz yavaşlayabileceğinde sıkıştırma sırasında küçük bir bildirim gösterir';

  @override
  String get savePhotosToAlbum => 'fotoğrafları albüme kaydet';

  @override
  String savePhotosToAlbumDescription(String album) {
    return 'sıkıştırılmış fotoğrafları otomatik olarak $album albümüne ekler';
  }

  @override
  String get saveOptionsTitle => 'nasıl kaydedilsin';

  @override
  String get saveAsNew => 'yeni olarak kaydet';

  @override
  String get saveAsNewDescription =>
      'orijinali saklayın ve yeni bir galeri fotoğrafı kaydedin';

  @override
  String get saveBesideOriginal => 'orijinalin yanına kaydet';

  @override
  String get saveBesideOriginalDescription =>
      'orijinali korur ve mümkün olduğunda galerideki tarihi ve meta verileri kopyalar';

  @override
  String get photoSizeHelpTitle => 'boyut neden farklı?';

  @override
  String get photoSizeHelpBody =>
      'minimo, görüntünün seçilen sürümünün boyutunu gösterir. kırpma veya başka düzenlemelerden sonra boyut orijinalden farklı olabilir.';

  @override
  String get livePhotoSizeHelp =>
      'live photo için minimo yalnızca sabit görüntünün boyutunu ölçer ve bu görüntüyü sıkıştırır. videoyu ve sesi korumak için orijinali değiştirmeden bir kopya kaydedin.';

  @override
  String get replaceOriginal => 'orijinali değiştir';

  @override
  String get replaceOriginalDescription =>
      'mümkün olduğunda galerideki tarihi ve meta verileri kopyalar. Fotoğraflar, orijinali silmeden önce onay ister';

  @override
  String get preventScreenSleep => 'ekranı açık tut';

  @override
  String get preventScreenSleepDescription =>
      'fotoğraflar yüklenirken veya sıkıştırılırken ekranın uyku moduna geçmesini önler';

  @override
  String get clearCache => 'önbelleği temizle';

  @override
  String get clearCacheDescription =>
      'geçici uygulama dosyalarını kaldırır. galerinize kaydedilen fotoğraflara dokunulmaz';

  @override
  String get holdToClearCache => 'önbelleği temizlemek için düğmeyi basılı tut';

  @override
  String get cacheCleared => 'önbellek temizlendi';

  @override
  String get cacheClearFailed => 'önbellek temizlenemedi';

  @override
  String get language => 'dil';

  @override
  String get languageDescription => 'uygulamanın dilini seç';

  @override
  String get darkTheme => 'koyu tema';

  @override
  String get darkThemeDescription => 'koyu görünümü kullan';

  @override
  String get removeLocation => 'konumu kaldır';

  @override
  String get removeLocationDescription =>
      'diğer meta verileri koruyarak kaydedilen fotoğraflardan konumu kaldır';

  @override
  String get system => 'sistem';

  @override
  String get english => 'english';

  @override
  String get russian => 'русский';

  @override
  String get overheatWarning => 'cihazın ısınırsa sıkıştırma yavaşlayabilir';

  @override
  String get backgroundCompressionWarning =>
      'Sıkıştırma bitene kadar minimo\'yu açık tutun. geçiş yaparsanız telefonunuz uygulamayı duraklatabilir';

  @override
  String get quality => 'kalite';

  @override
  String get resolution => 'çözünürlük';

  @override
  String get high => 'yüksek';

  @override
  String get good => 'iyi';

  @override
  String get medium => 'orta';

  @override
  String get low => 'düşük';

  @override
  String get small => 'küçük';

  @override
  String get resolutionDescription =>
      'en fazla alan tasarrufu için boyutları azalt';

  @override
  String get detailLevel => 'fotoğraf kalitesi';

  @override
  String get detailLevelDescription =>
      'bir hedef kalite belirleyin veya kalite ön ayarının bunu seçmesine izin verin';

  @override
  String get automatic => 'otomatik';

  @override
  String get resize => 'görüntü boyutları';

  @override
  String get resizeDescription =>
      'en uzun görüntü tarafını sınırlayın; daha küçük boyutlar daha fazla yerden tasarruf sağlar';

  @override
  String get outputFormat => 'çıktı formatı';

  @override
  String get outputFormatDescription =>
      'jpeg her yerde çalışır; heic daha küçük olabilir ancak jpeg\'e geri dönebilir';

  @override
  String get metadataMode => 'meta veri modu';

  @override
  String get metadataModeDescription =>
      'Desteklendiğinde kamera ve EXIF bilgilerini saklayın veya kaldırın';

  @override
  String get keepMetadataLegacy => 'meta verileri sakla';

  @override
  String get stripMetadata => 'meta verileri şeritle';

  @override
  String get original => 'orijinal';

  @override
  String get compressed => 'sıkıştırılmış';

  @override
  String get simpleOptions => 'basit';

  @override
  String get advancedOptions => 'gelişmiş';

  @override
  String get qualityReducedDescription =>
      'yerden tasarruf etmek için kalite düşürülecek';

  @override
  String get resolutionReducedHdDescription => 'çözünürlük hd\'ye düşürülecek';

  @override
  String get resolutionReducedSdDescription => 'çözünürlük sd\'ye düşürülecek';

  @override
  String get better => 'daha iyi';

  @override
  String get smaller => 'daha küçük';

  @override
  String get noSavingsHint =>
      'başka bir mod dene — bu seçenek boyutu küçültmeyecek';

  @override
  String get compress => 'sıkıştır';

  @override
  String get compressing => 'sıkıştırılıyor...';

  @override
  String get cancel => 'iptal';

  @override
  String get holdToCancelCompression =>
      'sıkıştırmayı iptal etmek için düğmeyi basılı tut';

  @override
  String get compressionCancelled => 'sıkıştırma iptal edildi';

  @override
  String get estimatingTimeRemaining => 'kalan süre hesaplanıyor...';

  @override
  String secondsRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'yaklaşık $count saniye kaldı',
      one: 'yaklaşık 1 saniye kaldı',
    );
    return '$_temp0';
  }

  @override
  String minutesRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'yaklaşık $count dakika kaldı',
      one: 'yaklaşık 1 dakika kaldı',
    );
    return '$_temp0';
  }

  @override
  String get pickFromGallery => 'galeriden';

  @override
  String get pickFromFiles => 'dosyalardan';

  @override
  String get loadingPhotos => 'fotoğraflar yükleniyor...';

  @override
  String get loadingManyPhotosHint =>
      'bulut depolama alanından indirme veya büyük dosyaları kopyalama daha uzun sürebilir';

  @override
  String get failedToPickPhotos => 'bir fotoğraf dosyası seç';

  @override
  String get compressionComplete => 'sıkıştırma tamamlandı';

  @override
  String get compressionCompleted => 'sıkıştırma tamamlandı';

  @override
  String get compressionFailed => 'sıkıştırma başarısız';

  @override
  String get compressionFailedDescription =>
      'bu fotoğrafı sıkıştıramadık. tekrar deneyin veya başka bir tane seçin.';

  @override
  String get alreadyOptimized => 'yararlı tasarruf yok';

  @override
  String get alreadyOptimizedDescription =>
      'bu ayarlar dosyayı en az %10 oranında azaltmadı. daha düşük kaliteyi veya boyutları deneyin.';

  @override
  String get tryAgain => 'tekrar dene';

  @override
  String youSavedSize(String size) {
    return '$size tasarruf ettin';
  }

  @override
  String get share => 'paylaş';

  @override
  String get shareOrSave => 'paylaş veya şuraya kaydet…';

  @override
  String get comparePhotos => 'karşılaştırmak';

  @override
  String get originalPhoto => 'önce';

  @override
  String get compressedPhoto => 'sonra';

  @override
  String get formatFallbackNotice =>
      'heic mevcut olmadığından bu fotoğraf jpeg olarak kaydedildi';

  @override
  String get photoPreviewUnavailable => 'önizleme kullanılamıyor';

  @override
  String get save => 'kaydet';

  @override
  String get saved => 'kaydedildi';

  @override
  String get holdToDeleteOriginals =>
      'orijinalleri silmek için düğmeyi basılı tut';

  @override
  String get failedToShare => 'fotoğrafları paylaşamadım. tekrar dene';

  @override
  String savedPhotosAndDeletedOriginals(int saved, int deleted) {
    return 'kaydedilen $saved fotoğraf(lar)ı ve silinen $deleted orijinal(ler)i';
  }

  @override
  String savedButOriginalsNotDeleted(String error) {
    return 'fotoğraflar kaydedildi ancak bazı orijinaller silinemedi: $error';
  }

  @override
  String savedWithWarnings(String error) {
    return 'bazı sorunlarla kaydedilen fotoğraflar: $error';
  }

  @override
  String get metadataPreservationIncomplete =>
      'bazı galeri meta verileri kopyalanamadı';

  @override
  String get originalDeletionFailed => 'bazı orijinaller silinemedi';

  @override
  String get waiting => 'bekliyor';

  @override
  String get failed => 'başarısız';

  @override
  String photoProgress(int current, int total) {
    return '$total\'nin $current fotoğrafı';
  }

  @override
  String photosCompressed(int completed, int total) {
    return '$total fotoğraflarından $completed sıkıştırılmış';
  }

  @override
  String savePhotos(int count) {
    return '$count fotoğraflarını kaydet';
  }

  @override
  String savedPhotosToGallery(int count) {
    return '$count fotoğrafları galeriye kaydedildi';
  }

  @override
  String get failedToSave => 'fotoğraflar kaydedilemedi. tekrar dene';

  @override
  String get photoQualityHighDescription =>
      'ayrıntıları ve orijinal boyutları koruyun';

  @override
  String get photoQualityMediumDescription => 'dengeli kalite ve dosya boyutu';

  @override
  String get photoQualityLowDescription => 'paylaşım için daha küçük dosyalar';

  @override
  String get photoQualityDescription =>
      'daha yüksek kalite daha fazla ayrıntıyı korur ve daha büyük bir dosya oluşturur';

  @override
  String get maximumDimension => 'maksimum boyut';

  @override
  String get maximumDimensionDescription =>
      'en uzun görüntü tarafını sınırlayın; daha küçük değerler daha fazla yerden tasarruf sağlar';

  @override
  String get keepMetadata => 'meta veri';

  @override
  String get keepMetadataDescription =>
      'desteklendiğinde kamera ve exif bilgilerini koruyun';

  @override
  String get keepExif => 'exif meta verilerini sakla';

  @override
  String get statistics => 'istatistikler';

  @override
  String get photosCompressedStat => 'fotoğraflar sıkıştırılmış';

  @override
  String get spaceSavedStat => 'kazanılan alan';

  @override
  String get statisticsSinceVersion =>
      'istatistikler bu cihazda yerel olarak depolanır.';

  @override
  String shareStatisticsText(int count, String size) {
    return 'minimo (photo) ile sonuçlarım: sıkıştırılan fotoğraf — $count, kazanılan alan — $size. Yeni anılar için daha fazla yer!\n\nminimo (photo) uygulamasını dene ve telefonunda yer aç: https://minimo-photo.vercel.app';
  }

  @override
  String get failedToShareStatistics =>
      'istatistikler paylaşılamadı. tekrar dene';

  @override
  String get editTargetSize => 'sınırı değiştir';

  @override
  String get targetSize => 'hedef boyut';

  @override
  String get perPhoto => 'fotoğraf başına sınır';

  @override
  String skipWithinLimit(int count, int total) {
    return '$total fotoğraftan zaten sınır içinde olan $count tanesi atlanacak.';
  }

  @override
  String get allWithinLimit =>
      'tüm fotoğraflar zaten sınır içinde. sıkıştırmak için sınırı düşür.';

  @override
  String get smallerTarget => 'daha küçük bir boyut girin';

  @override
  String get targetUnreachable =>
      'fotoğraf sınıra sığmadı. daha büyük bir boyut seçin.';

  @override
  String get positiveTarget => 'pozitif bir değer girin';
}
