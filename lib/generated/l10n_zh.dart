// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'l10n.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class SZh extends S {
  SZh([String locale = 'zh']) : super(locale);

  @override
  String get unsavedResultsTitle => '未保存的照片';

  @override
  String get unsavedResultsExit => '离开并丢弃未保存的压缩照片？';

  @override
  String get stay => '留下';

  @override
  String get leaveWithoutSaving => '不保存并离开';

  @override
  String get leave => '退出';

  @override
  String get appName => 'minimo (photo)';

  @override
  String get madeByKhlebobul => 'khlebobul 制作';

  @override
  String get skip => '跳过';

  @override
  String get next => '下一步';

  @override
  String get getStarted => '开始';

  @override
  String get onboardingPickTitle => '选择照片';

  @override
  String get onboardingPickDescription => '选择一张或多张照片。 minimo 使用本地文件并保持原始文件不变';

  @override
  String get onboardingQualityTitle => '选择要更改的内容';

  @override
  String get onboardingQualityDescription => '选择质量预设或手动调整尺寸和元数据';

  @override
  String get onboardingSaveTitle => '默认保护隐私';

  @override
  String get onboardingSaveDescription =>
      '压缩发生在您的设备上。照片没有上传到任何地方；当您喜欢结果时，保存较小的副本';

  @override
  String get todo => '待办事项';

  @override
  String get about => '关于';

  @override
  String get aboutStory =>
      'minimo（照片）的诞生源于一次简单的挫折。\n\n该项目为每个人提供了一种方便且免费的方式，可以直接在移动设备上压缩照片，节省存储空间并保留重要时刻。';

  @override
  String get howCompressionWorksTitle => '照片怎么变小';

  @override
  String get howCompressionWorksBody =>
      'minimo 制作照片的新副本并更有效地存储它。它可以降低图像质量或尺寸，同时保持结果有用。\n\n质量较低的存储较少难以注意到的微小细节。较小的尺寸使用较少的像素。两者都减少了文件大小。\n\n您的原始照片保持不变，并在您的设备上进行压缩。';

  @override
  String get openSourceNote => 'minimo（照片）是开源的。探索代码、关注项目或取得联系';

  @override
  String get rateTheApp => '为应用评分';

  @override
  String get shareWithFriends => '分享给朋友';

  @override
  String get reportBug => '报告问题';

  @override
  String get bugReportBody => '请描述发生了什么，以及如何重现问题。';

  @override
  String shareAppText(String url) {
    return '尝试 minimo（照片）——一款用于在手机上缩小照片的简单应用程序：$url';
  }

  @override
  String changelogTitle(String version) {
    return '$version 新功能';
  }

  @override
  String get changelogSubtitle => '你尚未查看的更新内容';

  @override
  String get changelogDone => '知道了';

  @override
  String get projectWebsite => '项目网站';

  @override
  String get githubRepository => 'github 仓库';

  @override
  String get xTwitter => 'x (twitter)';

  @override
  String get myWebsite => '我的网站';

  @override
  String get myOtherApps => '我的其他应用';

  @override
  String get githubStarPrompt => '在 GitHub 上给 minimo 点颗星，支持项目开发';

  @override
  String get videoAppPromptTitle => '也想压缩视频？';

  @override
  String get videoAppDescription => '直接在手机上缩小视频';

  @override
  String get website => '网站';

  @override
  String get email => '电子邮件';

  @override
  String get emailCopied => '邮箱已复制';

  @override
  String get settings => '设置';

  @override
  String addPrefix(String prefix) {
    return '添加 \"$prefix\" 前缀';
  }

  @override
  String addPrefixDescription(String prefix) {
    return '在原文件名前添加 \"$prefix\"。关闭后保留原文件名';
  }

  @override
  String get showOverheatWarning => '显示过热警告';

  @override
  String get showOverheatWarningDescription => '设备可能因发热变慢时，在压缩期间显示小提示';

  @override
  String get savePhotosToAlbum => '将照片保存到相册';

  @override
  String savePhotosToAlbumDescription(String album) {
    return '自动将压缩后的照片添加到 $album 相册';
  }

  @override
  String get saveOptionsTitle => '保存方式';

  @override
  String get saveAsNew => '另存为新照片';

  @override
  String get saveAsNewDescription => '保留原始照片并保存新的图库照片';

  @override
  String get saveBesideOriginal => '保存在原照片旁';

  @override
  String get saveBesideOriginalDescription => '保留原照片，并尽可能复制拍摄日期和图库中的元数据';

  @override
  String get photoSizeHelpTitle => '为什么大小不同？';

  @override
  String get photoSizeHelpBody => 'minimo 显示所选图像版本的大小。裁剪或进行其他编辑后，图像大小可能与原图不同。';

  @override
  String get livePhotoSizeHelp =>
      '对于实况照片，minimo 只计算并压缩静态图像。要保留视频和声音，请存储副本，不要替换原件。';

  @override
  String get replaceOriginal => '替换原照片';

  @override
  String get replaceOriginalDescription => '尽可能复制拍摄日期和图库中的元数据。删除原照片前，“照片”会要求确认';

  @override
  String get preventScreenSleep => '保持屏幕亮起';

  @override
  String get preventScreenSleepDescription => '防止屏幕在加载或压缩照片时休眠';

  @override
  String get clearCache => '清除缓存';

  @override
  String get clearCacheDescription => '删除临时应用程序文件。保存到图库的照片保持不变';

  @override
  String get holdToClearCache => '长按按钮清除缓存';

  @override
  String get cacheCleared => '缓存已清除';

  @override
  String get cacheClearFailed => '无法清除缓存';

  @override
  String get language => '语言';

  @override
  String get languageDescription => '选择应用语言';

  @override
  String get darkTheme => '深色主题';

  @override
  String get darkThemeDescription => '使用深色外观';

  @override
  String get removeLocation => '移除位置信息';

  @override
  String get removeLocationDescription => '保留其他元数据，同时移除已保存照片的位置信息';

  @override
  String get system => '跟随系统';

  @override
  String get english => 'english';

  @override
  String get russian => 'русский';

  @override
  String get overheatWarning => '设备发热时，压缩可能变慢';

  @override
  String get backgroundCompressionWarning =>
      '保持 minimo 打开直到压缩完成。如果您离开，您的手机可能会暂停该应用程序';

  @override
  String get quality => '质量';

  @override
  String get resolution => '分辨率';

  @override
  String get high => '高';

  @override
  String get good => '较好';

  @override
  String get medium => '中';

  @override
  String get low => '低';

  @override
  String get small => '小';

  @override
  String get resolutionDescription => '降低尺寸可最大幅度节省空间';

  @override
  String get detailLevel => '照片质量';

  @override
  String get detailLevelDescription => '设置目标质量或让质量预设选择它';

  @override
  String get automatic => '自动';

  @override
  String get resize => '图像尺寸';

  @override
  String get resizeDescription => '限制最长图像边；尺寸更小，节省更多空间';

  @override
  String get outputFormat => '输出格式';

  @override
  String get outputFormatDescription => 'jpeg 随处可用； heic 可以更小，但可能会回退到 jpeg';

  @override
  String get metadataMode => '元数据模式';

  @override
  String get metadataModeDescription => '在支持时保留相机和 EXIF 信息，或将其删除';

  @override
  String get keepMetadataLegacy => '保留元数据';

  @override
  String get stripMetadata => '剥离元数据';

  @override
  String get original => '原始';

  @override
  String get compressed => '已压缩';

  @override
  String get simpleOptions => '简单';

  @override
  String get advancedOptions => '高级';

  @override
  String get qualityReducedDescription => '将降低质量以节省空间';

  @override
  String get resolutionReducedHdDescription => '分辨率将降低到 hd';

  @override
  String get resolutionReducedSdDescription => '分辨率将降低到 sd';

  @override
  String get better => '更好';

  @override
  String get smaller => '更小';

  @override
  String get noSavingsHint => '请尝试其他模式 — 此模式不会缩小文件';

  @override
  String get compress => '压缩';

  @override
  String get compressing => '正在压缩...';

  @override
  String get cancel => '取消';

  @override
  String get holdToCancelCompression => '长按按钮取消压缩';

  @override
  String get compressionCancelled => '压缩已取消';

  @override
  String get estimatingTimeRemaining => '正在估算剩余时间...';

  @override
  String secondsRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '约剩 $count 秒',
      one: '约剩 1 秒',
    );
    return '$_temp0';
  }

  @override
  String minutesRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '约剩 $count 分钟',
      one: '约剩 1 分钟',
    );
    return '$_temp0';
  }

  @override
  String get pickFromGallery => '从图库选择';

  @override
  String get pickFromFiles => '从文件选择';

  @override
  String get loadingPhotos => '加载照片...';

  @override
  String get loadingManyPhotosHint => '从云存储下载或复制大文件可能需要更长时间';

  @override
  String get failedToPickPhotos => '选择照片文件';

  @override
  String get compressionComplete => '压缩完成';

  @override
  String get compressionCompleted => '压缩已完成';

  @override
  String get compressionFailed => '压缩失败';

  @override
  String get compressionFailedDescription => '我们无法压缩这张照片。再试一次或选择另一个。';

  @override
  String get alreadyOptimized => '没有有用的储蓄';

  @override
  String get alreadyOptimizedDescription => '这些设置并没有将文件减少至少 10%。尝试较低的质量或尺寸。';

  @override
  String get tryAgain => '重试';

  @override
  String youSavedSize(String size) {
    return '已节省 $size';
  }

  @override
  String get share => '分享';

  @override
  String get shareOrSave => '分享或保存到…';

  @override
  String get comparePhotos => '比较';

  @override
  String get originalPhoto => '之前';

  @override
  String get compressedPhoto => '之后';

  @override
  String get formatFallbackNotice => 'heic 不可用，因此这张照片保存为 jpeg';

  @override
  String get photoPreviewUnavailable => '预览不可用';

  @override
  String get save => '保存';

  @override
  String get saved => '已保存';

  @override
  String get holdToDeleteOriginals => '长按按钮删除原照片';

  @override
  String get failedToShare => '无法分享照片。再试一次';

  @override
  String savedPhotosAndDeletedOriginals(int saved, int deleted) {
    return '已保存 $saved 照片并删除 $deleted 原件';
  }

  @override
  String savedButOriginalsNotDeleted(String error) {
    return '照片已保存，但部分原件无法删除：$error';
  }

  @override
  String savedWithWarnings(String error) {
    return '保存的照片存在一些问题：$error';
  }

  @override
  String get metadataPreservationIncomplete => '部分图库元数据无法复制';

  @override
  String get originalDeletionFailed => '部分原照片无法删除';

  @override
  String get waiting => '等待中';

  @override
  String get failed => '失败';

  @override
  String photoProgress(int current, int total) {
    return '$total 的照片 $current';
  }

  @override
  String photosCompressed(int completed, int total) {
    return '$completed 的 $total 照片已压缩';
  }

  @override
  String savePhotos(int count) {
    return '保存 $count 照片';
  }

  @override
  String savedPhotosToGallery(int count) {
    return '将 $count 照片保存到图库';
  }

  @override
  String get failedToSave => '无法保存照片。再试一次';

  @override
  String get photoQualityHighDescription => '保留细节和原始尺寸';

  @override
  String get photoQualityMediumDescription => '平衡的质量和文件大小';

  @override
  String get photoQualityLowDescription => '用于共享的较小文件';

  @override
  String get photoQualityDescription => '更高的质量保留更多细节并创建更大的文件';

  @override
  String get maximumDimension => '最大尺寸';

  @override
  String get maximumDimensionDescription => '限制最长图像边；较小的值可节省更多空间';

  @override
  String get keepMetadata => '元数据';

  @override
  String get keepMetadataDescription => '支持时保留相机和 Exif 信息';

  @override
  String get keepExif => '保留 exif 元数据';

  @override
  String get statistics => '统计';

  @override
  String get photosCompressedStat => '照片压缩';

  @override
  String get spaceSavedStat => '已节省空间';

  @override
  String get statisticsSinceVersion => '统计信息存储在该设备本地。';

  @override
  String shareStatisticsText(int count, String size) {
    return '我在 minimo (photo) 的成果：已压缩照片 — $count 张，已节省空间 — $size。为新的回忆腾出更多空间！\n\n试试 minimo (photo)，释放手机空间：https://minimo-photo.vercel.app';
  }

  @override
  String get failedToShareStatistics => '无法分享统计数据，请重试';

  @override
  String get editTargetSize => '修改上限';

  @override
  String get targetSize => '目标大小';

  @override
  String get perPhoto => '每张照片的大小上限';

  @override
  String skipWithinLimit(int count, int total) {
    return '共 $total 张照片，将跳过已符合大小限制的 $count 张。';
  }

  @override
  String get allWithinLimit => '所有照片都已符合大小限制。请调低上限以进行压缩。';

  @override
  String get smallerTarget => '请输入更小的大小';

  @override
  String get targetUnreachable => '无法压缩到指定大小，请调高大小上限。';

  @override
  String get positiveTarget => '请输入大于零的值';
}
