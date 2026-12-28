// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'l10n.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class SIt extends S {
  SIt([String locale = 'it']) : super(locale);

  @override
  String get unsavedResultsTitle => 'foto non salvate';

  @override
  String get unsavedResultsExit =>
      'lasciare ed eliminare le foto compresse non salvate?';

  @override
  String get stay => 'rimani';

  @override
  String get leaveWithoutSaving => 'esci senza salvare';

  @override
  String get leave => 'esci';

  @override
  String get appName => 'minimo (photo)';

  @override
  String get madeByKhlebobul => 'di khlebobul';

  @override
  String get skip => 'salta';

  @override
  String get next => 'avanti';

  @override
  String get getStarted => 'inizia';

  @override
  String get onboardingPickTitle => 'scegli le foto';

  @override
  String get onboardingPickDescription =>
      'scegli una o più foto. minimo funziona con file locali e mantiene intatti gli originali';

  @override
  String get onboardingQualityTitle => 'scegli cosa modificare';

  @override
  String get onboardingQualityDescription =>
      'scegli una preimpostazione di qualità o regola manualmente dimensioni e metadati';

  @override
  String get onboardingSaveTitle => 'privato per impostazione predefinita';

  @override
  String get onboardingSaveDescription =>
      'la compressione avviene sul tuo dispositivo. le foto non vengono caricate da nessuna parte; salva la copia più piccola quando ti piace il risultato';

  @override
  String get todo => 'fare';

  @override
  String get about => 'informazioni';

  @override
  String get aboutStory =>
      'minimo (foto) nasce da una semplice frustrazione.\n\nquesto progetto offre a tutti un modo comodo e gratuito per comprimere le foto direttamente su un dispositivo mobile, risparmiare spazio di archiviazione e conservare i momenti che contano.';

  @override
  String get howCompressionWorksTitle => 'come la foto diventa più piccola';

  @override
  String get howCompressionWorksBody =>
      'minimo crea una nuova copia della tua foto e la memorizza in modo più efficiente. può ridurre la qualità o le dimensioni dell\'immagine mantenendo il risultato utile.\n\nuna qualità inferiore memorizza meno piccoli dettagli difficili da notare. le dimensioni più piccole utilizzano meno pixel. entrambi riducono la dimensione del file.\n\nla tua foto originale rimane intatta e la compressione avviene sul tuo dispositivo.';

  @override
  String get openSourceNote =>
      'minimo (foto) è open source. esplora il codice, segui il progetto o contattaci';

  @override
  String get rateTheApp => 'valuta l\'app';

  @override
  String get shareWithFriends => 'condividi con gli amici';

  @override
  String get reportBug => 'segnala un problema';

  @override
  String get bugReportBody =>
      'Descrivi cosa è successo e come riprodurre il problema.';

  @override
  String shareAppText(String url) {
    return 'prova minimo (foto) — una semplice app per rimpicciolire le foto sul tuo telefono: $url';
  }

  @override
  String changelogTitle(String version) {
    return 'novità di $version';
  }

  @override
  String get changelogSubtitle =>
      'modifiche degli aggiornamenti che non hai ancora visto';

  @override
  String get changelogDone => 'capito';

  @override
  String get projectWebsite => 'sito del progetto';

  @override
  String get githubRepository => 'repository github';

  @override
  String get xTwitter => 'x (twitter)';

  @override
  String get myWebsite => 'il mio sito';

  @override
  String get myOtherApps => 'le mie altre app';

  @override
  String get githubStarPrompt => 'Sostieni minimo con una stella su GitHub';

  @override
  String get videoAppPromptTitle => 'comprimere anche i video?';

  @override
  String get videoAppDescription =>
      'rimpicciolisci i video, direttamente sul tuo telefono';

  @override
  String get website => 'sito web';

  @override
  String get email => 'e-mail';

  @override
  String get emailCopied => 'e-mail copiata';

  @override
  String get settings => 'impostazioni';

  @override
  String addPrefix(String prefix) {
    return 'aggiungi il prefisso \"$prefix\"';
  }

  @override
  String addPrefixDescription(String prefix) {
    return 'aggiunge \"$prefix\" prima del nome originale. disattivando l\'opzione, il nome originale viene mantenuto';
  }

  @override
  String get showOverheatWarning => 'mostra avviso di surriscaldamento';

  @override
  String get showOverheatWarningDescription =>
      'mostra un piccolo avviso durante la compressione quando il dispositivo potrebbe rallentare';

  @override
  String get savePhotosToAlbum => 'salvare le foto nell\'album';

  @override
  String savePhotosToAlbumDescription(String album) {
    return 'aggiunge automaticamente le foto compresse all’album $album';
  }

  @override
  String get saveOptionsTitle => 'come salvare';

  @override
  String get saveAsNew => 'salva come nuovo';

  @override
  String get saveAsNewDescription =>
      'mantieni l\'originale e salva una nuova foto della galleria';

  @override
  String get saveBesideOriginal => 'salva accanto all\'originale';

  @override
  String get saveBesideOriginalDescription =>
      'mantiene l’originale e copia la data e i metadati della libreria quando possibile';

  @override
  String get photoSizeHelpTitle => 'perché le dimensioni sono diverse?';

  @override
  String get photoSizeHelpBody =>
      'minimo mostra le dimensioni della versione selezionata dell’immagine. dopo un ritaglio o altre modifiche, possono differire da quelle dell’originale.';

  @override
  String get livePhotoSizeHelp =>
      'per le live photo, minimo misura e comprime solo l’immagine statica. per mantenere video e audio, salva una copia senza sostituire l’originale.';

  @override
  String get replaceOriginal => 'sostituisci l\'originale';

  @override
  String get replaceOriginalDescription =>
      'copia la data e i metadati della libreria quando possibile. Foto chiederà conferma prima di eliminare l’originale';

  @override
  String get preventScreenSleep => 'mantieni lo schermo acceso';

  @override
  String get preventScreenSleepDescription =>
      'impedisce allo schermo di andare in stop durante il caricamento o la compressione delle foto';

  @override
  String get clearCache => 'svuota cache';

  @override
  String get clearCacheDescription =>
      'rimuove i file temporanei dell\'app. le foto salvate nella tua galleria rimangono intatte';

  @override
  String get holdToClearCache =>
      'tieni premuto il pulsante per svuotare la cache';

  @override
  String get cacheCleared => 'cache svuotata';

  @override
  String get cacheClearFailed => 'impossibile svuotare la cache';

  @override
  String get language => 'lingua';

  @override
  String get languageDescription => 'scegli la lingua dell\'app';

  @override
  String get darkTheme => 'tema scuro';

  @override
  String get darkThemeDescription => 'usa l\'aspetto scuro';

  @override
  String get removeLocation => 'rimuovi posizione';

  @override
  String get removeLocationDescription =>
      'rimuovi la posizione dalle foto salvate mantenendo gli altri metadati';

  @override
  String get system => 'sistema';

  @override
  String get english => 'english';

  @override
  String get russian => 'русский';

  @override
  String get overheatWarning =>
      'la compressione può rallentare se il dispositivo si surriscalda';

  @override
  String get backgroundCompressionWarning =>
      'mantenere il minimo aperto fino al termine della compressione. il tuo telefono potrebbe mettere in pausa l\'app se passi dall\'altra parte';

  @override
  String get quality => 'qualità';

  @override
  String get resolution => 'risoluzione';

  @override
  String get high => 'alta';

  @override
  String get good => 'buona';

  @override
  String get medium => 'media';

  @override
  String get low => 'bassa';

  @override
  String get small => 'piccolo';

  @override
  String get resolutionDescription =>
      'riduci le dimensioni per risparmiare più spazio';

  @override
  String get detailLevel => 'qualità della foto';

  @override
  String get detailLevelDescription =>
      'impostare una qualità target o lasciare che sia la preimpostazione della qualità a sceglierla';

  @override
  String get automatic => 'auto';

  @override
  String get resize => 'dimensioni dell\'immagine';

  @override
  String get resizeDescription =>
      'limitare il lato più lungo dell\'immagine; le dimensioni più piccole consentono di risparmiare più spazio';

  @override
  String get outputFormat => 'formato di uscita';

  @override
  String get outputFormatDescription =>
      'jpeg funziona ovunque; heic può essere più piccolo ma potrebbe ricadere su jpeg';

  @override
  String get metadataMode => 'modalità metadati';

  @override
  String get metadataModeDescription =>
      'mantenere le informazioni sulla fotocamera e EXIF quando supportate oppure rimuoverle';

  @override
  String get keepMetadataLegacy => 'conservare i metadati';

  @override
  String get stripMetadata => 'eliminare i metadati';

  @override
  String get original => 'originale';

  @override
  String get compressed => 'compresso';

  @override
  String get simpleOptions => 'semplice';

  @override
  String get advancedOptions => 'avanzato';

  @override
  String get qualityReducedDescription =>
      'la qualità verrà ridotta per risparmiare spazio';

  @override
  String get resolutionReducedHdDescription =>
      'la risoluzione verrà ridotta a hd';

  @override
  String get resolutionReducedSdDescription =>
      'la risoluzione verrà ridotta a sd';

  @override
  String get better => 'migliore';

  @override
  String get smaller => 'più piccolo';

  @override
  String get noSavingsHint =>
      'prova un\'altra modalità — questa non ridurrà le dimensioni';

  @override
  String get compress => 'comprimi';

  @override
  String get compressing => 'compressione...';

  @override
  String get cancel => 'annulla';

  @override
  String get holdToCancelCompression =>
      'tieni premuto il pulsante per annullare la compressione';

  @override
  String get compressionCancelled => 'compressione annullata';

  @override
  String get estimatingTimeRemaining => 'stima del tempo rimanente...';

  @override
  String secondsRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'circa $count secondi rimanenti',
      one: 'circa 1 secondo rimanente',
    );
    return '$_temp0';
  }

  @override
  String minutesRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'circa $count minuti rimanenti',
      one: 'circa 1 minuto rimanente',
    );
    return '$_temp0';
  }

  @override
  String get pickFromGallery => 'dalla galleria';

  @override
  String get pickFromFiles => 'dai file';

  @override
  String get loadingPhotos => 'caricamento foto...';

  @override
  String get loadingManyPhotosHint =>
      'il download dall\'archivio cloud o la copia di file di grandi dimensioni potrebbe richiedere più tempo';

  @override
  String get failedToPickPhotos => 'scegli un file di foto';

  @override
  String get compressionComplete => 'compressione completata';

  @override
  String get compressionCompleted => 'compressione completata';

  @override
  String get compressionFailed => 'compressione non riuscita';

  @override
  String get compressionFailedDescription =>
      'non siamo riusciti a comprimere questa foto. riprova o scegline un altro.';

  @override
  String get alreadyOptimized => 'nessun risparmio utile';

  @override
  String get alreadyOptimizedDescription =>
      'queste impostazioni non hanno ridotto il file almeno del 10%. provare qualità o dimensioni inferiori.';

  @override
  String get tryAgain => 'riprova';

  @override
  String youSavedSize(String size) {
    return 'hai risparmiato $size';
  }

  @override
  String get share => 'condividi';

  @override
  String get shareOrSave => 'condividi o salva in…';

  @override
  String get comparePhotos => 'confrontare';

  @override
  String get originalPhoto => 'prima';

  @override
  String get compressedPhoto => 'dopo';

  @override
  String get formatFallbackNotice =>
      'heic non era disponibile, quindi questa foto è stata salvata come jpeg';

  @override
  String get photoPreviewUnavailable => 'anteprima non disponibile';

  @override
  String get save => 'salva';

  @override
  String get saved => 'salvato';

  @override
  String get holdToDeleteOriginals =>
      'tieni premuto il pulsante per eliminare gli originali';

  @override
  String get failedToShare =>
      'non è stato possibile condividere le foto. riprovare';

  @override
  String savedPhotosAndDeletedOriginals(int saved, int deleted) {
    return 'foto $saved salvate e originali $deleted cancellati';
  }

  @override
  String savedButOriginalsNotDeleted(String error) {
    return 'foto salvate, ma non è stato possibile eliminare alcuni originali: $error';
  }

  @override
  String savedWithWarnings(String error) {
    return 'foto salvate con alcuni problemi: $error';
  }

  @override
  String get metadataPreservationIncomplete =>
      'alcuni metadati della galleria non sono stati copiati';

  @override
  String get originalDeletionFailed =>
      'alcuni originali non sono stati eliminati';

  @override
  String get waiting => 'in attesa';

  @override
  String get failed => 'non riuscito';

  @override
  String photoProgress(int current, int total) {
    return 'foto $current di $total';
  }

  @override
  String photosCompressed(int completed, int total) {
    return '$completed di foto $total compresse';
  }

  @override
  String savePhotos(int count) {
    return 'salva le foto $count';
  }

  @override
  String savedPhotosToGallery(int count) {
    return 'foto $count salvate nella galleria';
  }

  @override
  String get failedToSave => 'non è stato possibile salvare le foto. riprovare';

  @override
  String get photoQualityHighDescription =>
      'mantenere i dettagli e le dimensioni originali';

  @override
  String get photoQualityMediumDescription =>
      'qualità e dimensioni del file bilanciate';

  @override
  String get photoQualityLowDescription => 'file più piccoli da condividere';

  @override
  String get photoQualityDescription =>
      'una qualità più elevata mantiene più dettagli e crea un file più grande';

  @override
  String get maximumDimension => 'dimensione massima';

  @override
  String get maximumDimensionDescription =>
      'limitare il lato più lungo dell\'immagine; valori più piccoli consentono di risparmiare più spazio';

  @override
  String get keepMetadata => 'metadati';

  @override
  String get keepMetadataDescription =>
      'preservare le informazioni sulla fotocamera e sugli EXIF quando supportato';

  @override
  String get keepExif => 'mantieni i metadati EXIF';

  @override
  String get statistics => 'statistiche';

  @override
  String get photosCompressedStat => 'foto compresse';

  @override
  String get spaceSavedStat => 'spazio risparmiato';

  @override
  String get statisticsSinceVersion =>
      'le statistiche vengono archiviate localmente su questo dispositivo.';

  @override
  String shareStatisticsText(int count, String size) {
    return 'I miei risultati con minimo (photo): foto compresse — $count, spazio risparmiato — $size. Più spazio per nuovi ricordi!\n\nProva minimo (photo) e libera spazio sul telefono: https://minimo-photo.vercel.app';
  }

  @override
  String get failedToShareStatistics =>
      'impossibile condividere le statistiche. riprova';

  @override
  String get editTargetSize => 'modifica limite';

  @override
  String get targetSize => 'dimensione';

  @override
  String get perPhoto => 'limite per foto';

  @override
  String skipWithinLimit(int count, int total) {
    return 'salteremo $count foto su $total perché rientrano già nel limite.';
  }

  @override
  String get allWithinLimit =>
      'tutte le foto rientrano già nel limite. riducilo per comprimerle.';

  @override
  String get smallerTarget => 'scegli una dimensione inferiore';

  @override
  String get targetUnreachable =>
      'impossibile rispettare il limite. scegli una dimensione maggiore.';

  @override
  String get positiveTarget => 'inserisci un valore positivo';
}
