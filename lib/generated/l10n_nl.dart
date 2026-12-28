// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'l10n.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class SNl extends S {
  SNl([String locale = 'nl']) : super(locale);

  @override
  String get unsavedResultsTitle => 'niet-opgeslagen foto\'s';

  @override
  String get unsavedResultsExit =>
      'niet-opgeslagen gecomprimeerde foto\'s achterlaten en verwijderen?';

  @override
  String get stay => 'blijven';

  @override
  String get leaveWithoutSaving => 'verlaten zonder op te slaan';

  @override
  String get leave => 'verlaten';

  @override
  String get appName => 'minimo (photo)';

  @override
  String get madeByKhlebobul => 'door khlebobul';

  @override
  String get skip => 'overslaan';

  @override
  String get next => 'volgende';

  @override
  String get getStarted => 'aan de slag';

  @override
  String get onboardingPickTitle => 'kies foto\'s';

  @override
  String get onboardingPickDescription =>
      'kies één of meerdere foto\'s. minimo werkt met lokale bestanden en houdt de originelen onaangeroerd';

  @override
  String get onboardingQualityTitle => 'kies wat er verandert';

  @override
  String get onboardingQualityDescription =>
      'kies een kwaliteitsvoorinstelling of pas afmetingen en metadata handmatig aan';

  @override
  String get onboardingSaveTitle => 'standaard privé';

  @override
  String get onboardingSaveDescription =>
      'compressie vindt plaats op uw apparaat. foto\'s worden nergens geüpload; bewaar de kleinere kopie als het resultaat u bevalt';

  @override
  String get todo => 'taak';

  @override
  String get about => 'over de app';

  @override
  String get aboutStory =>
      'minimo (foto) is ontstaan uit een simpele frustratie.\n\ndit project biedt iedereen een handige en gratis manier om foto\'s rechtstreeks op een mobiel apparaat te comprimeren, opslagruimte te besparen en de momenten die er toe doen vast te leggen.';

  @override
  String get howCompressionWorksTitle => 'hoe de foto kleiner wordt';

  @override
  String get howCompressionWorksBody =>
      'minimo maakt een nieuwe kopie van uw foto en slaat deze efficiënter op. het kan de beeldkwaliteit of afmetingen verminderen terwijl het resultaat bruikbaar blijft.\n\nlagere kwaliteit slaat minder kleine details op die moeilijk op te merken zijn. kleinere afmetingen gebruiken minder pixels. beide verkleinen de bestandsgrootte.\n\nuw originele foto blijft onaangeroerd en de compressie vindt plaats op uw apparaat.';

  @override
  String get openSourceNote =>
      'minimo (foto) is open source. verken de code, volg het project of neem contact op';

  @override
  String get rateTheApp => 'beoordeel de app';

  @override
  String get shareWithFriends => 'delen met vrienden';

  @override
  String get reportBug => 'een fout melden';

  @override
  String get bugReportBody =>
      'Beschrijf wat er is gebeurd en hoe de fout kan worden gereproduceerd.';

  @override
  String shareAppText(String url) {
    return 'probeer minimo (foto) — een eenvoudige app om foto\'s kleiner te maken op je telefoon: $url';
  }

  @override
  String changelogTitle(String version) {
    return 'nieuw in $version';
  }

  @override
  String get changelogSubtitle =>
      'wijzigingen uit updates die je nog niet hebt gezien';

  @override
  String get changelogDone => 'begrepen';

  @override
  String get projectWebsite => 'projectwebsite';

  @override
  String get githubRepository => 'github-repository';

  @override
  String get xTwitter => 'x (twitter)';

  @override
  String get myWebsite => 'mijn website';

  @override
  String get myOtherApps => 'mijn andere apps';

  @override
  String get githubStarPrompt => 'Steun minimo met een ster op GitHub';

  @override
  String get videoAppPromptTitle => 'ook video\'s comprimeren?';

  @override
  String get videoAppDescription =>
      'maak video\'s kleiner, rechtstreeks op je telefoon';

  @override
  String get website => 'website';

  @override
  String get email => 'e-mail';

  @override
  String get emailCopied => 'e-mailadres gekopieerd';

  @override
  String get settings => 'instellingen';

  @override
  String addPrefix(String prefix) {
    return 'voorvoegsel \"$prefix\" toevoegen';
  }

  @override
  String addPrefixDescription(String prefix) {
    return 'voegt \"$prefix\" toe voor de oorspronkelijke bestandsnaam. uitschakelen behoudt de oorspronkelijke naam';
  }

  @override
  String get showOverheatWarning => 'waarschuwing voor oververhitting tonen';

  @override
  String get showOverheatWarningDescription =>
      'toont tijdens compressie een kleine melding wanneer het apparaat mogelijk trager wordt';

  @override
  String get savePhotosToAlbum => 'foto\'s opslaan in album';

  @override
  String savePhotosToAlbumDescription(String album) {
    return 'voegt gecomprimeerde foto’s automatisch toe aan het album $album';
  }

  @override
  String get saveOptionsTitle => 'manier van opslaan';

  @override
  String get saveAsNew => 'opslaan als nieuw';

  @override
  String get saveAsNewDescription =>
      'bewaar het origineel en sla een nieuwe galerijfoto op';

  @override
  String get saveBesideOriginal => 'naast origineel opslaan';

  @override
  String get saveBesideOriginalDescription =>
      'behoudt het origineel en kopieert waar mogelijk de datum en metadata uit de fotobibliotheek';

  @override
  String get photoSizeHelpTitle => 'waarom verschilt de grootte?';

  @override
  String get photoSizeHelpBody =>
      'minimo toont de grootte van de gekozen versie van de afbeelding. na bijsnijden of andere bewerkingen kan die afwijken van de oorspronkelijke grootte.';

  @override
  String get livePhotoSizeHelp =>
      'bij live photos meet en comprimeert minimo alleen het stilstaande beeld. bewaar een kopie zonder het origineel te vervangen om video en geluid te behouden.';

  @override
  String get replaceOriginal => 'origineel vervangen';

  @override
  String get replaceOriginalDescription =>
      'kopieert waar mogelijk de datum en metadata uit de fotobibliotheek. Foto’s vraagt om bevestiging voordat het origineel wordt verwijderd';

  @override
  String get preventScreenSleep => 'scherm ingeschakeld houden';

  @override
  String get preventScreenSleepDescription =>
      'voorkomt dat het scherm slaapt terwijl foto\'s worden geladen of gecomprimeerd';

  @override
  String get clearCache => 'cache wissen';

  @override
  String get clearCacheDescription =>
      'verwijdert tijdelijke app-bestanden. foto\'s die in uw galerij zijn opgeslagen, blijven onaangeroerd';

  @override
  String get holdToClearCache => 'houd de knop ingedrukt om de cache te wissen';

  @override
  String get cacheCleared => 'cache gewist';

  @override
  String get cacheClearFailed => 'cache kon niet worden gewist';

  @override
  String get language => 'taal';

  @override
  String get languageDescription => 'kies de taal van de app';

  @override
  String get darkTheme => 'donker thema';

  @override
  String get darkThemeDescription => 'gebruik de donkere weergave';

  @override
  String get removeLocation => 'locatie verwijderen';

  @override
  String get removeLocationDescription =>
      'verwijder de locatie uit opgeslagen foto\'s en behoud andere metagegevens';

  @override
  String get system => 'systeem';

  @override
  String get english => 'english';

  @override
  String get russian => 'русский';

  @override
  String get overheatWarning =>
      'compressie kan trager worden als je apparaat warm wordt';

  @override
  String get backgroundCompressionWarning =>
      'houd minimo open totdat de compressie is voltooid. uw telefoon kan de app pauzeren als u wegschakelt';

  @override
  String get quality => 'kwaliteit';

  @override
  String get resolution => 'resolutie';

  @override
  String get high => 'hoog';

  @override
  String get good => 'goed';

  @override
  String get medium => 'gemiddeld';

  @override
  String get low => 'laag';

  @override
  String get small => 'klein';

  @override
  String get resolutionDescription =>
      'verlaag de afmetingen voor de grootste ruimtebesparing';

  @override
  String get detailLevel => 'foto kwaliteit';

  @override
  String get detailLevelDescription =>
      'stel een doelkwaliteit in of laat de kwaliteitsvoorinstelling deze kiezen';

  @override
  String get automatic => 'auto';

  @override
  String get resize => 'afmetingen van afbeeldingen';

  @override
  String get resizeDescription =>
      'beperk de langste beeldzijde; kleinere afmetingen besparen meer ruimte';

  @override
  String get outputFormat => 'uitvoerformaat';

  @override
  String get outputFormatDescription =>
      'jpeg werkt overal; heic kan kleiner zijn, maar kan terugvallen op jpeg';

  @override
  String get metadataMode => 'metadatamodus';

  @override
  String get metadataModeDescription =>
      'bewaar camera- en EXIF-informatie indien ondersteund, of verwijder deze';

  @override
  String get keepMetadataLegacy => 'metagegevens bewaren';

  @override
  String get stripMetadata => 'metagegevens verwijderen';

  @override
  String get original => 'origineel';

  @override
  String get compressed => 'gecomprimeerd';

  @override
  String get simpleOptions => 'eenvoudig';

  @override
  String get advancedOptions => 'geavanceerd';

  @override
  String get qualityReducedDescription =>
      'de kwaliteit zal worden verminderd om ruimte te besparen';

  @override
  String get resolutionReducedHdDescription =>
      'de resolutie wordt verlaagd naar hd';

  @override
  String get resolutionReducedSdDescription =>
      'de resolutie wordt verlaagd naar sd';

  @override
  String get better => 'beter';

  @override
  String get smaller => 'kleiner';

  @override
  String get noSavingsHint =>
      'probeer een andere modus — deze maakt het bestand niet kleiner';

  @override
  String get compress => 'comprimeren';

  @override
  String get compressing => 'comprimeren...';

  @override
  String get cancel => 'annuleren';

  @override
  String get holdToCancelCompression =>
      'houd de knop ingedrukt om de compressie te annuleren';

  @override
  String get compressionCancelled => 'compressie geannuleerd';

  @override
  String get estimatingTimeRemaining => 'resterende tijd schatten...';

  @override
  String secondsRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'nog ongeveer $count seconden',
      one: 'nog ongeveer 1 seconde',
    );
    return '$_temp0';
  }

  @override
  String minutesRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'nog ongeveer $count minuten',
      one: 'nog ongeveer 1 minuut',
    );
    return '$_temp0';
  }

  @override
  String get pickFromGallery => 'uit galerij';

  @override
  String get pickFromFiles => 'uit bestanden';

  @override
  String get loadingPhotos => 'foto\'s laden...';

  @override
  String get loadingManyPhotosHint =>
      'downloaden vanuit de cloudopslag of het kopiëren van grote bestanden kan langer duren';

  @override
  String get failedToPickPhotos => 'kies een fotobestand';

  @override
  String get compressionComplete => 'compressie voltooid';

  @override
  String get compressionCompleted => 'compressie voltooid';

  @override
  String get compressionFailed => 'compressie mislukt';

  @override
  String get compressionFailedDescription =>
      'we konden deze foto niet comprimeren. probeer het opnieuw of kies een andere.';

  @override
  String get alreadyOptimized => 'geen nuttige besparingen';

  @override
  String get alreadyOptimizedDescription =>
      'deze instellingen hebben het bestand niet met minstens 10% verkleind. probeer een lagere kwaliteit of afmetingen.';

  @override
  String get tryAgain => 'opnieuw proberen';

  @override
  String youSavedSize(String size) {
    return 'je hebt $size bespaard';
  }

  @override
  String get share => 'delen';

  @override
  String get shareOrSave => 'delen of opslaan in…';

  @override
  String get comparePhotos => 'vergelijk';

  @override
  String get originalPhoto => 'voor';

  @override
  String get compressedPhoto => 'na';

  @override
  String get formatFallbackNotice =>
      'heic was niet beschikbaar, dus deze foto is opgeslagen als jpeg';

  @override
  String get photoPreviewUnavailable => 'voorbeeld niet beschikbaar';

  @override
  String get save => 'opslaan';

  @override
  String get saved => 'opgeslagen';

  @override
  String get holdToDeleteOriginals =>
      'houd de knop ingedrukt om originelen te verwijderen';

  @override
  String get failedToShare => 'kon de foto\'s niet delen. probeer het opnieuw';

  @override
  String savedPhotosAndDeletedOriginals(int saved, int deleted) {
    return 'opgeslagen $saved-foto(\'s) en verwijderde $deleted-origineel(en)';
  }

  @override
  String savedButOriginalsNotDeleted(String error) {
    return 'foto\'s opgeslagen, maar sommige originelen konden niet worden verwijderd: $error';
  }

  @override
  String savedWithWarnings(String error) {
    return 'foto\'s opgeslagen met enkele problemen: $error';
  }

  @override
  String get metadataPreservationIncomplete =>
      'sommige galerijmetadata kon niet worden gekopieerd';

  @override
  String get originalDeletionFailed =>
      'sommige originelen konden niet worden verwijderd';

  @override
  String get waiting => 'wachten';

  @override
  String get failed => 'mislukt';

  @override
  String photoProgress(int current, int total) {
    return 'foto $current of $total';
  }

  @override
  String photosCompressed(int completed, int total) {
    return '$completed van $total-foto\'s gecomprimeerd';
  }

  @override
  String savePhotos(int count) {
    return 'bewaar $count-foto\'s';
  }

  @override
  String savedPhotosToGallery(int count) {
    return '$count-foto\'s opgeslagen in galerij';
  }

  @override
  String get failedToSave => 'kon de foto\'s niet opslaan. probeer het opnieuw';

  @override
  String get photoQualityHighDescription =>
      'behoud details en originele afmetingen';

  @override
  String get photoQualityMediumDescription =>
      'evenwichtige kwaliteit en bestandsgrootte';

  @override
  String get photoQualityLowDescription => 'kleinere bestanden om te delen';

  @override
  String get photoQualityDescription =>
      'hogere kwaliteit behoudt meer details en creëert een groter bestand';

  @override
  String get maximumDimension => 'maximale afmeting';

  @override
  String get maximumDimensionDescription =>
      'beperk de langste beeldzijde; kleinere waarden besparen meer ruimte';

  @override
  String get keepMetadata => 'metagegevens';

  @override
  String get keepMetadataDescription =>
      'bewaar camera- en exif-informatie indien ondersteund';

  @override
  String get keepExif => 'bewaar exif-metagegevens';

  @override
  String get statistics => 'statistieken';

  @override
  String get photosCompressedStat => 'foto\'s gecomprimeerd';

  @override
  String get spaceSavedStat => 'ruimte bespaard';

  @override
  String get statisticsSinceVersion =>
      'statistieken worden lokaal op dit apparaat opgeslagen.';

  @override
  String shareStatisticsText(int count, String size) {
    return 'Mijn resultaat met minimo (photo): gecomprimeerde foto’s — $count, bespaarde ruimte — $size. Meer ruimte voor nieuwe herinneringen!\n\nProbeer minimo (photo) en maak ruimte vrij op je telefoon: https://minimo-photo.vercel.app';
  }

  @override
  String get failedToShareStatistics =>
      'statistieken konden niet worden gedeeld. probeer het opnieuw';

  @override
  String get editTargetSize => 'limiet wijzigen';

  @override
  String get targetSize => 'doelgrootte';

  @override
  String get perPhoto => 'limiet per foto';

  @override
  String skipWithinLimit(int count, int total) {
    return 'we slaan $count van de $total foto’s over die al binnen de limiet vallen.';
  }

  @override
  String get allWithinLimit =>
      'alle foto’s vallen al binnen de limiet. verlaag de limiet om ze te comprimeren.';

  @override
  String get smallerTarget => 'kies een kleiner formaat';

  @override
  String get targetUnreachable =>
      'de foto past niet binnen de limiet. kies een groter formaat.';

  @override
  String get positiveTarget => 'voer een positieve waarde in';
}
