// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'l10n.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class SJa extends S {
  SJa([String locale = 'ja']) : super(locale);

  @override
  String get unsavedResultsTitle => '保存されていない写真';

  @override
  String get unsavedResultsExit => '終了して、未保存の圧縮写真を破棄しますか？';

  @override
  String get stay => '戻る';

  @override
  String get leaveWithoutSaving => '保存せずに終了';

  @override
  String get leave => '終了';

  @override
  String get appName => 'minimo (photo)';

  @override
  String get madeByKhlebobul => 'khlebobul 作';

  @override
  String get skip => 'スキップ';

  @override
  String get next => '次へ';

  @override
  String get getStarted => '始める';

  @override
  String get onboardingPickTitle => '写真を選ぶ';

  @override
  String get onboardingPickDescription =>
      '1 つまたは複数の写真を選択します。 minimo はローカル ファイルを操作し、オリジナルをそのまま保持します';

  @override
  String get onboardingQualityTitle => '変更内容を選択';

  @override
  String get onboardingQualityDescription => '品質プリセットを選択するか、寸法とメタデータを手動で調整します';

  @override
  String get onboardingSaveTitle => 'プライバシーを優先';

  @override
  String get onboardingSaveDescription =>
      '圧縮はデバイス上で行われます。写真はどこにもアップロードされません。結果が気に入ったら、小さいコピーを保存します';

  @override
  String get todo => 'やるべきこと';

  @override
  String get about => 'このアプリについて';

  @override
  String get aboutStory =>
      'minimo（写真）は、単純な不満から生まれました。\n\nこのプロジェクトは、モバイル デバイス上で写真を直接圧縮し、ストレージを節約し、重要な瞬間を保存するための便利で無料の方法を誰にでも提供します。';

  @override
  String get howCompressionWorksTitle => '写真が小さくなる仕組み';

  @override
  String get howCompressionWorksBody =>
      'minimo は写真の新しいコピーを作成し、より効率的に保存します。有用な結果を維持しながら、画質やサイズを下げることができます。\n\n低品質では、気づきにくい小さな詳細があまり保存されません。寸法が小さいほど、使用するピクセルが少なくなります。どちらもファイルサイズを削減します。\n\n元の写真は変更されず、デバイス上で圧縮が行われます。';

  @override
  String get openSourceNote =>
      'minimo (写真) はオープンソースです。コードを探索したり、プロジェクトをフォローしたり、連絡したりする';

  @override
  String get rateTheApp => 'アプリを評価';

  @override
  String get shareWithFriends => '友達と共有';

  @override
  String get reportBug => '不具合を報告';

  @override
  String get bugReportBody => '発生した内容と再現手順を教えてください。';

  @override
  String shareAppText(String url) {
    return 'minimo (写真) を試してください — 携帯電話で写真を小さくするためのシンプルなアプリ: $url';
  }

  @override
  String changelogTitle(String version) {
    return '$versionの新機能';
  }

  @override
  String get changelogSubtitle => 'まだ確認していない更新内容';

  @override
  String get changelogDone => '了解';

  @override
  String get projectWebsite => 'プロジェクトサイト';

  @override
  String get githubRepository => 'githubリポジトリ';

  @override
  String get xTwitter => 'x (twitter)';

  @override
  String get myWebsite => '私のサイト';

  @override
  String get myOtherApps => 'その他のアプリ';

  @override
  String get githubStarPrompt => 'GitHub のスターで minimo の開発を応援しませんか？';

  @override
  String get videoAppPromptTitle => '動画も圧縮しますか？';

  @override
  String get videoAppDescription => '携帯電話で直接ビデオを小さくする';

  @override
  String get website => 'ウェブサイト';

  @override
  String get email => 'メール';

  @override
  String get emailCopied => 'メールアドレスをコピーしました';

  @override
  String get settings => '設定';

  @override
  String addPrefix(String prefix) {
    return '\"$prefix\"接頭辞を追加';
  }

  @override
  String addPrefixDescription(String prefix) {
    return '元のファイル名の前に\"$prefix\"を追加します。オフにすると元の名前を保持します';
  }

  @override
  String get showOverheatWarning => '過熱警告を表示';

  @override
  String get showOverheatWarningDescription => 'デバイスが遅くなる可能性があるときに小さなバナーを表示します';

  @override
  String get savePhotosToAlbum => '写真をアルバムに保存する';

  @override
  String savePhotosToAlbumDescription(String album) {
    return '圧縮した写真を自動的に$albumアルバムに追加します';
  }

  @override
  String get saveOptionsTitle => '保存方法';

  @override
  String get saveAsNew => '新規保存';

  @override
  String get saveAsNewDescription => 'オリジナルを保持し、新しいギャラリー写真を保存します';

  @override
  String get saveBesideOriginal => '元の写真の隣に保存';

  @override
  String get saveBesideOriginalDescription =>
      '元の写真を残し、可能な範囲で撮影日とライブラリのメタデータを引き継ぎます';

  @override
  String get photoSizeHelpTitle => 'サイズが違うのはなぜですか？';

  @override
  String get photoSizeHelpBody =>
      'minimo は選択した画像のサイズを表示します。トリミングなどの編集後は、元のサイズと異なる場合があります。';

  @override
  String get livePhotoSizeHelp =>
      'live photos では静止画のみがサイズの計算と圧縮の対象です。動画と音声を残すには、オリジナルを置き換えずにコピーを保存してください。';

  @override
  String get replaceOriginal => '元の写真を置き換え';

  @override
  String get replaceOriginalDescription =>
      '可能な範囲で撮影日とライブラリのメタデータを引き継ぎます。元の写真を削除する前に「写真」で確認を求められます';

  @override
  String get preventScreenSleep => '画面をオンのままにする';

  @override
  String get preventScreenSleepDescription =>
      '写真の読み込み中または圧縮中に画面がスリープ状態になるのを防ぎます';

  @override
  String get clearCache => 'キャッシュを消去';

  @override
  String get clearCacheDescription => 'アプリの一時ファイルを削除します。ギャラリーに保存された写真はそのまま残ります';

  @override
  String get holdToClearCache => 'ボタンを長押ししてキャッシュを消去';

  @override
  String get cacheCleared => 'キャッシュを消去しました';

  @override
  String get cacheClearFailed => 'キャッシュを消去できません';

  @override
  String get language => '言語';

  @override
  String get languageDescription => 'アプリの言語を選択';

  @override
  String get darkTheme => 'ダークテーマ';

  @override
  String get darkThemeDescription => '暗い外観を使用';

  @override
  String get removeLocation => '位置情報を削除';

  @override
  String get removeLocationDescription => '他のメタデータを残して保存する写真から位置情報を削除';

  @override
  String get system => 'システム';

  @override
  String get english => 'english';

  @override
  String get russian => 'русский';

  @override
  String get overheatWarning => 'デバイスが熱くなると圧縮が遅くなることがあります';

  @override
  String get backgroundCompressionWarning =>
      '圧縮が完了するまで minimo を開いたままにしてください。切り替えると携帯電話がアプリを一時停止する可能性があります';

  @override
  String get quality => '画質';

  @override
  String get resolution => '解像度';

  @override
  String get high => '高';

  @override
  String get good => '良好';

  @override
  String get medium => '中';

  @override
  String get low => '低';

  @override
  String get small => '小';

  @override
  String get resolutionDescription => '寸法を下げると容量を最も節約できます';

  @override
  String get detailLevel => '写真の品質';

  @override
  String get detailLevelDescription => '目標品質を設定するか、品質プリセットで選択させます';

  @override
  String get automatic => '自動';

  @override
  String get resize => '画像の寸法';

  @override
  String get resizeDescription => '画像の最長辺を制限します。より小さな寸法でより多くのスペースを節約';

  @override
  String get outputFormat => '出力形式';

  @override
  String get outputFormatDescription =>
      'jpeg はどこでも機能します。 heic の方が小さくなる可能性がありますが、jpeg に戻る可能性があります';

  @override
  String get metadataMode => 'メタデータモード';

  @override
  String get metadataModeDescription => 'サポートされている場合はカメラと EXIF 情報を保持するか、削除します';

  @override
  String get keepMetadataLegacy => 'メタデータを保持する';

  @override
  String get stripMetadata => 'メタデータを削除する';

  @override
  String get original => 'オリジナル';

  @override
  String get compressed => '圧縮済み';

  @override
  String get simpleOptions => 'シンプル';

  @override
  String get advancedOptions => '詳細';

  @override
  String get qualityReducedDescription => 'スペースを節約するために品質が低下します';

  @override
  String get resolutionReducedHdDescription => '解像度をhdに下げます';

  @override
  String get resolutionReducedSdDescription => '解像度をsdに下げます';

  @override
  String get better => '高品質';

  @override
  String get smaller => '小さい';

  @override
  String get noSavingsHint => '別のモードをお試しください — これでは小さくなりません';

  @override
  String get compress => '圧縮';

  @override
  String get compressing => '圧縮中...';

  @override
  String get cancel => 'キャンセル';

  @override
  String get holdToCancelCompression => 'ボタンを長押しして圧縮をキャンセル';

  @override
  String get compressionCancelled => '圧縮をキャンセルしました';

  @override
  String get estimatingTimeRemaining => '残り時間を計算中...';

  @override
  String secondsRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '残り約$count秒',
      one: '残り約1秒',
    );
    return '$_temp0';
  }

  @override
  String minutesRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '残り約$count分',
      one: '残り約1分',
    );
    return '$_temp0';
  }

  @override
  String get pickFromGallery => 'ギャラリーから';

  @override
  String get pickFromFiles => 'ファイルから';

  @override
  String get loadingPhotos => '写真を読み込んでいます...';

  @override
  String get loadingManyPhotosHint =>
      'クラウド ストレージからのダウンロードや大きなファイルのコピーには時間がかかる場合があります';

  @override
  String get failedToPickPhotos => '写真ファイルを選択してください';

  @override
  String get compressionComplete => '圧縮完了';

  @override
  String get compressionCompleted => '圧縮が完了しました';

  @override
  String get compressionFailed => '圧縮に失敗しました';

  @override
  String get compressionFailedDescription =>
      'この写真は圧縮できませんでした。もう一度試すか、別のものを選択してください。';

  @override
  String get alreadyOptimized => '有益な貯蓄がない';

  @override
  String get alreadyOptimizedDescription =>
      'これらの設定では、ファイルは少なくとも 10% 削減されませんでした。低品質または低サイズを試してください。';

  @override
  String get tryAgain => '再試行';

  @override
  String youSavedSize(String size) {
    return '$size節約しました';
  }

  @override
  String get share => '共有';

  @override
  String get shareOrSave => '共有または保存先…';

  @override
  String get comparePhotos => '比較する';

  @override
  String get originalPhoto => '前に';

  @override
  String get compressedPhoto => 'その後';

  @override
  String get formatFallbackNotice => 'heic が利用できなかったので、この写真は jpeg で保存されました';

  @override
  String get photoPreviewUnavailable => 'プレビューは利用できません';

  @override
  String get save => '保存';

  @override
  String get saved => '保存済み';

  @override
  String get holdToDeleteOriginals => 'ボタンを長押しして元の写真を削除';

  @override
  String get failedToShare => '写真を共有できませんでした。もう一度試してください';

  @override
  String savedPhotosAndDeletedOriginals(int saved, int deleted) {
    return '$saved 個の写真を保存し、$deleted 個のオリジナルを削除しました';
  }

  @override
  String savedButOriginalsNotDeleted(String error) {
    return '写真は保存されましたが、一部のオリジナルは削除できませんでした: $error';
  }

  @override
  String savedWithWarnings(String error) {
    return 'いくつかの問題を抱えて保存された写真: $error';
  }

  @override
  String get metadataPreservationIncomplete => '一部のギャラリーメタデータをコピーできませんでした';

  @override
  String get originalDeletionFailed => '一部の元の写真を削除できませんでした';

  @override
  String get waiting => '待機中';

  @override
  String get failed => '失敗';

  @override
  String photoProgress(int current, int total) {
    return '$totalの写真$current';
  }

  @override
  String photosCompressed(int completed, int total) {
    return '$total 枚中 $completed 枚の写真を圧縮';
  }

  @override
  String savePhotos(int count) {
    return '$count写真を保存';
  }

  @override
  String savedPhotosToGallery(int count) {
    return '$count の写真をギャラリーに保存しました';
  }

  @override
  String get failedToSave => '写真を保存できませんでした。もう一度試してください';

  @override
  String get photoQualityHighDescription => 'ディテールと元の寸法を維持する';

  @override
  String get photoQualityMediumDescription => 'バランスの取れた品質とファイルサイズ';

  @override
  String get photoQualityLowDescription => '共有用の小さいファイル';

  @override
  String get photoQualityDescription => '品質が高いほど、より多くの詳細が保持され、より大きなファイルが作成されます';

  @override
  String get maximumDimension => '最大寸法';

  @override
  String get maximumDimensionDescription =>
      '画像の最長辺を制限します。値を小さくすると、より多くのスペースを節約できます';

  @override
  String get keepMetadata => 'メタデータ';

  @override
  String get keepMetadataDescription => 'サポートされている場合はカメラと exif 情報を保持します';

  @override
  String get keepExif => 'exifメタデータを保持する';

  @override
  String get statistics => '統計';

  @override
  String get photosCompressedStat => '圧縮された写真';

  @override
  String get spaceSavedStat => '節約した容量';

  @override
  String get statisticsSinceVersion => '統計情報はこのデバイスにローカルに保存されます。';

  @override
  String shareStatisticsText(int count, String size) {
    return 'minimo (photo) での私の成果：圧縮した写真 — $count枚、節約した容量 — $size。新しい思い出のために、もっと空き容量を！\n\nminimo (photo) を試して、スマートフォンの空き容量を増やそう：https://minimo-photo.vercel.app';
  }

  @override
  String get failedToShareStatistics => '統計を共有できませんでした。もう一度お試しください';

  @override
  String get editTargetSize => '上限を変更';

  @override
  String get targetSize => '目標サイズ';

  @override
  String get perPhoto => '写真ごとの上限';

  @override
  String skipWithinLimit(int count, int total) {
    return '$total枚のうち、すでに上限以下の$count枚はスキップします。';
  }

  @override
  String get allWithinLimit => 'すべての写真がすでに上限以下です。圧縮するには上限を下げてください。';

  @override
  String get smallerTarget => '元のサイズより小さい値を入力してください';

  @override
  String get targetUnreachable => '指定したサイズに収まりませんでした。上限を大きくしてください。';

  @override
  String get positiveTarget => '0より大きい値を入力してください';
}
