// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'l10n.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class SKo extends S {
  SKo([String locale = 'ko']) : super(locale);

  @override
  String get unsavedResultsTitle => '저장되지 않은 사진';

  @override
  String get unsavedResultsExit => '저장되지 않은 압축 사진을 두고 삭제하시겠습니까?';

  @override
  String get stay => '머무르기';

  @override
  String get leaveWithoutSaving => '저장하지 않고 나가기';

  @override
  String get leave => '나가기';

  @override
  String get appName => 'minimo (photo)';

  @override
  String get madeByKhlebobul => 'khlebobul 제작';

  @override
  String get skip => '건너뛰기';

  @override
  String get next => '다음';

  @override
  String get getStarted => '시작하기';

  @override
  String get onboardingPickTitle => '사진 고르기';

  @override
  String get onboardingPickDescription =>
      '하나 또는 여러 장의 사진을 선택하십시오. minimo는 로컬 파일과 함께 작동하며 원본을 그대로 유지합니다.';

  @override
  String get onboardingQualityTitle => '변경할 내용 선택';

  @override
  String get onboardingQualityDescription =>
      '품질 사전 설정을 선택하거나 크기 및 메타데이터를 수동으로 조정하세요.';

  @override
  String get onboardingSaveTitle => '기본적으로 개인 정보 보호';

  @override
  String get onboardingSaveDescription =>
      '압축은 장치에서 발생합니다. 사진은 어디에도 업로드되지 않습니다. 결과가 마음에 들면 더 작은 복사본을 저장하세요.';

  @override
  String get todo => '할 일';

  @override
  String get about => '앱 정보';

  @override
  String get aboutStory =>
      'minimo(사진)는 단순한 좌절감에서 탄생했습니다.\n\n이 프로젝트는 모든 사람에게 모바일 장치에서 직접 사진을 압축하고 저장 공간을 절약하며 중요한 순간을 보관할 수 있는 편리하고 자유로운 방법을 제공합니다.';

  @override
  String get howCompressionWorksTitle => '사진이 어떻게 작아지는지';

  @override
  String get howCompressionWorksBody =>
      'minimo는 사진의 새 복사본을 만들어 보다 효율적으로 저장합니다. 결과를 유용하게 유지하면서 이미지 품질이나 크기를 줄일 수 있습니다.\n\n품질이 낮을수록 눈에 띄기 어려운 작은 세부 사항이 저장됩니다. 크기가 작을수록 더 적은 수의 픽셀을 사용합니다. 둘 다 파일 크기를 줄입니다.\n\n원본 사진은 그대로 유지되며 장치에서 압축이 발생합니다.';

  @override
  String get openSourceNote =>
      'minimo(사진)는 오픈소스입니다. 코드를 탐색하고, 프로젝트를 팔로우하고, 연락하세요.';

  @override
  String get rateTheApp => '앱 평가하기';

  @override
  String get shareWithFriends => '친구와 공유';

  @override
  String get reportBug => '버그 신고';

  @override
  String get bugReportBody => '어떤 문제가 발생했고 어떻게 재현할 수 있는지 알려 주세요.';

  @override
  String shareAppText(String url) {
    return 'minimo(photo)를 사용해 보세요 — 휴대폰에서 사진을 더 작게 만들 수 있는 간단한 앱: $url';
  }

  @override
  String changelogTitle(String version) {
    return '$version 새 기능';
  }

  @override
  String get changelogSubtitle => '아직 확인하지 않은 업데이트 내용';

  @override
  String get changelogDone => '확인';

  @override
  String get projectWebsite => '프로젝트 웹사이트';

  @override
  String get githubRepository => 'github 저장소';

  @override
  String get xTwitter => 'x (twitter)';

  @override
  String get myWebsite => '내 웹사이트';

  @override
  String get myOtherApps => '내 다른 앱';

  @override
  String get githubStarPrompt => 'GitHub에서 스타로 minimo 개발을 응원해 주세요';

  @override
  String get videoAppPromptTitle => '동영상도 압축하시나요?';

  @override
  String get videoAppDescription => '휴대전화에서 바로 동영상을 작게 만드세요.';

  @override
  String get website => '웹사이트';

  @override
  String get email => '이메일';

  @override
  String get emailCopied => '이메일 복사됨';

  @override
  String get settings => '설정';

  @override
  String addPrefix(String prefix) {
    return '\"$prefix\" 접두사 추가';
  }

  @override
  String addPrefixDescription(String prefix) {
    return '원본 파일 이름 앞에 \"$prefix\"를 추가합니다. 끄면 원본 이름을 유지합니다';
  }

  @override
  String get showOverheatWarning => '과열 경고 표시';

  @override
  String get showOverheatWarningDescription =>
      '기기가 느려질 수 있을 때 압축 중 작은 배너를 표시합니다';

  @override
  String get savePhotosToAlbum => '사진을 앨범에 저장';

  @override
  String savePhotosToAlbumDescription(String album) {
    return '압축한 사진을 $album 앨범에 자동으로 추가합니다';
  }

  @override
  String get saveOptionsTitle => '저장 방법';

  @override
  String get saveAsNew => '새로 저장';

  @override
  String get saveAsNewDescription => '원본을 유지하고 새 갤러리 사진을 저장하세요';

  @override
  String get saveBesideOriginal => '원본 옆에 저장';

  @override
  String get saveBesideOriginalDescription =>
      '원본을 유지하고 가능한 경우 촬영 날짜와 보관함의 메타데이터를 복사합니다';

  @override
  String get photoSizeHelpTitle => '크기가 왜 다른가요?';

  @override
  String get photoSizeHelpBody =>
      'minimo는 선택한 이미지의 크기를 표시합니다. 자르기 등 편집을 거치면 원본과 크기가 다를 수 있습니다.';

  @override
  String get livePhotoSizeHelp =>
      'live photo는 정지 이미지의 크기만 측정하고 압축합니다. 동영상과 소리를 유지하려면 원본을 대체하지 말고 복사본을 저장하세요.';

  @override
  String get replaceOriginal => '원본 교체';

  @override
  String get replaceOriginalDescription =>
      '가능한 경우 촬영 날짜와 보관함의 메타데이터를 복사합니다. 원본을 삭제하기 전에 사진 앱에서 확인을 요청합니다';

  @override
  String get preventScreenSleep => '화면 켜기';

  @override
  String get preventScreenSleepDescription =>
      '사진을 로드하거나 압축하는 동안 화면이 절전 모드로 전환되는 것을 방지합니다.';

  @override
  String get clearCache => '캐시 지우기';

  @override
  String get clearCacheDescription => '임시 앱 파일을 제거합니다. 갤러리에 저장된 사진은 그대로 유지됩니다.';

  @override
  String get holdToClearCache => '캐시를 지우려면 버튼을 길게 누르세요';

  @override
  String get cacheCleared => '캐시 지워짐';

  @override
  String get cacheClearFailed => '캐시를 지울 수 없습니다';

  @override
  String get language => '언어';

  @override
  String get languageDescription => '앱 언어를 선택하세요';

  @override
  String get darkTheme => '다크 테마';

  @override
  String get darkThemeDescription => '어두운 화면을 사용합니다';

  @override
  String get removeLocation => '위치 정보 제거';

  @override
  String get removeLocationDescription => '다른 메타데이터는 유지하고 저장한 사진의 위치 정보를 제거합니다';

  @override
  String get system => '시스템';

  @override
  String get english => 'english';

  @override
  String get russian => 'русский';

  @override
  String get overheatWarning => '기기가 뜨거워지면 압축이 느려질 수 있습니다';

  @override
  String get backgroundCompressionWarning =>
      '압축이 끝날 때까지 minimo를 열어 두십시오. 다른 곳으로 전환하면 휴대전화에서 앱이 일시중지될 수 있습니다.';

  @override
  String get quality => '화질';

  @override
  String get resolution => '해상도';

  @override
  String get high => '높음';

  @override
  String get good => '좋음';

  @override
  String get medium => '중간';

  @override
  String get low => '낮음';

  @override
  String get small => '작음';

  @override
  String get resolutionDescription => '크기를 줄여 가장 많은 공간을 절약합니다';

  @override
  String get detailLevel => '사진 품질';

  @override
  String get detailLevelDescription => '목표 품질을 설정하거나 품질 사전 설정에서 선택하도록 합니다.';

  @override
  String get automatic => '자동';

  @override
  String get resize => '이미지 크기';

  @override
  String get resizeDescription => '가장 긴 이미지 면을 제한합니다. 더 작은 크기로 더 많은 공간을 절약';

  @override
  String get outputFormat => '출력 형식';

  @override
  String get outputFormatDescription =>
      'JPEG는 어디에서나 작동합니다. heic은 더 작을 수 있지만 JPEG로 다시 떨어질 수 있습니다.';

  @override
  String get metadataMode => '메타데이터 모드';

  @override
  String get metadataModeDescription => '지원되는 경우 카메라 및 EXIF 정보를 유지하거나 제거합니다.';

  @override
  String get keepMetadataLegacy => '메타데이터 유지';

  @override
  String get stripMetadata => '메타데이터 제거';

  @override
  String get original => '원본';

  @override
  String get compressed => '압축됨';

  @override
  String get simpleOptions => '간단';

  @override
  String get advancedOptions => '고급';

  @override
  String get qualityReducedDescription => '공간을 절약하기 위해 품질이 저하됩니다.';

  @override
  String get resolutionReducedHdDescription => '해상도를 hd로 낮춥니다';

  @override
  String get resolutionReducedSdDescription => '해상도를 sd로 낮춥니다';

  @override
  String get better => '더 좋게';

  @override
  String get smaller => '더 작게';

  @override
  String get noSavingsHint => '다른 모드를 사용해 보세요 — 이 모드는 크기를 줄이지 않습니다';

  @override
  String get compress => '압축';

  @override
  String get compressing => '압축 중...';

  @override
  String get cancel => '취소';

  @override
  String get holdToCancelCompression => '압축을 취소하려면 버튼을 길게 누르세요';

  @override
  String get compressionCancelled => '압축 취소됨';

  @override
  String get estimatingTimeRemaining => '남은 시간 계산 중...';

  @override
  String secondsRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '약 $count초 남음',
      one: '약 1초 남음',
    );
    return '$_temp0';
  }

  @override
  String minutesRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '약 $count분 남음',
      one: '약 1분 남음',
    );
    return '$_temp0';
  }

  @override
  String get pickFromGallery => '갤러리에서';

  @override
  String get pickFromFiles => '파일에서';

  @override
  String get loadingPhotos => '사진 로드 중...';

  @override
  String get loadingManyPhotosHint =>
      '클라우드 저장소에서 다운로드하거나 대용량 파일을 복사하는 데 시간이 더 오래 걸릴 수 있습니다.';

  @override
  String get failedToPickPhotos => '사진 파일을 선택하세요';

  @override
  String get compressionComplete => '압축 완료';

  @override
  String get compressionCompleted => '압축이 완료됨';

  @override
  String get compressionFailed => '압축 실패';

  @override
  String get compressionFailedDescription =>
      '이 사진을 압축할 수 없습니다. 다시 시도하거나 다른 것을 선택하세요.';

  @override
  String get alreadyOptimized => '쓸모없는 저축';

  @override
  String get alreadyOptimizedDescription =>
      '이러한 설정은 파일을 10% 이상 줄이지 않았습니다. 품질이나 크기를 낮추어 보세요.';

  @override
  String get tryAgain => '다시 시도';

  @override
  String youSavedSize(String size) {
    return '$size 절약';
  }

  @override
  String get share => '공유';

  @override
  String get shareOrSave => '공유 또는 저장…';

  @override
  String get comparePhotos => '비교하다';

  @override
  String get originalPhoto => '전에';

  @override
  String get compressedPhoto => '이후';

  @override
  String get formatFallbackNotice => 'heic을 사용할 수 없어서 이 사진은 jpeg로 저장되었습니다.';

  @override
  String get photoPreviewUnavailable => '미리보기를 사용할 수 없습니다';

  @override
  String get save => '저장';

  @override
  String get saved => '저장됨';

  @override
  String get holdToDeleteOriginals => '원본을 삭제하려면 버튼을 길게 누르세요';

  @override
  String get failedToShare => '사진을 공유할 수 없습니다. 다시 시도';

  @override
  String savedPhotosAndDeletedOriginals(int saved, int deleted) {
    return '$saved 사진을 저장하고 $deleted 원본을 삭제했습니다.';
  }

  @override
  String savedButOriginalsNotDeleted(String error) {
    return '사진이 저장되었으나 일부 원본을 삭제할 수 없음: $error';
  }

  @override
  String savedWithWarnings(String error) {
    return '몇 가지 문제로 저장된 사진: $error';
  }

  @override
  String get metadataPreservationIncomplete => '일부 갤러리 메타데이터를 복사할 수 없습니다';

  @override
  String get originalDeletionFailed => '일부 원본을 삭제할 수 없습니다';

  @override
  String get waiting => '대기 중';

  @override
  String get failed => '실패';

  @override
  String photoProgress(int current, int total) {
    return '$total의 사진 $current';
  }

  @override
  String photosCompressed(int completed, int total) {
    return '$total 사진 중 $completed 압축';
  }

  @override
  String savePhotos(int count) {
    return '$count 사진 저장';
  }

  @override
  String savedPhotosToGallery(int count) {
    return '$count 사진을 갤러리에 저장했습니다.';
  }

  @override
  String get failedToSave => '사진을 저장할 수 없습니다. 다시 시도';

  @override
  String get photoQualityHighDescription => '세부 사항 및 원래 치수 유지';

  @override
  String get photoQualityMediumDescription => '균형 잡힌 품질과 파일 크기';

  @override
  String get photoQualityLowDescription => '공유할 수 있는 작은 파일';

  @override
  String get photoQualityDescription =>
      '품질이 높을수록 더 많은 세부 정보가 유지되고 더 큰 파일이 생성됩니다.';

  @override
  String get maximumDimension => '최대 치수';

  @override
  String get maximumDimensionDescription =>
      '가장 긴 이미지 면을 제한합니다. 값이 작을수록 더 많은 공간이 절약됩니다.';

  @override
  String get keepMetadata => '메타데이터';

  @override
  String get keepMetadataDescription => '지원되는 경우 카메라 및 EXIF 정보 보존';

  @override
  String get keepExif => 'EXIF 메타데이터 유지';

  @override
  String get statistics => '통계';

  @override
  String get photosCompressedStat => '압축된 사진';

  @override
  String get spaceSavedStat => '절약한 공간';

  @override
  String get statisticsSinceVersion => '통계는 이 장치에 로컬로 저장됩니다.';

  @override
  String shareStatisticsText(int count, String size) {
    return 'minimo (photo)에서 얻은 결과: 압축한 사진 — $count장, 절약한 공간 — $size. 새로운 추억을 위한 공간이 늘었어요!\n\nminimo (photo)를 사용해 휴대폰 공간을 확보해 보세요: https://minimo-photo.vercel.app';
  }

  @override
  String get failedToShareStatistics => '통계를 공유하지 못했어요. 다시 시도해 주세요';

  @override
  String get editTargetSize => '용량 제한 변경';

  @override
  String get targetSize => '목표 크기';

  @override
  String get perPhoto => '사진별 용량 제한';

  @override
  String skipWithinLimit(int count, int total) {
    return '사진 $total개 중 이미 제한 용량 이내인 $count개는 건너뜁니다.';
  }

  @override
  String get allWithinLimit => '모든 사진이 이미 제한 용량 이내입니다. 압축하려면 제한 용량을 낮추세요.';

  @override
  String get smallerTarget => '원본보다 작은 크기를 입력하세요';

  @override
  String get targetUnreachable => '지정한 용량에 맞출 수 없습니다. 더 큰 크기를 선택하세요.';

  @override
  String get positiveTarget => '0보다 큰 값을 입력하세요';
}
