// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'l10n.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class SFr extends S {
  SFr([String locale = 'fr']) : super(locale);

  @override
  String get unsavedResultsTitle => 'photos non enregistrées';

  @override
  String get unsavedResultsExit =>
      'laisser et supprimer les photos compressées non enregistrées ?';

  @override
  String get stay => 'rester';

  @override
  String get leaveWithoutSaving => 'quitter sans enregistrer';

  @override
  String get leave => 'quitter';

  @override
  String get appName => 'minimo (photo)';

  @override
  String get madeByKhlebobul => 'par khlebobul';

  @override
  String get skip => 'passer';

  @override
  String get next => 'suivant';

  @override
  String get getStarted => 'commencer';

  @override
  String get onboardingPickTitle => 'choisir des photos';

  @override
  String get onboardingPickDescription =>
      'choisissez une ou plusieurs photos. minimo fonctionne avec les fichiers locaux et conserve les originaux intacts';

  @override
  String get onboardingQualityTitle => 'choisissez les modifications';

  @override
  String get onboardingQualityDescription =>
      'choisissez un paramètre de qualité prédéfini ou ajustez manuellement les dimensions et les métadonnées';

  @override
  String get onboardingSaveTitle => 'privé par défaut';

  @override
  String get onboardingSaveDescription =>
      'la compression se produit sur votre appareil. les photos ne sont téléchargées nulle part ; enregistrez la plus petite copie lorsque vous aimez le résultat';

  @override
  String get todo => 'faire';

  @override
  String get about => 'à propos';

  @override
  String get aboutStory =>
      'minimo (photo) est né d\'une simple frustration.\n\nce projet offre à chacun un moyen pratique et gratuit de compresser des photos directement sur un appareil mobile, d\'économiser de l\'espace de stockage et de conserver les moments qui comptent.';

  @override
  String get howCompressionWorksTitle => 'comment la photo devient plus petite';

  @override
  String get howCompressionWorksBody =>
      'minimo crée une nouvelle copie de votre photo et la stocke plus efficacement. cela peut réduire la qualité ou les dimensions de l’image tout en gardant le résultat utile.\n\nune qualité inférieure stocke moins de petits détails difficiles à remarquer. les dimensions plus petites utilisent moins de pixels. les deux réduisent la taille du fichier.\n\nvotre photo originale reste intacte et la compression se produit sur votre appareil.';

  @override
  String get openSourceNote =>
      'minimo (photo) est open source. explorez le code, suivez le projet ou contactez-nous';

  @override
  String get rateTheApp => 'noter l\'app';

  @override
  String get shareWithFriends => 'partager avec des amis';

  @override
  String get reportBug => 'signaler un bug';

  @override
  String get bugReportBody =>
      'Décrivez ce qui s’est passé et comment reproduire le problème.';

  @override
  String shareAppText(String url) {
    return 'essayez minimo (photo) — une application simple pour réduire la taille des photos sur votre téléphone : $url';
  }

  @override
  String changelogTitle(String version) {
    return 'nouveautés de $version';
  }

  @override
  String get changelogSubtitle =>
      'modifications des mises à jour que vous n\'avez pas encore vues';

  @override
  String get changelogDone => 'compris';

  @override
  String get projectWebsite => 'site du projet';

  @override
  String get githubRepository => 'dépôt github';

  @override
  String get xTwitter => 'x (twitter)';

  @override
  String get myWebsite => 'mon site';

  @override
  String get myOtherApps => 'mes autres apps';

  @override
  String get githubStarPrompt => 'Soutenez minimo avec une étoile sur GitHub';

  @override
  String get videoAppPromptTitle => 'vous compressez aussi des vidéos ?';

  @override
  String get videoAppDescription =>
      'réduisez la taille des vidéos, directement sur votre téléphone';

  @override
  String get website => 'site web';

  @override
  String get email => 'e-mail';

  @override
  String get emailCopied => 'e-mail copié';

  @override
  String get settings => 'réglages';

  @override
  String addPrefix(String prefix) {
    return 'ajouter le préfixe \"$prefix\"';
  }

  @override
  String addPrefixDescription(String prefix) {
    return 'ajoute \"$prefix\" avant le nom d\'origine. la désactivation conserve le nom d\'origine';
  }

  @override
  String get showOverheatWarning => 'afficher l\'avertissement de surchauffe';

  @override
  String get showOverheatWarningDescription =>
      'affiche une petite alerte pendant la compression si l\'appareil risque de ralentir';

  @override
  String get savePhotosToAlbum => 'enregistrer des photos dans un album';

  @override
  String savePhotosToAlbumDescription(String album) {
    return 'ajoute automatiquement les photos compressées à l’album $album';
  }

  @override
  String get saveOptionsTitle => 'méthode d\'enregistrement';

  @override
  String get saveAsNew => 'enregistrer comme nouvelle';

  @override
  String get saveAsNewDescription =>
      'conservez l\'original et enregistrez une nouvelle photo de la galerie';

  @override
  String get saveBesideOriginal => 'enregistrer avec l\'original';

  @override
  String get saveBesideOriginalDescription =>
      'conserve l’original et copie si possible la date et les métadonnées de la photothèque';

  @override
  String get photoSizeHelpTitle => 'pourquoi la taille diffère-t-elle ?';

  @override
  String get photoSizeHelpBody =>
      'minimo affiche la taille de la version sélectionnée de l’image. après un recadrage ou une autre retouche, elle peut différer de celle de l’original.';

  @override
  String get livePhotoSizeHelp =>
      'pour les live photos, minimo mesure et compresse uniquement l’image fixe. pour garder la vidéo et le son, enregistrez une copie sans remplacer l’original.';

  @override
  String get replaceOriginal => 'remplacer l\'original';

  @override
  String get replaceOriginalDescription =>
      'copie si possible la date et les métadonnées de la photothèque. Photos demandera confirmation avant de supprimer l’original';

  @override
  String get preventScreenSleep => 'garder l\'écran allumé';

  @override
  String get preventScreenSleepDescription =>
      'empêche l\'écran de dormir pendant le chargement ou la compression des photos';

  @override
  String get clearCache => 'vider le cache';

  @override
  String get clearCacheDescription =>
      'supprime les fichiers d\'application temporaires. les photos enregistrées dans votre galerie restent intactes';

  @override
  String get holdToClearCache => 'maintenez le bouton pour vider le cache';

  @override
  String get cacheCleared => 'cache vidé';

  @override
  String get cacheClearFailed => 'impossible de vider le cache';

  @override
  String get language => 'langue';

  @override
  String get languageDescription => 'choisissez la langue de l\'app';

  @override
  String get darkTheme => 'thème sombre';

  @override
  String get darkThemeDescription => 'utiliser l\'apparence sombre';

  @override
  String get removeLocation => 'supprimer la localisation';

  @override
  String get removeLocationDescription =>
      'supprimer la localisation des photos enregistrées en conservant les autres métadonnées';

  @override
  String get system => 'système';

  @override
  String get english => 'english';

  @override
  String get russian => 'русский';

  @override
  String get overheatWarning =>
      'la compression peut ralentir si votre appareil chauffe';

  @override
  String get backgroundCompressionWarning =>
      'gardez minimo ouvert jusqu\'à la fin de la compression. votre téléphone peut mettre l\'application en pause si vous déconnectez';

  @override
  String get quality => 'qualité';

  @override
  String get resolution => 'résolution';

  @override
  String get high => 'haute';

  @override
  String get good => 'bonne';

  @override
  String get medium => 'moyenne';

  @override
  String get low => 'basse';

  @override
  String get small => 'petite';

  @override
  String get resolutionDescription =>
      'réduisez les dimensions pour gagner le plus d\'espace';

  @override
  String get detailLevel => 'qualité des photos';

  @override
  String get detailLevelDescription =>
      'définir une qualité cible ou laisser le préréglage de qualité la choisir';

  @override
  String get automatic => 'auto';

  @override
  String get resize => 'dimensions de l\'image';

  @override
  String get resizeDescription =>
      'limiter le côté le plus long de l\'image ; des dimensions plus petites permettent d\'économiser plus d\'espace';

  @override
  String get outputFormat => 'format de sortie';

  @override
  String get outputFormatDescription =>
      'jpeg fonctionne partout ; heic peut être plus petit mais peut revenir au format jpeg';

  @override
  String get metadataMode => 'mode métadonnées';

  @override
  String get metadataModeDescription =>
      'conserver les informations de l\'appareil photo et EXIF lorsqu\'elles sont prises en charge, ou les supprimer';

  @override
  String get keepMetadataLegacy => 'conserver les métadonnées';

  @override
  String get stripMetadata => 'supprimer les métadonnées';

  @override
  String get original => 'original';

  @override
  String get compressed => 'compressé';

  @override
  String get simpleOptions => 'simple';

  @override
  String get advancedOptions => 'avancé';

  @override
  String get qualityReducedDescription =>
      'la qualité sera réduite pour gagner de la place';

  @override
  String get resolutionReducedHdDescription =>
      'la résolution sera réduite en hd';

  @override
  String get resolutionReducedSdDescription =>
      'la résolution sera réduite en sd';

  @override
  String get better => 'meilleure';

  @override
  String get smaller => 'plus petite';

  @override
  String get noSavingsHint =>
      'essayez un autre mode — celui-ci ne réduira pas la taille';

  @override
  String get compress => 'compresser';

  @override
  String get compressing => 'compression...';

  @override
  String get cancel => 'annuler';

  @override
  String get holdToCancelCompression =>
      'maintenez le bouton pour annuler la compression';

  @override
  String get compressionCancelled => 'compression annulée';

  @override
  String get estimatingTimeRemaining => 'estimation du temps restant...';

  @override
  String secondsRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'environ $count secondes restantes',
      one: 'environ 1 seconde restante',
    );
    return '$_temp0';
  }

  @override
  String minutesRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'environ $count minutes restantes',
      one: 'environ 1 minute restante',
    );
    return '$_temp0';
  }

  @override
  String get pickFromGallery => 'depuis la galerie';

  @override
  String get pickFromFiles => 'depuis les fichiers';

  @override
  String get loadingPhotos => 'chargement des photos...';

  @override
  String get loadingManyPhotosHint =>
      'le téléchargement à partir du stockage cloud ou la copie de fichiers volumineux peut prendre plus de temps';

  @override
  String get failedToPickPhotos => 'choisir un fichier photo';

  @override
  String get compressionComplete => 'compression terminée';

  @override
  String get compressionCompleted => 'compression terminée';

  @override
  String get compressionFailed => 'échec de la compression';

  @override
  String get compressionFailedDescription =>
      'nous n\'avons pas pu compresser cette photo. réessayez ou choisissez-en un autre.';

  @override
  String get alreadyOptimized => 'pas d\'économies utiles';

  @override
  String get alreadyOptimizedDescription =>
      'ces paramètres n\'ont pas réduit le fichier d\'au moins 10 %. essayez une qualité ou des dimensions inférieures.';

  @override
  String get tryAgain => 'réessayer';

  @override
  String youSavedSize(String size) {
    return 'vous avez économisé $size';
  }

  @override
  String get share => 'partager';

  @override
  String get shareOrSave => 'partager ou enregistrer dans…';

  @override
  String get comparePhotos => 'comparer';

  @override
  String get originalPhoto => 'avant';

  @override
  String get compressedPhoto => 'après';

  @override
  String get formatFallbackNotice =>
      'Heic n\'était pas disponible, donc cette photo a été enregistrée au format JPEG';

  @override
  String get photoPreviewUnavailable => 'aperçu indisponible';

  @override
  String get save => 'enregistrer';

  @override
  String get saved => 'enregistré';

  @override
  String get holdToDeleteOriginals =>
      'maintenez le bouton pour supprimer les originaux';

  @override
  String get failedToShare => 'je n\'ai pas pu partager les photos. réessaye';

  @override
  String savedPhotosAndDeletedOriginals(int saved, int deleted) {
    return 'photo(s) $saved enregistrée(s) et original(s) $deleted supprimé(s)';
  }

  @override
  String savedButOriginalsNotDeleted(String error) {
    return 'photos enregistrées, mais certains originaux n\'ont pas pu être supprimés : $error';
  }

  @override
  String savedWithWarnings(String error) {
    return 'photos enregistrées avec quelques problèmes : $error';
  }

  @override
  String get metadataPreservationIncomplete =>
      'certaines métadonnées de la galerie n\'ont pas pu être copiées';

  @override
  String get originalDeletionFailed =>
      'certains originaux n\'ont pas pu être supprimés';

  @override
  String get waiting => 'en attente';

  @override
  String get failed => 'échec';

  @override
  String photoProgress(int current, int total) {
    return 'photo $current de $total';
  }

  @override
  String photosCompressed(int completed, int total) {
    return 'Photos $completed de $total compressées';
  }

  @override
  String savePhotos(int count) {
    return 'enregistrer des photos $count';
  }

  @override
  String savedPhotosToGallery(int count) {
    return 'enregistré des photos $count dans la galerie';
  }

  @override
  String get failedToSave => 'impossible de sauvegarder les photos. réessaye';

  @override
  String get photoQualityHighDescription =>
      'conserver les détails et les dimensions d\'origine';

  @override
  String get photoQualityMediumDescription =>
      'qualité et taille de fichier équilibrées';

  @override
  String get photoQualityLowDescription => 'fichiers plus petits à partager';

  @override
  String get photoQualityDescription =>
      'une qualité supérieure conserve plus de détails et crée un fichier plus volumineux';

  @override
  String get maximumDimension => 'dimension maximale';

  @override
  String get maximumDimensionDescription =>
      'limiter le côté le plus long de l\'image ; des valeurs plus petites permettent d\'économiser plus d\'espace';

  @override
  String get keepMetadata => 'métadonnées';

  @override
  String get keepMetadataDescription =>
      'conserver les informations de la caméra et des exif lorsqu\'ils sont pris en charge';

  @override
  String get keepExif => 'conserver les métadonnées exif';

  @override
  String get statistics => 'statistiques';

  @override
  String get photosCompressedStat => 'photos compressées';

  @override
  String get spaceSavedStat => 'espace économisé';

  @override
  String get statisticsSinceVersion =>
      'les statistiques sont stockées localement sur cet appareil.';

  @override
  String shareStatisticsText(int count, String size) {
    return 'Mes résultats avec minimo (photo) : photos compressées — $count, espace économisé — $size. Plus de place pour de nouveaux souvenirs !\n\nEssaie minimo (photo) et libère de la place sur ton téléphone : https://minimo-photo.vercel.app';
  }

  @override
  String get failedToShareStatistics =>
      'impossible de partager les statistiques. réessaie';

  @override
  String get editTargetSize => 'modifier la limite';

  @override
  String get targetSize => 'taille cible';

  @override
  String get perPhoto => 'limite par photo';

  @override
  String skipWithinLimit(int count, int total) {
    return 'photos ignorées car déjà dans la limite : $count sur $total.';
  }

  @override
  String get allWithinLimit =>
      'toutes les photos respectent déjà la limite. réduisez-la pour les compresser.';

  @override
  String get smallerTarget => 'indiquez une taille inférieure';

  @override
  String get targetUnreachable =>
      'impossible de respecter la limite. choisissez une taille plus grande.';

  @override
  String get positiveTarget => 'indiquez une taille positive';
}
