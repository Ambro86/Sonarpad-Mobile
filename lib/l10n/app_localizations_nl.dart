// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class AppLocalizationsNl extends AppLocalizations {
  AppLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get libraReadingTest => 'Lezen met Libra TTS testen';

  @override
  String get libraReadingTestInfo =>
      'Nina leest twee keer hetzelfde korte nieuwsbericht in het Italiaans voor. Je kunt de test op elk moment stoppen. De tijden worden opgeslagen in het diagnoselogboek.';

  @override
  String get libraExportEngine =>
      'Libra TTS. Een hoogwaardige stem die volledig op je apparaat wordt gegenereerd. Dit kan even duren.';

  @override
  String get libraTtsName => 'Libra TTS';

  @override
  String get libraCpuChoose =>
      'Hoeveel threads wil je gebruiken voor het voorlezen?';

  @override
  String libraCpuResult(int threads, String seconds) {
    return '$threads threads, gemiddelde tijd $seconds seconden';
  }

  @override
  String libraCpuApplied(int threads) {
    return 'Libra TTS gebruikt voortaan $threads threads.';
  }

  @override
  String get libraCpuTest =>
      'Snelheid van Libra TTS testen met verschillende aantallen threads';

  @override
  String get libraCpuTestDone =>
      'Test voltooid. De tijden staan in het logboek dat je kunt delen door de diagnostische gegevens te verzenden.';

  @override
  String get libraRemoveModel => 'Libra TTS-model van dit apparaat verwijderen';

  @override
  String get libraRemoveConfirmation =>
      'Het Libra TTS-model verwijderen? Je kunt het opnieuw downloaden wanneer je een Libra-stem gebruikt.';

  @override
  String get libraModelRemoved =>
      'Het Libra TTS-model is van dit apparaat verwijderd.';

  @override
  String get libraModelBusy =>
      'Het Libra TTS-model is in gebruik. Probeer het opnieuw zodra de bewerking is voltooid.';

  @override
  String get libraDownloadPrompt =>
      'De Libra TTS-stemmen downloaden om offline te lezen? De download is 778 MB. Voor de installatie is 3 GB vrije ruimte nodig.';

  @override
  String get cinemaTrailerRegion =>
      'Deze trailer is niet beschikbaar in je land.';

  @override
  String get cinemaNoPlayableFormat =>
      'YouTube biedt geen afspeelbaar formaat voor deze video.';

  @override
  String get convertMediaVideoQuality => 'Videokwaliteit';

  @override
  String get convertMediaOriginalQuality => 'Oorspronkelijke kwaliteit';

  @override
  String sonarTubeScheduledVideoUnavailable(String schedule) {
    return '$schedule. Deze video is momenteel niet beschikbaar.';
  }

  @override
  String get filterByLetter => 'Filteren op beginletter';

  @override
  String get sonarpadAudiodescriptionsSearchLabel =>
      'Zoeken naar audiodescripties van Sonarpad';

  @override
  String get goToPreviousFile => 'Ga naar het vorige bestand';

  @override
  String get goToNextFile => 'Ga naar het volgende bestand';

  @override
  String get playEntireFolder => 'Hele map afspelen';

  @override
  String get resumeFolderPlayback => 'Afspelen van map hervatten';

  @override
  String get documentsSortByDateAdded => 'Sorteren op datum van toevoegen';

  @override
  String get documentsSortedByDateAdded =>
      'Documenten gesorteerd op datum van toevoegen, nieuwste eerst.';

  @override
  String get hideVideoControls => 'Videobediening verbergen';

  @override
  String get showVideoControls => 'Videobediening tonen';

  @override
  String get audioDescriptionDialogueOverlap =>
      'Audiobeschrijvingen tijdens dialogen en commentaar toestaan';

  @override
  String get placesPhoneQuery => 'Voer het telefoonnummer in';

  @override
  String get placesPhoneInvalid =>
      'Voer een geldig telefoonnummer in, inclusief netnummer of landcode.';

  @override
  String get routeDeparture => 'Vertrek';

  @override
  String get routeLeaveNow => 'Nu vertrekken';

  @override
  String get routeLeaveAt => 'Vertrekken om';

  @override
  String get routeDepartureTimeZone => 'Tijdzone van vertrek';

  @override
  String get placesPeopleSearch => 'Personen zoeken';

  @override
  String get placesPhoneSearch => 'Een telefoonnummer zoeken';

  @override
  String get cloudSyncConfirmDeletions => 'Verwijderingen bevestigen';

  @override
  String get cloudSyncDeleteOutgoing =>
      'Deze items uit de cloud en van andere apparaten verwijderen? Kies Nee als u hier niet om hebt gevraagd.';

  @override
  String get cloudSyncDeleteIncoming =>
      'Deze items volgens de cloud van dit apparaat verwijderen? Kies Nee als u hier niet om hebt gevraagd.';

  @override
  String get cloudSyncDeletionPending =>
      'Onverwachte verwijdering geblokkeerd. Alleen expliciet aangevraagde verwijderingen worden gesynchroniseerd.';

  @override
  String get cloudSyncFavoriteArticles => 'Favoriete artikelen';

  @override
  String get routeTransit => 'Openbaar vervoer';

  @override
  String get placesCategory => 'Categorie';

  @override
  String get placesAddress => 'Adres';

  @override
  String get placesPhone => 'Telefoon';

  @override
  String get placesWebsite => 'Website';

  @override
  String get placesRating => 'Beoordeling: %stars% van 5 sterren';

  @override
  String get placesReviews => ' (%count% recensies)';

  @override
  String get placesUnavailable => 'niet beschikbaar';

  @override
  String get placesStatus => 'Openingsstatus';

  @override
  String get placesHours => 'Openingstijden';

  @override
  String get placesHoursMissing => 'Openingstijden niet beschikbaar';

  @override
  String get placesToday => 'Vandaag';

  @override
  String get placesTomorrow => 'Morgen';

  @override
  String get placesRange => 'van %start% tot %end%';

  @override
  String get placesNextDay => ' de volgende dag';

  @override
  String get placesQuery => 'Voer een plaats of bedrijf in';

  @override
  String get placesLocation => 'Stad / Adres (optioneel)';

  @override
  String get appTitle => 'Sonarpad';

  @override
  String get appLanguage => 'App-taal';

  @override
  String get settingsTheme => 'App-thema';

  @override
  String get settingsThemeSystem => 'Systeem';

  @override
  String get settingsThemeLight => 'Licht';

  @override
  String get settingsThemeDark => 'Donker';

  @override
  String get settingsWeatherTemperatureUnit =>
      'Temperatuureenheid voor het weer';

  @override
  String get weatherTemperatureCelsius => 'Celsius (°C)';

  @override
  String get weatherTemperatureFahrenheit => 'Fahrenheit (°F)';

  @override
  String get homeSemanticsLabel => 'Sonarpad, hoofdscherm';

  @override
  String get settings => 'Instellingen';

  @override
  String get settingsHint => 'Instellingen openen';

  @override
  String get info => 'Over Sonarpad';

  @override
  String get infoHint => 'App-informatie openen';

  @override
  String get categoryReading => 'Lezen en documenten';

  @override
  String get categoryMedia => 'Media en entertainment';

  @override
  String get sonarTubeTitle => 'SonarTube';

  @override
  String get sonarTubeSearchLabel =>
      'Video’s, kanalen of afspeellijsten zoeken';

  @override
  String get sonarTubeSearchType => 'Zoektype';

  @override
  String get sonarTubeSearchAll => 'Alles';

  @override
  String get sonarTubeSearchPlaylists => 'Afspeellijsten';

  @override
  String get sonarTubeSearchChannels => 'Kanalen';

  @override
  String get calendarReminderHasTime => 'Een tijd instellen';

  @override
  String get sonarTubeSearchPrompt =>
      'Voer een zoekopdracht in om video’s, kanalen en afspeellijsten te vinden.';

  @override
  String get sonarTubeNoResults => 'Geen video’s gevonden.';

  @override
  String get sonarTubeLoadMore => 'Meer resultaten laden';

  @override
  String get sonarTubeVideo => 'Video';

  @override
  String get sonarTubeChannel => 'Kanaal';

  @override
  String get sonarTubePlaylist => 'Afspeellijst';

  @override
  String get sonarTubeLive => 'Live';

  @override
  String get sonarTubeResolving => 'Video voorbereiden…';

  @override
  String get sonarTubeFavorites => 'Favorieten';

  @override
  String get sonarTubeSortVideos => 'Video’s sorteren';

  @override
  String get sonarTubeSortNewest => 'Nieuwste';

  @override
  String get sonarTubeSortOldest => 'Oudste';

  @override
  String get sonarTubeSortPopular => 'Populairste';

  @override
  String get sonarTubeVideoFavorites => 'Favoriete video’s';

  @override
  String get sonarTubeChannelFavorites => 'Favoriete kanalen';

  @override
  String get sonarTubeNoVideoFavorites =>
      'Geen favoriete video’s of afspeellijsten.';

  @override
  String get sonarTubeNoChannelFavorites => 'Geen favoriete kanalen.';

  @override
  String get sonarTubeAddChannelFavorite => 'Kanaal aan favorieten toevoegen';

  @override
  String get sonarTubeRemoveChannelFavorite =>
      'Kanaal uit favorieten verwijderen';

  @override
  String get sonarTubeRecentVideos => 'Recent bekeken video’s';

  @override
  String get sonarTubeDeleteRecentVideo => 'Video verwijderen';

  @override
  String get sonarTubeNoRecentVideos => 'Geen recente video’s.';

  @override
  String get sonarTubeConfirmClearHistory =>
      'Weet je zeker dat je de geschiedenis van recent bekeken video’s wilt wissen?';

  @override
  String get sonarTubeNoFavorites =>
      'Geen favoriete video’s, kanalen of afspeellijsten.';

  @override
  String get sonarTubeAddFavorite => 'Toevoegen aan favorieten';

  @override
  String get sonarTubeShareVideo => 'Video delen';

  @override
  String get sonarTubePreviousTrack => 'Naar vorige video';

  @override
  String get sonarTubeNextTrack => 'Naar volgende video';

  @override
  String get sonarTubeShareChannel => 'Kanaal delen';

  @override
  String get sonarTubeSharePlaylist => 'Afspeellijst delen';

  @override
  String get sonarTubeRemoveFavorite => 'Verwijderen uit favorieten';

  @override
  String sonarTubeFavoriteAdded(String name) {
    return '$name toegevoegd aan favorieten.';
  }

  @override
  String sonarTubeFavoriteRemoved(String name) {
    return '$name verwijderd uit favorieten.';
  }

  @override
  String get categoryUtilities => 'Zoeken en hulpmiddelen';

  @override
  String get voiceDictionaryTitle => 'Uitspraakwoordenboek';

  @override
  String get voiceDictionaryAdd => 'Woordenboekitem toevoegen';

  @override
  String get voiceDictionaryOriginalWord => 'Oorspronkelijk woord';

  @override
  String get voiceDictionaryReplacementWord => 'Vervangend woord';

  @override
  String get voiceDictionaryMatchCase => 'Hoofdlettergevoelig';

  @override
  String get voiceDictionaryIgnoreCase => 'Hoofdletters negeren';

  @override
  String get voiceDictionaryEntries => 'Woordenboekitems';

  @override
  String get voiceDictionaryEmpty => 'Geen woordenboekitems.';

  @override
  String get voiceDictionaryRemove => 'Geselecteerd item verwijderen';

  @override
  String get voiceDictionaryOriginalRequired =>
      'Voer het oorspronkelijke woord in.';

  @override
  String get convertMediaTitle => 'Media converteren';

  @override
  String get convertMediaInput => 'Te converteren bestand';

  @override
  String get convertMediaOutput => 'Opslagmap';

  @override
  String get convertMediaImage => 'Afbeelding';

  @override
  String get convertMediaBrowse => 'Bladeren…';

  @override
  String get convertMediaFormat => 'Formaat';

  @override
  String get convertMediaBitrate => 'Bitsnelheid (kbps)';

  @override
  String get convertMediaOggQuality => 'Kwaliteit (q)';

  @override
  String get convertMediaFlacCompression => 'Compressieniveau';

  @override
  String get convertMediaWavBitDepth => 'WAV-bitdiepte';

  @override
  String get convertMediaReady => 'Gereed.';

  @override
  String get convertMediaRunning => 'Converteren…';

  @override
  String get convertMediaDone => 'Conversie voltooid.';

  @override
  String get convertMediaButton => 'Media converteren';

  @override
  String get convertMediaNoInput => 'Selecteer een bestand om te converteren.';

  @override
  String get convertMediaNoOutput => 'Selecteer een opslagmap.';

  @override
  String get convertMediaOutputNotWritable =>
      'De gekozen map is niet rechtstreeks toegankelijk. Het bestand wordt opgeslagen in de interne map van Sonarpad. Na de conversie kun je het delen of opslaan in de app Bestanden.';

  @override
  String get convertMediaNoImage => 'Selecteer een afbeelding voor de video.';

  @override
  String get convertMediaSamePath =>
      'Het geconverteerde bestand moet een andere naam of locatie hebben dan het bronbestand.';

  @override
  String get convertMediaInvalidBitrate =>
      'Ongeldige bitrate. Voer een waarde van 64 tot 320 kbps in.';

  @override
  String convertMediaFailed(Object error) {
    return 'Conversie mislukt: $error';
  }

  @override
  String get donations => 'Donaties';

  @override
  String get donationsHint => 'Steun de ontwikkeling van Sonarpad';

  @override
  String get loading => 'Laden';

  @override
  String get ttsVoiceLanguage => 'Taal van de voorleesstem';

  @override
  String get ttsVoice => 'Voorleesstem';

  @override
  String get saveSettings => 'Instellingen opslaan';

  @override
  String get settingsSaved => 'Instellingen opgeslagen.';

  @override
  String get settingsSavedTitle => 'Instellingen opgeslagen';

  @override
  String get sonarpadCodeValidTitle => 'Geldige code';

  @override
  String get sonarpadCodeValidMessage =>
      'De Sonarpad-code is juist. Instellingen opgeslagen.';

  @override
  String get sonarpadCodeInvalidTitle => 'Ongeldige code';

  @override
  String get sonarpadCodeInvalidMessage =>
      'De Sonarpad-code is ongeldig. Controleer of je deze zonder extra spaties hebt gekopieerd.';

  @override
  String get streamingEditionChanges =>
      'Uitgebreide ondersteuning voor het streamen van audio en video.';

  @override
  String get audioCatalogChanges =>
      'Stream luisterboeken van LibriVox en audio van Internet Archive. Herken nummers op de radio met Shazam.';

  @override
  String get saveCatalogLink => 'Link opslaan in Documenten';

  @override
  String get catalogLinkSaved => 'Link opgeslagen in Documenten.';

  @override
  String get podcastEditionChanges =>
      'Maak met AI audiobeschrijvingen voor je eigen video’s, herken personages met TMDB en neem podcasts op met de microfoon. Zoek podcasts op Apple Podcasts en Spreaker en beluister afleveringen online zonder ze op je apparaat op te slaan.';

  @override
  String get localMediaEditionDescription =>
      'Met Sonarpad kun je documenten lezen en bewerken, naar teksten luisteren en het nieuws volgen. Je kunt je eigen audio- en videobestanden afspelen, converteren, bijsnijden en samenvoegen en het afspelen hervatten vanaf een bladwijzer.';

  @override
  String get readingEditionDescription =>
      'Met deze versie van Sonarpad kun je documenten lezen en bewerken, teksten laten voorlezen en nieuws lezen. De sectie Media en de audiocatalogi van LibriVox en Internet Archive zijn niet inbegrepen.';

  @override
  String get infoDescription =>
      'Sonarpad is een gebruiksvriendelijke app met veel functies. De app is ontworpen voor toegankelijk gebruik met VoiceOver door blinde en slechtziende mensen. Je kunt nieuws beluisteren, podcasts zoeken en volgen, Wikipedia-artikelen importeren en documenten aan je bibliotheek toevoegen, opslaan en bewerken. Sonarpad wordt voortdurend bijgewerkt en elke functie is bedoeld om het dagelijks leven gemakkelijker te maken.';

  @override
  String get infoAuthor => 'Auteur: Ambrogio Riili';

  @override
  String get donationsIntro =>
      'Sonarpad is oorspronkelijk ontwikkeld voor persoonlijk gebruik, maar groeide gaandeweg uit tot een veelzijdige app. De ontwikkeling vraagt voortdurend werk: functies verbeteren, fouten oplossen, nieuwe ideeën verkennen en elke functie zorgvuldig testen.\n\nAls je Sonarpad nuttig vindt en de ontwikkeling wilt ondersteunen, kun je een donatie doen.';

  @override
  String get donationsPaypalDesc =>
      'Je kunt via PayPal doneren met deze link:\nhttps://www.paypal.me/ambrogio86\nVermeld indien mogelijk “Sonarpad” bij de betaling.';

  @override
  String get donationsBankDesc =>
      'Je kunt ook per bankoverschrijving doneren naar de rekening op naam van Ambrogio Riili.\nIBAN: IT77W0306901020100000064149\nVermeld indien mogelijk een duidelijke omschrijving, bijvoorbeeld “Sonarpad”.';

  @override
  String get donationsThanks =>
      'Iedereen die het project ondersteunt, wordt in de app en op GitHub vermeld, tenzij diegene anoniem wil blijven of een bijnaam wil gebruiken.\n\nDank aan Jiri Holzinger en Paola Vagata voor hun bijdrage.\nVoor de Tsjechische vertaling dank aan Radek Žalud en Jiri Holzinger.\nVoor de Spaanse vertaling dank aan Arturo Fernandez Rivas.\n\nHeel veel dank aan Leonardo Graziano, Paolo Marcelli, Tiziano Ferraro en de hele groep Tecnologia accessibile voor hun voortdurende hulp om dit prachtige project elke dag te verbeteren.';

  @override
  String get news => 'Nieuws';

  @override
  String get newsHint => 'Nieuws uit Google News RSS openen';

  @override
  String get podcasts => 'Podcasts';

  @override
  String get podcastsHint =>
      'Abonneer je op podcasts en speel of download afleveringen';

  @override
  String get importFromWikipedia => 'Importeren uit Wikipedia';

  @override
  String get wikipediaHint =>
      'Een Wikipedia-artikel zoeken en de tekst importeren';

  @override
  String get newsCategoryTop => 'Belangrijkste nieuws';

  @override
  String get settingsHomeGrouping =>
      'Pictogrammen op het hoofdscherm groeperen in categorieën';

  @override
  String get settingsHomeGroupingHint =>
      'Indien uitgeschakeld worden alle pictogrammen in één lijst zonder submappen weergegeven.';

  @override
  String get newsCategoryMyCity => 'Mijn stad';

  @override
  String get newsLocalCityLabel => 'Voer je stad in';

  @override
  String get newsLocalCityHint => 'De stad voor lokaal nieuws aanpassen';

  @override
  String get update => 'Bijwerken';

  @override
  String get moveUp => 'Omhoog verplaatsen';

  @override
  String get moveDown => 'Omlaag verplaatsen';

  @override
  String get hide => 'Verwijderen';

  @override
  String get moveToPosition => 'Naar positie verplaatsen';

  @override
  String positionLabel(int position, String targetName) {
    return 'Positie $position: vóór $targetName';
  }

  @override
  String get positionLabelLast => 'Laatste positie';

  @override
  String get restoreHiddenSources => 'Verwijderde bronnen herstellen';

  @override
  String get addCustomNewsSource => 'Nieuwsbron toevoegen';

  @override
  String get newsSourceName => 'Naam van bron of website';

  @override
  String get newsSourceUrlOrSearch => 'Websiteadres, RSS-feed of zoekwoord';

  @override
  String get deleteNewsSource => 'Verwijderen';

  @override
  String get importRssSourcesFromOpml => 'RSS-bronnen uit OPML importeren';

  @override
  String get exportRssSourcesToOpml => 'RSS-bronnen naar OPML exporteren';

  @override
  String rssImportComplete(int count) {
    return 'Geïmporteerde RSS-bronnen: $count';
  }

  @override
  String rssImportError(Object error) {
    return 'Fout bij importeren van RSS: $error';
  }

  @override
  String get rssExportComplete => 'RSS-bronnen geëxporteerd';

  @override
  String rssExportError(Object error) {
    return 'Fout bij exporteren van RSS: $error';
  }

  @override
  String get articleTextSemantics => 'Artikeltekst';

  @override
  String get newsLanguage => 'Nieuwstaal';

  @override
  String get loadingNews => 'Nieuws laden';

  @override
  String error(Object error) {
    return 'Fout: $error';
  }

  @override
  String get noNewsFound => 'Geen nieuws gevonden';

  @override
  String get loadingArticle => 'Artikel laden';

  @override
  String get noFullArticleFound =>
      'Volledig artikel niet beschikbaar. Samenvatting uit de feed wordt getoond.';

  @override
  String get italian => 'Italiaans';

  @override
  String get english => 'Engels';

  @override
  String get french => 'Frans';

  @override
  String get spanish => 'Spaans';

  @override
  String get german => 'Duits';

  @override
  String get newsSource => 'Nieuwsbron';

  @override
  String get article => 'Artikel';

  @override
  String get articlePreview => 'Voorbeeld van artikel';

  @override
  String get readFullArticle => 'Volledig artikel lezen';

  @override
  String get extractingReaderArticleText =>
      'Artikeltekst ophalen in leesmodus…';

  @override
  String get extractingVisibleArticleText => 'Zichtbare paginatekst ophalen…';

  @override
  String source(String source) {
    return 'Bron: $source';
  }

  @override
  String get readyStatus => 'Gereed.';

  @override
  String get preparingEdgeTts => 'Edge TTS bereidt de tekst in blokken voor…';

  @override
  String get noTextToRead => 'Geen tekst om voor te lezen.';

  @override
  String chunkCreated(int index, int total) {
    return 'Blok $index van $total gemaakt. Voorlezen bezig…';
  }

  @override
  String playingChunk(int index, int total, int size) {
    return 'Blok $index van $total afspelen ($size bytes)…';
  }

  @override
  String readingFinished(int readyChunks, int totalChunks, String libraryPath) {
    return 'Voorlezen voltooid. Gemaakte blokken: $readyChunks/$totalChunks. Bibliotheek: $libraryPath';
  }

  @override
  String get libraryNotSpecified => 'niet opgegeven';

  @override
  String get readingStopped => 'Voorlezen gestopt.';

  @override
  String edgeTtsError(Object error) {
    return 'Edge TTS-fout: $error';
  }

  @override
  String audioChunksReady(int readyChunks, int totalChunks) {
    return 'Audioblokken gereed: $readyChunks / $totalChunks';
  }

  @override
  String get readingInProgress => 'Voorlezen…';

  @override
  String get readWithEdgeTts => 'Voorlezen starten';

  @override
  String get stopReading => 'Voorlezen stoppen';

  @override
  String get startReading => 'Voorlezen starten';

  @override
  String get resumeReading => 'Voorlezen hervatten';

  @override
  String get pauseReading => 'Voorlezen pauzeren';

  @override
  String get openOriginalArticle => 'Oorspronkelijk artikel openen';

  @override
  String get searchPodcasts => 'Podcasts zoeken';

  @override
  String get podcastName => 'Naam van podcast';

  @override
  String get podcastSearchHint =>
      'Bijvoorbeeld: technologie, geschiedenis of podcastnaam…';

  @override
  String get searchCountry => 'Zoekland';

  @override
  String get browsePodcastCountries => 'Bladeren op land';

  @override
  String get podcastCountries => 'Podcastlanden';

  @override
  String get podcastCategory => 'Podcastcategorie';

  @override
  String get browsePodcastCategories => 'Categorieën bekijken';

  @override
  String get selectedPodcastCategory => 'Geselecteerde categorie';

  @override
  String get selectedRecently => 'recent gekozen';

  @override
  String get podcastCategories => 'Podcastcategorieën';

  @override
  String get countryItaly => 'Italië';

  @override
  String get countryUnitedStatesEnglish => 'Verenigde Staten / Engels';

  @override
  String get countryUnitedKingdom => 'Verenigd Koninkrijk';

  @override
  String get countrySpain => 'Spanje';

  @override
  String get countryFrance => 'Frankrijk';

  @override
  String get searchInProgress => 'Bezig met zoeken…';

  @override
  String get newsReadArticles => 'Artikelen lezen';

  @override
  String get weatherRecentCities => 'Recente steden';

  @override
  String podcastResultsFound(int count) {
    return '$count podcasts gevonden';
  }

  @override
  String podcastSearchError(Object error) {
    return 'Fout bij zoeken naar podcasts: $error';
  }

  @override
  String subscribedTo(String title) {
    return 'Geabonneerd op $title';
  }

  @override
  String subscriptionError(Object error) {
    return 'Fout bij abonneren: $error';
  }

  @override
  String podcastSubscriptionError(Object error) {
    return 'Fout bij podcastabonnement: $error';
  }

  @override
  String get searchResults => 'Zoekresultaten';

  @override
  String get podcastInfo => 'Podcastinformatie';

  @override
  String get podcastQuickSubscribe => 'Snel abonneren';

  @override
  String get subscribe => 'Abonneren';

  @override
  String get openPodcast => 'Podcast openen';

  @override
  String get viewEpisodes => 'Afleveringen bekijken';

  @override
  String get podcastAuthor => 'Auteur';

  @override
  String get noPodcastDescription => 'Geen beschrijving beschikbaar.';

  @override
  String get noPodcastResults => 'Geen podcasts gevonden.';

  @override
  String get loadingPodcastInfo => 'Podcastinformatie laden';

  @override
  String get podcastArtwork => 'Podcastafbeelding';

  @override
  String get addFeedUrlManually => 'RSS-feedadres handmatig toevoegen';

  @override
  String get podcastFeedUrl => 'URL van podcast-RSS-feed';

  @override
  String get subscribeFromUrl => 'Abonneren via URL';

  @override
  String get subscribedPodcasts => 'Geabonneerde podcasts';

  @override
  String get noSubscribedPodcasts =>
      'Geen podcastabonnementen. Zoek een podcast en tik op een resultaat om je te abonneren.';

  @override
  String get localAudioFiles => 'Lokale audiobestanden';

  @override
  String get noLocalAudioFiles => 'Geen lokale audiobestanden gevonden.';

  @override
  String get importAudioFromITunes => 'Lokale audiobestanden importeren';

  @override
  String localAudioFilesFound(int count) {
    return 'Lokale audiobestanden gevonden: $count';
  }

  @override
  String get importPodcastsFromFile => 'Podcasts importeren uit bestand';

  @override
  String get exportPodcastsToFile => 'Podcasts exporteren naar OPML-bestand';

  @override
  String podcastImportComplete(int count) {
    return 'Geïmporteerde podcasts: $count';
  }

  @override
  String podcastImportError(Object error) {
    return 'Fout bij importeren van podcasts: $error';
  }

  @override
  String get podcastInvalidOpmlFile =>
      'Ongeldig bestand. Kies een OPML- of XML-bestand.';

  @override
  String get podcastExportComplete => 'Podcasts geëxporteerd';

  @override
  String podcastExportError(Object error) {
    return 'Fout bij exporteren van podcasts: $error';
  }

  @override
  String get loadingEpisodes => 'Afleveringen laden';

  @override
  String get noAudioEpisodesFound =>
      'Geen audioafleveringen in de feed gevonden.';

  @override
  String get episodes => 'Afleveringen';

  @override
  String get episodeActions => 'Acties voor aflevering';

  @override
  String downloaded(String path) {
    return 'Gedownload: $path';
  }

  @override
  String episodeError(Object error) {
    return 'Fout bij aflevering: $error';
  }

  @override
  String get play => 'Afspelen';

  @override
  String get pause => 'Pauzeren';

  @override
  String get rewind15s => '15 seconden terug';

  @override
  String get forward15s => '15 seconden vooruit';

  @override
  String get stop => 'Stoppen';

  @override
  String get back => 'Terug';

  @override
  String get goToHome => 'Naar startscherm';

  @override
  String get episodePlayer => 'Afleveringsspeler';

  @override
  String nowPlayingTitle(String title) {
    return 'Wordt afgespeeld: $title';
  }

  @override
  String get loadingEpisodeAudio => 'Audio van aflevering laden';

  @override
  String get playbackPosition => 'Positie';

  @override
  String playbackPositionValue(String position, String duration) {
    return '$position van $duration';
  }

  @override
  String get adjustVolume => 'Volume aanpassen';

  @override
  String volumeValue(int percentage) {
    return 'Volume: $percentage%';
  }

  @override
  String get download => 'Downloaden';

  @override
  String get searchWikipedia => 'Zoeken op Wikipedia';

  @override
  String get wikipediaLanguage => 'Wikipedia-taal';

  @override
  String get search => 'Zoeken';

  @override
  String get wikipediaSearch => 'Zoeken op Wikipedia';

  @override
  String get wikipediaImporting => 'Wikipedia importeren';

  @override
  String get noWikipediaResults => 'Geen resultaten gevonden op Wikipedia';

  @override
  String get wikipediaImportMode => 'Importmodus';

  @override
  String get wikipediaImportWholeArticle => 'Hele artikel';

  @override
  String get documents => 'Documenten';

  @override
  String get documentsHint => 'Documentenbibliotheek openen';

  @override
  String get documentLibrary => 'Documentenbibliotheek';

  @override
  String get addToLibrary => 'Aan bibliotheek toevoegen';

  @override
  String get documentImportSelectionMode =>
      'Wil je één of meerdere documenten selecteren?';

  @override
  String get documentImportSingle => 'Eén document';

  @override
  String get documentImportMultiple => 'Meerdere documenten';

  @override
  String get noDocuments => 'Geen documenten. Voeg een bestand toe.';

  @override
  String get noDocumentsInLibrary => 'Geen documenten in de bibliotheek.';

  @override
  String get documentAdded => 'Document toegevoegd';

  @override
  String get documentsAdded => 'Documenten toegevoegd';

  @override
  String get importDocumentsFromITunes =>
      'Documenten importeren uit iTunes / Apple-apparaten';

  @override
  String sharedDocumentsImportComplete(int count) {
    return 'Documenten geïmporteerd uit iTunes / Apple-apparaten: $count';
  }

  @override
  String libraryLoadError(Object error) {
    return 'Fout bij laden van bibliotheek: $error';
  }

  @override
  String fileOpenError(Object error) {
    return 'Fout bij openen van bestand: $error';
  }

  @override
  String get filePathUnavailable => 'Bestandspad niet beschikbaar.';

  @override
  String fileInaccessible(String name) {
    return 'Bestand niet toegankelijk: $name';
  }

  @override
  String documentAddError(Object error) {
    return 'Fout bij toevoegen van document: $error';
  }

  @override
  String documentRemoveError(Object error) {
    return 'Fout bij verwijderen: $error';
  }

  @override
  String get noExportableTextFound => 'Geen exporteerbare tekst gevonden.';

  @override
  String get modifiedDocumentNoExportableText =>
      'Het gewijzigde document bevat geen exporteerbare tekst.';

  @override
  String get documentRemoved => 'Document verwijderd';

  @override
  String get folderRemoved => 'Map verwijderd';

  @override
  String get removeFolder => 'Map verwijderen';

  @override
  String get removeDocument => 'Document verwijderen';

  @override
  String get writeNewDocument => 'Nieuw document schrijven';

  @override
  String get addDocumentToLibraryHint =>
      'Document toevoegen aan de bibliotheek. Blader door de bestanden op je apparaat en voeg ze toe.';

  @override
  String get documentTypeLabel => 'Document';

  @override
  String get documentPosition => 'Documentpositie';

  @override
  String get documentRemainingLessThanOneMinute =>
      'minder dan 1 minuut resterend';

  @override
  String documentRemainingMinutes(int minutes) {
    return 'nog ongeveer $minutes minuten';
  }

  @override
  String documentRemainingHours(int hours) {
    return 'nog ongeveer $hours uur';
  }

  @override
  String documentRemainingHoursMinutes(int hours, int minutes) {
    return 'nog ongeveer $hours uur en $minutes minuten';
  }

  @override
  String get folderTypeLabel => 'Map';

  @override
  String documentAddedOn(String date) {
    return 'toegevoegd op $date';
  }

  @override
  String documentTypeDescription(String extension) {
    return 'type $extension';
  }

  @override
  String get openFolderHint => 'Dubbeltik om de map te openen';

  @override
  String get openDocumentHint =>
      'Dubbeltik om het document te openen en te lezen';

  @override
  String removeItem(String name) {
    return '$name verwijderen';
  }

  @override
  String get removePodcast => 'Podcast verwijderen';

  @override
  String get podcastRemoved => 'Podcast verwijderd';

  @override
  String get documentPickerError => 'Fout bij openen van bestand';

  @override
  String get readDocument => 'Document lezen';

  @override
  String get documentReaderTitle => 'Documentlezer';

  @override
  String get documentReaderEditHint =>
      'Tik op een alinea om deze te bewerken. Veeg omhoog of omlaag om een bladwijzer toe te voegen.';

  @override
  String get goToDocumentStart => 'Ga naar het begin van het document';

  @override
  String get goToDocumentEnd => 'Ga naar het einde van het document';

  @override
  String get documentParagraphSelectionStartAction => 'Alineaselectie starten';

  @override
  String get documentParagraphSelectionTapHint =>
      'Selectiemodus actief. Dubbeltik om deze alinea te selecteren of de selectie op te heffen.';

  @override
  String get documentParagraphSelectionStarted =>
      'Selectiemodus actief. Alinea geselecteerd. Dubbeltik op andere alinea’s om ze te selecteren.';

  @override
  String documentParagraphSelectedAnnouncement(int count) {
    return 'Alinea geselecteerd. Totaal geselecteerd: $count.';
  }

  @override
  String documentParagraphDeselectedAnnouncement(int count) {
    return 'Alineaselectie opgeheven. Totaal geselecteerd: $count.';
  }

  @override
  String documentParagraphSelectionCount(int count) {
    return 'Geselecteerd: $count';
  }

  @override
  String get documentDeleteSelectedParagraphs =>
      'Geselecteerde alinea’s verwijderen';

  @override
  String documentDeleteSelectedParagraphsConfirmation(int count) {
    return 'Geselecteerde alinea’s verwijderen? Totaal: $count.';
  }

  @override
  String documentSelectedParagraphsDeleted(int count) {
    return 'Verwijderde alinea’s: $count.';
  }

  @override
  String get documentExitParagraphSelection => 'Alineaselectie afsluiten';

  @override
  String get documentParagraphSelectionExited => 'Selectiemodus uitgeschakeld.';

  @override
  String get documentBookmarkHintSet =>
      'Veeg omhoog of omlaag om een bladwijzer in te stellen.';

  @override
  String get documentEditParagraphActionHint =>
      'Dubbeltik om deze alinea te bewerken.';

  @override
  String get documentBookmarkHintReplace =>
      'Veeg omhoog of omlaag om de bestaande bladwijzer te verwijderen of te vervangen door deze alinea.';

  @override
  String get documentSetBookmarkAction => 'Nieuwe bladwijzer toevoegen';

  @override
  String get documentRemoveBookmarkAction => 'Bladwijzer verwijderen';

  @override
  String get documentReplaceBookmarkAction => 'Bladwijzer vervangen';

  @override
  String get searchInDocument => 'Zoeken in document';

  @override
  String get documentIndex => 'Inhoudsopgave';

  @override
  String get documentSearchFieldLabel => 'Zoektekst';

  @override
  String get documentSearchFieldHint => 'Woord of zinsdeel zoeken';

  @override
  String get documentSearchEmptyQuery => 'Voer een zoektekst in.';

  @override
  String get documentSearchResultsTitle => 'Zoekresultaten in document';

  @override
  String noDocumentSearchResults(String query) {
    return 'Geen resultaten gevonden voor $query.';
  }

  @override
  String documentSearchResultParagraph(int number) {
    return 'Alinea $number';
  }

  @override
  String get edit => 'Bewerken';

  @override
  String get save => 'Opslaan';

  @override
  String get cancel => 'Annuleren';

  @override
  String get settingsReadingEngine => 'Voorleesengine';

  @override
  String get settingsEdgeTtsQuality => 'Edge TTS (hoge kwaliteit, online)';

  @override
  String get settingsSystemVoices => 'Systeemstemmen (VoiceOver / Google)';

  @override
  String get settingsNoSystemVoices => 'Geen systeemstemmen beschikbaar.';

  @override
  String get settingsDefaultVoiceHint => 'Standaardstem';

  @override
  String get settingsDefaultVoice => 'Standaard';

  @override
  String get settingsVoiceSpeed => 'Snelheid: ';

  @override
  String get settingsVoicePitch => 'Toonhoogte: ';

  @override
  String get settingsVoiceSpeedLabel => 'Voorleessnelheid';

  @override
  String get settingsVoicePitchLabel => 'Toonhoogte';

  @override
  String get settingsTestVoice => 'Stem testen';

  @override
  String get settingsTestingVoice => 'Afspelen…';

  @override
  String get settingsVoiceTestText =>
      'Dit is een test van de geselecteerde stem.';

  @override
  String settingsVoiceTestError(Object error) {
    return 'Fout bij stemtest: $error';
  }

  @override
  String settingsVoiceSaveError(Object error) {
    return 'Fout bij opslaan van TTS-stem: $error';
  }

  @override
  String get settingsUnsavedTitle => 'Niet-opgeslagen wijzigingen';

  @override
  String get settingsUnsavedMessage =>
      'Wil je de wijzigingen opslaan voordat je de instellingen verlaat?';

  @override
  String get settingsExitWithoutSaving => 'Afsluiten zonder op te slaan';

  @override
  String get settingsSystemLanguage => 'Systeemtaal';

  @override
  String get settingsSystemVoice => 'Systeemstem';

  @override
  String get settingsAutoBookmark => 'Automatisch hervatten';

  @override
  String get settingsDocumentBookmarkHint =>
      'Lees documenten verder waar je was gebleven.';

  @override
  String get manageDocumentBookmarks => 'Bladwijzers van documenten beheren';

  @override
  String get settingsLandscapeVideoHint =>
      'Toon video\'s op volledig scherm in liggende stand.';

  @override
  String get settingsPodcastMediaSpeedHint =>
      'Toon de afspeelsnelheidsregeling voor mediabestanden.';

  @override
  String get settingsAutoBookmarkHint =>
      'Documenten, podcasts en media hervatten waar je bent gebleven.';

  @override
  String get settingsDocumentSliderStep =>
      'Stapgrootte van document-schuifregelaar';

  @override
  String get settingsDocumentSliderStepHint =>
      'Bepaalt hoeveel de positieschuifregelaar van het document opschuift wanneer je omhoog of omlaag veegt.';

  @override
  String get settingsReadingSleepTimer => 'Slaaptimer voor voorlezen';

  @override
  String get settingsReadingSleepTimerOff => 'Uit';

  @override
  String settingsReadingSleepTimerMinutes(int minutes) {
    return '$minutes minuten';
  }

  @override
  String get settingsReadingSleepTimerHint =>
      'Stopt het voorlezen van het huidige document automatisch na de gekozen tijd en bewaart de positie. Het aftellen begint opnieuw wanneer je een document laat voorlezen.';

  @override
  String get documentReadingSleepTimerStopped =>
      'Slaaptimer: voorlezen gestopt en positie opgeslagen.';

  @override
  String get settingsSeekStep => 'Stap voor terug- en vooruitspoelen bij media';

  @override
  String get aiChatIntro => 'Ik ben Sonarpad AI. Waarmee kan ik je helpen?';

  @override
  String get meteoTitle => 'Weer';

  @override
  String get weatherCity => 'Stad';

  @override
  String get weatherCityHint => 'Bijvoorbeeld: Amsterdam';

  @override
  String get weatherCityNotFound => 'Stad niet gevonden';

  @override
  String get weatherSearchError => 'Fout tijdens het zoeken';

  @override
  String get weatherToday => 'Vandaag';

  @override
  String get weatherCurrentSituation => 'Huidige situatie';

  @override
  String get weatherTomorrow => 'Morgen';

  @override
  String get weatherChooseDay => 'Dag kiezen';

  @override
  String get tvRecordingChooseDay => 'Dag kiezen';

  @override
  String get weatherCurrentTemperature => 'Huidige temperatuur';

  @override
  String get weatherMaxTemperature => 'Maximumtemperatuur';

  @override
  String get weatherMinTemperature => 'Minimumtemperatuur';

  @override
  String get weatherPrecipitation => 'Neerslag';

  @override
  String get weatherPrecipitationProbability => 'Kans op neerslag';

  @override
  String get weatherWind => 'Wind';

  @override
  String get weatherRelativeHumidity => 'Relatieve luchtvochtigheid';

  @override
  String get settingsSecretCode => 'Sonarpad-code voor extra functies';

  @override
  String get settingsRequestCode => 'Code aanvragen bij de maker';

  @override
  String get settingsPasteCode => 'Code plakken';

  @override
  String get settingsCancel => 'Annuleren';

  @override
  String get settingsSend => 'Verzenden';

  @override
  String get settingsFillFieldsCode =>
      'Vul alle velden in om een code aan te vragen.';

  @override
  String get settingsName => 'Voornaam';

  @override
  String get settingsSurname => 'Achternaam';

  @override
  String get settingsEmail => 'E-mail';

  @override
  String get settingsOperatingSystem => 'Besturingssysteem';

  @override
  String settingsCodeRequestBody(
    String name,
    String surname,
    String email,
    String os,
  ) {
    return 'Voornaam: $name; Achternaam: $surname; E-mail: $email; Besturingssysteem: $os';
  }

  @override
  String get settingsNameOptional => 'Naam (optioneel)';

  @override
  String get settingsMessageOptional => 'Bericht (optioneel)';

  @override
  String get settingsVerifyCodeAndSave => 'Code controleren en opslaan…';

  @override
  String get settingsViewSysLog => 'Systeemlogboek bekijken';

  @override
  String settingsMailOpenError(Object error) {
    return 'Fout bij openen van e-mail: $error';
  }

  @override
  String get ok => 'OK';

  @override
  String get yes => 'Ja';

  @override
  String get no => 'Nee';

  @override
  String get invia => 'Verzenden';

  @override
  String get saveArticle => 'Artikel opslaan';

  @override
  String get shareArticle => 'Artikel delen';

  @override
  String get shareArticleAsTxt => 'Artikel delen als TXT';

  @override
  String get articleSavedSuccess => 'Artikel opgeslagen bij Documenten';

  @override
  String get annulla => 'Annuleren';

  @override
  String get compilaTuttiICampiPerRichiedereIlCodice =>
      'Vul alle velden in om een code aan te vragen.';

  @override
  String get selectFolder => 'Map selecteren';

  @override
  String get shareOriginalFile => 'Origineel bestand delen';

  @override
  String get exportDocument => 'Document exporteren';

  @override
  String get exportFolderZip => 'Map als ZIP exporteren';

  @override
  String get exportFormatPrompt =>
      'In welk formaat wil je het document exporteren?';

  @override
  String get textFormat => 'Tekst (.txt)';

  @override
  String get pdfFormat => 'PDF (.pdf)';

  @override
  String get docxFormat => 'DOCX (.docx)';

  @override
  String get epubFormat => 'EPUB (.epub)';

  @override
  String get exportError => 'Exportfout';

  @override
  String get newFolder => 'Nieuwe map';

  @override
  String get folderNameHint => 'Mapnaam';

  @override
  String get create => 'Aanmaken';

  @override
  String get createNewFolder => 'Nieuwe map maken';

  @override
  String get importExternalSources => 'Importeren uit externe bronnen';

  @override
  String get importExternalSourcesTitle => 'Externe bronnen';

  @override
  String get importFromDropbox => 'Documenten uit Dropbox importeren';

  @override
  String get importFromProjectGutenberg => 'Importeren uit Project Gutenberg';

  @override
  String get projectGutenbergImportUnavailable =>
      'Importeren vanuit Project Gutenberg is nog niet beschikbaar.';

  @override
  String get importFromInternetArchive => 'Importeren uit Internet Archive';

  @override
  String get internetArchiveTitle => 'Internet Archive';

  @override
  String get internetArchiveSearchLabel => 'Audio zoeken';

  @override
  String get internetArchiveSourceLabel => 'Bron';

  @override
  String get internetArchiveOldTimeRadio => 'Oude radioprogramma’s';

  @override
  String get internetArchiveSpeeches => 'Historische toespraken';

  @override
  String get internetArchiveLiveMusic => 'Live Music Archive';

  @override
  String get internetArchiveNoItemsFound => 'Geen audio-items gevonden.';

  @override
  String get saveAudioInDocuments => 'Audio opslaan in Documenten';

  @override
  String get audioSavedInDocuments => 'Audio opgeslagen in Documenten.';

  @override
  String get noAudioTracksAvailable => 'Geen audiotracks beschikbaar.';

  @override
  String get importFromLibriVox => 'Importeren uit LibriVox';

  @override
  String get gutenbergSearchLabel => 'Boek of auteur zoeken';

  @override
  String get sourceLanguageLabel => 'Taal';

  @override
  String get noGutenbergBooksFound => 'Geen boeken gevonden.';

  @override
  String get loadMore => 'Meer laden';

  @override
  String sourceLanguageValue(String language) {
    return 'Taal: $language';
  }

  @override
  String get gutenbergImportAndRead => 'Importeren en lezen';

  @override
  String get gutenbergImporting => 'Importeren…';

  @override
  String get librivoxSearchLabel => 'Luisterboek zoeken';

  @override
  String get noLibrivoxAudiobooksFound => 'Geen luisterboeken gevonden.';

  @override
  String get librivoxAudiobookSaved => 'Luisterboek opgeslagen in Documenten.';

  @override
  String get librivoxSaveAudiobook => 'Luisterboek opslaan in Documenten';

  @override
  String get librivoxSaving => 'Opslaan…';

  @override
  String get librivoxNoAudioTracks => 'Geen audiotracks beschikbaar.';

  @override
  String get librivoxNotTextExportable =>
      'LibriVox-luisterboeken kunnen niet als tekst worden geëxporteerd.';

  @override
  String sourceDurationValue(String duration) {
    return 'Duur: $duration';
  }

  @override
  String get importFromPoetryDb => 'Importeren uit PoetryDB';

  @override
  String get poetryDbSearchLabel => 'Gedicht zoeken';

  @override
  String get poetryDbSearchBy => 'Zoeken op';

  @override
  String get poetryDbSearchByTitle => 'Titel';

  @override
  String get poetryDbSearchByAuthor => 'Auteur';

  @override
  String get poetryDbNoPoemsFound => 'Geen gedichten gevonden.';

  @override
  String poetryDbLineCount(int count) {
    return '$count regels';
  }

  @override
  String get moveDocument => 'Document verplaatsen';

  @override
  String get documentMoved => 'Verplaatst';

  @override
  String get outOfFolder => 'Buiten map';

  @override
  String get moveToAnotherFolder => 'Naar een andere map verplaatsen…';

  @override
  String get ttsError => 'TTS-fout';

  @override
  String get editParagraph => 'Alinea bewerken';

  @override
  String get editParagraphTextField => 'Tekstveld om alinea te bewerken';

  @override
  String get editParagraphHint => 'Bewerk de alineatekst';

  @override
  String get applyAndSave => 'Toepassen en opslaan';

  @override
  String get textEditedAndSaved =>
      'Tekst bewerkt en opgeslagen in het huidige document.';

  @override
  String get saveError => 'Fout bij opslaan';

  @override
  String get docSavedInLibrary => 'Document opgeslagen in bibliotheek';

  @override
  String get saveInLibrary => 'Opslaan in bibliotheek';

  @override
  String get documentTextLabel => 'Documenttekst';

  @override
  String get modifiedInSonarpad => 'Gewijzigd in Sonarpad';

  @override
  String get noTextAvailableForDocument =>
      'Geen tekst beschikbaar voor dit document.';

  @override
  String bookmarkSet(int index) {
    return 'Bladwijzer ingesteld bij alinea $index.';
  }

  @override
  String get bookmarkRemoved => 'Bladwijzer verwijderd.';

  @override
  String get docEmpty => 'Document is leeg';

  @override
  String get docSavedSuccessfully => 'Document opgeslagen!';

  @override
  String get writeDocument => 'Document schrijven';

  @override
  String get documentTitleOptional => 'Titel (optioneel)';

  @override
  String get documentTitleHint => 'Bijvoorbeeld: boodschappenlijst';

  @override
  String get documentTextField => 'Documenttekst';

  @override
  String get documentTextHint => 'Begin hier te schrijven…';

  @override
  String get newDocumentDefaultName => 'Nieuw_document';

  @override
  String get saving => 'Opslaan…';

  @override
  String get saveDocument => 'Document opslaan';

  @override
  String get addRssSource => 'RSS-bron toevoegen';

  @override
  String get add => 'Toevoegen';

  @override
  String get errorPrefix => 'Fout';

  @override
  String versionBuild(String version, String buildNumber) {
    return 'Versie $version (build $buildNumber)';
  }

  @override
  String get whatIsNew => 'Wat is er nieuw';

  @override
  String whatIsNewInVersion(String version) {
    return 'Nieuw in versie $version';
  }

  @override
  String changelogLoadError(Object error) {
    return 'Fout bij laden van de wijzigingen: $error';
  }

  @override
  String get visitSonarpadSite => 'Bezoek de Sonarpad-website';

  @override
  String visitSonarpadSiteWithUrl(String url) {
    return 'Bezoek de Sonarpad-website: $url';
  }

  @override
  String get nowPlaying => 'Wordt afgespeeld';

  @override
  String openImportedDocument(String name) {
    return 'Wil je ‘$name’ openen?';
  }

  @override
  String get fileImported => 'Bestand geïmporteerd';

  @override
  String importZipError(Object error) {
    return 'Fout bij importeren van ZIP: $error';
  }

  @override
  String get dropboxLoginPrompt =>
      'Meld je aan bij Dropbox om je documenten te importeren.';

  @override
  String get loginToDropbox => 'Aanmelden bij Dropbox';

  @override
  String get logoutFromDropbox => 'Uitloggen';

  @override
  String get dropboxLoginFailed => 'Aanmelden mislukt of geannuleerd';

  @override
  String dropboxLoadFolderError(Object error) {
    return 'Fout bij laden van map: $error';
  }

  @override
  String dropboxImportError(Object error) {
    return 'Fout bij importeren: $error';
  }

  @override
  String get retry => 'Opnieuw proberen';

  @override
  String get goBack => 'Terug';

  @override
  String get noSupportedFilesInFolder =>
      'Geen ondersteunde bestanden in deze map.';

  @override
  String get articleNotFound => 'Artikel niet gevonden.';

  @override
  String get errorOpening => 'Fout bij openen';

  @override
  String get recentSearches => 'Recente zoekopdrachten';

  @override
  String get recentArticles => 'Recente artikelen';

  @override
  String get clearHistory => 'Geschiedenis wissen';

  @override
  String get confirmClearHistory =>
      'Weet je zeker dat je alle recente zoekopdrachten wilt wissen?';

  @override
  String get clear => 'Wissen';

  @override
  String get noRecentSearches => 'Geen recente zoekopdrachten.';

  @override
  String get logCopiedToClipboard => 'Logboek gekopieerd naar klembord';

  @override
  String get logCleared => 'Logboek gewist';

  @override
  String get parafarmacoDetailReadyAnnouncement =>
      'Productinformatie geladen. Veeg naar rechts om de onderdelen te kiezen.';

  @override
  String get systemLog => 'Systeemlogboek';

  @override
  String get clearSystemLog => 'Logboek wissen';

  @override
  String get copySystemLog => 'Logboek kopiëren';

  @override
  String get sendLogToDeveloper => 'Rapport verzenden';

  @override
  String get developerLogNameOptional => 'Naam (optioneel)';

  @override
  String get developerLogSend => 'Verzenden';

  @override
  String get developerLogSending => 'Rapport verzenden…';

  @override
  String get developerLogSent => 'Rapport naar de ontwikkelaar verzonden.';

  @override
  String get developerLogSendFailed =>
      'Rapport kon niet worden verzonden. Probeer het later opnieuw.';

  @override
  String get donateWithPaypal => 'Doneren met PayPal';

  @override
  String get bankTransferTitle => 'Bankoverschrijving';

  @override
  String get enableVideo => 'Video inschakelen';

  @override
  String get calendar => 'Kalender';

  @override
  String get calendarHint =>
      'Bekijk kalender, feestdagen, heilige van de dag en herinneringen';

  @override
  String get saintOfTheDay => 'Heilige van de dag';

  @override
  String get quoteOfTheDay => 'Citaat van de dag';

  @override
  String get reminders => 'Herinneringen';

  @override
  String get addReminder => 'Herinnering toevoegen';

  @override
  String get removeReminder => 'Herinnering verwijderen';

  @override
  String get noReminders => 'Geen herinneringen';

  @override
  String get writeReminder => 'Schrijf hier je herinnering…';

  @override
  String get saveReminder => 'Opslaan';

  @override
  String get cancelReminder => 'Annuleren';

  @override
  String get backToToday => 'Terug naar vandaag';

  @override
  String get calendarToday => 'Vandaag';

  @override
  String get calendarTomorrow => 'Morgen';

  @override
  String get calendarYesterday => 'Gisteren';

  @override
  String get share => 'Delen';

  @override
  String get shareCalendarDayOptions => 'Deelopties';

  @override
  String get shareCalendarDayOnly => 'Alleen de dag delen';

  @override
  String get shareCalendarDayWithReminder => 'Dag en herinnering delen';

  @override
  String get listenToAll => 'Alles beluisteren';

  @override
  String reminderSaved(int count) {
    return '$count herinneringen';
  }

  @override
  String get audiodescriptionTitle => 'Audiodescripties';

  @override
  String get audiodescriptionRecent => 'Recent';

  @override
  String get audiodescriptionAll => 'Alle audiodescripties';

  @override
  String get audiodescriptionFilm => 'Films';

  @override
  String get audiodescriptionSearch => 'Zoeken naar audiodescripties van Rai';

  @override
  String get audiodescriptionLoading => 'Laden…';

  @override
  String get audiodescriptionError => 'Fout bij laden van catalogus';

  @override
  String get audiodescriptionEmpty => 'Geen items gevonden';

  @override
  String get radio => 'Radio';

  @override
  String get radioHint =>
      'Radiozenders zoeken, streams beluisteren en favorieten beheren';

  @override
  String get radioTitle => 'Radiozenders van over de hele wereld';

  @override
  String get radioFavoritesButton => 'Favoriete radiozenders';

  @override
  String get radioNoFavorites => 'Geen favoriete radiozenders.';

  @override
  String get radioSearchText => 'Radiozenders zoeken';

  @override
  String get radioSearchHint => 'Naam van radiozender of stad…';

  @override
  String get radioLanguage => 'Taal';

  @override
  String get radioBrowseBy => 'Bladeren op';

  @override
  String get radioBrowseByLanguage => 'Bladeren op taal';

  @override
  String get radioBrowseByCountry => 'Bladeren op land';

  @override
  String get radioCountry => 'Land';

  @override
  String get radioGenre => 'Genre';

  @override
  String get radioActiveFilters => 'Actieve filters';

  @override
  String get radioResetFilters => 'Filters herstellen';

  @override
  String get radioFiltersReset => 'Filters hersteld.';

  @override
  String get radioCity => 'Stad';

  @override
  String get radioSearch => 'Zoeken';

  @override
  String get radioSearching => 'Radiozenders laden…';

  @override
  String get radioSearchResults => 'Radioresultaten';

  @override
  String get radioNoResults => 'Geen radiozenders gevonden.';

  @override
  String radioResultsFound(int count) {
    return '$count radiostations gevonden';
  }

  @override
  String radioSearchError(Object error) {
    return 'Fout bij zoeken naar radiozenders: $error';
  }

  @override
  String radioNowPlaying(String name) {
    return '$name wordt afgespeeld';
  }

  @override
  String radioPlayError(Object error) {
    return 'Fout in radiostream: $error';
  }

  @override
  String get radioAddFavorite => 'Toevoegen aan favorieten';

  @override
  String get radioRemoveFavorite => 'Verwijderen uit favorieten';

  @override
  String radioFavoriteAdded(String name) {
    return '$name toegevoegd aan favorieten.';
  }

  @override
  String radioFavoriteRemoved(String name) {
    return '$name verwijderd uit favorieten.';
  }

  @override
  String get tvSearchFieldLabel => 'Tv-zenders zoeken';

  @override
  String get tvSearchFieldHint => 'Kanaalnaam…';

  @override
  String get tvSearchButton => 'Zoeken';

  @override
  String get tvSearchResults => 'Resultaten voor tv-zenders';

  @override
  String get tvSearchEmptyQuery => 'Voer de naam van een tv-zender in.';

  @override
  String tvSearchNoResults(String query) {
    return 'Geen tv-zenders gevonden voor $query.';
  }

  @override
  String get tvOpenChannelHint => 'Tik om de tv-zender af te spelen';

  @override
  String tvNowOnAir(String title) {
    return 'Nu op tv: $title';
  }

  @override
  String get radioAddCommunity =>
      'Radiozender toevoegen aan de Sonarpad-gemeenschap';

  @override
  String get radioAddName => 'Naam van radiozender';

  @override
  String get radioAddUrl => 'Streamadres';

  @override
  String get radioAddSubmit => 'Controleren en toevoegen';

  @override
  String get radioAddMissingFields =>
      'Voer de naam en het streamadres van de radiozender in.';

  @override
  String get radioCommunityAdded =>
      'Radiozender toegevoegd aan de Sonarpad-gemeenschap.';

  @override
  String radioCommunityAddError(Object error) {
    return 'Fout bij toevoegen van radiozender: $error';
  }

  @override
  String get radioPlay => 'Afspelen';

  @override
  String get tvPreviousChannel => 'Vorige zender';

  @override
  String get tvNextChannel => 'Volgende zender';

  @override
  String get tvPlayLive => 'Live-uitzending afspelen';

  @override
  String get playAndRecord => 'Afspelen en opnemen';

  @override
  String get startRecording => 'Opname starten';

  @override
  String get pauseRecording => 'Opname pauzeren';

  @override
  String get resumeRecording => 'Opname hervatten';

  @override
  String get stopRecording => 'Opname stoppen';

  @override
  String get recordings => 'Opnamen';

  @override
  String get recordingInProgressStatus => 'Opname bezig';

  @override
  String get scheduledRecordingInProgressStatus =>
      'Geplande opname wordt uitgevoerd';

  @override
  String scheduledRecordingPendingStatus(Object dateTime) {
    return 'Gepland voor $dateTime';
  }

  @override
  String recordingCannotOpenBeforeScheduledStart(Object dateTime) {
    return 'Deze opname is nog niet begonnen. De opname begint op $dateTime.';
  }

  @override
  String get recordingCannotOpenWhileInProgress =>
      'Deze opname kan niet worden geopend omdat ze nog bezig is.';

  @override
  String get blindLibrarySearchCatalog => 'In de catalogus zoeken';

  @override
  String get selectRecordings => 'Opnamen selecteren';

  @override
  String get selectAll => 'Alles selecteren';

  @override
  String get deselectAll => 'Alles deselecteren';

  @override
  String selectionActionCount(String action, int count) {
    return '$action ($count)';
  }

  @override
  String deleteRecordingsConfirmation(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count opnamen definitief verwijderen?',
      one: 'Eén opname definitief verwijderen?',
    );
    return '$_temp0';
  }

  @override
  String get recordingDeleted => 'Opname verwijderd.';

  @override
  String get recordingsDeleted => 'Opnamen verwijderd.';

  @override
  String get noRecordings => 'Geen opnamen.';

  @override
  String get recordingStarted => 'Opname gestart.';

  @override
  String recordingSaved(Object path) {
    return 'Opname opgeslagen: $path';
  }

  @override
  String recordingError(Object error) {
    return 'Opnamefout: $error';
  }

  @override
  String get routeTitle => 'Routes';

  @override
  String get routeFrom => 'Van';

  @override
  String get routeTo => 'Naar';

  @override
  String get routeCountry => 'Land';

  @override
  String get routeCountryItaly => 'Italië';

  @override
  String get routeCountryFrance => 'Frankrijk';

  @override
  String get routeCountrySpain => 'Spanje';

  @override
  String get routeCountryCzechRepublic => 'Tsjechië';

  @override
  String get routeVehicle => 'Vervoermiddel';

  @override
  String get routeType => 'Type';

  @override
  String get routeIncludeMunicipalities => 'Doorkruiste gemeenten opnemen';

  @override
  String get routeWalking => 'Lopen';

  @override
  String get routeCycling => 'Fietsen';

  @override
  String get routeDriving => 'Auto';

  @override
  String get routeWheelchair => 'Rolstoel';

  @override
  String get routeFastest => 'Snelste';

  @override
  String get routeShortest => 'Kortste';

  @override
  String get routeCalculate => 'Route berekenen';

  @override
  String get routeCalculating => 'Berekenen…';

  @override
  String get routeChooseFrom => 'Vertrekpunt kiezen';

  @override
  String get routeChooseTo => 'Bestemming kiezen';

  @override
  String get routeCancel => 'Annuleren';

  @override
  String get routeErrorMissingFields =>
      'Voer het vertrekpunt en de bestemming in';

  @override
  String get routeErrorFromNotFound => 'Geen resultaat voor het vertrekadres';

  @override
  String get routeErrorToNotFound => 'Geen resultaat voor het bestemmingsadres';

  @override
  String get routeResultsTitle => 'Beschikbare routes';

  @override
  String get routeDistance => 'Afstand';

  @override
  String get routeDuration => 'Reistijd';

  @override
  String get routeNavigation => 'Navigatiedetails';

  @override
  String get routeStartMunicipality => 'Vertrekgemeente';

  @override
  String get routeEnterMunicipality => 'Je komt in de gemeente';

  @override
  String routeError(Object error) {
    return 'Fout: $error';
  }

  @override
  String get radioLanguageIt => 'Italiaans';

  @override
  String get radioLanguageEn => 'Engels';

  @override
  String get radioLanguageDe => 'Duits';

  @override
  String get radioLanguageCountryCh => 'Zwitserland';

  @override
  String get radioLanguageEs => 'Spaans';

  @override
  String get radioLanguagePt => 'Portugees';

  @override
  String get radioLanguageSv => 'Zweeds';

  @override
  String get radioLanguageVi => 'Vietnamees';

  @override
  String get radioLanguageCs => 'Tsjechisch';

  @override
  String get radioLanguagePl => 'Pools';

  @override
  String get radioLanguageFr => 'Frans';

  @override
  String get radioLanguageSr => 'Servisch';

  @override
  String get radioLanguageUk => 'Oekraïens';

  @override
  String get radioLanguageHi => 'Hindi';

  @override
  String get radioLanguageLt => 'Litouws';

  @override
  String get radioLanguageRu => 'Russisch';

  @override
  String get radioLanguageZh => 'Chinees';

  @override
  String get radioCountryOptionIt => 'Italië';

  @override
  String get radioCountryOptionUs => 'Verenigde Staten';

  @override
  String get radioCountryOptionGb => 'Verenigd Koninkrijk';

  @override
  String get radioCountryOptionFr => 'Frankrijk';

  @override
  String get radioCountryOptionEs => 'Spanje';

  @override
  String get radioCountryOptionDe => 'Duitsland';

  @override
  String get radioCountryOptionCh => 'Zwitserland';

  @override
  String get radioCountryOptionAt => 'Oostenrijk';

  @override
  String get radioCountryOptionBe => 'België';

  @override
  String get radioCountryOptionNl => 'Nederland';

  @override
  String get radioCountryOptionPt => 'Portugal';

  @override
  String get radioCountryOptionBr => 'Brazilië';

  @override
  String get radioCountryOptionAr => 'Argentinië';

  @override
  String get radioCountryOptionMx => 'Mexico';

  @override
  String get radioCountryOptionCa => 'Canada';

  @override
  String get radioCountryOptionAu => 'Australië';

  @override
  String get radioCountryOptionIe => 'Ierland';

  @override
  String get radioCountryOptionSe => 'Zweden';

  @override
  String get radioCountryOptionPl => 'Polen';

  @override
  String get radioCountryOptionJp => 'Japan';

  @override
  String get radioGenreOptionAll => 'Alle genres';

  @override
  String get radioGenreOptionNews => 'Nieuws';

  @override
  String get radioGenreOptionMusic => 'Muziek';

  @override
  String get radioGenreOptionSport => 'Sport';

  @override
  String get radioGenreOptionTalk => 'Praatprogramma’s en analyses';

  @override
  String get radioGenreOptionPop => 'Pop';

  @override
  String get radioGenreOptionRock => 'Rock';

  @override
  String get radioGenreOptionClassical => 'Klassiek';

  @override
  String get radioGenreOptionJazz => 'Jazz';

  @override
  String get radioGenreOptionDance => 'Dance';

  @override
  String get radioGenreOptionBlues => 'Blues';

  @override
  String get radioGenreOptionCountry => 'Country';

  @override
  String get radioGenreOptionHiphop => 'Hiphop';

  @override
  String get radioGenreOptionElectronic => 'Elektronisch';

  @override
  String get radioGenreOptionLatin => 'Latijns-Amerikaans';

  @override
  String get radioGenreOptionReggae => 'Reggae';

  @override
  String get radioGenreOptionMetal => 'Metal';

  @override
  String get radioGenreOptionFolk => 'Folk';

  @override
  String get radioGenreOptionReligion => 'Religie';

  @override
  String get radioGenreOptionLocal => 'Lokaal';

  @override
  String get radioGenreOptionCulture => 'Cultuur';

  @override
  String get radioGenreOptionOldies => 'Jaren 70 / 80 / 90';

  @override
  String get radioGenreOptionKids => 'Kinderen';

  @override
  String get radioGenreOptionAmbient => 'Ambient';

  @override
  String get radioCommunityLanguageItalian => 'Italiaans';

  @override
  String get radioCommunityLanguageEnglish => 'Engels';

  @override
  String get radioCommunityLanguageSpanish => 'Spaans';

  @override
  String get radioCommunityLanguageFrench => 'Frans';

  @override
  String get radioCommunityLanguageGerman => 'Duits';

  @override
  String get radioCommunityLanguagePortuguese => 'Portugees';

  @override
  String get radioCommunityLanguageSwedish => 'Zweeds';

  @override
  String get radioCommunityLanguageVietnamese => 'Vietnamees';

  @override
  String get radioCommunityLanguageCzech => 'Tsjechisch';

  @override
  String get radioCommunityLanguagePolish => 'Pools';

  @override
  String get radioCommunityLanguageSerbian => 'Servisch';

  @override
  String get radioCommunityLanguageUkrainian => 'Oekraïens';

  @override
  String get radioCommunityLanguageLithuanian => 'Litouws';

  @override
  String get radioCommunityLanguageRussian => 'Russisch';

  @override
  String get radioCommunityLanguageChinese => 'Chinees';

  @override
  String get radioCommunityLanguageHindi => 'Hindi';

  @override
  String routeDistanceMeters(int meters) {
    return '$meters m';
  }

  @override
  String routeDistanceKilometers(String kilometers) {
    return '$kilometers km';
  }

  @override
  String routeDurationMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String routeDurationHoursMinutes(int hours, int minutes) {
    return '$hours u $minutes min';
  }

  @override
  String get cinemaTitle => 'Films in de bioscoop';

  @override
  String get cinemaNoMovies => 'Er zijn momenteel geen films gevonden.';

  @override
  String get cinemaError => 'Fout bij het laden van films.';

  @override
  String cinemaReleased(String date) {
    return 'Uitgebracht op: $date';
  }

  @override
  String get cinemaOverviewLabel => 'Overzicht:';

  @override
  String get cinemaUpcomingReleases => 'Binnenkort in de bioscoop';

  @override
  String cinemaWillRelease(String date) {
    return 'Verschijnt op: $date';
  }

  @override
  String get cinemaOpenTrailer => 'Trailer openen';

  @override
  String get concertsArtist => 'Artiest, team of evenement';

  @override
  String get concertsAllCities =>
      'Laat leeg voor alle steden in deze catalogus';

  @override
  String get concertsDates => 'Filteren op datum';

  @override
  String get concertsFrom => 'Vanaf datum';

  @override
  String get concertsTo => 'Tot datum';

  @override
  String get concertsDay => 'Dag';

  @override
  String get concertsMonth => 'Maand';

  @override
  String get concertsYear => 'Jaar';

  @override
  String get concertsQueryRequired =>
      'Voer een stad of evenement in, of kies een categorie om alle evenementen in deze catalogus te doorzoeken.';

  @override
  String get concertsCategory => 'Categorie';

  @override
  String get concertsAllEvents => 'Alle evenementen';

  @override
  String get concertsTitle => 'Concerten en evenementen zoeken';

  @override
  String get concertsSearchHint => 'Voer een stad in (bijv. Londen, New York)';

  @override
  String get concertsSearchLabel => 'Concerten zoeken op stad';

  @override
  String get concertsSearchTooltip => 'Zoeken';

  @override
  String get concertsInitialText =>
      'Het land bepaalt de lokale Eventim/TicketOne-catalogus, die ook evenementen in het buitenland kan bevatten. Rond je aankoop af op de website van de verkoper; mogelijk heb je een account nodig.';

  @override
  String get concertsEmpty => 'Geen concerten gevonden met deze filters.';

  @override
  String get concertsVenue => 'Concertlocatie:';

  @override
  String get concertsBuyTickets => 'Website van de verkoper openen';

  @override
  String get podcastPlayedEpisodes => 'Afgespeelde afleveringen';

  @override
  String get podcastSelectDate => 'Datum kiezen';

  @override
  String get podcastNoDatesAvailable =>
      'Geen datums beschikbaar voor deze afleveringen.';

  @override
  String get podcastChapters => 'Hoofdstukken';

  @override
  String get podcastChaptersUnavailable =>
      'Geen hoofdstukken beschikbaar voor deze aflevering.';

  @override
  String get podcastUnplayed => 'Niet-afgespeelde afleveringen';

  @override
  String get routeReadAction => 'Route voorlezen';

  @override
  String get routeSaveAction => 'Opslaan in Documenten';

  @override
  String get routeOpenAction => 'Route openen';

  @override
  String get routeAppleMapsAction => 'Kaarten';

  @override
  String get routeGoogleMapsAction => 'Google Maps';

  @override
  String get routeOpenError => 'Kan navigatie-app niet openen.';

  @override
  String get routeSaveSuccess => 'Route opgeslagen in Documenten';

  @override
  String get deleteItem => 'Verwijderen';

  @override
  String get audiobookMp3Format => 'MP3-luisterboek (.mp3)';

  @override
  String get audiobookM4bFormat => 'M4B-luisterboek (.m4b)';

  @override
  String get exportCompleteTitle => 'Export voltooid';

  @override
  String get exportCompleteMessage =>
      'Het bestand is aangemaakt. Wil je het in Sonarpad opslaan of delen?';

  @override
  String get saveInSonarpad => 'Opslaan in Sonarpad';

  @override
  String get exportSavedInSonarpad =>
      'Bestand opgeslagen in Sonarpad-documenten.';

  @override
  String get audiobookResumeTitle =>
      'Het maken van het luisterboek is onderbroken';

  @override
  String audiobookResumeMessage(int percent) {
    return '$percent% van de audio is al aangemaakt. Wil je doorgaan met de oorspronkelijke instellingen?';
  }

  @override
  String get audiobookRestart => 'Opnieuw beginnen';

  @override
  String get audiobookAnnouncement => 'Aankondiging aan het begin van elk deel';

  @override
  String get audiobookAnnouncementNone => 'Geen aankondiging';

  @override
  String get audiobookAnnouncementTitle => 'Boektitel';

  @override
  String get audiobookAnnouncementTitleNumber => 'Boektitel + deelnummer';

  @override
  String get audiobookAnnouncementFileName => 'Bestandsnaam';

  @override
  String get audiobookAnnouncementFileNameNumber => 'Bestandsnaam + deelnummer';

  @override
  String audiobookAnnouncePart(String label, int number) {
    return '$label, deel $number';
  }

  @override
  String get audiobookSplit => 'Luisterboek splitsen';

  @override
  String audiobookPartCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count delen',
      one: '1 deel',
      zero: 'Niet splitsen',
    );
    return '$_temp0';
  }

  @override
  String get audiobookPartsReady =>
      'Je kunt alle delen van het luisterboek tegelijk opslaan of delen.';

  @override
  String get audiobookExportProgressTitle => 'Luisterboek maken';

  @override
  String get audiobookExportPreparing => 'Luisterboek voorbereiden…';

  @override
  String get audiobookExportGeneratingAudio => 'Audio genereren';

  @override
  String get audiobookExportConvertingAudio => 'Definitieve audioconversie…';

  @override
  String get audiobookExportFinalizing => 'Afronden…';

  @override
  String get routeRecentRoutes => 'Recente routes';

  @override
  String get routeRecentRoutesEmpty => 'Geen recente routes';

  @override
  String routeNavigationFromTo(Object from, Object to, Object date) {
    return 'Routebeschrijving van $from naar $to - $date';
  }

  @override
  String get sortPodcastsAlphabetically => 'Podcasts alfabetisch sorteren';

  @override
  String get sortRadioFavoritesAlphabetically =>
      'Radiofavorieten alfabetisch sorteren';

  @override
  String get podcastsSortedAlphabetically => 'Podcasts alfabetisch gesorteerd.';

  @override
  String get radioFavoritesSortedAlphabetically =>
      'Radiofavorieten alfabetisch gesorteerd.';

  @override
  String get settingsIncludeFootnotesInText => 'Voetnoten opnemen in de tekst';

  @override
  String get settingsIncludeFootnotesInTextHint =>
      'Bij ondersteunde EPUB-boeken elke voetnoot direct na de alinea met de verwijzing tonen.';

  @override
  String get documentFootnoteLabel => 'Voetnoot';

  @override
  String get settingsMultipleDocumentBookmarks =>
      'Meerdere bladwijzers in documenten toestaan';

  @override
  String get settingsMultipleDocumentBookmarksHint =>
      'Als deze optie uitstaat, wordt per document één bladwijzer bewaard. Als ze aanstaat, kun je meerdere bladwijzers in hetzelfde document opslaan.';

  @override
  String get documentGoToBookmarkAction => 'Naar bladwijzer gaan';

  @override
  String get documentChooseBookmarkTitle => 'Bladwijzer kiezen';

  @override
  String get documentDeleteBookmarkAction => 'Bladwijzer verwijderen';

  @override
  String get documentKeepBookmarkTitle => 'Welke bladwijzer wil je behouden?';

  @override
  String get documentKeepBookmarkMessage =>
      'Meerdere bladwijzers zijn uitgeschakeld. Kies één bladwijzer om te behouden; de andere worden verwijderd.';

  @override
  String documentBookmarkChoiceLabel(int order, int paragraph) {
    return 'Bladwijzer $order, alinea $paragraph';
  }

  @override
  String documentBookmarkChoiceLabelWithPreview(
    int order,
    int paragraph,
    String preview,
  ) {
    return 'Bladwijzer $order, alinea $paragraph. $preview';
  }

  @override
  String get settingsSonarTubePlayerActions => 'SonarTube-knoppen en bediening';

  @override
  String get settingsSonarTubeAutoplay => 'Automatisch afspelen';

  @override
  String get settingsSonarTubeAutoplayHint =>
      'Wanneer een video of nummer eindigt, speelt SonarTube automatisch het volgende af, indien beschikbaar.';

  @override
  String get settingsVideoLandscapeFullscreen =>
      'Video op volledig scherm in liggende stand';

  @override
  String get settingsVideoLandscapeFullscreenHint =>
      'Als je video inschakelt, wordt deze op volledig scherm in liggende stand weergegeven. Radiozenders met alleen geluid blijven ongewijzigd.';

  @override
  String get settingsPodcastCacheTitle => 'Podcastcache';

  @override
  String get settingsPodcastCacheHint =>
      'Verwijdert alleen tijdelijke podcastbestanden. Abonnementen, geschiedenis en geïmporteerde audio blijven behouden.';

  @override
  String settingsPodcastCacheSize(String size) {
    return 'Gebruikte ruimte: $size';
  }

  @override
  String get clearPodcastCache => 'Podcastcache wissen';

  @override
  String get confirmClearPodcastCacheTitle => 'Podcastcache wissen?';

  @override
  String get confirmClearPodcastCacheMessage =>
      'Tijdelijke podcastbestanden worden verwijderd. Abonnementen en afleveringsgeschiedenis blijven behouden.';

  @override
  String podcastCacheCleared(String size) {
    return 'Podcastcache gewist: $size vrijgemaakt.';
  }

  @override
  String get podcastCacheEmpty => 'De podcastcache is al leeg.';

  @override
  String get pharmacyFeatureTitle =>
      'Geneesmiddelen, parafarmaceutische producten en supplementen';

  @override
  String get pharmacyProductsSectionTitle =>
      'Parafarmaceutische producten en supplementen';

  @override
  String get pharmacyProductsLoadingTitle =>
      'Parafarmaceutische producten en supplementen zoeken…';

  @override
  String get pharmacyProductsErrorTitle =>
      'Fout bij het zoeken naar parafarmaceutische producten en supplementen';

  @override
  String get pharmacyProductsNoResultsTitle =>
      'Geen parafarmaceutische producten of supplementen gevonden';

  @override
  String get mediaCutterTitle => 'Mediabestand knippen';

  @override
  String get mediaCutterInstruction1 =>
      'Open een audio- of videobestand, speel het af en ga naar het punt waar je wilt knippen.';

  @override
  String get mediaCutterInstruction2 =>
      'Pauzeer, druk op Splitsen, verwijder ongewenste delen onder Te bewaren delen en druk op Opslaan.';

  @override
  String get mediaCutterOpenFile => 'Mediabestand openen';

  @override
  String mediaCutterSelectedFile(String fileName) {
    return 'Gekozen bestand: $fileName';
  }

  @override
  String get mediaCutterPosition => 'Knippunt';

  @override
  String get mediaCutterPositionHint =>
      'Ga telkens één seconde vooruit of achteruit.';

  @override
  String get mediaCutterHideVideoPreview => 'Video verbergen';

  @override
  String get mediaCutterVideoRotation => 'Video draaien';

  @override
  String get mediaCutterVideoRotationNone => 'Niet draaien';

  @override
  String get mediaCutterVideoRotationRight => 'Rechtsom draaien';

  @override
  String get mediaCutterVideoRotationLeft => 'Linksom draaien';

  @override
  String get mediaCutterVideoRotationUpsideDown => '180 graden draaien';

  @override
  String get mediaCutterVideoPreview => 'Videovoorbeeld';

  @override
  String get mediaCutterSplit => 'Splitsen';

  @override
  String get mediaCutterPartsTitle => 'Te bewaren delen';

  @override
  String get mediaCutterPartsHint =>
      'Tik op een deel om het te beluisteren. Verwijderde delen verdwijnen uit de lijst, worden bij het afspelen overgeslagen en niet opgeslagen. Effecten worden pas bij het opslaan op het volledige deel toegepast.';

  @override
  String mediaCutterPartLabel(int index) {
    return 'Deel $index';
  }

  @override
  String mediaCutterPartRange(String start, String end) {
    return 'Van $start tot $end';
  }

  @override
  String get mediaCutterSave => 'Opslaan';

  @override
  String get mediaCutterReady => 'Gereed.';

  @override
  String get mediaCutterUnsavedExitTitle => 'Niet-opgeslagen bestand';

  @override
  String get mediaCutterUnsavedExitMessage =>
      'Het bestand is nog niet opgeslagen. Weet je zeker dat je wilt afsluiten?';

  @override
  String get mediaCutterNoFile => 'Open eerst een mediabestand.';

  @override
  String get mediaCutterInvalidSplitPoint =>
      'Kies een punt binnen het bestand, niet het begin of einde.';

  @override
  String get mediaCutterSplitAlreadyExists =>
      'Op dit punt bestaat al een splitsing.';

  @override
  String mediaCutterSplitAdded(String position) {
    return 'Splitsing toegevoegd op $position.';
  }

  @override
  String get mediaCutterSaving => 'Verwerken…';

  @override
  String mediaCutterSaved(String fileName) {
    return 'Bestand opgeslagen: $fileName';
  }

  @override
  String mediaCutterLoadFailed(Object error) {
    return 'Kan het bestand niet openen: $error';
  }

  @override
  String mediaCutterSaveFailed(Object error) {
    return 'Opslaan mislukt: $error';
  }

  @override
  String get mediaCutterNoPartsToSave =>
      'Behoud ten minste één deel voordat je opslaat.';

  @override
  String get mediaCutterRestoreDeletedPart => 'Verwijderd deel herstellen';

  @override
  String get mediaCutterNoDeletedParts =>
      'Er zijn geen verwijderde delen om te herstellen.';

  @override
  String get mediaCutterPartDeleteAction => 'Verwijderen';

  @override
  String get mediaCutterPartTapHint =>
      'Dubbeltik om dit deel te beluisteren. Gebruik Deel bewerken, Verwijderen of Effecten aanpassen.';

  @override
  String mediaCutterPartDeleted(String start, String end) {
    return 'Deel verwijderd van $start tot $end.';
  }

  @override
  String mediaCutterPartRestored(String start, String end) {
    return 'Deel hersteld van $start tot $end.';
  }

  @override
  String get mediaCutterPartEffectsAction => 'Effecten aanpassen';

  @override
  String get mediaCutterPartEditAction => 'Deel bewerken';

  @override
  String get mediaCutterPartEditDescription =>
      'Verplaats het begin of einde van dit deel met 1 seconde en beluister het gewijzigde deel.';

  @override
  String mediaCutterPartAdjusted(String start, String end) {
    return 'Deel aangepast van $start tot $end.';
  }

  @override
  String get mediaCutterPartEffectsTitle => 'Deeleffecten';

  @override
  String get mediaCutterPartEffectsDescription =>
      'Pas het volume en effect alleen voor dit deel aan.';

  @override
  String get mediaCutterPartVolumeLabel => 'Volume van deel';

  @override
  String mediaCutterPartVolumeValue(int percent) {
    return 'Volume van deel: $percent%';
  }

  @override
  String get mediaCutterPartEffect => 'Audio-effect';

  @override
  String get mediaCutterPartEffectNone => 'Geen effect';

  @override
  String get mediaCutterPartEffectEcho => 'Lichte echo';

  @override
  String get mediaCutterPartEffectEchoRoom => 'Kamerecho';

  @override
  String get mediaCutterPartEffectEchoChamber => 'Zaal-echo';

  @override
  String get mediaCutterPartEffectEchoCathedral => 'Kathedraalecho';

  @override
  String get mediaCutterPartEffectLargeRoom => 'Grote ruimte';

  @override
  String get mediaCutterPartEffectSmallRoom => 'Kleine ruimte';

  @override
  String get mediaCutterPartEffectBathroom => 'Badkamer';

  @override
  String get mediaCutterPartEffectTunnel => 'Tunnel';

  @override
  String get mediaCutterPartEffectRepeatEcho => 'Herhalende echo';

  @override
  String get mediaCutterPartEffectCorridor => 'Gang';

  @override
  String get mediaCutterPartEffectDelay => 'Vertraging';

  @override
  String get mediaCutterPartEffectReverb => 'Lichte galm';

  @override
  String get mediaCutterPartEffectChorus => 'Chorus';

  @override
  String get mediaCutterPartEffectPitchLow => 'Lage toonhoogte';

  @override
  String get mediaCutterPartEffectPitchVeryLow => 'Zeer lage toonhoogte';

  @override
  String get mediaCutterPartEffectPitchHigh => 'Hoge toonhoogte';

  @override
  String get mediaCutterPartEffectPitchVeryHigh => 'Zeer hoge toonhoogte';

  @override
  String get mediaCutterPartEffectRobot => 'Robotstem';

  @override
  String get mediaCutterPartEffectSuperRobot => 'Superrobot';

  @override
  String get mediaCutterPartEffectHelicopter => 'Helikopter';

  @override
  String get mediaCutterPartEffectAlien => 'Buitenaardse vibrato';

  @override
  String get mediaCutterPartEffectBrightVoice => 'Heldere stem';

  @override
  String get mediaCutterPartEffectDarkVoice => 'Donkere stem';

  @override
  String get mediaCutterPartEffectGhost => 'Spookstem';

  @override
  String get mediaCutterPartEffectTelephone => 'Telefoon';

  @override
  String get mediaCutterPartEffectOldRadio => 'Oude radio';

  @override
  String get mediaCutterPartEffectMegaphone => 'Megafoon';

  @override
  String get mediaCutterPartEffectUnderwater => 'Onder water';

  @override
  String get mediaCutterPartEffectMonster => 'Monster';

  @override
  String get mediaCutterPartEffectChipmunk => 'Eekhoornstem';

  @override
  String get mediaCutterPartEffectDream => 'Droom';

  @override
  String get mediaCutterPartEffectDistortion => 'Vervorming';

  @override
  String get mediaCutterPartEffectLoFi => 'Lo-fi';

  @override
  String get mediaCutterPartEffectReverseEcho => 'Omgekeerde echo';

  @override
  String get mediaCutterPartEffectFadeIn => 'Infaden';

  @override
  String get mediaCutterPartEffectFadeOut => 'Uitfaden';

  @override
  String get mediaCutterPartEffectAmountLabel => 'Effectsterkte';

  @override
  String mediaCutterPartEffectAmountValue(int percent) {
    return 'Effectsterkte: $percent%';
  }

  @override
  String get mediaCutterPartPreviewAction => 'Voorbeeld beluisteren';

  @override
  String get mediaCutterPartEffectsSavedOnly =>
      'Het voorbeeld gebruikt het gekozen volume. Audio-effecten worden toegepast bij het opslaan.';

  @override
  String mediaCutterPartEffectsApplied(String start, String end) {
    return 'Effecten bijgewerkt voor het deel van $start tot $end.';
  }

  @override
  String mediaCutterPartEffectsSummary(int percent, String effect) {
    return 'Volume $percent%, effect $effect';
  }

  @override
  String get mediaCutterGuidedModeTitle => 'Begeleid knippen';

  @override
  String get mediaCutterGuidedModeDescription =>
      'Geschikt voor beginners. Kies een begin- en eindpunt, beluister de knip en pas deze toe.';

  @override
  String get mediaCutterAdvancedModeTitle => 'Geavanceerd knippen';

  @override
  String get mediaCutterAdvancedModeDescription =>
      'Geïnspireerd op populaire mediabewerkingsprogramma\'s. Hiermee kun je een mediabestand in meerdere delen splitsen en ongewenste delen verwijderen.';

  @override
  String get mediaCutterChangeCutMode => 'Knipmodus wijzigen';

  @override
  String get mediaCutterGuidedSetStart => 'Begin van knip';

  @override
  String get mediaCutterGuidedSetEnd => 'Einde van knip';

  @override
  String get mediaCutterGuidedApplyCut => 'Knip toepassen';

  @override
  String get mediaCutterGuidedListenCut => 'Knip beluisteren';

  @override
  String get mediaCutterGuidedModifyCut => 'Knip bewerken';

  @override
  String get mediaCutterGuidedMoveStartBackOneSecond =>
      'Begin van knip 1 seconde terugzetten';

  @override
  String get mediaCutterGuidedMoveStartForwardOneSecond =>
      'Begin van knip 1 seconde vooruitzetten';

  @override
  String get mediaCutterGuidedMoveEndBackOneSecond =>
      'Einde van knip 1 seconde terugzetten';

  @override
  String get mediaCutterGuidedMoveEndForwardOneSecond =>
      'Einde van knip 1 seconde vooruitzetten';

  @override
  String get mediaCutterCutEditPrecisionLabel =>
      'Precisie bij het bewerken van een knip';

  @override
  String mediaCutterCutEditPrecisionValue(String value) {
    return 'Knipprecisie: $value';
  }

  @override
  String get mediaCutterCutEditStepOneSecond => '1 seconde';

  @override
  String get mediaCutterCutEditStepHalfSecond => '0,5 seconde';

  @override
  String get mediaCutterCutEditStepQuarterSecond => '0,25 seconde';

  @override
  String get mediaCutterCutEditStepTenthSecond => '0,10 seconde';

  @override
  String mediaCutterMoveStartBackBy(String value) {
    return 'Begin van knip $value terugzetten';
  }

  @override
  String mediaCutterMoveStartForwardBy(String value) {
    return 'Begin van knip $value vooruitzetten';
  }

  @override
  String mediaCutterMoveEndBackBy(String value) {
    return 'Einde van knip $value terugzetten';
  }

  @override
  String mediaCutterMoveEndForwardBy(String value) {
    return 'Einde van knip $value vooruitzetten';
  }

  @override
  String mediaCutterGuidedCutAdjusted(String start, String end) {
    return 'Knip gewijzigd van $start tot $end.';
  }

  @override
  String get mediaCutterGuidedNoCut => 'Geen knip';

  @override
  String get mediaCutterGuidedEffectsAction => 'Bestandseffecten aanpassen';

  @override
  String get mediaCutterGuidedEffectsDescription =>
      'Pas het volume en de effecten voor het volledige uitvoerbestand aan.';

  @override
  String get mediaCutterGuidedFileTapHint =>
      'Dubbeltik om het resulterende bestand af te spelen. Gebruik Bestandseffecten aanpassen om effecten op het hele bestand toe te passen.';

  @override
  String mediaCutterGuidedStartSet(String start) {
    return 'Begin van knip ingesteld op $start.';
  }

  @override
  String mediaCutterGuidedEndSet(String start, String end) {
    return 'Einde van knip ingesteld op $end. Knip van $start tot $end.';
  }

  @override
  String mediaCutterGuidedCutApplied(String start, String end) {
    return 'Knip toegepast van $start tot $end.';
  }

  @override
  String get mediaCutterGuidedNeedStartEnd =>
      'Stel eerst het begin en einde van de knip in.';

  @override
  String mediaCutterGuidedCutSummary(String start, String end) {
    return 'Knip van $start tot $end';
  }

  @override
  String mediaCutterGuidedMultipleCutSummary(int count, String cuts) {
    return '$count knippen: $cuts';
  }

  @override
  String get mediaCutterGuidedPendingCutExitMessage =>
      'Je hebt een begeleide knip die nog niet is toegepast. Wil je afsluiten zonder deze te bewaren?';

  @override
  String mediaCutterSplitAddedAnnouncement(int partNumber) {
    return 'Splitsing toegevoegd. Deel $partNumber toegevoegd.';
  }

  @override
  String get newsAddCommunitySource =>
      'Nieuwsbron toevoegen aan de Sonarpad-community';

  @override
  String get newsBrowseCommunitySources => 'Nieuwsbronnen uit de community';

  @override
  String get newsAddCommunityInstructions =>
      'Voer de titel van de bron en een RSS-feed-URL of website-URL in. Sonarpad gebruikt de gekozen nieuwstaal en probeert bij een website automatisch de feed te vinden.';

  @override
  String get newsCommunitySourceName => 'Titel van bron';

  @override
  String get newsCommunitySourceUrl => 'RSS-feed of website-URL';

  @override
  String get newsCommunitySubmit => 'Controleren en toevoegen';

  @override
  String get newsCommunityChecking => 'Feed of website controleren…';

  @override
  String get newsCommunityMissingFields =>
      'Vul een titel en een feed- of website-URL in.';

  @override
  String get newsCommunityAdded =>
      'Nieuwsbron toegevoegd aan de Sonarpad-community.';

  @override
  String newsCommunityAddError(Object error) {
    return 'Fout bij het toevoegen van de nieuwsbron: $error';
  }

  @override
  String newsCommunitySelectedLanguage(Object language) {
    return 'Gekozen taal: $language';
  }

  @override
  String get newsCommunitySourcesTitle => 'Nieuwsbronnen uit de community';

  @override
  String get searchDocuments => 'Documenten zoeken';

  @override
  String get searchSonarpadCommunitySources =>
      'Nieuwsbronnen van de Sonarpad-community zoeken';

  @override
  String get newsCommunitySourcesEmpty =>
      'Er zijn geen nieuwsbronnen uit de community voor deze taal.';

  @override
  String newsCommunitySourcesError(Object error) {
    return 'Fout bij het laden van nieuwsbronnen uit de community: $error';
  }

  @override
  String newsCommunitySourceAddedToLibrary(Object name) {
    return '$name toegevoegd aan je nieuwsbibliotheek.';
  }

  @override
  String newsCommunityAddToLibraryError(Object error) {
    return 'Fout bij het toevoegen aan de bibliotheek: $error';
  }

  @override
  String get newsCommunitySourceTapHint =>
      'Tik om deze bron aan je nieuwsbibliotheek toe te voegen.';

  @override
  String get developerModeEnabled => 'Ontwikkelaarsmodus ingeschakeld.';

  @override
  String get developerModeDisabled => 'Ontwikkelaarsmodus uitgeschakeld.';

  @override
  String get developerSectionTitle => 'Ontwikkelaar';

  @override
  String get developerUseExperimentalFlutterRenderer =>
      'Experimentele Flutter-renderer gebruiken';

  @override
  String get developerUseExperimentalFlutterRendererHint =>
      'Schakelt UIKit tijdelijk uit om VoiceOver te vergelijken met zuivere Flutter.';

  @override
  String get letterJumpSelectLetter => 'Letter selecteren';

  @override
  String get letterJumpSelected => 'geselecteerd';

  @override
  String get settingsToggleOn => 'Aan';

  @override
  String get settingsToggleOff => 'Uit';

  @override
  String get radioDirectoryLoading => 'Radiolanden en -talen bijwerken…';

  @override
  String get recentRadios => 'Recent beluisterde radiozenders';

  @override
  String get radioNextPage => 'Volgende';

  @override
  String radioPageOf(Object current, Object total) {
    return 'Pagina $current van $total';
  }

  @override
  String radioPageCurrent(Object current) {
    return 'Pagina $current';
  }

  @override
  String get radioNoResultsWithQuery =>
      'Geen radiozenders gevonden. Probeer alleen de zendernaam, zonder genre, of wijzig de taal of het land.';

  @override
  String get radioNoResultsGeneric =>
      'Geen radiozenders gevonden. Probeer een andere taal, een ander land of genre.';

  @override
  String radioSearchRawError(Object error) {
    return 'Fout bij zoeken naar radiozenders: $error';
  }

  @override
  String get radioBrowserConnectionError =>
      'Verbindingsfout met Radio Browser. Probeer het later opnieuw.';

  @override
  String get documentIndexLoadingMessage => 'Inhoudsopgave laden… Even geduld.';

  @override
  String get documentIndexUnavailableMessage =>
      'Geen inhoudsopgave beschikbaar voor deze EPUB.';

  @override
  String mediaCutterVolumeSummary(Object percent) {
    return 'volume $percent%';
  }

  @override
  String mediaCutterDurationSummary(Object duration) {
    return 'duur $duration';
  }

  @override
  String get mediaCutterDurationHourOne => 'uur';

  @override
  String get mediaCutterDurationHourFew => 'uur';

  @override
  String get mediaCutterDurationHourMany => 'uur';

  @override
  String get mediaCutterDurationMinuteOne => 'minuut';

  @override
  String get mediaCutterDurationMinuteFew => 'minuten';

  @override
  String get mediaCutterDurationMinuteMany => 'minuten';

  @override
  String get mediaCutterDurationSecondOne => 'seconde';

  @override
  String get mediaCutterDurationSecondFew => 'seconden';

  @override
  String get mediaCutterDurationSecondMany => 'seconden';

  @override
  String get mediaCutterDurationAnd => 'en';

  @override
  String mediaCutterSeekStepButton(Object step) {
    return 'Mediabestand verplaatsen met: $step';
  }

  @override
  String get mediaCutterSeekStepTitle => 'Navigatiestap in mediabestand';

  @override
  String mediaCutterSeekStepSelected(Object step) {
    return 'Navigatiestap ingesteld op $step.';
  }

  @override
  String get mediaCutterPartEffectBackwards => 'Achterstevoren';

  @override
  String get mediaCutterPartEffectTalkingGuitar => 'Pratende gitaar';

  @override
  String get mediaCutterPartEffectMosquito => 'Mug';

  @override
  String get mediaCutterPartEffectOneOfMany => 'Eén stem, vele zangers';

  @override
  String get mediaCutterPartEffectOrganVocoder => 'Pratend orgel';

  @override
  String get mediaCutterPartEffectWarped => 'Vervormd';

  @override
  String get mediaCutterPartEffectSwirling => 'Stereowerveling';

  @override
  String get mediaCutterPartEffectVader => 'Donkere filmstem';

  @override
  String get mediaCutterPartEffectMetallic => 'Metaalachtig';

  @override
  String get mediaCutterPartEffectSongbird => 'Zangvogel';

  @override
  String get mediaCutterPartEffectExterminator => 'Verdelger';

  @override
  String get mediaCutterPartEffectRainAndThunder => 'Regen en onweer';

  @override
  String get mediaCutterPartEffectJungle => 'Jungle';

  @override
  String get mediaCutterPartEffectCrowd => 'Menigte';

  @override
  String get mediaCutterPartEffectSlotMachines => 'Gokautomaten';

  @override
  String get mediaCutterPartEffectTraffic => 'Verkeer';

  @override
  String get mediaCutterPartEffectSpaceship => 'Ruimteschip';

  @override
  String get mediaCutterPartEffectCricket => 'Krekel';

  @override
  String get mediaCutterPartEffectSiren => 'Sirene';

  @override
  String get mediaCutterPartEffectSleighBells => 'Sleebellen';

  @override
  String get mediaCutterPartEffectDj => 'DJ-scratch';

  @override
  String get mediaCutterPartEffectApplause => 'Applaus';

  @override
  String get mediaCutterPartEffectBadMelody => 'Valse melodie';

  @override
  String get mediaCutterPartEffectBadHarmony => 'Wanklank';

  @override
  String get mediaCutterPartEffectWarmVoice => 'Warme stem';

  @override
  String get mediaCutterPartEffectTurtle => 'Schildpad';

  @override
  String get mediaCutterPartEffectHaunting => 'Spookachtig';

  @override
  String get radioPreviousPage => 'Vorige';

  @override
  String get noRecentRadios => 'Geen recent beluisterde radiozenders.';

  @override
  String get radioBrowseByCity => 'Op stad zoeken';

  @override
  String get radioCityInputHint => 'Voer een plaatsnaam in…';

  @override
  String get openItem => 'Openen';

  @override
  String get clearSearch => 'Zoekopdracht wissen';

  @override
  String get clearText => 'Tekst wissen';

  @override
  String clearedTextAnnouncement(String value) {
    return '$value verwijderd.';
  }

  @override
  String get textDeletedAnnouncement => 'Tekst verwijderd.';

  @override
  String get fileTypeLabel => 'Bestand';

  @override
  String get cinemaTrailerLoading => 'Trailer laden';

  @override
  String get cinemaNoTrailer => 'Er is geen trailer beschikbaar voor deze film';

  @override
  String get radioScheduleHours => 'Uren';

  @override
  String get radioScheduleSelectHours => 'Uren selecteren';

  @override
  String get radioScheduleMinutes => 'Minuten';

  @override
  String get radioScheduleSelectMinutes => 'Minuten selecteren';

  @override
  String radioScheduleLabeledValue(Object label, Object value) {
    return '$label: $value';
  }

  @override
  String get radioScheduleStopCurrentFirst =>
      'Stop de huidige opname voordat je een nieuwe plant.';

  @override
  String get radioScheduleStartTime => 'Begintijd';

  @override
  String get radioScheduleEndTime => 'Eindtijd';

  @override
  String get radioScheduleDialogTitle => 'Opname plannen';

  @override
  String get radioScheduleOpenRequirement =>
      'De geplande opname blijft werken terwijl je andere Sonarpad-schermen bezoekt. Sonarpad moet wel geopend blijven. Als de app wordt afgesloten of door het systeem onderbroken, kan de opname mogelijk niet starten.';

  @override
  String radioScheduleStartTimeValue(Object time) {
    return 'Begintijd: $time';
  }

  @override
  String radioScheduleEndTimeValue(Object time) {
    return 'Eindtijd: $time';
  }

  @override
  String get radioScheduleOptionalTitle => 'Optionele titel';

  @override
  String get radioScheduleTitleHint =>
      'Laat leeg om de naam van de radio- of tv-zender te gebruiken';

  @override
  String get radioScheduleAction => 'Plannen';

  @override
  String radioScheduledRecordingRange(Object start, Object end) {
    return 'Geplande opname: $start - $end.';
  }

  @override
  String get radioScheduledRecordingAlreadyActive =>
      'Geplande opname niet gestart: er loopt al een andere opname.';

  @override
  String get radioScheduledRecordingStarted => 'Geplande opname gestart.';

  @override
  String radioScheduledRecordingError(Object error) {
    return 'Fout bij geplande opname: $error';
  }

  @override
  String get radioScheduledRecordingSaved => 'Geplande opname opgeslagen.';

  @override
  String radioScheduledRecordingSaveError(Object error) {
    return 'Fout bij opslaan van geplande opname: $error';
  }

  @override
  String get radioScheduledRecordingCancelled => 'Geplande opname geannuleerd.';

  @override
  String radioScheduledRecordingRangeWithTitle(
    Object start,
    Object end,
    Object title,
  ) {
    return 'Geplande opname: $start - $end. Titel: $title.';
  }

  @override
  String get radioScheduleCancelAction => 'Geplande opname annuleren';

  @override
  String get radioLanguageTr => 'Turks';

  @override
  String get radioCountryOptionTr => 'Turkije';

  @override
  String get radioCommunityLanguageTurkish => 'Turks';

  @override
  String get simplifiedChineseLanguageName => 'Vereenvoudigd Chinees';

  @override
  String get chinaCountryName => 'China';

  @override
  String get technicalErrorGeneric => 'Technische fout. Probeer het opnieuw.';

  @override
  String get onlineVideoPreparationFailed => 'Kan de video niet voorbereiden.';

  @override
  String cinemaTrailerTitle(String title) {
    return 'Trailer: $title';
  }

  @override
  String mediaCutterExportPartProgress(int index, int total) {
    return 'Deel $index van $total';
  }

  @override
  String get mediaCutterExportFinalVerification => 'Eindcontrole';

  @override
  String get mediaCutterExportMergeParts => 'Delen samenvoegen';

  @override
  String get mediaCutterExportFileCheck => 'Bestand controleren';

  @override
  String get mediaCutterExportPublishing => 'Publiceren';

  @override
  String get mediaCutterExportCompletion => 'Voltooien';

  @override
  String get mediaCutterAddTrack => 'Nieuwe audiotrack toevoegen';

  @override
  String get mediaCutterChooseAudioTrack => 'Audiobestand kiezen';

  @override
  String mediaCutterAddedTrackSelected(String name) {
    return 'Gekozen audiobestand: $name';
  }

  @override
  String get mediaCutterOriginalTrackVolume => 'Volume van originele track';

  @override
  String get mediaCutterNewTrackVolume => 'Volume van nieuwe track';

  @override
  String get mediaCutterLoopNewTrack => 'Nieuwe track herhalen';

  @override
  String get mediaCutterPreviewNewTrack => 'Voorbeeld beluisteren';

  @override
  String get mediaCutterFinalizeTrack => 'Afronden';

  @override
  String mediaCutterAddedTrackApplied(String name) {
    return 'Nieuwe track toegevoegd: $name';
  }

  @override
  String get mediaCutterAddedTrackInvalidAudio =>
      'Het gekozen bestand bevat geen geldige audiotrack.';

  @override
  String get mediaCutterAddedTrackPreviewPreparing => 'Voorbeeld voorbereiden…';

  @override
  String get mediaCutterAddedTrackPreviewFailed =>
      'Kan het voorbeeld niet maken.';

  @override
  String get mediaCutterMixingAddedTrack => 'Nieuwe track mixen';

  @override
  String get podcastImportIntoMediaCutter =>
      'Importeren in Mediabestand knippen';

  @override
  String get preserveMedia => 'Inhoud bewaren';

  @override
  String get preserveMediaSaving => 'Inhoud opslaan…';

  @override
  String get preserveMediaSaved => 'Inhoud opgeslagen in Sonarpad-documenten.';

  @override
  String get preserveMediaError => 'Kan de inhoud niet bewaren.';

  @override
  String get mediaProcessingCompleted => 'Verwerking voltooid.';

  @override
  String get saveInSonarpadDocuments => 'Opslaan in Sonarpad-documenten';

  @override
  String get mediaCutterProcess => 'Verwerken';

  @override
  String get sonarTubeGoToChannel => 'Naar kanaal gaan';

  @override
  String get sonarTubeViewComments => 'Reacties bekijken';

  @override
  String get sonarTubeComments => 'Reacties';

  @override
  String get sonarTubeNoComments => 'Geen reacties beschikbaar.';

  @override
  String get sonarTubeLoadMoreComments => 'Meer reacties laden';

  @override
  String get sonarTubeTranscribeVideo => 'Video transcriberen';

  @override
  String get sonarTubeTranscript => 'Transcript';

  @override
  String get sonarTubeNoTranscript =>
      'Er is geen transcript beschikbaar voor deze video.';

  @override
  String get sonarTubeCopyTranscript => 'Transcript kopiëren';

  @override
  String get sonarTubeTranscriptCopied => 'Transcript naar klembord gekopieerd';

  @override
  String get sonarTubeTranscriptSavedInDocuments =>
      'Het transcript is opgeslagen in Documenten.';

  @override
  String get copyToClipboard => 'Naar klembord kopiëren';

  @override
  String get textCopiedToClipboard => 'Tekst naar klembord gekopieerd';

  @override
  String get protectDocumentWithPassword => 'Met wachtwoord beveiligen';

  @override
  String get removeDocumentPasswordProtection =>
      'Wachtwoordbeveiliging verwijderen';

  @override
  String get documentPassword => 'Wachtwoord';

  @override
  String get confirmDocumentPassword => 'Wachtwoord bevestigen';

  @override
  String get chooseDocumentPassword =>
      'Voer een wachtwoord in en bevestig dit. Dit wachtwoord is nodig om het document te openen of te delen.';

  @override
  String get enterCurrentDocumentPassword =>
      'Voer het huidige wachtwoord in om de beveiliging te verwijderen.';

  @override
  String get documentPasswordRequired => 'Voer een wachtwoord in.';

  @override
  String get documentPasswordsDoNotMatch =>
      'De wachtwoorden komen niet overeen.';

  @override
  String get incorrectDocumentPassword => 'Onjuist wachtwoord.';

  @override
  String get documentPasswordProtectionEnabled =>
      'Wachtwoordbeveiliging ingeschakeld.';

  @override
  String get documentPasswordProtectionRemoved =>
      'Wachtwoordbeveiliging verwijderd.';

  @override
  String get documentPasswordRequiredTitle => 'Wachtwoord vereist';

  @override
  String get enterDocumentPasswordToShare =>
      'Dit document is beveiligd. Voer het wachtwoord in om door te gaan met delen.';

  @override
  String get enterDocumentPasswordToOpen =>
      'Dit document is beveiligd. Voer het wachtwoord in om het te openen.';

  @override
  String get documentPasswordProtectedStatus => 'Beveiligd met wachtwoord';

  @override
  String get rename => 'Naam wijzigen';

  @override
  String get renameRecording => 'Naam van opname wijzigen';

  @override
  String get newRecordingName => 'Nieuwe naam voor opname';

  @override
  String get recordingCannotRenameWhileInProgress =>
      'Een lopende opname kan niet worden hernoemd.';

  @override
  String get recordingNameAlreadyExists =>
      'Er bestaat al een opname met deze naam.';

  @override
  String get renameDocument => 'Naam van document wijzigen';

  @override
  String get newDocumentName => 'Nieuwe naam voor document';

  @override
  String get documentNameAlreadyExists =>
      'Er bestaat al een document met deze naam.';

  @override
  String get recordingExitPrompt =>
      'Er wordt opgenomen. Wil je de opname stoppen of doorgaan met opnemen?';

  @override
  String get continueRecording => 'Doorgaan met opnemen';

  @override
  String get settingsShowOnlyMultilingualEdgeVoices =>
      'Alleen meertalige Edge-stemmen tonen';

  @override
  String get weatherAirQuality => 'Luchtkwaliteit';

  @override
  String get weatherAirQualityGood => 'Goed';

  @override
  String get weatherAirQualityFair => 'Redelijk';

  @override
  String get weatherAirQualityModerate => 'Matig';

  @override
  String get weatherAirQualityPoor => 'Slecht';

  @override
  String get weatherAirQualityVeryPoor => 'Zeer slecht';

  @override
  String get weatherAirQualityExtremelyPoor => 'Uiterst slecht';

  @override
  String get sonarpadAudiodescriptionsTitle => 'Sonarpad-audiodescripties';

  @override
  String get sonarpadAudiodescriptionsAll => 'Alle Sonarpad-audiodescripties';

  @override
  String get sonarpadAudiodescriptionsSearchHint =>
      'Zoek een film, serie of aflevering';

  @override
  String get sortBy => 'Sorteren op';

  @override
  String get sortAlphabetical => 'Alfabetisch';

  @override
  String get sortChronological => 'Chronologisch';

  @override
  String get contentUnavailable => 'Inhoud niet beschikbaar.';

  @override
  String get downloadUnavailable => 'Download niet beschikbaar.';

  @override
  String get sonarTubeChannelPlaylists => 'Afspeellijsten';

  @override
  String get sonarTubeChannelShorts => 'Shorts';

  @override
  String sonarTubeVideoCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count video’s',
      one: '1 video',
    );
    return '$_temp0';
  }

  @override
  String get sonarTubeViewDescription => 'Beschrijving bekijken';

  @override
  String get sonarTubeDescription => 'Beschrijving';

  @override
  String get sonarTubeNoDescription =>
      'Er is geen beschrijving beschikbaar voor deze video.';

  @override
  String get pyannoteTestTitle => 'Mobiele pyannote-test';

  @override
  String get pyannoteTestInstructions =>
      'Deze test gebruikt hetzelfde pyannote-ONNX-model als Windows. Gebruik voor de eerste vergelijking de snelle test met de eerste 2 minuten.';

  @override
  String get pyannoteQuickTest => 'Snelle pyannote-test: eerste 2 minuten';

  @override
  String get pyannoteFullTest => 'Volledige pyannote-test: het hele bestand';

  @override
  String get pyannoteShareArtifacts =>
      'Canonieke WAV en mobiel JSON-resultaat delen';

  @override
  String get pyannoteInitialStatus =>
      'Kies een audio- of videobestand. Gebruik voor de eerste vergelijking de snelle test.';

  @override
  String get pyannotePreparingQuick =>
      'Snelle test met de eerste 2 minuten voorbereiden…';

  @override
  String get pyannotePreparingFull => 'Volledige test voorbereiden…';

  @override
  String get pyannoteCompletedStatus =>
      'Mobiele test voltooid. Deel de WAV en JSON en gebruik dezelfde WAV bij de Windows-test.';

  @override
  String get pyannoteFilesUnavailable =>
      'De bestanden van de vorige test zijn niet meer beschikbaar.';

  @override
  String get pyannoteFailure => 'Pyannote-test mislukt.';

  @override
  String get pyannoteShareText =>
      'Sonarpad: mobiele pyannote-vergelijkingstest. Gebruik ook de bijgevoegde canonieke WAV bij de Windows-test.';

  @override
  String get pyannoteShareSubject => 'Sonarpad-pyannote-test';

  @override
  String get pyannoteBenchmark10Min => 'Pyannote-benchmark: eerste 10 minuten';

  @override
  String get pyannoteBenchmarkPreparing =>
      'Pyannote-benchmark uitvoeren op de eerste 10 minuten…';

  @override
  String get pyannoteBenchmarkCompleted =>
      'Benchmark voltooid. Gedetailleerde resultaten zijn vastgelegd in het Sonarpad-logboek.';

  @override
  String get pyannoteCandidateValidation5x10m =>
      'Stap 2 + 0,35 opvulling valideren op vijf fragmenten van 10 minuten';

  @override
  String get pyannoteCandidateValidationPreparing =>
      'Pyannote-validatie uitvoeren op vijf fragmenten van de film…';

  @override
  String get pyannoteCandidateValidationPassed =>
      'Validatie voltooid: stap 2 + 0,35 opvulling voldoet aan de veiligheidscriteria. Raadpleeg het logboek voor details.';

  @override
  String get pyannoteCandidateValidationFailed =>
      'Validatie voltooid: stap 2 + 0,35 opvulling voldoet niet aan alle veiligheidscriteria. Raadpleeg het logboek voor details.';

  @override
  String get pyannoteXnnpackBenchmark10Min =>
      'CPU versus XNNPACK-benchmark: eerste 10 minuten';

  @override
  String get pyannoteXnnpackBenchmarkPreparing =>
      'CPU en XNNPACK vergelijken voor de eerste 10 minuten…';

  @override
  String get pyannoteXnnpackBenchmarkCompleted =>
      'CPU/XNNPACK-benchmark voltooid. Raadpleeg het logboek voor overeenstemming en snelheid.';

  @override
  String get audioDescriptionCreateAiTitle => 'Audiodescriptie maken met AI';

  @override
  String get audioDescriptionChooseVideo => 'Video kiezen';

  @override
  String get audioDescriptionAiService => 'AI-dienst';

  @override
  String get audioDescriptionUseGeminiKey => 'Gemini API-sleutel gebruiken';

  @override
  String get audioDescriptionUseSonarpadAi => 'Sonarpad AI-dienst gebruiken';

  @override
  String get audioDescriptionGeminiApiKey => 'Gemini API-sleutel';

  @override
  String get audioDescriptionGeminiModel => 'Gemini-model';

  @override
  String get audioDescriptionRefreshModels => 'Modellenlijst vernieuwen';

  @override
  String get audioDescriptionRefreshingModels => 'Modellen vernieuwen…';

  @override
  String get audioDescriptionSonarpadCode => 'Persoonlijke Sonarpad AI-code';

  @override
  String get audioDescriptionActivateSonarpad =>
      'Sonarpad AI activeren / controleren';

  @override
  String get audioDescriptionActivatingSonarpad => 'Sonarpad AI activeren…';

  @override
  String get audioDescriptionServerManagedModel =>
      'Beheerd door de Sonarpad AI-dienst';

  @override
  String get audioDescriptionLanguage => 'Taal van de audiodescriptie';

  @override
  String get audioDescriptionCustomInstructions =>
      'Instructies voor Gemini (optioneel). Beschrijf bijvoorbeeld vooral de kleding of gebruik eenvoudiger taal.';

  @override
  String get audioDescriptionDetailLevel => 'Detailniveau';

  @override
  String get audioDescriptionDetailConcise => 'Beknopt';

  @override
  String get audioDescriptionDetailNormal => 'Normaal';

  @override
  String get audioDescriptionDetailDetailed => 'Gedetailleerd';

  @override
  String get audioDescriptionDetailIntensive => 'Zeer gedetailleerd';

  @override
  String get audioDescriptionExtendedPauses =>
      'Verlengde pauzes toestaan als de beschrijving niet binnen een stilte past';

  @override
  String get audioDescriptionRecognizeCharacters =>
      'Personages proberen te herkennen en hun namen gebruiken';

  @override
  String get audioDescriptionMp3Bitrate => 'MP3-bitrate';

  @override
  String get audioDescriptionSourceVolume => 'Filmvolume';

  @override
  String get audioDescriptionSourceVolumeHint =>
      'Pas het basisvolume van de film aan. Tijdens audiodescripties wordt het geluid automatisch verder gedempt.';

  @override
  String get audioDescriptionAudioNormal => 'Normaal';

  @override
  String get audioDescriptionMixPreview =>
      'Voorbeeld met filmgeluid en stem afspelen';

  @override
  String get audioDescriptionMixPreviewPreparing => 'Voorbeeld voorbereiden';

  @override
  String get audioDescriptionMixPreviewStop => 'Voorbeeld stoppen';

  @override
  String get audioDescriptionMixPreviewPhrase =>
      'Audiodescriptietest met automatische volumeverlaging.';

  @override
  String get audioDescriptionMixPreviewHint =>
      'Na het aanpassen van het volume hoor je een korte test met een filmfragment, de gekozen stem en automatische verlaging van het filmgeluid.';

  @override
  String get audioDescriptionSaveProject =>
      'Project ook opslaan om het later te bewerken';

  @override
  String get audioDescriptionCreate => 'Audiodescriptie maken';

  @override
  String get audioDescriptionVoiceTesting => 'Stem testen…';

  @override
  String get audioDescriptionApiKeyRequired =>
      'Voer een Gemini API-sleutel in.';

  @override
  String get audioDescriptionModelsUpdated =>
      'Lijst met Gemini-modellen bijgewerkt.';

  @override
  String get audioDescriptionModelsError =>
      'Kan de Gemini-modellenlijst niet vernieuwen.';

  @override
  String get audioDescriptionSonarpadCodeRequired =>
      'Voer je persoonlijke Sonarpad AI-code in.';

  @override
  String get audioDescriptionSonarpadActivated =>
      'Sonarpad AI is actief op dit apparaat.';

  @override
  String get audioDescriptionSonarpadActivationError =>
      'Kan Sonarpad AI niet activeren of controleren.';

  @override
  String get audioDescriptionSonarpadDeviceLimitReached =>
      'Het maximumaantal apparaten voor deze Sonarpad AI-code is bereikt. Verwijder een gekoppeld apparaat of neem contact op met de ondersteuning.';

  @override
  String get audioDescriptionSonarpadBalance => 'Sonarpad AI-tegoed';

  @override
  String get audioDescriptionSonarpadBalanceUnavailable =>
      'Tegoed niet beschikbaar.';

  @override
  String get audioDescriptionSonarpadInsufficientCredit =>
      'Je tegoed is onvoldoende. Waardeer je API-sleutel op om door te gaan met het maken van audiodescripties.';

  @override
  String get audioDescriptionEdgeVoiceReady =>
      'De gekozen Edge-stem is beschikbaar.';

  @override
  String get audioDescriptionChooseVideoFirst => 'Kies eerst een videobestand.';

  @override
  String get audioDescriptionStagePreparing => 'Video voorbereiden…';

  @override
  String get audioDescriptionStageDialogue =>
      'Dialogen detecteren met pyannote…';

  @override
  String get audioDescriptionStageVideo => 'Videofragmenten voorbereiden…';

  @override
  String get audioDescriptionStageGemini =>
      'Audiodescripties genereren met AI…';

  @override
  String get audioDescriptionStageTts => 'Spraak genereren…';

  @override
  String get audioDescriptionStageMixing => 'MP3 met audiodescriptie maken…';

  @override
  String get audioDescriptionCompleted => 'Audiodescriptie voltooid.';

  @override
  String get audioDescriptionCancelled =>
      'Maken van audiodescriptie geannuleerd.';

  @override
  String get audioDescriptionCancelling => 'Annuleren…';

  @override
  String get audioDescriptionGenerationFailed =>
      'Maken van audiodescriptie mislukt.';

  @override
  String get audioDescriptionGetGeminiKey => 'Gemini API-sleutel aanvragen';

  @override
  String get audioDescriptionKeepCharacterCatalog =>
      'Personagecatalogus opslaan en bijwerken: handig voor series';

  @override
  String get audioDescriptionCharacterCatalogChoose =>
      'Opgeslagen personagecatalogus kiezen';

  @override
  String get audioDescriptionCharacterCatalogNew => 'Nieuwe catalogus';

  @override
  String get audioDescriptionCharacterCatalogNameTitle => 'Personagecatalogus';

  @override
  String get audioDescriptionCharacterCatalogNamePrompt =>
      'Welke naam wil je de personagecatalogus geven?';

  @override
  String get audioDescriptionCharacterCatalogNameError =>
      'Voer een naam voor de personagecatalogus in.';

  @override
  String get audioDescriptionCharacterCatalogSaved =>
      'Personagecatalogus bijgewerkt.';

  @override
  String get audioDescriptionCharacterCatalogSaveWarning =>
      'De audiodescriptie is gemaakt, maar de personagecatalogus kon niet worden opgeslagen:';

  @override
  String get audioDescriptionRecognizeScreenText =>
      'Verhaalrelevante tekst in beeld herkennen';

  @override
  String get audioDescriptionHighDemandTitle => 'AI-dienst is bezet';

  @override
  String get audioDescriptionHighDemandMessage =>
      'De AI-dienst is na meerdere pogingen nog steeds niet beschikbaar. Wil je blijven wachten en het opnieuw proberen?';

  @override
  String get audioDescriptionContinueWaiting => 'Blijven wachten';

  @override
  String get audioDescriptionStopGeneration => 'Stoppen';

  @override
  String get audioDescriptionQuotaTitle => 'Gemini-quotum opgebruikt';

  @override
  String get audioDescriptionQuotaMessage =>
      'Het quotum van het huidige Gemini-model is opgebruikt. Je kunt een ander model kiezen, blijven wachten of stoppen.';

  @override
  String get audioDescriptionSwitchModel => 'Ander model kiezen';

  @override
  String get audioDescriptionOverlapTitle => 'Laatste terugvaloptie';

  @override
  String get audioDescriptionOverlapMessage =>
      'Geen van de gegenereerde beschrijvingen past veilig in een ruimte zonder dialoog. Wil je de laatste terugvaloptie gebruiken, waarbij de gesproken beschrijving mogelijk over dialogen heen klinkt? Deze optie wordt nooit automatisch ingeschakeld.';

  @override
  String get audioDescriptionAllowOverlap => 'Laatste terugvaloptie gebruiken';

  @override
  String get audioDescriptionResumeTitle =>
      'Eerder audiodescriptiewerk gevonden';

  @override
  String get audioDescriptionResumeMessage =>
      'Sonarpad heeft een compatibel controlepunt gevonden. Wil je verdergaan vanaf het laatst voltooide fragment of helemaal opnieuw beginnen?';

  @override
  String get audioDescriptionResume => 'Hervatten';

  @override
  String get audioDescriptionRestart => 'Opnieuw beginnen';

  @override
  String get audioDescriptionStageBriefRetry =>
      'Analyse opnieuw proberen met korte beschrijvingen…';

  @override
  String get audioDescriptionBriefRetryTitle =>
      'Opnieuw proberen met korte beschrijvingen';

  @override
  String get audioDescriptionBriefRetryMessage =>
      'Geen enkele gegenereerde beschrijving past veilig tussen de dialogen. Wil je de analyse eerst nog één keer proberen met zeer korte beschrijvingen, voordat je gesproken tekst over dialogen toestaat?';

  @override
  String get audioDescriptionRetryBrief => 'Opnieuw proberen in beknopte modus';

  @override
  String audioDescriptionProjectEditorDescriptionOption(
    String index,
    String time,
    String text,
  ) {
    return '$index. $time s. $text';
  }

  @override
  String audioDescriptionLanguageCountry(String language, String country) {
    return '$language ($country)';
  }

  @override
  String get audioDescriptionCancelConfirmation =>
      'Weet je zeker dat je het maken van de audiodescriptie wilt annuleren?';

  @override
  String get audioDescriptionEditProject => 'Bestaand project bewerken';

  @override
  String get audioDescriptionFindProject => 'Zoeken in Sonarpad-documenten';

  @override
  String get audioDescriptionBrowseProject => 'Bladeren…';

  @override
  String get audioDescriptionNoSavedProjects =>
      'Geen projecten gevonden in Sonarpad-documenten.';

  @override
  String get audioDescriptionContinueAi => 'Audiodescriptie met AI voortzetten';

  @override
  String get audioDescriptionNoCheckpoint =>
      'Geen onderbroken audiodescriptie voor deze video gevonden. Selecteer de eerder gebruikte originele video.';

  @override
  String get sonarTubeSaveFormatPrompt => 'Opslagformaat kiezen';

  @override
  String get sonarTubeSaveAsMp4 => 'Opslaan als MP4';

  @override
  String get sonarTubeSaveAsMp3 => 'Opslaan als MP3';

  @override
  String get developerReportText => 'Details van rapport';

  @override
  String get audioDescriptionCreateVideoOutput =>
      'Audiodescriptie in de video opslaan';

  @override
  String get audioDescriptionLoadCharacterCatalog => 'Personagecatalogus laden';

  @override
  String get audioDescriptionImportCharacterCatalog =>
      'Catalogus importeren uit bestand';

  @override
  String get audioDescriptionCharacterCatalogLoaded =>
      'Personagecatalogus geladen.';

  @override
  String get audioDescriptionCreateWithAi => 'Audiodescriptie maken met AI';

  @override
  String get settingsHomeCustomization => 'Startscherm aanpassen';

  @override
  String get settingsHomeCustomizationHint =>
      'Kies welke onderdelen worden getoond en, wanneer categorieën uitstaan, de volgorde ervan.';

  @override
  String get homeCategories => 'Categorieën';

  @override
  String get homeCategoriesHint =>
      'Onderdelen op het startscherm in categorieën indelen.';

  @override
  String get homeVisibleItems => 'Zichtbare onderdelen';

  @override
  String get homeReorderItems => 'Onderdelen herschikken';

  @override
  String get homeResetDefaults => 'Standaardinstellingen herstellen';

  @override
  String get homeResetDefaultsConfirmTitle => 'Startscherm herstellen?';

  @override
  String get homeResetDefaultsConfirmMessage =>
      'Alle beschikbare functies worden weer getoond, categorieën worden ingeschakeld en aangepaste volgordes worden gewist.';

  @override
  String get homeResetDefaultsDone =>
      'Standaardinstellingen van het startscherm hersteld.';

  @override
  String get homeReorderTitle => 'Startscherm herschikken';

  @override
  String get homeMoveItem => 'Onderdeel verplaatsen';

  @override
  String get homeDigitalLibrary => 'Digitale bibliotheek';

  @override
  String get homeTv => 'TV';

  @override
  String get homeRaiPlay => 'RaiPlay';

  @override
  String get homeLa7Play => 'LA7 Play';

  @override
  String get homeRaiPlaySound => 'RaiPlay Sound';

  @override
  String get homeOpeningHours => 'Openingstijden';

  @override
  String get homeDirectory => 'Plaatsen en bedrijven zoeken';

  @override
  String get treccaniTitle => 'Treccani-encyclopedie';

  @override
  String get treccaniSearchLabel => 'Zoeken in de Treccani-encyclopedie';

  @override
  String get treccaniNoResults => 'Geen Treccani-artikelen gevonden';

  @override
  String get treccaniWholeEntry => 'Volledig artikel';

  @override
  String get joinMediaTitle => 'Mediabestanden samenvoegen';

  @override
  String get joinMediaDescription =>
      'Voeg twee of meer audio- of videobestanden toe, kies hun volgorde en het uitvoerformaat en voeg ze samen tot één bestand.';

  @override
  String get joinMediaAddFiles => 'Mediabestanden toevoegen';

  @override
  String get joinMediaLoadingFiles => 'Gekozen bestanden controleren…';

  @override
  String get joinMediaFilesTitle => 'Samen te voegen bestanden';

  @override
  String get joinMediaNoFiles => 'Nog geen bestanden toegevoegd.';

  @override
  String get joinMediaVideoLabel => 'Video';

  @override
  String get joinMediaAudioLabel => 'Audio';

  @override
  String get joinMediaActionsHint =>
      'Beschikbare acties: Omhoog, Omlaag, Verwijderen.';

  @override
  String get joinMediaRemove => 'Verwijderen';

  @override
  String get joinMediaOutputMp4 =>
      'Uitvoerformaat: MP4. Bestanden met alleen audio krijgen een zwart videospoor; video\'s zonder geluid krijgen een stil audiospoor.';

  @override
  String get joinMediaOutputMp3 => 'Uitvoerformaat: MP3.';

  @override
  String get joinMediaJoin => 'Samenvoegen';

  @override
  String get joinMediaFileSkipped =>
      'Een bestand is overgeslagen omdat het niet toegankelijk is of geen bruikbare audio of video bevat.';

  @override
  String get joinMediaFilesAdded => 'Mediabestanden toegevoegd.';

  @override
  String get joinMediaRemoved => 'Onderdeel verwijderd.';

  @override
  String get joinMediaNeedTwoFiles =>
      'Voeg minstens twee bestanden toe om ze samen te voegen.';

  @override
  String get joinMediaProcessing => 'Mediabestanden samenvoegen';

  @override
  String get joinMediaCancelled => 'Samenvoegen geannuleerd.';

  @override
  String get joinMediaFailed =>
      'De mediabestanden konden niet worden samengevoegd.';

  @override
  String get joinMediaPreparing => 'Voorbereiden';

  @override
  String get joinMediaNormalizing => 'Bestand voorbereiden';

  @override
  String get joinMediaMerging => 'Bestanden samenvoegen';

  @override
  String get joinMediaVerifying => 'Eindcontrole';

  @override
  String get joinMediaCompleting => 'Afronden';

  @override
  String get joinMediaCompleted =>
      'Samenvoegen voltooid. Kies waar je het bestand wilt opslaan.';

  @override
  String get joinMediaFormat => 'Samenvoegformaat';

  @override
  String get joinMediaChooseFormat => 'Samenvoegformaat kiezen';

  @override
  String get joinMediaAudioFormatHint =>
      'Bij bestanden met alleen audio kun je kiezen uit MP3, M4A, WAV, FLAC, OGG, OPUS, AAC, WMA of AIFF. Standaard: MP3.';

  @override
  String get joinMediaVideoFormatHint =>
      'Bij video- of gemengde bestanden kun je kiezen uit MP4, MKV, MOV, AVI, WMV, MPEG/MPG, FLV, 3GP of TS. Standaard: MP4.';

  @override
  String get joinMediaCancelConfirmTitle => 'Samenvoegen annuleren?';

  @override
  String get joinMediaCancelConfirmMessage =>
      'Weet je zeker dat je wilt annuleren? Het actieve FFmpeg-proces wordt gestopt.';

  @override
  String get joinMediaKeepWorking => 'Doorgaan';

  @override
  String get joinMediaConfirmCancel => 'Samenvoegen annuleren';

  @override
  String get joinMediaCancelling => 'Annuleren…';

  @override
  String get selectDocuments => 'Documenten selecteren';

  @override
  String get deleteSelectedDocumentsConfirmation =>
      'De geselecteerde documenten definitief verwijderen?';

  @override
  String documentsRemovedCount(int count) {
    return 'Verwijderde documenten: $count.';
  }

  @override
  String get streamReconnecting => 'Opnieuw verbinden…';

  @override
  String get streamPlaybackRetryMessage =>
      'Het kanaal is niet gestart. Kies Opnieuw proberen om het streamadres te vernieuwen.';

  @override
  String get settingsMediaSpeedControl =>
      'Afspeelsnelheidsregeling inschakelen';

  @override
  String get settingsMediaSpeedControlHint =>
      'Toon de snelheidsregeling voor SonarTube, podcasts en andere opgenomen inhoud. Livestreams zijn uitgesloten.';

  @override
  String get settingsPreferRaiAudioDescription =>
      'Audiodescriptie gebruiken indien beschikbaar';

  @override
  String get settingsPreferRaiAudioDescriptionHint =>
      'Gebruik op Rai-zenders automatisch het audiodescriptiespoor als dit beschikbaar is. Schakel dit uit om de voorkeur te geven aan het gewone Italiaanse geluid.';

  @override
  String get mediaPlaybackSpeed => 'Afspeelsnelheid';

  @override
  String get mediaPlaybackSpeedNormal => 'Normaal';

  @override
  String get mediaPlaybackSpeedUnavailable =>
      'Deze snelheid wordt niet ondersteund voor deze inhoud. De vorige snelheid is hersteld.';

  @override
  String get mediaPlaybackSpeedRecoveryFailed =>
      'De afspeelsnelheid kon niet worden hersteld. Open de inhoud opnieuw om het nogmaals te proberen.';

  @override
  String mediaPlaybackSpeedChanged(String speed) {
    return 'Afspeelsnelheid: $speed';
  }

  @override
  String get routeServiceInvalidAddress => 'Ongeldig adres';

  @override
  String routeServiceGeocodingNetworkError(int statusCode) {
    return 'Netwerkfout bij adresopzoeking: HTTP $statusCode';
  }

  @override
  String routeServiceNetworkError(int statusCode) {
    return 'Netwerkfout bij routeberekening: HTTP $statusCode';
  }

  @override
  String get routeServiceServerError => 'Serverfout';

  @override
  String get routeServiceCalculationError =>
      'Serverfout bij het berekenen van de route';

  @override
  String get routeServiceUnauthorized =>
      'Geen toegang voor deze client. Werk Sonarpad bij of controleer de app-configuratie.';

  @override
  String get routeServiceStartNotFound => 'Startadres niet gevonden';

  @override
  String get routeServiceDestinationNotFound =>
      'Bestemmingsadres niet gevonden';

  @override
  String get radioLanguageRo => 'Roemeens';

  @override
  String get radioCountryOptionRo => 'Roemenië';

  @override
  String get sonarTubeServiceError => 'SonarTube-fout';

  @override
  String get sonarTubeServiceInvalidResponse =>
      'Ongeldig antwoord van SonarTube.';

  @override
  String get sonarTubeServiceInnerTubeError => 'Fout in de InnerTube-API.';

  @override
  String get sonarTubeServiceInvalidInnerTubeResponse =>
      'Ongeldig antwoord van InnerTube.';

  @override
  String get sonarTubeServiceNoStream =>
      'Er is geen afspeelbare stream beschikbaar.';

  @override
  String get sonarTubeServiceOnlyVideo =>
      'Alleen een video kan worden opgehaald.';

  @override
  String get sonarTubeServiceNotCollection =>
      'Een video is geen SonarTube-verzameling.';

  @override
  String get listTimestampToday => 'vandaag';

  @override
  String get listTimestampYesterday => 'gisteren';

  @override
  String get listTimestampDayBeforeYesterday => 'eergisteren';

  @override
  String get listTimestampTomorrow => 'morgen';

  @override
  String get listTimestampDayAfterTomorrow => 'overmorgen';

  @override
  String get articleTitleNotFound => 'Titel niet gevonden';

  @override
  String get articleUnknownTitle => 'Onbekende titel';

  @override
  String get articleAuthorPrefix => 'Door';

  @override
  String get audioDescriptionProjectEditorTitle =>
      'Audiodescriptieproject bewerken';

  @override
  String get audioDescriptionProjectOpen => 'Audiodescriptieproject openen';

  @override
  String get audioDescriptionProjectLabel => 'Project';

  @override
  String get audioDescriptionProjectChooseSource => 'Originele video kiezen';

  @override
  String get audioDescriptionProjectSource => 'Originele video';

  @override
  String get audioDescriptionProjectDescription => 'Beschrijving';

  @override
  String get audioDescriptionProjectDescriptionText => 'Beschrijvingstekst';

  @override
  String get audioDescriptionProjectPreviewDescription =>
      'Beschrijving beluisteren';

  @override
  String get audioDescriptionProjectApplyText => 'Tekst toepassen';

  @override
  String get audioDescriptionProjectDeleteDescription =>
      'Beschrijving verwijderen';

  @override
  String get audioDescriptionProjectDeleteConfirmation =>
      'De geselecteerde beschrijving uit het project verwijderen?';

  @override
  String get audioDescriptionProjectCannotDeleteLast =>
      'De enige beschrijving in het project kan niet worden verwijderd.';

  @override
  String get audioDescriptionProjectApplyVoice => 'Stem op project toepassen';

  @override
  String get audioDescriptionProjectReadingEngine => 'Voorleesengine';

  @override
  String get audioDescriptionProjectEdgeVoice => 'Microsoft Edge-stem';

  @override
  String get audioDescriptionProjectSystemVoice =>
      'Systeemstem / VoiceOver / Android';

  @override
  String get audioDescriptionProjectVoiceLanguage => 'Stemtaal';

  @override
  String get audioDescriptionProjectVoice => 'Stem';

  @override
  String get audioDescriptionProjectReexportMp3 => 'MP3 opnieuw exporteren';

  @override
  String get audioDescriptionProjectExportSrt => 'Exporteren als SRT';

  @override
  String get audioDescriptionProjectExportVtt => 'Exporteren als VTT';

  @override
  String get audioDescriptionProjectNormalWithDucking =>
      'normaal met volumeverlaging';

  @override
  String get audioDescriptionProjectExtendedPause => 'verlengde pauze';

  @override
  String get audioDescriptionProjectReady => 'Project gereed.';

  @override
  String get audioDescriptionProjectDescriptionApplied =>
      'Beschrijving gecontroleerd en opgeslagen in het project.';

  @override
  String get audioDescriptionProjectDescriptionDeleted =>
      'Beschrijving verwijderd en project opgeslagen.';

  @override
  String get audioDescriptionProjectVoiceChanged =>
      'Stem gewijzigd en alle beschrijvingen gecontroleerd.';

  @override
  String audioDescriptionProjectDescriptionTooLong(
    String actual,
    String available,
  ) {
    return 'De gegenereerde beschrijving duurt $actual seconden, maar er zijn slechts $available seconden beschikbaar. De vorige tekst is niet gewijzigd.';
  }

  @override
  String get audioDescriptionProjectSourceMissing =>
      'De originele video is niet beschikbaar. Kies deze voordat je de MP3 opnieuw exporteert.';

  @override
  String get audioDescriptionProjectInvalid =>
      'Het geselecteerde bestand is geen geldig Sonarpad-audiodescriptieproject.';

  @override
  String get audioDescriptionProjectUnsavedText =>
      'Pas de huidige tekst toe voordat je de MP3 opnieuw exporteert.';

  @override
  String get audioDescriptionProjectWorking => 'Project verwerken…';

  @override
  String get audioDescriptionProjectExported => 'Project geëxporteerd.';

  @override
  String get audioDescriptionProjectSelectFirst => 'Open eerst een project.';

  @override
  String get audioDescriptionProjectSelectDescription =>
      'Selecteer een beschrijving.';

  @override
  String audioDescriptionProjectDescriptionDetails(
    String source,
    String start,
    String end,
    String duration,
    String mode,
  ) {
    return 'Scène $source s; MP3 $start-$end s; stem $duration s; $mode';
  }

  @override
  String get audioDescriptionProjectShare => 'Delen';

  @override
  String get audioDescriptionProjectSaveDocuments =>
      'Opslaan in Sonarpad-documenten';

  @override
  String get audioDescriptionProjectSavedDocuments =>
      'Bestanden opgeslagen in Sonarpad-documenten.';

  @override
  String get audioDescriptionProjectCancel => 'Annuleren';

  @override
  String get audioDescriptionProjectChooseFromFiles =>
      'Video kiezen uit Bestanden';

  @override
  String get audioDescriptionProjectImportFromPhotos =>
      'Video importeren uit Foto’s';

  @override
  String get newsCategoryWorld => 'Wereld';

  @override
  String get newsCategoryBusiness => 'Economie';

  @override
  String get newsCategoryTechnology => 'Technologie';

  @override
  String get newsCategoryEntertainment => 'Amusement';

  @override
  String get newsCategorySports => 'Sport';

  @override
  String get newsCategoryHealth => 'Gezondheid';

  @override
  String get newsArticleSubscribersOnly =>
      'Dit artikel is uitsluitend voor abonnees.';

  @override
  String wikipediaSearchHttpError(int statusCode) {
    return 'Wikipedia-fout: $statusCode';
  }

  @override
  String wikipediaImportHttpError(int statusCode) {
    return 'Wikipedia-importfout: $statusCode';
  }

  @override
  String gutenbergSearchHttpError(int statusCode) {
    return 'Gutenberg-fout $statusCode';
  }

  @override
  String gutenbergDownloadHttpError(int statusCode) {
    return 'Downloadfout $statusCode';
  }

  @override
  String gutenbergEpubDownloadHttpError(int statusCode) {
    return 'EPUB-downloadfout $statusCode';
  }

  @override
  String get gutenbergInvalidBookId => 'Ongeldige Gutenberg-ID.';

  @override
  String get gutenbergDownloadTimeout =>
      'Het downloaden van Gutenberg duurt te lang. Probeer het later opnieuw of kies een ander formaat.';

  @override
  String get gutenbergUnreadableArchive =>
      'Het Gutenberg-ZIP-archief bevat geen leesbaar tekstbestand.';

  @override
  String get gutenbergUntitledBook => 'Zonder titel';

  @override
  String get gutenbergUnknownAuthor => 'Onbekende auteur';

  @override
  String get podcastCategoryAll => 'Alle categorieën';

  @override
  String get podcastCategoryArts => 'Kunst';

  @override
  String get podcastCategoryBusiness => 'Zakelijk';

  @override
  String get podcastCategoryComedy => 'Komedie';

  @override
  String get podcastCategoryEducation => 'Onderwijs';

  @override
  String get podcastCategoryFiction => 'Fictie';

  @override
  String get podcastCategoryGovernment => 'Overheid';

  @override
  String get podcastCategoryHealthAndFitness => 'Gezondheid en fitness';

  @override
  String get podcastCategoryHistory => 'Geschiedenis';

  @override
  String get podcastCategoryKidsAndFamily => 'Kinderen en gezin';

  @override
  String get podcastCategoryLeisure => 'Vrije tijd';

  @override
  String get podcastCategoryMusic => 'Muziek';

  @override
  String get podcastCategoryNews => 'Nieuws';

  @override
  String get podcastCategoryReligionAndSpirituality =>
      'Religie en spiritualiteit';

  @override
  String get podcastCategoryScience => 'Wetenschap';

  @override
  String get podcastCategorySocietyAndCulture => 'Maatschappij en cultuur';

  @override
  String get podcastCategorySports => 'Sport';

  @override
  String get podcastCategoryTechnology => 'Technologie';

  @override
  String get podcastCategoryTrueCrime => 'Waargebeurde misdaad';

  @override
  String get podcastCategoryTvAndFilm => 'TV en film';

  @override
  String get podcastCategoryBooks => 'Boeken';

  @override
  String get podcastCategoryDesign => 'Design';

  @override
  String get podcastCategoryFashionAndBeauty => 'Mode en schoonheid';

  @override
  String get podcastCategoryFood => 'Eten';

  @override
  String get podcastCategoryPerformingArts => 'Podiumkunsten';

  @override
  String get podcastCategoryVisualArts => 'Beeldende kunst';

  @override
  String get podcastCategoryCareers => 'Loopbaan';

  @override
  String get podcastCategoryEntrepreneurship => 'Ondernemerschap';

  @override
  String get podcastCategoryInvesting => 'Beleggen';

  @override
  String get podcastCategoryManagement => 'Management';

  @override
  String get podcastCategoryMarketing => 'Marketing';

  @override
  String get podcastCategoryNonProfit => 'Non-profit';

  @override
  String get podcastCategoryComedyInterviews => 'Komedie-interviews';

  @override
  String get podcastCategoryImprov => 'Improvisatie';

  @override
  String get podcastCategoryStandUp => 'Stand-upcomedy';

  @override
  String get podcastCategoryCourses => 'Cursussen';

  @override
  String get podcastCategoryHowTo => 'Handleidingen';

  @override
  String get podcastCategoryLanguageLearning => 'Talen leren';

  @override
  String get podcastCategorySelfImprovement => 'Zelfontwikkeling';

  @override
  String get podcastCategoryComedyFiction => 'Komische fictie';

  @override
  String get podcastCategoryDrama => 'Drama';

  @override
  String get podcastCategoryScienceFiction => 'Sciencefiction';

  @override
  String get podcastCategoryAlternativeHealth => 'Alternatieve gezondheid';

  @override
  String get podcastCategoryFitness => 'Fitness';

  @override
  String get podcastCategoryMedicine => 'Geneeskunde';

  @override
  String get podcastCategoryMentalHealth => 'Mentale gezondheid';

  @override
  String get podcastCategoryNutrition => 'Voeding';

  @override
  String get podcastCategorySexuality => 'Seksualiteit';

  @override
  String get podcastCategoryEducationForKids => 'Onderwijs voor kinderen';

  @override
  String get podcastCategoryParenting => 'Opvoeding';

  @override
  String get podcastCategoryPetsAndAnimals => 'Huisdieren en andere dieren';

  @override
  String get podcastCategoryStoriesForKids => 'Kinderverhalen';

  @override
  String get podcastCategoryAnimationAndManga => 'Animatie en manga';

  @override
  String get podcastCategoryAutomotive => 'Auto\'s';

  @override
  String get podcastCategoryAviation => 'Luchtvaart';

  @override
  String get podcastCategoryCrafts => 'Handwerken';

  @override
  String get podcastCategoryGames => 'Spellen';

  @override
  String get podcastCategoryHobbies => 'Hobby\'s';

  @override
  String get podcastCategoryHomeAndGarden => 'Huis en tuin';

  @override
  String get podcastCategoryVideoGames => 'Videospellen';

  @override
  String get podcastCategoryMusicCommentary => 'Muziekcommentaar';

  @override
  String get podcastCategoryMusicHistory => 'Muziekgeschiedenis';

  @override
  String get podcastCategoryMusicInterviews => 'Muziekinterviews';

  @override
  String get podcastCategoryBusinessNews => 'Zakelijk nieuws';

  @override
  String get podcastCategoryDailyNews => 'Dagelijks nieuws';

  @override
  String get podcastCategoryEntertainmentNews => 'Amusementsnieuws';

  @override
  String get podcastCategoryNewsCommentary => 'Nieuwscommentaar';

  @override
  String get podcastCategoryPolitics => 'Politiek';

  @override
  String get podcastCategorySportsNews => 'Sportnieuws';

  @override
  String get podcastCategoryTechNews => 'Technieuws';

  @override
  String get podcastCategoryBuddhism => 'Boeddhisme';

  @override
  String get podcastCategoryChristianity => 'Christendom';

  @override
  String get podcastCategoryHinduism => 'Hindoeïsme';

  @override
  String get podcastCategoryIslam => 'Islam';

  @override
  String get podcastCategoryJudaism => 'Jodendom';

  @override
  String get podcastCategoryReligion => 'Religie';

  @override
  String get podcastCategorySpirituality => 'Spiritualiteit';

  @override
  String get podcastCategoryAstronomy => 'Sterrenkunde';

  @override
  String get podcastCategoryChemistry => 'Scheikunde';

  @override
  String get podcastCategoryEarthSciences => 'Aardwetenschappen';

  @override
  String get podcastCategoryLifeSciences => 'Levenswetenschappen';

  @override
  String get podcastCategoryMathematics => 'Wiskunde';

  @override
  String get podcastCategoryNaturalSciences => 'Natuurwetenschappen';

  @override
  String get podcastCategoryNature => 'Natuur';

  @override
  String get podcastCategoryPhysics => 'Natuurkunde';

  @override
  String get podcastCategorySocialSciences => 'Sociale wetenschappen';

  @override
  String get podcastCategoryDocumentary => 'Documentaires';

  @override
  String get podcastCategoryPersonalJournals => 'Persoonlijke dagboeken';

  @override
  String get podcastCategoryPhilosophy => 'Filosofie';

  @override
  String get podcastCategoryPlacesAndTravel => 'Reizen en bestemmingen';

  @override
  String get podcastCategoryRelationships => 'Relaties';

  @override
  String get podcastCategoryBaseball => 'Honkbal';

  @override
  String get podcastCategoryBasketball => 'Basketbal';

  @override
  String get podcastCategoryCricket => 'Cricket';

  @override
  String get podcastCategoryFantasySports => 'Fantasysport';

  @override
  String get podcastCategoryFootball => 'American football';

  @override
  String get podcastCategoryGolf => 'Golf';

  @override
  String get podcastCategoryHockey => 'Hockey';

  @override
  String get podcastCategoryRugby => 'Rugby';

  @override
  String get podcastCategoryRunning => 'Hardlopen';

  @override
  String get podcastCategorySoccer => 'Voetbal';

  @override
  String get podcastCategorySwimming => 'Zwemmen';

  @override
  String get podcastCategoryTennis => 'Tennis';

  @override
  String get podcastCategoryVolleyball => 'Volleybal';

  @override
  String get podcastCategoryWilderness => 'Wildernis';

  @override
  String get podcastCategoryWrestling => 'Worstelen';

  @override
  String get podcastCategoryAfterShows => 'Nabesprekingen';

  @override
  String get podcastCategoryFilmHistory => 'Filmgeschiedenis';

  @override
  String get podcastCategoryFilmInterviews => 'Filminterviews';

  @override
  String get podcastCategoryFilmReviews => 'Filmrecensies';

  @override
  String get podcastCategoryTvReviews => 'TV-recensies';

  @override
  String get weatherConditionClearSky => 'Heldere hemel';

  @override
  String get weatherConditionMainlyClear => 'Overwegend helder';

  @override
  String get weatherConditionPartlyCloudy => 'Halfbewolkt';

  @override
  String get weatherConditionOvercast => 'Geheel bewolkt';

  @override
  String get weatherConditionFog => 'Mist';

  @override
  String get weatherConditionRimeFog => 'Aanvriezende mist';

  @override
  String get weatherConditionLightDrizzle => 'Lichte motregen';

  @override
  String get weatherConditionModerateDrizzle => 'Matige motregen';

  @override
  String get weatherConditionDenseDrizzle => 'Dichte motregen';

  @override
  String get weatherConditionLightFreezingDrizzle =>
      'Lichte aanvriezende motregen';

  @override
  String get weatherConditionDenseFreezingDrizzle =>
      'Dichte aanvriezende motregen';

  @override
  String get weatherConditionLightRain => 'Lichte regen';

  @override
  String get weatherConditionModerateRain => 'Matige regen';

  @override
  String get weatherConditionHeavyRain => 'Zware regen';

  @override
  String get weatherConditionLightFreezingRain => 'Lichte ijzel';

  @override
  String get weatherConditionHeavyFreezingRain => 'Zware ijzel';

  @override
  String get weatherConditionLightSnowfall => 'Lichte sneeuwval';

  @override
  String get weatherConditionModerateSnowfall => 'Matige sneeuwval';

  @override
  String get weatherConditionHeavySnowfall => 'Zware sneeuwval';

  @override
  String get weatherConditionSnowGrains => 'Sneeuwkorrels';

  @override
  String get weatherConditionLightRainShowers => 'Lichte regenbuien';

  @override
  String get weatherConditionModerateRainShowers => 'Matige regenbuien';

  @override
  String get weatherConditionViolentRainShowers => 'Zeer zware regenbuien';

  @override
  String get weatherConditionLightSnowShowers => 'Lichte sneeuwbuien';

  @override
  String get weatherConditionHeavySnowShowers => 'Zware sneeuwbuien';

  @override
  String get weatherConditionThunderstorm => 'Onweer';

  @override
  String get weatherConditionThunderstormLightHail => 'Onweer met lichte hagel';

  @override
  String get weatherConditionThunderstormHeavyHail => 'Onweer met zware hagel';

  @override
  String get documentsImportFromFiles => 'Importeren uit Bestanden';

  @override
  String get sonarTubeOpenUrl => 'URL openen';

  @override
  String get sonarTubeUrlPrompt => 'Plak een URL van een YouTube-video';

  @override
  String get sonarMusicAll => 'Alles';

  @override
  String get sonarMusicSong => 'Nummers';

  @override
  String get sonarMusicVideo => 'Muziekvideo\'s';

  @override
  String get sonarMusicAlbum => 'Albums';

  @override
  String get sonarMusicAllAlbums => 'Alle albums';

  @override
  String get sonarMusicArtist => 'Artiesten';

  @override
  String get sonarMusicPlaylist => 'Afspeellijsten';

  @override
  String get sonarMusicFavorites => 'Favorieten';

  @override
  String get sonarMusicRecent => 'Onlangs afgespeeld';

  @override
  String get sonarMusicOpen => 'URL openen';

  @override
  String get sonarMusicLoad => 'Meer laden';

  @override
  String get sonarMusicArtistOpen => 'Naar artiest gaan';

  @override
  String get sonarMusicAlbumOpen => 'Naar album gaan';

  @override
  String get sonarMusicPlayAll => 'Alles afspelen';

  @override
  String get sonarMusicShare => 'Delen';

  @override
  String get sonarMusicAdd => 'Toevoegen aan favorieten';

  @override
  String get sonarMusicRemove => 'Uit favorieten verwijderen';

  @override
  String get sonarMusicEmpty => 'Geen resultaten';

  @override
  String get sonarMusicInvalid => 'Kan dit onderdeel niet openen';

  @override
  String get sonarMusicDescription => 'Beschrijving';

  @override
  String get sonarMusicShuffle => 'Willekeurig afspelen';

  @override
  String get sonarMusicSave => 'Media opslaan';

  @override
  String get sonarMusicSuggest => 'Aanbevelingen';

  @override
  String get sonarMusicSearchHint => 'Nummer, artiest of album';

  @override
  String get catalogUntitled => 'Zonder titel';

  @override
  String get catalogUnknownAuthor => 'Onbekende auteur';

  @override
  String get librivoxChapterFallback => 'Hoofdstuk';

  @override
  String get internetArchiveAudioFallback => 'Audio';

  @override
  String librivoxHttpError(int statusCode) {
    return 'LibriVox-fout $statusCode';
  }

  @override
  String get librivoxBookNotFound => 'Luisterboek niet gevonden.';

  @override
  String internetArchiveHttpError(int statusCode) {
    return 'Internet Archive $statusCode';
  }

  @override
  String poetryDbHttpError(int statusCode) {
    return 'PoetryDB-fout $statusCode';
  }

  @override
  String get cloudFilePickerLoading => 'Bestand laden';

  @override
  String get cloudFilePickerPreparing => 'Cloudbestand voorbereiden…';

  @override
  String get cloudFilePickerUnknownSize => 'Laden…';

  @override
  String get cloudFilePickerCancelling => 'Annuleren…';

  @override
  String get audioPlaybackNotificationChannelName => 'Audio afspelen';

  @override
  String get documentExportFallbackName => 'Document';

  @override
  String get documentExportAudiobookSuffix => 'luisterboek';

  @override
  String get convertMediaWavFloat32 => '32-bits zwevendekommagetal';

  @override
  String get cloudFilePickerCopying => 'Bestand naar Sonarpad kopiëren';

  @override
  String get audioDescriptionNonverbalVocals =>
      'Beschrijvingen toestaan tijdens niet-verbale stemgeluiden';

  @override
  String get importVideoFromGallery => 'Uit galerij kiezen';

  @override
  String get sharedVideoOpen => 'Video openen';

  @override
  String get videoTypeUnavailable => 'Dit type video kan niet worden geopend.';

  @override
  String get developerReportEmailOptional =>
      'E-mail (optioneel, voor een antwoord)';

  @override
  String get developerReportEmailInvalid =>
      'Voer een geldig e-mailadres in of laat het veld leeg.';

  @override
  String get convertMediaDestination => 'Bestemming voor geconverteerd bestand';

  @override
  String get exportAskEveryTime => 'Elke keer vragen';

  @override
  String get selectAudioTrack => 'Audiotrack selecteren';

  @override
  String get radioSearchSongWithSonarMusic => 'Zoek het nummer met SonarMusic';

  @override
  String get radioRecognizeSong => 'Nummer herkennen';

  @override
  String get radioSongListening => 'Nummer wordt herkend…';

  @override
  String get radioSongNoMatch => 'Nummer niet herkend.';

  @override
  String get radioSongFailed =>
      'Kan het nummer niet herkennen. Probeer het opnieuw.';

  @override
  String get castToDevice => 'Casten naar een apparaat';

  @override
  String get castAirPlay => 'Kies een AirPlay-apparaat';

  @override
  String get castFormatRejected => 'Dit apparaat ondersteunt dit formaat niet.';

  @override
  String get castNoDevices =>
      'Geen apparaten gevonden. Controleer of beide apparaten hetzelfde wifinetwerk gebruiken en probeer het opnieuw.';

  @override
  String get castFailure =>
      'Casten mislukt of verbinding verbroken. Je kunt doorgaan op dit apparaat.';

  @override
  String get castResumeHere => 'Op dit apparaat hervatten';

  @override
  String get settingsShowCast =>
      '«Casten naar een apparaat» tonen in compatibele spelers';

  @override
  String get castStop => 'Casten stoppen';

  @override
  String get settingsHideCalendarSaints => 'Heiligen in de kalender verbergen';

  @override
  String get markdownFormat => 'Markdown (.md)';

  @override
  String get htmlFormat => 'HTML (.html)';

  @override
  String get recordingNotAdvancing =>
      'De opname ontvangt geen nieuwe gegevens. Controleer je verbinding en start de opname zo nodig opnieuw.';

  @override
  String get sonarTubeChannelCourses => 'Cursussen';

  @override
  String get sonarTubeChannelPodcasts => 'Podcasts';

  @override
  String get favoriteVideosLatest => 'Nieuwste video’s';

  @override
  String get favoriteVideosTitle => 'Nieuwste video’s uit favorieten';

  @override
  String get favoriteVideosPartial =>
      'Sommige kanalen konden niet worden geladen. Video\'s van de andere kanalen worden getoond.';

  @override
  String get favoritesSortAlphabetically => 'Alfabetisch sorteren';

  @override
  String get saveMediaContent => 'Inhoud opslaan';

  @override
  String get saveMp4WithAudiodescription => 'MP4 met audiodescriptie opslaan';

  @override
  String get audioDescriptionProjectSegment => 'Opnieuw te analyseren segment';

  @override
  String get audioDescriptionProjectReanalyze => 'Segment opnieuw analyseren';

  @override
  String get audioDescriptionProjectReanalyzeConfirm =>
      'Het geselecteerde segment opnieuw analyseren? Bijgewerkte teksten vervangen overeenkomstige beschrijvingen, met behoud van opgeslagen tijdcodes. Nieuwe beschrijvingen worden alleen in beschikbare stiltes toegevoegd. Het bestand met audiodescriptie moet opnieuw worden geëxporteerd.';

  @override
  String get convertMediaDocumentAudiobookHint =>
      'Om een document in een luisterboek om te zetten, ga je naar Documenten → Importeren uit Bestanden. Kies na het importeren Document exporteren → MP3-luisterboek (.mp3).';

  @override
  String audioDescriptionProjectEditorSegmentOption(
    int index,
    String start,
    String end,
  ) {
    return '$index: $start – $end';
  }

  @override
  String get raiPlayMediaUnavailable =>
      'RaiPlay heeft na verschillende pogingen geen afspeelbaar adres teruggegeven. De inhoud is mogelijk tijdelijk niet beschikbaar. Probeer het later opnieuw.';

  @override
  String get concertsTicketOneLogin => 'Aanmelden met je TicketOne-account';

  @override
  String get concertsTicketOneRegister => 'Een nieuw TicketOne-account maken';

  @override
  String get savePdfWithoutPassword => 'PDF opslaan zonder wachtwoord';

  @override
  String get pdfUnprotectedCopyDescription =>
      'Sla een kopie van de PDF zonder wachtwoord op, met behoud van de opmaak en inhoud. De oorspronkelijke PDF blijft ongewijzigd.';

  @override
  String get onlineDictionaryTitle => 'Onlinewoordenboek';

  @override
  String get onlineDictionaryWord => 'Woord:';

  @override
  String get onlineDictionaryLanguage => 'Woordenboektaal:';

  @override
  String get onlineDictionaryDefinitions => 'Definities';

  @override
  String get onlineDictionarySynonyms => 'Synoniemen';

  @override
  String get onlineDictionaryNotFound => 'Woord niet gevonden.';

  @override
  String get onlineDictionaryLimited =>
      'Resultaat te groot. Verfijn de zoekopdracht.';

  @override
  String get onlineDictionaryTranslation => 'Vertaaltaal van het woordenboek:';

  @override
  String get onlineDictionaryNone => 'Geen';

  @override
  String onlineDictionaryEntryTitle(String word, String language) {
    return '$word — $language';
  }

  @override
  String onlineDictionaryDefinition(int number, String text) {
    return '$number. $text';
  }

  @override
  String onlineDictionarySource(String url) {
    return 'Wiktionary — CC BY-SA 4.0\n$url';
  }

  @override
  String get podcastRecorderTitle => 'Podcast opnemen';

  @override
  String get podcastRecorderHint =>
      'Neem alleen de microfoon op. Je kunt later optioneel achtergrondmuziek toevoegen. Volumeniveaus gelden voor de hele opname. Gebruik een koptelefoon om te voorkomen dat de schermlezer via de luidsprekers wordt opgenomen. Schakel achtergrondopname in om van app te wisselen of het scherm te vergrendelen; anders pauzeert de opname. Stereo hangt af van de microfoon en het apparaat.';

  @override
  String get podcastRecorderMicVolume => 'Microfoonvolume';

  @override
  String get podcastRecorderMusicVolume => 'Volume van achtergrondmuziek';

  @override
  String get podcastRecorderListenToMusic =>
      'Achtergrondmuziek beluisteren tijdens de opname. Gebruik een koptelefoon om te voorkomen dat de microfoon ook de achtergrondmuziek opneemt.';

  @override
  String get podcastRecorderChooseMusic =>
      'Achtergrondmuziek kiezen (optioneel)';

  @override
  String get podcastRecorderRemoveMusic => 'Achtergrondmuziek verwijderen';

  @override
  String get podcastRecorderReady =>
      'Opname gereed. Pas het volume aan, luister en sla op.';

  @override
  String get podcastRecorderRecovered =>
      'Vorige opname hersteld. Je kunt deze beluisteren en opslaan.';

  @override
  String get podcastRecorderPermission =>
      'Sta microfoontoegang toe in de apparaatinstellingen om op te nemen.';

  @override
  String get podcastRecorderLeave =>
      'Dit scherm verlaten? De opname stopt en wordt bewaard voor je volgende bezoek.';

  @override
  String get podcastRecorderDiscard =>
      'Deze opname verwijderen? Eventuele eerder in Documenten opgeslagen kopieën blijven beschikbaar.';

  @override
  String get podcastRecorderChooseIntro => 'Intro kiezen (optioneel)';

  @override
  String get podcastRecorderChooseOutro => 'Outro kiezen (optioneel)';

  @override
  String get podcastRecorderRemoveIntro => 'Intro verwijderen';

  @override
  String get podcastRecorderRemoveOutro => 'Outro verwijderen';

  @override
  String get dutch => 'Nederlands';

  @override
  String get newsTranslateToInterface => 'Vertalen naar het Nederlands';

  @override
  String get newsTranslationCompleted => 'Vertaling voltooid';

  @override
  String get newsTranslating => 'Bezig met vertalen';

  @override
  String get newsShowOriginal => 'Oorspronkelijk artikel tonen';

  @override
  String get newsTranslationFailed =>
      'Vertaling mislukt. Probeer het opnieuw; het oorspronkelijke artikel blijft beschikbaar.';

  @override
  String get newsTranslationPartial =>
      'Gedeeltelijke vertaling: er is een fout opgetreden. Alleen de reeds vertaalde delen worden getoond. U kunt teruggaan naar het oorspronkelijke artikel.';

  @override
  String get translateDocument => 'Document vertalen';

  @override
  String get translationTargetLanguage => 'Doeltaal';

  @override
  String get startTranslation => 'Vertaling starten';

  @override
  String get documentTranslatedSuffix => 'vertaald';

  @override
  String get documentTranslationPartial =>
      'Gedeeltelijke vertaling: een fout heeft de vertaling onderbroken. Het nieuwe document bevat de reeds vertaalde delen. Het origineel is ongewijzigd.';

  @override
  String get documentTranslationTextOnly =>
      'De vertaling wordt opgeslagen als een nieuw tekstdocument (.txt), zonder de oorspronkelijke opmaak.';

  @override
  String get translatorTitle => 'Vertaler';

  @override
  String get translationSourceLanguage => 'Brontaal';

  @override
  String get translationDetectLanguage => 'Automatisch detecteren';

  @override
  String get translationInputText => 'Te vertalen tekst';

  @override
  String get translationChooseFile => 'Bestand kiezen';

  @override
  String get translationResult => 'Vertaalresultaat';

  @override
  String get translationTranslatedText => 'Vertaalde tekst';

  @override
  String get translationOriginalText => 'Oorspronkelijke tekst';

  @override
  String get translationSave => 'Vertaling opslaan';

  @override
  String get translationLibraryDocuments => 'Documenten · Sonarpad';

  @override
  String get sonarTubeChooseTranscriptLanguage => 'Kies de transcriptietaal';

  @override
  String get sonarTubeAutomaticCaptions =>
      'Automatisch gegenereerde ondertitels';

  @override
  String get mediaCutterSaveScope => 'Wat opslaan';

  @override
  String get mediaCutterSaveAll => 'Het hele bestand opslaan';

  @override
  String mediaCutterSaveOnlyPart(int part) {
    return 'Alleen deel $part opslaan';
  }

  @override
  String get mediaCutterExportVideo => 'Audio als video exporteren';

  @override
  String get mediaCutterAudioOnly => 'Alleen audio';

  @override
  String get mediaCutterBlackVideo => 'Video met zwart beeld';

  @override
  String get mediaCutterImageVideo => 'Video met gekozen afbeelding';

  @override
  String get mediaCutterChooseImage => 'Afbeelding kiezen';

  @override
  String get mediaCutterGoToTime => 'Ga naar tijd…';

  @override
  String get mediaCutterTimeHint => 'Seconden, mm:ss of hh:mm:ss';

  @override
  String get mediaCutterInvalidTime =>
      'Voer een geldige tijd binnen de bestandsduur in.';

  @override
  String get mediaCutterClearMarkers => 'Markeringen wissen';

  @override
  String get mediaCutterMarkersCleared =>
      'Markeringen gewist. Toegepaste knipbewerkingen blijven behouden.';

  @override
  String get mediaCutterInsertMedia => 'Ander bestand invoegen…';

  @override
  String get mediaCutterInsertBefore => 'Invoegen vóór…';

  @override
  String get mediaCutterAtEnd => 'Aan het einde';

  @override
  String get mediaCutterMediaInserted =>
      'Bestand ingevoegd. Bestaande knipbewerkingen en effecten blijven behouden.';

  @override
  String get cloudSyncTitle => 'Cloud sync';

  @override
  String get cloudSyncDescription =>
      'Sync radio, news, TV, podcasts and SonarTube. Files and passwords stay on this device.';

  @override
  String get cloudSyncCreate => 'Start on this device';

  @override
  String get cloudSyncJoin => 'Connect using a code';

  @override
  String get cloudSyncCode => 'Connection code';

  @override
  String get cloudSyncNow => 'Sync now';

  @override
  String get cloudSyncInvite => 'Connect another device';

  @override
  String get cloudSyncCodeHelp =>
      'On your other device, open Cloud sync, choose I already have a code and enter this code. Single-use, valid for 10 minutes.';

  @override
  String get cloudSyncDisconnect => 'Disconnect this device';

  @override
  String get cloudSyncDisconnectConfirm =>
      'Disconnect this device? Favorites remain available here.';

  @override
  String get cloudSyncReady => 'Device connected';

  @override
  String get cloudSyncDone => 'Sync completed';

  @override
  String get cloudSyncLocalSaveFailed =>
      'SonarPad kon de synchronisatiegegevens niet volledig opslaan op dit apparaat. Probeer het opnieuw.';

  @override
  String get cloudSyncFailed =>
      'Sync failed. Local data is preserved. Check your connection and retry. If this device was revoked, disconnect it and connect again.';

  @override
  String get cloudSyncBadCode =>
      'Invalid or expired code. Generate a new code on the other device.';

  @override
  String get cloudSyncCollections => 'Favorieten en verzamelingen';

  @override
  String get cloudSyncPreferences => 'Modulevoorkeuren';

  @override
  String get sonarTubeSearchVideos => 'Video’s';

  @override
  String get cloudSyncHaveCode => 'I already have a code';

  @override
  String get cloudSyncOptions => 'Sync options';

  @override
  String get cloudSyncFirstHelp =>
      'Is this your first device? Choose Start on this device to receive a code for your other devices. If you already have a code, choose I already have a code.';

  @override
  String get cloudSyncConnectedHelp =>
      'Choose Sync now to update favorites and preferences. To connect another device, generate a code.';

  @override
  String get cloudSyncOptionsHelp =>
      'Choose what to sync or disconnect this device. Usually these options need no changes.';

  @override
  String get cloudSyncJoinHelp =>
      'Enter the 8-digit code generated on your other device.';

  @override
  String get cloudSyncWorking => 'Syncing…';

  @override
  String get cloudSyncPending => 'Changes waiting to sync.';

  @override
  String get cloudSyncUpToDate => 'Everything synced.';

  @override
  String get cloudSyncRetrying => 'Sync pending. Will retry automatically.';

  @override
  String get cloudSyncPaused => 'Sync disabled in options.';

  @override
  String cloudSyncLastUpdate(String dateTime) {
    return 'Last sync: $dateTime.';
  }

  @override
  String get cloudSyncAutomaticHelp =>
      'Sync runs automatically while you use the app. You can also choose Sync now.';

  @override
  String get clearFavorites => 'Favorieten wissen';

  @override
  String get confirmClearFavorites =>
      'Weet je zeker dat je alle favorieten in deze sectie wilt verwijderen?';

  @override
  String get clearPodcastSubscriptions => 'Alle abonnementen verwijderen';

  @override
  String get confirmClearPodcastSubscriptions =>
      'Weet je zeker dat je alle podcastabonnementen wilt verwijderen? Gedownloade bestanden worden niet verwijderd.';

  @override
  String get podcastRecorderChannels => 'Opnamekanalen';

  @override
  String get podcastRecorderMono => 'Mono';

  @override
  String get podcastRecorderStereo => 'Stereo';

  @override
  String get podcastRecorderBackground => 'Blijven opnemen op de achtergrond';

  @override
  String get alphabeticalSortCompleted => 'Alfabetisch sorteren voltooid.';

  @override
  String get weatherDailySituation => 'Dagverwachting';

  @override
  String get podcastBookmarks => 'Podcastbladwijzers';

  @override
  String get podcastNoBookmarks => 'Geen podcastbladwijzers.';

  @override
  String audioDescriptionRepairText(
    String time,
    String actual,
    String available,
  ) {
    return 'De beschrijving op $time duurt $actual s; er is $available s beschikbaar. Wilt u de tekst inkorten?';
  }

  @override
  String get mediaCutterAudioCutMode => 'Audioknipmodus';

  @override
  String get mediaCutterAudioCutAuto =>
      'Automatisch: zonder hercodering waar mogelijk';

  @override
  String get mediaCutterAudioCutPrecise => 'Nauwkeurig knippen met hercodering';

  @override
  String recordingScheduleMissed(String title) {
    return 'De geplande opname van ‘$title’ is niet voltooid: Sonarpad werd na het einde van het programma opnieuw geopend.';
  }

  @override
  String get manageAllBookmarks => 'Alle bladwijzers beheren';

  @override
  String get noSavedBookmarks => 'Geen opgeslagen bladwijzers.';

  @override
  String get deleteAllBookmarks => 'Alle bladwijzers verwijderen';

  @override
  String get deleteAllBookmarksConfirmation =>
      'Alle bladwijzers verwijderen? Documenten en mediabestanden worden niet verwijderd.';

  @override
  String get splitDocument => 'Document splitsen';

  @override
  String get splitMethod => 'Splitsmethode';

  @override
  String get splitByParts => 'In delen splitsen';

  @override
  String get splitByCharacters => 'Op aantal tekens splitsen';

  @override
  String get splitPartCount => 'Aantal delen';

  @override
  String get splitCharacterCount => 'Tekens per deel';

  @override
  String get splitCustom => 'Aangepast';

  @override
  String splitRange(int max) {
    return 'Voer een getal tussen 1 en $max in.';
  }

  @override
  String splitSaved(int count) {
    return 'Delen opgeslagen in Documenten: $count.';
  }

  @override
  String get splitMediaFile => 'Mediabestand splitsen';

  @override
  String get la7ProtectedContentTitle => 'Beveiligde inhoud';

  @override
  String get la7RetryInSafari => 'Opnieuw proberen in Safari';

  @override
  String get la7OpenProtectedEpisodePrompt =>
      'Wil je de aflevering afspelen in de ingebouwde browser van Sonarpad? Als LA7 een cookiemelding toont, kiest Sonarpad ervoor om door te gaan zonder te accepteren.';
}
