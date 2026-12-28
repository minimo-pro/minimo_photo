// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'l10n.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class SPt extends S {
  SPt([String locale = 'pt']) : super(locale);

  @override
  String get unsavedResultsTitle => 'fotos não salvas';

  @override
  String get unsavedResultsExit =>
      'sair e excluir fotos compactadas não salvas?';

  @override
  String get stay => 'ficar';

  @override
  String get leaveWithoutSaving => 'sair sem salvar';

  @override
  String get leave => 'sair';

  @override
  String get appName => 'minimo (photo)';

  @override
  String get madeByKhlebobul => 'por khlebobul';

  @override
  String get skip => 'pular';

  @override
  String get next => 'próximo';

  @override
  String get getStarted => 'começar';

  @override
  String get onboardingPickTitle => 'escolha fotos';

  @override
  String get onboardingPickDescription =>
      'escolha uma ou várias fotos. minimo funciona com arquivos locais e mantém os originais intactos';

  @override
  String get onboardingQualityTitle => 'escolha o que mudar';

  @override
  String get onboardingQualityDescription =>
      'escolha uma predefinição de qualidade ou ajuste dimensões e metadados manualmente';

  @override
  String get onboardingSaveTitle => 'privado por padrão';

  @override
  String get onboardingSaveDescription =>
      'a compactação acontece no seu dispositivo. as fotos não são carregadas em lugar nenhum; salve a cópia menor quando gostar do resultado';

  @override
  String get todo => 'fazer';

  @override
  String get about => 'sobre';

  @override
  String get aboutStory =>
      'minimo (foto) nasceu de uma simples frustração.\n\neste projeto oferece a todos uma maneira conveniente e gratuita de compactar fotos diretamente em um dispositivo móvel, economizar armazenamento e manter os momentos que importam.';

  @override
  String get howCompressionWorksTitle => 'como a foto fica menor';

  @override
  String get howCompressionWorksBody =>
      'minimo faz uma nova cópia da sua foto e a armazena com mais eficiência. pode reduzir a qualidade ou as dimensões da imagem, mantendo o resultado útil.\n\nqualidade inferior armazena menos pequenos detalhes que são difíceis de notar. dimensões menores usam menos pixels. ambos reduzem o tamanho do arquivo.\n\nsua foto original permanece intacta e a compactação ocorre no seu dispositivo.';

  @override
  String get openSourceNote =>
      'minimo (foto) é de código aberto. explore o código, acompanhe o projeto ou entre em contato';

  @override
  String get rateTheApp => 'avaliar o app';

  @override
  String get shareWithFriends => 'compartilhar com amigos';

  @override
  String get reportBug => 'relatar um erro';

  @override
  String get bugReportBody =>
      'Descreva o que aconteceu e como reproduzir o erro.';

  @override
  String shareAppText(String url) {
    return 'experimente o minimo (foto) – um aplicativo simples para diminuir o tamanho das fotos no seu telefone: $url';
  }

  @override
  String changelogTitle(String version) {
    return 'novidades da versão $version';
  }

  @override
  String get changelogSubtitle =>
      'mudanças de atualizações que você ainda não viu';

  @override
  String get changelogDone => 'entendi';

  @override
  String get projectWebsite => 'site do projeto';

  @override
  String get githubRepository => 'repositório no github';

  @override
  String get xTwitter => 'x (twitter)';

  @override
  String get myWebsite => 'meu site';

  @override
  String get myOtherApps => 'meus outros apps';

  @override
  String get githubStarPrompt => 'Apoie o minimo com uma estrela no GitHub';

  @override
  String get videoAppPromptTitle => 'também comprime vídeos?';

  @override
  String get videoAppDescription =>
      'diminua o tamanho dos vídeos diretamente no seu telefone';

  @override
  String get website => 'site';

  @override
  String get email => 'e-mail';

  @override
  String get emailCopied => 'e-mail copiado';

  @override
  String get settings => 'configurações';

  @override
  String addPrefix(String prefix) {
    return 'adicionar o prefixo \"$prefix\"';
  }

  @override
  String addPrefixDescription(String prefix) {
    return 'adiciona \"$prefix\" antes do nome original. ao desativar, mantém o nome original';
  }

  @override
  String get showOverheatWarning => 'mostrar aviso de superaquecimento';

  @override
  String get showOverheatWarningDescription =>
      'mostra um pequeno aviso durante a compressão quando o dispositivo pode ficar mais lento';

  @override
  String get savePhotosToAlbum => 'salvar fotos no álbum';

  @override
  String savePhotosToAlbumDescription(String album) {
    return 'adiciona automaticamente as fotos comprimidas ao álbum $album';
  }

  @override
  String get saveOptionsTitle => 'como salvar';

  @override
  String get saveAsNew => 'salvar como novo';

  @override
  String get saveAsNewDescription =>
      'mantenha o original e salve uma nova foto da galeria';

  @override
  String get saveBesideOriginal => 'salvar ao lado do original';

  @override
  String get saveBesideOriginalDescription =>
      'mantém o original e copia a data e os metadados da galeria quando possível';

  @override
  String get photoSizeHelpTitle => 'por que o tamanho é diferente?';

  @override
  String get photoSizeHelpBody =>
      'minimo mostra o tamanho da versão selecionada da imagem. após um recorte ou outra edição, o tamanho pode ser diferente do original.';

  @override
  String get livePhotoSizeHelp =>
      'nas live photos, o minimo mede e comprime apenas a imagem estática. para manter o vídeo e o áudio, salve uma cópia sem substituir o original.';

  @override
  String get replaceOriginal => 'substituir o original';

  @override
  String get replaceOriginalDescription =>
      'copia a data e os metadados da galeria quando possível. O Fotos pedirá confirmação antes de apagar o original';

  @override
  String get preventScreenSleep => 'manter a tela ligada';

  @override
  String get preventScreenSleepDescription =>
      'evita que a tela hiberne enquanto as fotos estão sendo carregadas ou compactadas';

  @override
  String get clearCache => 'limpar cache';

  @override
  String get clearCacheDescription =>
      'remove arquivos temporários de aplicativos. as fotos salvas na sua galeria permanecem intactas';

  @override
  String get holdToClearCache =>
      'mantenha o botão pressionado para limpar o cache';

  @override
  String get cacheCleared => 'cache limpo';

  @override
  String get cacheClearFailed => 'não foi possível limpar o cache';

  @override
  String get language => 'idioma';

  @override
  String get languageDescription => 'escolha o idioma do app';

  @override
  String get darkTheme => 'tema escuro';

  @override
  String get darkThemeDescription => 'usar aparência escura';

  @override
  String get removeLocation => 'remover localização';

  @override
  String get removeLocationDescription =>
      'remover a localização das fotos salvas e manter os outros metadados';

  @override
  String get system => 'sistema';

  @override
  String get english => 'english';

  @override
  String get russian => 'русский';

  @override
  String get overheatWarning =>
      'a compressão pode ficar mais lenta se o dispositivo esquentar';

  @override
  String get backgroundCompressionWarning =>
      'mantenha o mínimo aberto até que a compressão termine. seu telefone pode pausar o aplicativo se você sair';

  @override
  String get quality => 'qualidade';

  @override
  String get resolution => 'resolução';

  @override
  String get high => 'alta';

  @override
  String get good => 'boa';

  @override
  String get medium => 'média';

  @override
  String get low => 'baixa';

  @override
  String get small => 'pequeno';

  @override
  String get resolutionDescription =>
      'reduza as dimensões para economizar o máximo de espaço';

  @override
  String get detailLevel => 'qualidade da foto';

  @override
  String get detailLevelDescription =>
      'defina uma qualidade alvo ou deixe a predefinição de qualidade escolhê-la';

  @override
  String get automatic => 'auto';

  @override
  String get resize => 'dimensões da imagem';

  @override
  String get resizeDescription =>
      'limite o lado mais longo da imagem; dimensões menores economizam mais espaço';

  @override
  String get outputFormat => 'formato de saída';

  @override
  String get outputFormatDescription =>
      'jpeg funciona em qualquer lugar; heic pode ser menor, mas pode voltar para jpeg';

  @override
  String get metadataMode => 'modo de metadados';

  @override
  String get metadataModeDescription =>
      'mantenha as informações da câmera e EXIF quando compatível ou remova-as';

  @override
  String get keepMetadataLegacy => 'manter metadados';

  @override
  String get stripMetadata => 'remover metadados';

  @override
  String get original => 'original';

  @override
  String get compressed => 'comprimido';

  @override
  String get simpleOptions => 'simples';

  @override
  String get advancedOptions => 'avançado';

  @override
  String get qualityReducedDescription =>
      'a qualidade será reduzida para economizar espaço';

  @override
  String get resolutionReducedHdDescription =>
      'a resolução será reduzida para hd';

  @override
  String get resolutionReducedSdDescription =>
      'a resolução será reduzida para sd';

  @override
  String get better => 'melhor';

  @override
  String get smaller => 'menor';

  @override
  String get noSavingsHint =>
      'tente outro modo — este não vai diminuir o tamanho';

  @override
  String get compress => 'comprimir';

  @override
  String get compressing => 'comprimindo...';

  @override
  String get cancel => 'cancelar';

  @override
  String get holdToCancelCompression =>
      'mantenha o botão pressionado para cancelar a compressão';

  @override
  String get compressionCancelled => 'compressão cancelada';

  @override
  String get estimatingTimeRemaining => 'calculando o tempo restante...';

  @override
  String secondsRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'faltam cerca de $count segundos',
      one: 'falta cerca de 1 segundo',
    );
    return '$_temp0';
  }

  @override
  String minutesRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'faltam cerca de $count minutos',
      one: 'falta cerca de 1 minuto',
    );
    return '$_temp0';
  }

  @override
  String get pickFromGallery => 'da galeria';

  @override
  String get pickFromFiles => 'dos arquivos';

  @override
  String get loadingPhotos => 'carregando fotos...';

  @override
  String get loadingManyPhotosHint =>
      'baixar do armazenamento em nuvem ou copiar arquivos grandes pode demorar mais';

  @override
  String get failedToPickPhotos => 'escolha um arquivo de foto';

  @override
  String get compressionComplete => 'compressão concluída';

  @override
  String get compressionCompleted => 'compressão concluída';

  @override
  String get compressionFailed => 'falha na compressão';

  @override
  String get compressionFailedDescription =>
      'não foi possível compactar esta foto. tente novamente ou escolha outro.';

  @override
  String get alreadyOptimized => 'nenhuma economia útil';

  @override
  String get alreadyOptimizedDescription =>
      'essas configurações não reduziram o arquivo em pelo menos 10%. tente qualidade ou dimensões inferiores.';

  @override
  String get tryAgain => 'tentar novamente';

  @override
  String youSavedSize(String size) {
    return 'você economizou $size';
  }

  @override
  String get share => 'compartilhar';

  @override
  String get shareOrSave => 'compartilhar ou salvar em…';

  @override
  String get comparePhotos => 'comparar';

  @override
  String get originalPhoto => 'antes';

  @override
  String get compressedPhoto => 'depois';

  @override
  String get formatFallbackNotice =>
      'heic não estava disponível, então esta foto foi salva como jpeg';

  @override
  String get photoPreviewUnavailable => 'visualização indisponível';

  @override
  String get save => 'salvar';

  @override
  String get saved => 'salvo';

  @override
  String get holdToDeleteOriginals =>
      'mantenha o botão pressionado para excluir os originais';

  @override
  String get failedToShare =>
      'não foi possível compartilhar as fotos. tente novamente';

  @override
  String savedPhotosAndDeletedOriginals(int saved, int deleted) {
    return 'salvou fotos $saved e excluiu originais $deleted';
  }

  @override
  String savedButOriginalsNotDeleted(String error) {
    return 'fotos salvas, mas alguns originais não puderam ser excluídos: $error';
  }

  @override
  String savedWithWarnings(String error) {
    return 'fotos salvas com alguns problemas: $error';
  }

  @override
  String get metadataPreservationIncomplete =>
      'alguns metadados da galeria não puderam ser copiados';

  @override
  String get originalDeletionFailed =>
      'alguns originais não puderam ser excluídos';

  @override
  String get waiting => 'aguardando';

  @override
  String get failed => 'falhou';

  @override
  String photoProgress(int current, int total) {
    return 'foto $current de $total';
  }

  @override
  String photosCompressed(int completed, int total) {
    return '$completed de fotos $total compactadas';
  }

  @override
  String savePhotos(int count) {
    return 'salvar fotos $count';
  }

  @override
  String savedPhotosToGallery(int count) {
    return 'salvou fotos $count na galeria';
  }

  @override
  String get failedToSave =>
      'não foi possível salvar as fotos. tente novamente';

  @override
  String get photoQualityHighDescription =>
      'mantenha detalhes e dimensões originais';

  @override
  String get photoQualityMediumDescription =>
      'qualidade e tamanho de arquivo equilibrados';

  @override
  String get photoQualityLowDescription => 'arquivos menores para compartilhar';

  @override
  String get photoQualityDescription =>
      'qualidade superior mantém mais detalhes e cria um arquivo maior';

  @override
  String get maximumDimension => 'dimensão máxima';

  @override
  String get maximumDimensionDescription =>
      'limite o lado mais longo da imagem; valores menores economizam mais espaço';

  @override
  String get keepMetadata => 'metadados';

  @override
  String get keepMetadataDescription =>
      'preservar informações da câmera e exif quando suportado';

  @override
  String get keepExif => 'manter metadados exif';

  @override
  String get statistics => 'estatísticas';

  @override
  String get photosCompressedStat => 'fotos compactadas';

  @override
  String get spaceSavedStat => 'espaço economizado';

  @override
  String get statisticsSinceVersion =>
      'as estatísticas são armazenadas localmente neste dispositivo.';

  @override
  String shareStatisticsText(int count, String size) {
    return 'Meus resultados no minimo (photo): fotos comprimidas — $count, espaço economizado — $size. Mais espaço para novas lembranças!\n\nExperimente o minimo (photo) e libere espaço no seu celular: https://minimo-photo.vercel.app';
  }

  @override
  String get failedToShareStatistics =>
      'não foi possível compartilhar as estatísticas. tente novamente';

  @override
  String get editTargetSize => 'alterar limite';

  @override
  String get targetSize => 'tamanho alvo';

  @override
  String get perPhoto => 'limite por foto';

  @override
  String skipWithinLimit(int count, int total) {
    return 'vamos pular $count de $total fotos que já estão dentro do limite.';
  }

  @override
  String get allWithinLimit =>
      'todas as fotos já estão dentro do limite. reduza o limite para compactá-las.';

  @override
  String get smallerTarget => 'escolha um tamanho menor';

  @override
  String get targetUnreachable =>
      'não foi possível atingir o limite. escolha um tamanho maior.';

  @override
  String get positiveTarget => 'insira um tamanho positivo';
}
