// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'l10n.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class SRu extends S {
  SRu([String locale = 'ru']) : super(locale);

  @override
  String get unsavedResultsTitle => 'несохранённые фото';

  @override
  String get unsavedResultsExit => 'выйти и удалить несохранённые сжатые фото?';

  @override
  String get stay => 'остаться';

  @override
  String get leaveWithoutSaving => 'выйти без сохранения';

  @override
  String get leave => 'выйти';

  @override
  String get appName => 'minimo (photo)';

  @override
  String get madeByKhlebobul => 'by khlebobul';

  @override
  String get skip => 'пропустить';

  @override
  String get next => 'далее';

  @override
  String get getStarted => 'начать';

  @override
  String get onboardingPickTitle => 'выберите фото';

  @override
  String get onboardingPickDescription =>
      'выберите одно или несколько фото. minimo работает с локальными файлами и не трогает оригиналы';

  @override
  String get onboardingQualityTitle => 'выберите, что менять';

  @override
  String get onboardingQualityDescription =>
      'выберите готовый уровень качества или настройте размер и метаданные вручную';

  @override
  String get onboardingSaveTitle => 'приватно по умолчанию';

  @override
  String get onboardingSaveDescription =>
      'сжатие происходит на устройстве. фото никуда не загружаются; сохраните меньшую копию, когда результат устроит';

  @override
  String get todo => 'в разработке';

  @override
  String get about => 'о приложении';

  @override
  String get aboutStory =>
      'minimo (photo) появился из простой проблемы.\n\nэтот проект даёт каждому удобную и бесплатную возможность сжимать фото прямо на мобильном устройстве, экономить память и сохранять важные моменты.';

  @override
  String get howCompressionWorksTitle => 'за счёт чего фото становится меньше';

  @override
  String get howCompressionWorksBody =>
      'minimo создаёт новую копию фото и сохраняет её компактнее. приложение может снизить качество изображения или уменьшить его размеры.\n\nпри меньшем качестве сохраняется меньше мелких деталей, которые обычно сложно заметить. меньшее разрешение означает меньше пикселей. так файл занимает меньше места.\n\nоригинал не меняется, а сжатие происходит на вашем устройстве.';

  @override
  String get openSourceNote =>
      'minimo (photo) — проект с открытым исходным кодом. посмотрите код, следите за проектом или свяжитесь со мной';

  @override
  String get rateTheApp => 'оценить приложение';

  @override
  String get shareWithFriends => 'поделиться с друзьями';

  @override
  String get reportBug => 'сообщить об ошибке';

  @override
  String get bugReportBody => 'Опишите, что произошло и как повторить ошибку.';

  @override
  String shareAppText(String url) {
    return 'попробуй minimo (photo) — простое приложение, чтобы сжимать фото прямо на телефоне: $url';
  }

  @override
  String changelogTitle(String version) {
    return 'что нового в $version';
  }

  @override
  String get changelogSubtitle =>
      'изменения из обновлений, которые вы ещё не видели';

  @override
  String get changelogDone => 'понятно';

  @override
  String get projectWebsite => 'сайт проекта';

  @override
  String get githubRepository => 'репозиторий github';

  @override
  String get xTwitter => 'x (twitter)';

  @override
  String get myWebsite => 'мой сайт';

  @override
  String get myOtherApps => 'другие мои приложения';

  @override
  String get githubStarPrompt => 'Поддержите развитие minimo звездой на GitHub';

  @override
  String get videoAppPromptTitle => 'сжимаете и видео?';

  @override
  String get videoAppDescription => 'сжимайте видео прямо на телефоне';

  @override
  String get website => 'вебсайт';

  @override
  String get email => 'почта';

  @override
  String get emailCopied => 'почта скопирована';

  @override
  String get settings => 'настройки';

  @override
  String addPrefix(String prefix) {
    return 'добавлять префикс \"$prefix\"';
  }

  @override
  String addPrefixDescription(String prefix) {
    return 'добавляет \"$prefix\" перед исходным именем файла. если выключить, имя останется исходным';
  }

  @override
  String get showOverheatWarning => 'показывать предупреждение о перегреве';

  @override
  String get showOverheatWarningDescription =>
      'показывает небольшой баннер во время сжатия, когда устройство может замедлиться';

  @override
  String get savePhotosToAlbum => 'сохранять фото в альбом';

  @override
  String savePhotosToAlbumDescription(String album) {
    return 'автоматически добавляет сжатые фото в альбом $album';
  }

  @override
  String get saveOptionsTitle => 'как сохранить';

  @override
  String get saveAsNew => 'сохранить как новое';

  @override
  String get saveAsNewDescription =>
      'оставить оригинал и сохранить новое фото в галерею';

  @override
  String get saveBesideOriginal => 'сохранить рядом с оригиналом';

  @override
  String get saveBesideOriginalDescription =>
      'оставляет оригинал и по возможности переносит дату съёмки и метаданные из медиатеки';

  @override
  String get photoSizeHelpTitle => 'почему размер отличается?';

  @override
  String get photoSizeHelpBody =>
      'minimo показывает размер выбранной версии изображения. после обрезки или других правок он может отличаться от размера оригинала.';

  @override
  String get livePhotoSizeHelp =>
      'для live photo учитывается и сжимается только один кадр. чтобы сохранить видео и звук, сохраните копию без замены оригинала.';

  @override
  String get replaceOriginal => 'заменить оригинал';

  @override
  String get replaceOriginalDescription =>
      'по возможности переносит дату съёмки и метаданные из медиатеки. «Фото» запросит подтверждение удаления оригинала';

  @override
  String get preventScreenSleep => 'не выключать экран';

  @override
  String get preventScreenSleepDescription =>
      'не даёт экрану уснуть, пока фото загружаются или сжимаются';

  @override
  String get clearCache => 'очистка кеша';

  @override
  String get clearCacheDescription =>
      'удаляет временные файлы приложения. фото в галерее останутся';

  @override
  String get holdToClearCache => 'удерживайте кнопку, чтобы очистить кеш';

  @override
  String get cacheCleared => 'кеш очищен';

  @override
  String get cacheClearFailed => 'не удалось очистить кеш';

  @override
  String get language => 'язык';

  @override
  String get languageDescription => 'выберите язык приложения';

  @override
  String get darkTheme => 'темная тема';

  @override
  String get darkThemeDescription => 'использовать темное оформление';

  @override
  String get removeLocation => 'удалять геолокацию';

  @override
  String get removeLocationDescription =>
      'удалять местоположение из сохранённых фото, сохраняя остальные метаданные';

  @override
  String get system => 'система';

  @override
  String get english => 'english';

  @override
  String get russian => 'русский';

  @override
  String get overheatWarning =>
      'сжатие может замедлиться, если устройство нагреется';

  @override
  String get backgroundCompressionWarning =>
      'не сворачивайте minimo до завершения сжатия. телефон может приостановить приложение';

  @override
  String get quality => 'качество';

  @override
  String get resolution => 'разрешение';

  @override
  String get high => 'высокое';

  @override
  String get good => 'хорошее';

  @override
  String get medium => 'среднее';

  @override
  String get low => 'низкое';

  @override
  String get small => 'маленький';

  @override
  String get resolutionDescription =>
      'уменьшение разрешения сильнее всего сокращает размер';

  @override
  String get detailLevel => 'качество фото';

  @override
  String get detailLevelDescription =>
      'задайте целевой качество или доверьте выбор профилю качества';

  @override
  String get automatic => 'авто';

  @override
  String get resize => 'размер изображения';

  @override
  String get resizeDescription =>
      'ограничьте длинную сторону изображения; меньший размер экономит место';

  @override
  String get outputFormat => 'формат файла';

  @override
  String get outputFormatDescription =>
      'jpeg совместим везде; heic может быть компактнее, но иногда заменяется на jpeg';

  @override
  String get metadataMode => 'звук';

  @override
  String get metadataModeDescription =>
      'сохраняйте данные камеры и EXIF, если формат позволяет, или удаляйте их';

  @override
  String get keepMetadataLegacy => 'сохранять метаданные';

  @override
  String get stripMetadata => 'без метаданных';

  @override
  String get original => 'оригинал';

  @override
  String get compressed => 'сжатое';

  @override
  String get simpleOptions => 'простой';

  @override
  String get advancedOptions => 'расширенный';

  @override
  String get qualityReducedDescription =>
      'качество будет уменьшен для экономии места';

  @override
  String get resolutionReducedHdDescription =>
      'разрешение будет уменьшено до hd';

  @override
  String get resolutionReducedSdDescription =>
      'разрешение будет уменьшено до sd';

  @override
  String get better => 'лучше';

  @override
  String get smaller => 'меньше';

  @override
  String get noSavingsHint =>
      'попробуйте другой режим — размер почти не изменится';

  @override
  String get compress => 'сжать';

  @override
  String get compressing => 'сжатие...';

  @override
  String get cancel => 'отмена';

  @override
  String get holdToCancelCompression =>
      'удерживайте кнопку, чтобы отменить сжатие';

  @override
  String get compressionCancelled => 'сжатие отменено';

  @override
  String get estimatingTimeRemaining => 'оцениваем оставшееся время...';

  @override
  String secondsRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'осталось примерно $count секунды',
      many: 'осталось примерно $count секунд',
      few: 'осталось примерно $count секунды',
      one: 'осталась примерно $count секунда',
    );
    return '$_temp0';
  }

  @override
  String minutesRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'осталось примерно $count минуты',
      many: 'осталось примерно $count минут',
      few: 'осталось примерно $count минуты',
      one: 'осталась примерно $count минута',
    );
    return '$_temp0';
  }

  @override
  String get pickFromGallery => 'из галереи';

  @override
  String get pickFromFiles => 'из файлов';

  @override
  String get loadingPhotos => 'загрузка фото...';

  @override
  String get loadingManyPhotosHint =>
      'загрузка из облака или копирование крупных файлов может занять больше времени';

  @override
  String get failedToPickPhotos => 'выберите фотографию';

  @override
  String get compressionComplete => 'сжатие завершено';

  @override
  String get compressionCompleted => 'сжатие завершено';

  @override
  String get compressionFailed => 'не удалось сжать фото';

  @override
  String get compressionFailedDescription =>
      'попробуйте ещё раз или выберите другое фото.';

  @override
  String get alreadyOptimized => 'нет заметной экономии';

  @override
  String get alreadyOptimizedDescription =>
      'при этих настройках размер не уменьшился хотя бы на 10%. попробуйте снизить качество или размер.';

  @override
  String get tryAgain => 'попробовать снова';

  @override
  String youSavedSize(String size) {
    return 'экономия $size';
  }

  @override
  String get share => 'поделиться';

  @override
  String get shareOrSave => 'поделиться или сохранить в…';

  @override
  String get comparePhotos => 'сравнить';

  @override
  String get originalPhoto => 'было';

  @override
  String get compressedPhoto => 'стало';

  @override
  String get formatFallbackNotice => 'heic недоступен — фото сохранено в jpeg';

  @override
  String get photoPreviewUnavailable => 'предпросмотр недоступен';

  @override
  String get save => 'сохранить';

  @override
  String get saved => 'сохранено';

  @override
  String get holdToDeleteOriginals =>
      'удерживайте кнопку, чтобы удалить оригиналы';

  @override
  String get failedToShare => 'не удалось поделиться фото. попробуйте ещё раз';

  @override
  String savedPhotosAndDeletedOriginals(int saved, int deleted) {
    return 'сохранено фото: $saved, удалено оригиналов: $deleted';
  }

  @override
  String savedButOriginalsNotDeleted(String error) {
    return 'фото сохранены, но некоторые оригиналы удалить не удалось: $error';
  }

  @override
  String savedWithWarnings(String error) {
    return 'фото сохранены с замечаниями: $error';
  }

  @override
  String get metadataPreservationIncomplete =>
      'некоторые метаданные галереи перенести не удалось';

  @override
  String get originalDeletionFailed => 'некоторые оригиналы удалить не удалось';

  @override
  String get waiting => 'ожидает';

  @override
  String get failed => 'ошибка';

  @override
  String photoProgress(int current, int total) {
    return 'фото $current из $total';
  }

  @override
  String photosCompressed(int completed, int total) {
    return 'сжато фото: $completed из $total';
  }

  @override
  String savePhotos(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'сохранить $count фото',
      many: 'сохранить $count фото',
      few: 'сохранить $count фото',
      one: 'сохранить $count фото',
    );
    return '$_temp0';
  }

  @override
  String savedPhotosToGallery(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count фото сохранено в галерею',
      many: '$count фото сохранено в галерею',
      few: '$count фото сохранено в галерею',
      one: '$count фото сохранено в галерею',
    );
    return '$_temp0';
  }

  @override
  String get failedToSave => 'не удалось сохранить фото. попробуйте ещё раз';

  @override
  String get photoQualityHighDescription =>
      'сохранить детали и исходное разрешение';

  @override
  String get photoQualityMediumDescription => 'баланс качества и размера файла';

  @override
  String get photoQualityLowDescription => 'маленькие файлы для отправки';

  @override
  String get photoQualityDescription =>
      'чем выше качество, тем больше деталей и размер файла';

  @override
  String get maximumDimension => 'максимальная сторона';

  @override
  String get maximumDimensionDescription =>
      'ограничьте длинную сторону изображения для меньшего файла';

  @override
  String get keepMetadata => 'метаданные';

  @override
  String get keepMetadataDescription =>
      'сохранять данные камеры и exif, когда формат это поддерживает';

  @override
  String get keepExif => 'сохранять exif';

  @override
  String get statistics => 'статистика';

  @override
  String get photosCompressedStat => 'фото сжато';

  @override
  String get spaceSavedStat => 'места сэкономлено';

  @override
  String get statisticsSinceVersion =>
      'статистика хранится локально на этом устройстве.';

  @override
  String shareStatisticsText(int count, String size) {
    return 'Мой результат в minimo (photo): сжато фото — $count, сэкономлено места — $size. Больше места для новых воспоминаний!\n\nПопробуй minimo (photo) и освободи место на телефоне: https://minimo-photo.vercel.app';
  }

  @override
  String get failedToShareStatistics =>
      'не удалось поделиться статистикой. попробуйте ещё раз';

  @override
  String get editTargetSize => 'изменить лимит';

  @override
  String get targetSize => 'до размера';

  @override
  String get perPhoto => 'лимит на каждое фото';

  @override
  String skipWithinLimit(int count, int total) {
    return 'уже в пределах лимита — $count из $total фото. сожмём только остальные.';
  }

  @override
  String get allWithinLimit =>
      'все фото уже укладываются в лимит. для сжатия уменьшите его.';

  @override
  String get smallerTarget => 'укажите размер меньше исходного';

  @override
  String get targetUnreachable =>
      'не удалось уложиться в лимит. укажите размер побольше.';

  @override
  String get positiveTarget => 'укажите размер больше нуля';
}
