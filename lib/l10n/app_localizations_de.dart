// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get libraReadingTest => 'Lesetest mit Libra TTS';

  @override
  String get libraReadingTestInfo =>
      'Nina liest zweimal dieselben kurzen Nachrichten auf Italienisch vor. Sie können den Test jederzeit beenden. Die Zeiten werden im Diagnoseprotokoll gespeichert.';

  @override
  String get libraExportEngine =>
      'Libra TTS. Hochwertige Sprachausgabe direkt auf dem Gerät. Die Erzeugung kann einige Zeit dauern.';

  @override
  String get libraTtsName => 'Libra TTS';

  @override
  String get libraCpuChoose =>
      'Wie viele Threads soll Libra zum Vorlesen verwenden?';

  @override
  String libraCpuResult(int threads, String seconds) {
    return '$threads Threads, durchschnittlich $seconds Sekunden';
  }

  @override
  String libraCpuApplied(int threads) {
    return 'Libra TTS verwendet jetzt $threads Threads.';
  }

  @override
  String get libraCpuTest =>
      'Geschwindigkeit von Libra TTS mit unterschiedlicher Threadanzahl testen';

  @override
  String get libraCpuTestDone =>
      'Test abgeschlossen. Die gemessenen Zeiten stehen im Protokoll und lassen sich mit der Diagnose versenden.';

  @override
  String get libraRemoveModel => 'Libra-TTS-Modell vom Gerät entfernen';

  @override
  String get libraRemoveConfirmation =>
      'Das Libra-TTS-Modell löschen? Wenn du eine Libra-Stimme verwendest, kannst du es erneut herunterladen.';

  @override
  String get libraModelRemoved =>
      'Das Libra-TTS-Modell wurde vom Gerät gelöscht.';

  @override
  String get libraModelBusy =>
      'Das Libra-TTS-Modell wird gerade verwendet. Versuche es nach Abschluss des Vorgangs erneut.';

  @override
  String get libraDownloadPrompt =>
      'Libra-TTS-Stimmen zum Offline-Lesen herunterladen? Der Download ist 778 MB groß. Für die Installation sind 3 GB freier Speicherplatz erforderlich.';

  @override
  String get cinemaTrailerRegion =>
      'Dieser Trailer ist in deinem Land nicht verfügbar.';

  @override
  String get cinemaNoPlayableFormat =>
      'YouTube bietet diesen Trailer in keinem abspielbaren Format an.';

  @override
  String get convertMediaVideoQuality => 'Videoqualität';

  @override
  String get convertMediaOriginalQuality => 'Originalqualität';

  @override
  String sonarTubeScheduledVideoUnavailable(String schedule) {
    return '$schedule. Dieses Video ist derzeit nicht verfügbar.';
  }

  @override
  String get filterByLetter => 'Nach Anfangsbuchstaben filtern';

  @override
  String get sonarpadAudiodescriptionsSearchLabel =>
      'Sonarpad-Audiodeskriptionen suchen';

  @override
  String get goToPreviousFile => 'Zur vorherigen Datei';

  @override
  String get goToNextFile => 'Zur nächsten Datei';

  @override
  String get playEntireFolder => 'Gesamten Ordner abspielen';

  @override
  String get resumeFolderPlayback => 'Ordnerwiedergabe fortsetzen';

  @override
  String get documentsSortByDateAdded => 'Nach Hinzufügedatum sortieren';

  @override
  String get documentsSortedByDateAdded =>
      'Dokumente nach Hinzufügedatum sortiert, neueste zuerst.';

  @override
  String get hideVideoControls => 'Videosteuerung ausblenden';

  @override
  String get showVideoControls => 'Videosteuerung einblenden';

  @override
  String get audioDescriptionDialogueOverlap =>
      'Audiodeskriptionen während Dialogen und Kommentaren zulassen';

  @override
  String get placesPhoneQuery => 'Telefonnummer eingeben';

  @override
  String get placesPhoneInvalid =>
      'Geben Sie eine gültige Telefonnummer mit Vorwahl ein.';

  @override
  String get routeDeparture => 'Abfahrt';

  @override
  String get routeLeaveNow => 'Jetzt abfahren';

  @override
  String get routeLeaveAt => 'Abfahrt um';

  @override
  String get routeDepartureTimeZone => 'Zeitzone der Abfahrt';

  @override
  String get placesPeopleSearch => 'Personen suchen';

  @override
  String get placesPhoneSearch => 'Telefonnummer suchen';

  @override
  String get cloudSyncConfirmDeletions => 'Löschungen bestätigen';

  @override
  String get cloudSyncDeleteOutgoing =>
      'Diese Einträge aus der Cloud und von anderen Geräten löschen? Wählen Sie Nein, wenn Sie dies nicht angefordert haben.';

  @override
  String get cloudSyncDeleteIncoming =>
      'Diese Einträge auf diesem Gerät gemäß der Cloud löschen? Wählen Sie Nein, wenn Sie dies nicht angefordert haben.';

  @override
  String get cloudSyncDeletionPending =>
      'Unerwartetes Entfernen blockiert. Löschungen werden nur nach einem ausdrücklichen Löschbefehl übertragen.';

  @override
  String get cloudSyncFavoriteArticles => 'Gespeicherte Artikel';

  @override
  String get routeTransit => 'Öffentliche Verkehrsmittel';

  @override
  String get placesCategory => 'Kategorie';

  @override
  String get placesAddress => 'Adresse';

  @override
  String get placesPhone => 'Telefon';

  @override
  String get placesWebsite => 'Website';

  @override
  String get placesRating => 'Bewertung: %stars% von 5 Sternen';

  @override
  String get placesReviews => ' (%count% Rezensionen)';

  @override
  String get placesUnavailable => 'nicht verfügbar';

  @override
  String get placesStatus => 'Öffnungsstatus';

  @override
  String get placesHours => 'Öffnungszeiten';

  @override
  String get placesHoursMissing => 'Öffnungszeiten nicht verfügbar';

  @override
  String get placesToday => 'Heute';

  @override
  String get placesTomorrow => 'Morgen';

  @override
  String get placesRange => 'von %start% bis %end%';

  @override
  String get placesNextDay => ' am folgenden Tag';

  @override
  String get placesQuery => 'Ort oder Unternehmen eingeben';

  @override
  String get placesLocation => 'Stadt / Adresse (optional)';

  @override
  String get appTitle => 'Sonarpad';

  @override
  String get appLanguage => 'App-Sprache';

  @override
  String get settingsTheme => 'App-Design';

  @override
  String get settingsThemeSystem => 'System';

  @override
  String get settingsThemeLight => 'Hell';

  @override
  String get settingsThemeDark => 'Dunkel';

  @override
  String get settingsWeatherTemperatureUnit => 'Temperatureinheit für Wetter';

  @override
  String get weatherTemperatureCelsius => 'Celsius (°C)';

  @override
  String get weatherTemperatureFahrenheit => 'Fahrenheit (°F)';

  @override
  String get homeSemanticsLabel => 'Sonarpad, Startbildschirm';

  @override
  String get settings => 'Einstellungen';

  @override
  String get settingsHint => 'Einstellungen öffnen';

  @override
  String get info => 'Über Sonarpad';

  @override
  String get infoHint => 'App-Informationen öffnen';

  @override
  String get categoryReading => 'Lesen und Dokumente';

  @override
  String get categoryMedia => 'Medien und Unterhaltung';

  @override
  String get sonarTubeTitle => 'SonarTube';

  @override
  String get sonarTubeSearchLabel => 'Videos, Kanäle oder Playlists suchen';

  @override
  String get sonarTubeSearchType => 'Suchtyp';

  @override
  String get sonarTubeSearchAll => 'Alles';

  @override
  String get sonarTubeSearchPlaylists => 'Playlists';

  @override
  String get sonarTubeSearchChannels => 'Kanäle';

  @override
  String get calendarReminderHasTime => 'Uhrzeit festlegen';

  @override
  String get sonarTubeSearchPrompt =>
      'Gib einen Suchbegriff ein, um Videos, Kanäle und Playlists zu finden.';

  @override
  String get sonarTubeNoResults => 'Keine Videos gefunden.';

  @override
  String get sonarTubeLoadMore => 'Weitere Ergebnisse laden';

  @override
  String get sonarTubeVideo => 'Video';

  @override
  String get sonarTubeChannel => 'Kanal';

  @override
  String get sonarTubePlaylist => 'Playlist';

  @override
  String get sonarTubeLive => 'Live';

  @override
  String get sonarTubeResolving => 'Video wird vorbereitet…';

  @override
  String get sonarTubeFavorites => 'Favoriten';

  @override
  String get sonarTubeSortVideos => 'Videos sortieren';

  @override
  String get sonarTubeSortNewest => 'Neueste';

  @override
  String get sonarTubeSortOldest => 'Älteste';

  @override
  String get sonarTubeSortPopular => 'Beliebt';

  @override
  String get sonarTubeVideoFavorites => 'Favorisierte Videos';

  @override
  String get sonarTubeChannelFavorites => 'Favorisierte Kanäle';

  @override
  String get sonarTubeNoVideoFavorites =>
      'Keine favorisierten Videos oder Playlists.';

  @override
  String get sonarTubeNoChannelFavorites => 'Keine favorisierten Kanäle.';

  @override
  String get sonarTubeAddChannelFavorite => 'Kanal zu Favoriten hinzufügen';

  @override
  String get sonarTubeRemoveChannelFavorite => 'Kanal aus Favoriten entfernen';

  @override
  String get sonarTubeRecentVideos => 'Zuletzt angesehene Videos';

  @override
  String get sonarTubeDeleteRecentVideo => 'Video löschen';

  @override
  String get sonarTubeNoRecentVideos => 'Keine kürzlich angesehenen Videos.';

  @override
  String get sonarTubeConfirmClearHistory =>
      'Möchtest du den Verlauf der zuletzt angesehenen Videos wirklich löschen?';

  @override
  String get sonarTubeNoFavorites =>
      'Keine favorisierten Videos, Kanäle oder Playlists.';

  @override
  String get sonarTubeAddFavorite => 'Zu Favoriten hinzufügen';

  @override
  String get sonarTubeShareVideo => 'Video teilen';

  @override
  String get sonarTubePreviousTrack => 'Zum vorherigen Video';

  @override
  String get sonarTubeNextTrack => 'Zum nächsten Video';

  @override
  String get sonarTubeShareChannel => 'Kanal teilen';

  @override
  String get sonarTubeSharePlaylist => 'Playlist teilen';

  @override
  String get sonarTubeRemoveFavorite => 'Aus Favoriten entfernen';

  @override
  String sonarTubeFavoriteAdded(String name) {
    return '$name wurde zu den Favoriten hinzugefügt.';
  }

  @override
  String sonarTubeFavoriteRemoved(String name) {
    return '$name wurde aus den Favoriten entfernt.';
  }

  @override
  String get categoryUtilities => 'Suche und Werkzeuge';

  @override
  String get voiceDictionaryTitle => 'Aussprachewörterbuch';

  @override
  String get voiceDictionaryAdd => 'Einträge zum Wörterbuch hinzufügen';

  @override
  String get voiceDictionaryOriginalWord => 'Originalwort';

  @override
  String get voiceDictionaryReplacementWord => 'Ersatzwort';

  @override
  String get voiceDictionaryMatchCase => 'Groß-/Kleinschreibung beachten';

  @override
  String get voiceDictionaryIgnoreCase => 'Groß-/Kleinschreibung ignorieren';

  @override
  String get voiceDictionaryEntries => 'Wörterbucheinträge';

  @override
  String get voiceDictionaryEmpty => 'Keine Wörterbucheinträge.';

  @override
  String get voiceDictionaryRemove => 'Ausgewählten Eintrag entfernen';

  @override
  String get voiceDictionaryOriginalRequired => 'Gib das Originalwort ein.';

  @override
  String get convertMediaTitle => 'Medien konvertieren';

  @override
  String get convertMediaInput => 'Zu konvertierende Datei';

  @override
  String get convertMediaOutput => 'Speicherordner';

  @override
  String get convertMediaImage => 'Bild';

  @override
  String get convertMediaBrowse => 'Durchsuchen…';

  @override
  String get convertMediaFormat => 'Format';

  @override
  String get convertMediaBitrate => 'Bitrate (kbps)';

  @override
  String get convertMediaOggQuality => 'Qualität (q)';

  @override
  String get convertMediaFlacCompression => 'Kompressionsstufe';

  @override
  String get convertMediaWavBitDepth => 'WAV-Bittiefe';

  @override
  String get convertMediaReady => 'Bereit.';

  @override
  String get convertMediaRunning => 'Konvertierung läuft…';

  @override
  String get convertMediaDone => 'Konvertierung abgeschlossen.';

  @override
  String get convertMediaButton => 'Medien konvertieren';

  @override
  String get convertMediaNoInput => 'Wähle eine Datei zum Konvertieren aus.';

  @override
  String get convertMediaNoOutput => 'Wähle einen Speicherordner aus.';

  @override
  String get convertMediaOutputNotWritable =>
      'Auf den ausgewählten Ordner kann nicht direkt zugegriffen werden. Die Datei wird im internen Sonarpad-Ordner gespeichert; nach Abschluss der Konvertierung kannst du sie teilen oder in der Dateien-App speichern.';

  @override
  String get convertMediaNoImage => 'Wähle ein Bild für das Video aus.';

  @override
  String get convertMediaSamePath =>
      'Die konvertierte Datei muss sich von der Quelldatei unterscheiden.';

  @override
  String get convertMediaInvalidBitrate =>
      'Ungültige Bitrate. Gib einen Wert zwischen 64 und 320 kbps ein.';

  @override
  String convertMediaFailed(Object error) {
    return 'Konvertierung fehlgeschlagen: $error';
  }

  @override
  String get donations => 'Spenden';

  @override
  String get donationsHint => 'Die Entwicklung von Sonarpad unterstützen';

  @override
  String get loading => 'Wird geladen';

  @override
  String get ttsVoiceLanguage => 'Sprache der TTS-Stimme';

  @override
  String get ttsVoice => 'TTS-Stimme';

  @override
  String get saveSettings => 'Einstellungen speichern';

  @override
  String get settingsSaved => 'Einstellungen gespeichert.';

  @override
  String get settingsSavedTitle => 'Einstellungen gespeichert';

  @override
  String get sonarpadCodeValidTitle => 'Gültiger Code';

  @override
  String get sonarpadCodeValidMessage =>
      'Der Sonarpad-Code ist korrekt. Die Einstellungen wurden gespeichert.';

  @override
  String get sonarpadCodeInvalidTitle => 'Ungültiger Code';

  @override
  String get sonarpadCodeInvalidMessage =>
      'Der Sonarpad-Code ist ungültig. Prüfe, ob du ihn ohne zusätzliche Leerzeichen kopiert hast.';

  @override
  String get streamingEditionChanges =>
      'Erweiterte Unterstützung für Audio- und Videostreaming.';

  @override
  String get audioCatalogChanges =>
      'Streame Hörbücher von LibriVox und Audioinhalte aus dem Internet Archive. Erkenne Songs im Radio mit Shazam.';

  @override
  String get saveCatalogLink => 'Link in Dokumente speichern';

  @override
  String get catalogLinkSaved => 'Link in Dokumente gespeichert.';

  @override
  String get podcastEditionChanges =>
      'Erstelle mit KI Audiodeskriptionen für eigene Videos, identifiziere Figuren mit TMDB und nimm Podcasts mit dem Mikrofon auf. Suche auf Apple Podcasts und Spreaker nach Podcasts und streame Folgen, ohne sie auf dem Gerät zu speichern.';

  @override
  String get localMediaEditionDescription =>
      'Mit Sonarpad kannst du Dokumente lesen und bearbeiten, Texte anhören und Nachrichten lesen. Du kannst eigene Audio- und Videodateien abspielen, konvertieren, schneiden und zusammenfügen und die Wiedergabe ab einem Lesezeichen fortsetzen.';

  @override
  String get readingEditionDescription =>
      'Mit dieser Version von Sonarpad kannst du Dokumente lesen und bearbeiten, Texte vorlesen lassen und Nachrichten lesen. Der Bereich Medien und die Audiokataloge von LibriVox und Internet Archive sind nicht enthalten.';

  @override
  String get infoDescription =>
      'Sonarpad ist eine einfache App mit vielen Funktionen. Sie wurde so entwickelt, dass sie mit VoiceOver für blinde und sehbehinderte Menschen gut zugänglich ist. Du kannst Nachrichten anhören, Podcasts suchen und abonnieren, Wikipedia-Artikel importieren sowie Dokumente zu deiner Bibliothek hinzufügen, speichern und bearbeiten. Sonarpad wird ständig weiterentwickelt, und jede Funktion soll den Alltag erleichtern.';

  @override
  String get infoAuthor => 'Autor: Ambrogio Riili';

  @override
  String get donationsIntro =>
      'Sonarpad wurde ursprünglich für persönliche Bedürfnisse entwickelt, ist mit der Zeit jedoch zu einer umfangreicheren App gewachsen. Die Entwicklung erfordert kontinuierliche Arbeit: Funktionen verbessern, Fehler beheben, neue Ideen erproben und jede Funktion sorgfältig testen.\n\nWenn du Sonarpad nützlich findest und die Entwicklung unterstützen möchtest, kannst du spenden.';

  @override
  String get donationsPaypalDesc =>
      'Du kannst über PayPal über folgenden Link spenden:\nhttps://www.paypal.me/ambrogio86\nBitte füge, wenn möglich, „Sonarpad“ als Zahlungsnotiz hinzu.';

  @override
  String get donationsBankDesc =>
      'Du kannst auch per Banküberweisung auf das Konto von Ambrogio Riili spenden.\nIBAN: IT77W0306901020100000064149\nBitte verwende, wenn möglich, einen eindeutigen Verwendungszweck, zum Beispiel „Sonarpad“.';

  @override
  String get donationsThanks =>
      'Wer das Projekt unterstützt, wird in der App und im GitHub-Repository erwähnt, sofern die Person nicht anonym bleiben oder einen Spitznamen verwenden möchte.\n\nVielen Dank an Jiri Holzinger und Paola Vagata für ihren Beitrag.\nFür die tschechische Übersetzung danken wir Radek Žalud und Jiri Holzinger.\nFür die spanische Übersetzung danken wir Arturo Fernandez Rivas.\n\nEin großes Dankeschön an Leonardo Graziano, Paolo Marcelli, Tiziano Ferraro und die gesamte Gruppe Tecnologia accessibile für ihre große Unterstützung dabei, dieses wunderbare Projekt jeden Tag weiter zu verbessern.';

  @override
  String get news => 'Nachrichten';

  @override
  String get newsHint => 'Nachrichten aus Google News RSS öffnen';

  @override
  String get podcasts => 'Podcasts';

  @override
  String get podcastsHint =>
      'Podcasts abonnieren sowie Episoden abspielen oder herunterladen';

  @override
  String get importFromWikipedia => 'Wikipedia';

  @override
  String get wikipediaHint =>
      'Einen Wikipedia-Artikel suchen und den Text importieren';

  @override
  String get newsCategoryTop => 'Top-Meldungen';

  @override
  String get settingsHomeGrouping => 'Startsymbole in Kategorien gruppieren';

  @override
  String get settingsHomeGroupingHint =>
      'Wenn deaktiviert, werden die Hauptsymbole als eine einzige Liste ohne Unterordner angezeigt.';

  @override
  String get newsCategoryMyCity => 'Meine Stadt';

  @override
  String get newsLocalCityLabel => 'Stadt eingeben';

  @override
  String get newsLocalCityHint =>
      'Die für lokale Nachrichten verwendete Stadt ändern';

  @override
  String get update => 'Aktualisieren';

  @override
  String get moveUp => 'Nach oben verschieben';

  @override
  String get moveDown => 'Nach unten verschieben';

  @override
  String get hide => 'Löschen';

  @override
  String get moveToPosition => 'An Position verschieben';

  @override
  String positionLabel(int position, String targetName) {
    return 'Position $position: vor $targetName';
  }

  @override
  String get positionLabelLast => 'Letzte Position';

  @override
  String get restoreHiddenSources => 'Gelöschte Quellen wiederherstellen';

  @override
  String get addCustomNewsSource => 'Eigene RSS-Quelle hinzufügen';

  @override
  String get newsSourceName => 'Name der Quelle oder Website';

  @override
  String get newsSourceUrlOrSearch => 'Website-URL, RSS-Feed oder Suchbegriff';

  @override
  String get deleteNewsSource => 'Entfernen';

  @override
  String get importRssSourcesFromOpml => 'RSS-Quellen aus OPML importieren';

  @override
  String get exportRssSourcesToOpml => 'RSS-Quellen als OPML exportieren';

  @override
  String rssImportComplete(int count) {
    return 'Importierte RSS-Quellen: $count';
  }

  @override
  String rssImportError(Object error) {
    return 'Fehler beim RSS-Import: $error';
  }

  @override
  String get rssExportComplete => 'RSS-Quellen exportiert';

  @override
  String rssExportError(Object error) {
    return 'Fehler beim RSS-Export: $error';
  }

  @override
  String get articleTextSemantics => 'Artikeltext';

  @override
  String get newsLanguage => 'Nachrichtensprache';

  @override
  String get loadingNews => 'Nachrichten werden geladen';

  @override
  String error(Object error) {
    return 'Fehler: $error';
  }

  @override
  String get noNewsFound => 'Keine Nachrichten gefunden';

  @override
  String get loadingArticle => 'Artikel wird geladen';

  @override
  String get noFullArticleFound =>
      'Der vollständige Artikel ist nicht verfügbar. Die Zusammenfassung aus dem Feed wird angezeigt.';

  @override
  String get italian => 'Italienisch';

  @override
  String get english => 'Englisch';

  @override
  String get french => 'Französisch';

  @override
  String get spanish => 'Spanisch';

  @override
  String get german => 'Deutsch';

  @override
  String get newsSource => 'Nachrichtenquelle';

  @override
  String get article => 'Artikel';

  @override
  String get articlePreview => 'Artikelvorschau';

  @override
  String get readFullArticle => 'Vollständigen Artikel lesen';

  @override
  String get extractingReaderArticleText =>
      'Text wird im Lesemodus extrahiert…';

  @override
  String get extractingVisibleArticleText =>
      'Sichtbarer Text der Seite wird extrahiert…';

  @override
  String source(String source) {
    return 'Quelle: $source';
  }

  @override
  String get readyStatus => 'Bereit.';

  @override
  String get preparingEdgeTts => 'Edge-TTS-Lesen in Blöcken wird vorbereitet…';

  @override
  String get noTextToRead => 'Kein Text zum Lesen vorhanden.';

  @override
  String chunkCreated(int index, int total) {
    return 'Block $index von $total erstellt. Lesen läuft…';
  }

  @override
  String playingChunk(int index, int total, int size) {
    return 'Block $index von $total wird abgespielt ($size Byte)…';
  }

  @override
  String readingFinished(int readyChunks, int totalChunks, String libraryPath) {
    return 'Lesen beendet. Erstellte Blöcke: $readyChunks/$totalChunks. Bibliothek: $libraryPath';
  }

  @override
  String get libraryNotSpecified => 'nicht angegeben';

  @override
  String get readingStopped => 'Lesen beendet.';

  @override
  String edgeTtsError(Object error) {
    return 'Edge-TTS-Fehler: $error';
  }

  @override
  String audioChunksReady(int readyChunks, int totalChunks) {
    return 'Audioblöcke bereit: $readyChunks / $totalChunks';
  }

  @override
  String get readingInProgress => 'Lesen läuft…';

  @override
  String get readWithEdgeTts => 'Lesen starten';

  @override
  String get stopReading => 'Lesen beenden';

  @override
  String get startReading => 'Lesen starten';

  @override
  String get resumeReading => 'Lesen fortsetzen';

  @override
  String get pauseReading => 'Lesen pausieren';

  @override
  String get openOriginalArticle => 'Originalartikel öffnen';

  @override
  String get searchPodcasts => 'Podcasts suchen';

  @override
  String get podcastName => 'Podcastname';

  @override
  String get podcastSearchHint =>
      'Beispiel: Technologie, Geschichte, Podcastname…';

  @override
  String get searchCountry => 'Land suchen';

  @override
  String get browsePodcastCountries => 'Nach Land durchsuchen';

  @override
  String get podcastCountries => 'Podcast-Länder';

  @override
  String get podcastCategory => 'Podcast-Kategorie';

  @override
  String get browsePodcastCategories => 'Kategorien durchsuchen';

  @override
  String get selectedPodcastCategory => 'Ausgewählte Kategorie';

  @override
  String get selectedRecently => 'zuletzt ausgewählt';

  @override
  String get podcastCategories => 'Podcast-Kategorien';

  @override
  String get countryItaly => 'Italien';

  @override
  String get countryUnitedStatesEnglish => 'Vereinigte Staaten / Englisch';

  @override
  String get countryUnitedKingdom => 'Vereinigtes Königreich';

  @override
  String get countrySpain => 'Spanien';

  @override
  String get countryFrance => 'Frankreich';

  @override
  String get searchInProgress => 'Suche läuft…';

  @override
  String get newsReadArticles => 'Gelesene Artikel';

  @override
  String get weatherRecentCities => 'Zuletzt verwendete Städte';

  @override
  String podcastResultsFound(int count) {
    return '$count Podcasts gefunden';
  }

  @override
  String podcastSearchError(Object error) {
    return 'Fehler bei der Podcast-Suche: $error';
  }

  @override
  String subscribedTo(String title) {
    return '$title abonniert';
  }

  @override
  String subscriptionError(Object error) {
    return 'Fehler beim Abonnieren: $error';
  }

  @override
  String podcastSubscriptionError(Object error) {
    return 'Podcast-Abonnementfehler: $error';
  }

  @override
  String get searchResults => 'Suchergebnisse';

  @override
  String get podcastInfo => 'Podcast-Informationen';

  @override
  String get podcastQuickSubscribe => 'Schnell abonnieren';

  @override
  String get subscribe => 'Abonnieren';

  @override
  String get openPodcast => 'Podcast öffnen';

  @override
  String get viewEpisodes => 'Episoden anzeigen';

  @override
  String get podcastAuthor => 'Autor';

  @override
  String get noPodcastDescription => 'Keine Beschreibung verfügbar.';

  @override
  String get noPodcastResults => 'Keine Podcasts gefunden.';

  @override
  String get loadingPodcastInfo => 'Podcast-Informationen werden geladen';

  @override
  String get podcastArtwork => 'Podcast-Cover';

  @override
  String get addFeedUrlManually => 'RSS-Feed-URL manuell hinzufügen';

  @override
  String get podcastFeedUrl => 'Podcast-RSS-Feed-URL';

  @override
  String get subscribeFromUrl => 'Über URL abonnieren';

  @override
  String get subscribedPodcasts => 'Abonnierte Podcasts';

  @override
  String get noSubscribedPodcasts =>
      'Keine Podcasts abonniert. Suche nach einem Podcast und tippe auf ein Ergebnis, um ihn zu abonnieren.';

  @override
  String get localAudioFiles => 'Lokale Audiodateien';

  @override
  String get noLocalAudioFiles => 'Keine lokalen Audiodateien gefunden.';

  @override
  String get importAudioFromITunes => 'Lokale Audiodateien importieren';

  @override
  String localAudioFilesFound(int count) {
    return 'Lokale Audiodateien gefunden: $count';
  }

  @override
  String get importPodcastsFromFile => 'Podcasts aus Datei importieren';

  @override
  String get exportPodcastsToFile => 'Podcasts als OPML-Datei exportieren';

  @override
  String podcastImportComplete(int count) {
    return 'Importierte Podcasts: $count';
  }

  @override
  String podcastImportError(Object error) {
    return 'Fehler beim Podcast-Import: $error';
  }

  @override
  String get podcastInvalidOpmlFile =>
      'Ungültige Datei. Wähle eine OPML- oder XML-Datei aus.';

  @override
  String get podcastExportComplete => 'Podcasts exportiert';

  @override
  String podcastExportError(Object error) {
    return 'Fehler beim Podcast-Export: $error';
  }

  @override
  String get loadingEpisodes => 'Episoden werden geladen';

  @override
  String get noAudioEpisodesFound => 'Keine Audioepisoden im Feed gefunden.';

  @override
  String get episodes => 'Episoden';

  @override
  String get episodeActions => 'Episodenaktionen';

  @override
  String downloaded(String path) {
    return 'Heruntergeladen: $path';
  }

  @override
  String episodeError(Object error) {
    return 'Episodenfehler: $error';
  }

  @override
  String get play => 'Abspielen';

  @override
  String get pause => 'Pause';

  @override
  String get rewind15s => '15 Sekunden zurück';

  @override
  String get forward15s => '15 Sekunden vor';

  @override
  String get stop => 'Stopp';

  @override
  String get back => 'Zurück';

  @override
  String get goToHome => 'Zur Startseite';

  @override
  String get episodePlayer => 'Episodenplayer';

  @override
  String nowPlayingTitle(String title) {
    return 'Wiedergabe: $title';
  }

  @override
  String get loadingEpisodeAudio => 'Episodenaudio wird geladen';

  @override
  String get playbackPosition => 'Position';

  @override
  String playbackPositionValue(String position, String duration) {
    return '$position von $duration';
  }

  @override
  String get adjustVolume => 'Lautstärke anpassen';

  @override
  String volumeValue(int percentage) {
    return 'Lautstärke: $percentage%';
  }

  @override
  String get download => 'Herunterladen';

  @override
  String get searchWikipedia => 'In Wikipedia suchen';

  @override
  String get wikipediaLanguage => 'Wikipedia-Sprache';

  @override
  String get search => 'Suchen';

  @override
  String get wikipediaSearch => 'Wikipedia-Suche';

  @override
  String get wikipediaImporting => 'Wikipedia-Import';

  @override
  String get noWikipediaResults => 'Keine Wikipedia-Ergebnisse gefunden';

  @override
  String get wikipediaImportMode => 'Importmodus';

  @override
  String get wikipediaImportWholeArticle => 'Gesamter Artikel';

  @override
  String get documents => 'Dokumente';

  @override
  String get documentsHint => 'Dokumentbibliothek öffnen';

  @override
  String get documentLibrary => 'Dokumentbibliothek';

  @override
  String get addToLibrary => 'Zur Bibliothek hinzufügen';

  @override
  String get documentImportSelectionMode =>
      'Möchtest du ein einzelnes Dokument oder mehrere Dokumente auswählen?';

  @override
  String get documentImportSingle => 'Ein Dokument';

  @override
  String get documentImportMultiple => 'Mehrere Dokumente';

  @override
  String get noDocuments => 'Keine Dokumente. Füge eine Datei hinzu.';

  @override
  String get noDocumentsInLibrary => 'Keine Dokumente in der Bibliothek.';

  @override
  String get documentAdded => 'Dokument hinzugefügt';

  @override
  String get documentsAdded => 'Dokumente hinzugefügt';

  @override
  String get importDocumentsFromITunes =>
      'Dokumente aus iTunes / Apple Devices importieren';

  @override
  String sharedDocumentsImportComplete(int count) {
    return 'Aus iTunes / Apple Devices importierte Dokumente: $count';
  }

  @override
  String libraryLoadError(Object error) {
    return 'Fehler beim Laden der Bibliothek: $error';
  }

  @override
  String fileOpenError(Object error) {
    return 'Fehler beim Öffnen der Datei: $error';
  }

  @override
  String get filePathUnavailable => 'Dateipfad nicht verfügbar.';

  @override
  String fileInaccessible(String name) {
    return 'Datei nicht zugänglich: $name';
  }

  @override
  String documentAddError(Object error) {
    return 'Fehler beim Hinzufügen des Dokuments: $error';
  }

  @override
  String documentRemoveError(Object error) {
    return 'Fehler beim Entfernen: $error';
  }

  @override
  String get noExportableTextFound => 'Kein exportierbarer Text gefunden.';

  @override
  String get modifiedDocumentNoExportableText =>
      'Das geänderte Dokument enthält keinen exportierbaren Text.';

  @override
  String get documentRemoved => 'Dokument entfernt';

  @override
  String get folderRemoved => 'Ordner entfernt';

  @override
  String get removeFolder => 'Ordner entfernen';

  @override
  String get removeDocument => 'Dokument entfernen';

  @override
  String get writeNewDocument => 'Neues Dokument schreiben';

  @override
  String get addDocumentToLibraryHint =>
      'Dokument zur Bibliothek hinzufügen. Dateien auf dem Gerät durchsuchen und hinzufügen.';

  @override
  String get documentTypeLabel => 'Dokument';

  @override
  String get documentPosition => 'Dokumentposition';

  @override
  String get documentRemainingLessThanOneMinute =>
      'weniger als 1 Minute verbleibend';

  @override
  String documentRemainingMinutes(int minutes) {
    return 'noch etwa $minutes Minuten';
  }

  @override
  String documentRemainingHours(int hours) {
    return 'noch etwa $hours Stunden';
  }

  @override
  String documentRemainingHoursMinutes(int hours, int minutes) {
    return 'noch etwa $hours Stunden und $minutes Minuten';
  }

  @override
  String get folderTypeLabel => 'Ordner';

  @override
  String documentAddedOn(String date) {
    return 'hinzugefügt am $date';
  }

  @override
  String documentTypeDescription(String extension) {
    return 'Typ $extension';
  }

  @override
  String get openFolderHint => 'Doppeltippen, um den Ordner zu öffnen';

  @override
  String get openDocumentHint =>
      'Doppeltippen, um das Dokument zu öffnen und zu lesen';

  @override
  String removeItem(String name) {
    return '$name entfernen';
  }

  @override
  String get removePodcast => 'Podcast entfernen';

  @override
  String get podcastRemoved => 'Podcast entfernt';

  @override
  String get documentPickerError => 'Fehler beim Öffnen der Datei';

  @override
  String get readDocument => 'Dokument lesen';

  @override
  String get documentReaderTitle => 'Dokumentleser';

  @override
  String get documentReaderEditHint =>
      'Tippe auf einen Absatz, um ihn zu bearbeiten. Streiche nach oben oder unten, um ein Lesezeichen hinzuzufügen.';

  @override
  String get goToDocumentStart => 'Zum Dokumentanfang springen';

  @override
  String get goToDocumentEnd => 'Zum Dokumentende springen';

  @override
  String get documentParagraphSelectionStartAction => 'Absatzauswahl starten';

  @override
  String get documentParagraphSelectionTapHint =>
      'Auswahlmodus ist aktiv. Doppeltippen, um diesen Absatz aus- oder abzuwählen.';

  @override
  String get documentParagraphSelectionStarted =>
      'Auswahlmodus ist aktiv. Absatz ausgewählt. Doppeltippe auf weitere Absätze, um sie auszuwählen.';

  @override
  String documentParagraphSelectedAnnouncement(int count) {
    return 'Absatz ausgewählt. Insgesamt ausgewählt: $count.';
  }

  @override
  String documentParagraphDeselectedAnnouncement(int count) {
    return 'Absatz abgewählt. Insgesamt ausgewählt: $count.';
  }

  @override
  String documentParagraphSelectionCount(int count) {
    return 'Ausgewählt: $count';
  }

  @override
  String get documentDeleteSelectedParagraphs => 'Ausgewählte Absätze löschen';

  @override
  String documentDeleteSelectedParagraphsConfirmation(int count) {
    return 'Ausgewählte Absätze löschen? Insgesamt: $count.';
  }

  @override
  String documentSelectedParagraphsDeleted(int count) {
    return 'Gelöschte Absätze: $count.';
  }

  @override
  String get documentExitParagraphSelection => 'Absatzauswahl beenden';

  @override
  String get documentParagraphSelectionExited => 'Auswahlmodus deaktiviert.';

  @override
  String get documentBookmarkHintSet =>
      'Nach oben oder unten streichen, um ein Lesezeichen zu setzen.';

  @override
  String get documentEditParagraphActionHint =>
      'Doppeltippen, um diesen Absatz zu bearbeiten. ';

  @override
  String get documentBookmarkHintReplace =>
      'Nach oben oder unten streichen, um das vorhandene Lesezeichen zu entfernen oder durch diesen Absatz zu ersetzen.';

  @override
  String get documentSetBookmarkAction => 'Neues Lesezeichen hinzufügen';

  @override
  String get documentRemoveBookmarkAction => 'Lesezeichen entfernen';

  @override
  String get documentReplaceBookmarkAction =>
      'Lesezeichen entfernen und neues hinzufügen';

  @override
  String get searchInDocument => 'Im Dokument suchen';

  @override
  String get documentIndex => 'Inhaltsverzeichnis';

  @override
  String get documentSearchFieldLabel => 'Text suchen';

  @override
  String get documentSearchFieldHint => 'Zu suchendes Wort oder Phrase';

  @override
  String get documentSearchEmptyQuery => 'Gib einen Suchtext ein.';

  @override
  String get documentSearchResultsTitle => 'Suchergebnisse im Dokument';

  @override
  String noDocumentSearchResults(String query) {
    return 'Keine Ergebnisse für $query gefunden.';
  }

  @override
  String documentSearchResultParagraph(int number) {
    return 'Absatz $number';
  }

  @override
  String get edit => 'Bearbeiten';

  @override
  String get save => 'Speichern';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get settingsReadingEngine => 'Lese-Engine';

  @override
  String get settingsEdgeTtsQuality => 'Edge TTS (hochwertig, online)';

  @override
  String get settingsSystemVoices => 'Systemstimmen (VoiceOver / Google)';

  @override
  String get settingsNoSystemVoices => 'Keine Systemstimmen verfügbar.';

  @override
  String get settingsDefaultVoiceHint => 'Standardstimme';

  @override
  String get settingsDefaultVoice => 'Standard';

  @override
  String get settingsVoiceSpeed => 'Geschwindigkeit: ';

  @override
  String get settingsVoicePitch => 'Tonhöhe: ';

  @override
  String get settingsVoiceSpeedLabel => 'Lesegeschwindigkeit';

  @override
  String get settingsVoicePitchLabel => 'Tonhöhe';

  @override
  String get settingsTestVoice => 'Stimme testen';

  @override
  String get settingsTestingVoice => 'Wiedergabe…';

  @override
  String get settingsVoiceTestText =>
      'Dies ist ein Test der ausgewählten Stimme.';

  @override
  String settingsVoiceTestError(Object error) {
    return 'Fehler beim Stimmtest: $error';
  }

  @override
  String settingsVoiceSaveError(Object error) {
    return 'Fehler beim Speichern der TTS-Stimme: $error';
  }

  @override
  String get settingsUnsavedTitle => 'Nicht gespeicherte Änderungen';

  @override
  String get settingsUnsavedMessage =>
      'Möchtest du deine Änderungen speichern, bevor du die Einstellungen verlässt?';

  @override
  String get settingsExitWithoutSaving => 'Ohne Speichern verlassen';

  @override
  String get settingsSystemLanguage => 'Systemsprache';

  @override
  String get settingsSystemVoice => 'Systemstimme';

  @override
  String get settingsAutoBookmark => 'Automatisch fortsetzen';

  @override
  String get settingsDocumentBookmarkHint =>
      'Lies Dokumente an der zuletzt gelesenen Stelle weiter.';

  @override
  String get manageDocumentBookmarks => 'Dokumentlesezeichen verwalten';

  @override
  String get settingsLandscapeVideoHint =>
      'Videos im Querformat als Vollbild anzeigen.';

  @override
  String get settingsPodcastMediaSpeedHint =>
      'Steuerung der Wiedergabegeschwindigkeit für Mediendateien anzeigen.';

  @override
  String get settingsAutoBookmarkHint =>
      'Dokumente, Podcasts und Medien an der zuletzt verlassenen Stelle fortsetzen.';

  @override
  String get settingsDocumentSliderStep => 'Schrittweite des Dokumentreglers';

  @override
  String get settingsDocumentSliderStepHint =>
      'Legt fest, wie weit sich der Regler für die Dokumentposition beim Streichen nach oben oder unten bewegt.';

  @override
  String get settingsReadingSleepTimer => 'Schlaftimer beim Lesen';

  @override
  String get settingsReadingSleepTimerOff => 'Aus';

  @override
  String settingsReadingSleepTimerMinutes(int minutes) {
    return '$minutes Minuten';
  }

  @override
  String get settingsReadingSleepTimerHint =>
      'Beendet das Lesen des aktuellen Dokuments nach der gewählten Zeit automatisch und speichert die Position. Der Countdown beginnt bei jedem Start des Lesens eines Dokuments neu.';

  @override
  String get documentReadingSleepTimerStopped =>
      'Schlaftimer: Lesen beendet und Position gespeichert.';

  @override
  String get settingsSeekStep =>
      'Schrittweite für Zurück-/Vorspulen bei Medien';

  @override
  String get aiChatIntro => 'Ich bin Sonarpad AI. Wie kann ich dir helfen?';

  @override
  String get meteoTitle => 'Wetter';

  @override
  String get weatherCity => 'Stadt';

  @override
  String get weatherCityHint => 'Beispiel: Berlin';

  @override
  String get weatherCityNotFound => 'Stadt nicht gefunden';

  @override
  String get weatherSearchError => 'Fehler bei der Suche';

  @override
  String get weatherToday => 'Heute';

  @override
  String get weatherCurrentSituation => 'Aktuelle Lage';

  @override
  String get weatherTomorrow => 'Morgen';

  @override
  String get weatherChooseDay => 'Tag auswählen';

  @override
  String get tvRecordingChooseDay => 'Tag auswählen';

  @override
  String get weatherCurrentTemperature => 'Aktuelle Temperatur';

  @override
  String get weatherMaxTemperature => 'Höchsttemperatur';

  @override
  String get weatherMinTemperature => 'Tiefsttemperatur';

  @override
  String get weatherPrecipitation => 'Niederschlag';

  @override
  String get weatherPrecipitationProbability =>
      'Niederschlagswahrscheinlichkeit';

  @override
  String get weatherWind => 'Wind';

  @override
  String get weatherRelativeHumidity => 'Relative Luftfeuchtigkeit';

  @override
  String get settingsSecretCode => 'Sonarpad-Code für zusätzliche Funktionen';

  @override
  String get settingsRequestCode => 'Code beim Autor anfordern';

  @override
  String get settingsPasteCode => 'Code einfügen';

  @override
  String get settingsCancel => 'Abbrechen';

  @override
  String get settingsSend => 'Senden';

  @override
  String get settingsFillFieldsCode =>
      'Fülle alle Felder aus, um den Code anzufordern.';

  @override
  String get settingsName => 'Vorname';

  @override
  String get settingsSurname => 'Nachname';

  @override
  String get settingsEmail => 'E-Mail';

  @override
  String get settingsOperatingSystem => 'Betriebssystem';

  @override
  String settingsCodeRequestBody(
    String name,
    String surname,
    String email,
    String os,
  ) {
    return 'Vorname: $name; Nachname: $surname; E-Mail: $email; Betriebssystem: $os';
  }

  @override
  String get settingsNameOptional => 'Name (optional)';

  @override
  String get settingsMessageOptional => 'Nachricht (optional)';

  @override
  String get settingsVerifyCodeAndSave =>
      'Code wird überprüft und gespeichert…';

  @override
  String get settingsViewSysLog => 'Systemprotokoll anzeigen';

  @override
  String settingsMailOpenError(Object error) {
    return 'Fehler beim Öffnen der E-Mail: $error';
  }

  @override
  String get ok => 'OK';

  @override
  String get yes => 'Ja';

  @override
  String get no => 'Nein';

  @override
  String get invia => 'Senden';

  @override
  String get saveArticle => 'Artikel speichern';

  @override
  String get shareArticle => 'Artikel teilen';

  @override
  String get shareArticleAsTxt => 'Artikel als TXT teilen';

  @override
  String get articleSavedSuccess => 'Artikel in Dokumente gespeichert';

  @override
  String get annulla => 'Abbrechen';

  @override
  String get compilaTuttiICampiPerRichiedereIlCodice =>
      'Fülle alle Felder aus, um den Code anzufordern.';

  @override
  String get selectFolder => 'Ordner auswählen';

  @override
  String get shareOriginalFile => 'Originaldatei teilen';

  @override
  String get exportDocument => 'Dokument exportieren';

  @override
  String get exportFolderZip => 'Ordner als ZIP exportieren';

  @override
  String get exportFormatPrompt =>
      'In welchem Format möchtest du das Dokument exportieren?';

  @override
  String get textFormat => 'Text (.txt)';

  @override
  String get pdfFormat => 'PDF (.pdf)';

  @override
  String get docxFormat => 'DOCX (.docx)';

  @override
  String get epubFormat => 'EPUB (.epub)';

  @override
  String get exportError => 'Exportfehler';

  @override
  String get newFolder => 'Neuer Ordner';

  @override
  String get folderNameHint => 'Ordnername';

  @override
  String get create => 'Erstellen';

  @override
  String get createNewFolder => 'Neuen Ordner erstellen';

  @override
  String get importExternalSources => 'Aus externen Quellen importieren';

  @override
  String get importExternalSourcesTitle => 'Externe Quellen';

  @override
  String get importFromDropbox => 'Dokumente aus Dropbox importieren';

  @override
  String get importFromProjectGutenberg => 'Aus Project Gutenberg importieren';

  @override
  String get projectGutenbergImportUnavailable =>
      'Der Import aus Project Gutenberg ist noch nicht verfügbar.';

  @override
  String get importFromInternetArchive => 'Aus Internet Archive importieren';

  @override
  String get internetArchiveTitle => 'Internet Archive';

  @override
  String get internetArchiveSearchLabel => 'Audio suchen';

  @override
  String get internetArchiveSourceLabel => 'Quelle';

  @override
  String get internetArchiveOldTimeRadio => 'Historische Radiosendungen';

  @override
  String get internetArchiveSpeeches => 'Historische Reden';

  @override
  String get internetArchiveLiveMusic => 'Live Music Archive';

  @override
  String get internetArchiveNoItemsFound => 'Keine Audioinhalte gefunden.';

  @override
  String get saveAudioInDocuments => 'Audio in Dokumente speichern';

  @override
  String get audioSavedInDocuments => 'Audio in Dokumente gespeichert.';

  @override
  String get noAudioTracksAvailable => 'Keine Audiospuren verfügbar.';

  @override
  String get importFromLibriVox => 'Aus LibriVox importieren';

  @override
  String get gutenbergSearchLabel => 'Buch oder Autor suchen';

  @override
  String get sourceLanguageLabel => 'Sprache';

  @override
  String get noGutenbergBooksFound => 'Keine Bücher gefunden.';

  @override
  String get loadMore => 'Mehr laden';

  @override
  String sourceLanguageValue(String language) {
    return 'Sprache: $language';
  }

  @override
  String get gutenbergImportAndRead => 'Importieren und lesen';

  @override
  String get gutenbergImporting => 'Wird importiert…';

  @override
  String get librivoxSearchLabel => 'Hörbuch suchen';

  @override
  String get noLibrivoxAudiobooksFound => 'Keine Hörbücher gefunden.';

  @override
  String get librivoxAudiobookSaved => 'Hörbuch in Dokumente gespeichert.';

  @override
  String get librivoxSaveAudiobook => 'Hörbuch in Dokumente speichern';

  @override
  String get librivoxSaving => 'Wird gespeichert…';

  @override
  String get librivoxNoAudioTracks => 'Keine Audiospuren verfügbar.';

  @override
  String get librivoxNotTextExportable =>
      'LibriVox-Hörbücher können nicht als Text exportiert werden.';

  @override
  String sourceDurationValue(String duration) {
    return 'Dauer: $duration';
  }

  @override
  String get importFromPoetryDb => 'Aus PoetryDB importieren';

  @override
  String get poetryDbSearchLabel => 'Gedicht suchen';

  @override
  String get poetryDbSearchBy => 'Suchen nach';

  @override
  String get poetryDbSearchByTitle => 'Titel';

  @override
  String get poetryDbSearchByAuthor => 'Autor';

  @override
  String get poetryDbNoPoemsFound => 'Keine Gedichte gefunden.';

  @override
  String poetryDbLineCount(int count) {
    return '$count Zeilen';
  }

  @override
  String get moveDocument => 'Dokument verschieben';

  @override
  String get documentMoved => 'Erfolgreich verschoben';

  @override
  String get outOfFolder => 'Aus dem Ordner heraus';

  @override
  String get moveToAnotherFolder => 'In einen anderen Ordner verschieben…';

  @override
  String get ttsError => 'TTS-Fehler';

  @override
  String get editParagraph => 'Absatz bearbeiten';

  @override
  String get editParagraphTextField => 'Textfeld zum Bearbeiten des Absatzes';

  @override
  String get editParagraphHint => 'Absatztext bearbeiten';

  @override
  String get applyAndSave => 'Übernehmen und speichern';

  @override
  String get textEditedAndSaved =>
      'Text im aktuellen Dokument bearbeitet und gespeichert.';

  @override
  String get saveError => 'Fehler beim Speichern';

  @override
  String get docSavedInLibrary => 'Dokument in der Bibliothek gespeichert';

  @override
  String get saveInLibrary => 'In Bibliothek speichern';

  @override
  String get documentTextLabel => 'Dokumenttext';

  @override
  String get modifiedInSonarpad => 'In Sonarpad geändert';

  @override
  String get noTextAvailableForDocument =>
      'Für dieses Dokument ist kein Text verfügbar.';

  @override
  String bookmarkSet(int index) {
    return 'Lesezeichen bei Absatz $index gesetzt.';
  }

  @override
  String get bookmarkRemoved => 'Lesezeichen entfernt.';

  @override
  String get docEmpty => 'Dokument ist leer';

  @override
  String get docSavedSuccessfully => 'Dokument erfolgreich gespeichert!';

  @override
  String get writeDocument => 'Dokument schreiben';

  @override
  String get documentTitleOptional => 'Titel (optional)';

  @override
  String get documentTitleHint => 'Beispiel: Einkaufsnotizen';

  @override
  String get documentTextField => 'Dokumenttext';

  @override
  String get documentTextHint => 'Hier mit dem Schreiben beginnen…';

  @override
  String get newDocumentDefaultName => 'Neues_Dokument';

  @override
  String get saving => 'Wird gespeichert…';

  @override
  String get saveDocument => 'Dokument speichern';

  @override
  String get addRssSource => 'RSS-Quelle hinzufügen';

  @override
  String get add => 'Hinzufügen';

  @override
  String get errorPrefix => 'Fehler';

  @override
  String versionBuild(String version, String buildNumber) {
    return 'Version $version (Build $buildNumber)';
  }

  @override
  String get whatIsNew => 'Neuigkeiten';

  @override
  String whatIsNewInVersion(String version) {
    return 'Neu in Version $version';
  }

  @override
  String changelogLoadError(Object error) {
    return 'Fehler beim Laden der Neuigkeiten: $error';
  }

  @override
  String get visitSonarpadSite => 'Sonarpad-Website besuchen';

  @override
  String visitSonarpadSiteWithUrl(String url) {
    return 'Sonarpad-Website besuchen: $url';
  }

  @override
  String get nowPlaying => 'Wiedergabe';

  @override
  String openImportedDocument(String name) {
    return 'Möchtest du „$name“ öffnen?';
  }

  @override
  String get fileImported => 'Datei importiert';

  @override
  String importZipError(Object error) {
    return 'Fehler beim ZIP-Import: $error';
  }

  @override
  String get dropboxLoginPrompt =>
      'Melde dich bei Dropbox an, um deine Dokumente zu importieren.';

  @override
  String get loginToDropbox => 'Bei Dropbox anmelden';

  @override
  String get logoutFromDropbox => 'Abmelden';

  @override
  String get dropboxLoginFailed => 'Anmeldung fehlgeschlagen oder abgebrochen';

  @override
  String dropboxLoadFolderError(Object error) {
    return 'Fehler beim Laden des Ordners: $error';
  }

  @override
  String dropboxImportError(Object error) {
    return 'Importfehler: $error';
  }

  @override
  String get retry => 'Erneut versuchen';

  @override
  String get goBack => 'Zurück';

  @override
  String get noSupportedFilesInFolder =>
      'Keine unterstützten Dateien in diesem Ordner.';

  @override
  String get articleNotFound => 'Artikel nicht gefunden.';

  @override
  String get errorOpening => 'Fehler beim Öffnen';

  @override
  String get recentSearches => 'Letzte Suchanfragen';

  @override
  String get recentArticles => 'Letzte Artikel';

  @override
  String get clearHistory => 'Verlauf löschen';

  @override
  String get confirmClearHistory =>
      'Möchtest du wirklich alle letzten Suchanfragen löschen?';

  @override
  String get clear => 'Löschen';

  @override
  String get noRecentSearches => 'Keine letzten Suchanfragen.';

  @override
  String get logCopiedToClipboard => 'Protokoll in die Zwischenablage kopiert';

  @override
  String get logCleared => 'Protokoll gelöscht';

  @override
  String get parafarmacoDetailReadyAnnouncement =>
      'Produktdatenblatt geladen. Streiche nach rechts, um die Bereiche auszuwählen.';

  @override
  String get systemLog => 'Systemprotokoll';

  @override
  String get clearSystemLog => 'Protokoll löschen';

  @override
  String get copySystemLog => 'Protokoll kopieren';

  @override
  String get sendLogToDeveloper => 'Meldung senden';

  @override
  String get developerLogNameOptional => 'Name (optional)';

  @override
  String get developerLogSend => 'Senden';

  @override
  String get developerLogSending => 'Meldung wird gesendet...';

  @override
  String get developerLogSent => 'Meldung wurde an den Entwickler gesendet.';

  @override
  String get developerLogSendFailed =>
      'Meldung konnte nicht gesendet werden. Versuche es später erneut.';

  @override
  String get donateWithPaypal => 'Mit PayPal spenden';

  @override
  String get bankTransferTitle => 'Banküberweisung';

  @override
  String get enableVideo => 'Video aktivieren';

  @override
  String get calendar => 'Kalender';

  @override
  String get calendarHint =>
      'Kalender, Feiertage, Heilige des Tages und Erinnerungen anzeigen';

  @override
  String get saintOfTheDay => 'Heilige/r des Tages';

  @override
  String get quoteOfTheDay => 'Zitat des Tages';

  @override
  String get reminders => 'Erinnerungen';

  @override
  String get addReminder => 'Erinnerung hinzufügen';

  @override
  String get removeReminder => 'Erinnerung entfernen';

  @override
  String get noReminders => 'Keine Erinnerungen';

  @override
  String get writeReminder => 'Schreibe deine Erinnerung hier…';

  @override
  String get saveReminder => 'Speichern';

  @override
  String get cancelReminder => 'Abbrechen';

  @override
  String get backToToday => 'Zurück zu heute';

  @override
  String get calendarToday => 'Heute';

  @override
  String get calendarTomorrow => 'Morgen';

  @override
  String get calendarYesterday => 'Gestern';

  @override
  String get share => 'Teilen';

  @override
  String get shareCalendarDayOptions => 'Optionen zum Teilen';

  @override
  String get shareCalendarDayOnly => 'Nur den Tag teilen';

  @override
  String get shareCalendarDayWithReminder => 'Tag und Erinnerung teilen';

  @override
  String get listenToAll => 'Alles anhören';

  @override
  String reminderSaved(int count) {
    return '$count Erinnerungen';
  }

  @override
  String get audiodescriptionTitle => 'Audiodeskriptionen';

  @override
  String get audiodescriptionRecent => 'Zuletzt';

  @override
  String get audiodescriptionAll => 'Alle Audiodeskriptionen';

  @override
  String get audiodescriptionFilm => 'Filme';

  @override
  String get audiodescriptionSearch => 'Rai-Audiodeskriptionen suchen';

  @override
  String get audiodescriptionLoading => 'Wird geladen…';

  @override
  String get audiodescriptionError => 'Fehler beim Laden des Katalogs';

  @override
  String get audiodescriptionEmpty => 'Keine Einträge gefunden';

  @override
  String get radio => 'Radio';

  @override
  String get radioHint =>
      'Radiosender suchen, Streams hören und Favoriten verwalten';

  @override
  String get radioTitle => 'Radiosender aus aller Welt';

  @override
  String get radioFavoritesButton => 'Favorisierte Radiosender';

  @override
  String get radioNoFavorites => 'Keine favorisierten Radiosender.';

  @override
  String get radioSearchText => 'Radiosender suchen';

  @override
  String get radioSearchHint => 'Sendername oder Stadt…';

  @override
  String get radioLanguage => 'Sprache';

  @override
  String get radioBrowseBy => 'Durchsuchen nach';

  @override
  String get radioBrowseByLanguage => 'Nach Sprache durchsuchen';

  @override
  String get radioBrowseByCountry => 'Nach Land durchsuchen';

  @override
  String get radioCountry => 'Land';

  @override
  String get radioGenre => 'Genre';

  @override
  String get radioActiveFilters => 'Aktive Filter';

  @override
  String get radioResetFilters => 'Filter zurücksetzen';

  @override
  String get radioFiltersReset => 'Filter zurückgesetzt.';

  @override
  String get radioCity => 'Stadt';

  @override
  String get radioSearch => 'Suchen';

  @override
  String get radioSearching => 'Radios werden geladen…';

  @override
  String get radioSearchResults => 'Radioergebnisse';

  @override
  String get radioNoResults => 'Keine Radiosender gefunden.';

  @override
  String radioResultsFound(int count) {
    return '$count Radiosender gefunden';
  }

  @override
  String radioSearchError(Object error) {
    return 'Fehler bei der Radiosuche: $error';
  }

  @override
  String radioNowPlaying(String name) {
    return '$name wird wiedergegeben';
  }

  @override
  String radioPlayError(Object error) {
    return 'Fehler beim Radiostream: $error';
  }

  @override
  String get radioAddFavorite => 'Zu Favoriten hinzufügen';

  @override
  String get radioRemoveFavorite => 'Aus Favoriten entfernen';

  @override
  String radioFavoriteAdded(String name) {
    return '$name wurde zu den Favoriten hinzugefügt.';
  }

  @override
  String radioFavoriteRemoved(String name) {
    return '$name wurde aus den Favoriten entfernt.';
  }

  @override
  String get tvSearchFieldLabel => 'TV-Sender suchen';

  @override
  String get tvSearchFieldHint => 'Sendername…';

  @override
  String get tvSearchButton => 'Suchen';

  @override
  String get tvSearchResults => 'TV-Senderergebnisse';

  @override
  String get tvSearchEmptyQuery =>
      'Gib den Namen eines TV-Senders ein, nach dem gesucht werden soll.';

  @override
  String tvSearchNoResults(String query) {
    return 'Keine TV-Sender für $query gefunden.';
  }

  @override
  String get tvOpenChannelHint => 'Tippen, um den TV-Sender abzuspielen';

  @override
  String tvNowOnAir(String title) {
    return 'Jetzt auf Sendung: $title';
  }

  @override
  String get radioAddCommunity => 'Radio zur Sonarpad-Community hinzufügen';

  @override
  String get radioAddName => 'Radioname';

  @override
  String get radioAddUrl => 'Stream-Adresse';

  @override
  String get radioAddSubmit => 'Prüfen und hinzufügen';

  @override
  String get radioAddMissingFields =>
      'Bitte Radioname und Stream-Adresse eingeben.';

  @override
  String get radioCommunityAdded =>
      'Radio erfolgreich zur Sonarpad-Community hinzugefügt.';

  @override
  String radioCommunityAddError(Object error) {
    return 'Fehler beim Hinzufügen des Radios: $error';
  }

  @override
  String get radioPlay => 'Abspielen';

  @override
  String get tvPreviousChannel => 'Vorheriger Sender';

  @override
  String get tvNextChannel => 'Nächster Sender';

  @override
  String get tvPlayLive => 'Live-Sendung abspielen';

  @override
  String get playAndRecord => 'Abspielen und aufnehmen';

  @override
  String get startRecording => 'Aufnahme starten';

  @override
  String get pauseRecording => 'Aufnahme pausieren';

  @override
  String get resumeRecording => 'Aufnahme fortsetzen';

  @override
  String get stopRecording => 'Aufnahme stoppen';

  @override
  String get recordings => 'Aufnahmen';

  @override
  String get recordingInProgressStatus => 'Aufnahme läuft';

  @override
  String get scheduledRecordingInProgressStatus => 'Geplante Aufnahme läuft';

  @override
  String scheduledRecordingPendingStatus(Object dateTime) {
    return 'Geplant für $dateTime';
  }

  @override
  String recordingCannotOpenBeforeScheduledStart(Object dateTime) {
    return 'Diese Aufnahme hat noch nicht begonnen. Sie beginnt am $dateTime.';
  }

  @override
  String get recordingCannotOpenWhileInProgress =>
      'Diese Aufnahme kann nicht geöffnet werden, da sie noch läuft.';

  @override
  String get blindLibrarySearchCatalog => 'Katalog durchsuchen';

  @override
  String get selectRecordings => 'Aufnahmen auswählen';

  @override
  String get selectAll => 'Alle auswählen';

  @override
  String get deselectAll => 'Alle abwählen';

  @override
  String selectionActionCount(String action, int count) {
    return '$action ($count)';
  }

  @override
  String deleteRecordingsConfirmation(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Aufnahmen dauerhaft löschen?',
      one: 'Eine Aufnahme dauerhaft löschen?',
    );
    return '$_temp0';
  }

  @override
  String get recordingDeleted => 'Aufnahme gelöscht.';

  @override
  String get recordingsDeleted => 'Aufnahmen gelöscht.';

  @override
  String get noRecordings => 'Keine Aufnahmen.';

  @override
  String get recordingStarted => 'Aufnahme gestartet.';

  @override
  String recordingSaved(Object path) {
    return 'Aufnahme gespeichert: $path';
  }

  @override
  String recordingError(Object error) {
    return 'Aufnahmefehler: $error';
  }

  @override
  String get routeTitle => 'Routen';

  @override
  String get routeFrom => 'Von';

  @override
  String get routeTo => 'Nach';

  @override
  String get routeCountry => 'Land';

  @override
  String get routeCountryItaly => 'Italien';

  @override
  String get routeCountryFrance => 'Frankreich';

  @override
  String get routeCountrySpain => 'Spanien';

  @override
  String get routeCountryCzechRepublic => 'Tschechien';

  @override
  String get routeVehicle => 'Verkehrsmittel';

  @override
  String get routeType => 'Typ';

  @override
  String get routeIncludeMunicipalities => 'Durchquerte Orte einbeziehen';

  @override
  String get routeWalking => 'Zu Fuß';

  @override
  String get routeCycling => 'Fahrrad';

  @override
  String get routeDriving => 'Auto';

  @override
  String get routeWheelchair => 'Rollstuhl';

  @override
  String get routeFastest => 'Schnellste';

  @override
  String get routeShortest => 'Kürzeste';

  @override
  String get routeCalculate => 'Route berechnen';

  @override
  String get routeCalculating => 'Wird berechnet…';

  @override
  String get routeChooseFrom => 'Startpunkt auswählen';

  @override
  String get routeChooseTo => 'Ziel auswählen';

  @override
  String get routeCancel => 'Abbrechen';

  @override
  String get routeErrorMissingFields => 'Bitte Startpunkt und Ziel eingeben';

  @override
  String get routeErrorFromNotFound =>
      'Kein Ergebnis für die Startadresse gefunden';

  @override
  String get routeErrorToNotFound =>
      'Kein Ergebnis für die Zieladresse gefunden';

  @override
  String get routeResultsTitle => 'Verfügbare Routen';

  @override
  String get routeDistance => 'Entfernung';

  @override
  String get routeDuration => 'Dauer';

  @override
  String get routeNavigation => 'Navigationsdetails';

  @override
  String get routeStartMunicipality => 'Startgemeinde';

  @override
  String get routeEnterMunicipality => 'Du fährst in die Gemeinde';

  @override
  String routeError(Object error) {
    return 'Fehler: $error';
  }

  @override
  String get radioLanguageIt => 'Italienisch';

  @override
  String get radioLanguageEn => 'Englisch';

  @override
  String get radioLanguageDe => 'Deutsch';

  @override
  String get radioLanguageCountryCh => 'Schweiz';

  @override
  String get radioLanguageEs => 'Spanisch';

  @override
  String get radioLanguagePt => 'Portugiesisch';

  @override
  String get radioLanguageSv => 'Schwedisch';

  @override
  String get radioLanguageVi => 'Vietnamesisch';

  @override
  String get radioLanguageCs => 'Tschechisch';

  @override
  String get radioLanguagePl => 'Polnisch';

  @override
  String get radioLanguageFr => 'Französisch';

  @override
  String get radioLanguageSr => 'Serbisch';

  @override
  String get radioLanguageUk => 'Ukrainisch';

  @override
  String get radioLanguageHi => 'Hindi';

  @override
  String get radioLanguageLt => 'Litauisch';

  @override
  String get radioLanguageRu => 'Russisch';

  @override
  String get radioLanguageZh => 'Chinesisch';

  @override
  String get radioCountryOptionIt => 'Italien';

  @override
  String get radioCountryOptionUs => 'Vereinigte Staaten';

  @override
  String get radioCountryOptionGb => 'Vereinigtes Königreich';

  @override
  String get radioCountryOptionFr => 'Frankreich';

  @override
  String get radioCountryOptionEs => 'Spanien';

  @override
  String get radioCountryOptionDe => 'Deutschland';

  @override
  String get radioCountryOptionCh => 'Schweiz';

  @override
  String get radioCountryOptionAt => 'Österreich';

  @override
  String get radioCountryOptionBe => 'Belgien';

  @override
  String get radioCountryOptionNl => 'Niederlande';

  @override
  String get radioCountryOptionPt => 'Portugal';

  @override
  String get radioCountryOptionBr => 'Brasilien';

  @override
  String get radioCountryOptionAr => 'Argentinien';

  @override
  String get radioCountryOptionMx => 'Mexiko';

  @override
  String get radioCountryOptionCa => 'Kanada';

  @override
  String get radioCountryOptionAu => 'Australien';

  @override
  String get radioCountryOptionIe => 'Irland';

  @override
  String get radioCountryOptionSe => 'Schweden';

  @override
  String get radioCountryOptionPl => 'Polen';

  @override
  String get radioCountryOptionJp => 'Japan';

  @override
  String get radioGenreOptionAll => 'Alle Genres';

  @override
  String get radioGenreOptionNews => 'Nachrichten';

  @override
  String get radioGenreOptionMusic => 'Musik';

  @override
  String get radioGenreOptionSport => 'Sport';

  @override
  String get radioGenreOptionTalk => 'Gespräch und Analyse';

  @override
  String get radioGenreOptionPop => 'Pop';

  @override
  String get radioGenreOptionRock => 'Rock';

  @override
  String get radioGenreOptionClassical => 'Klassik';

  @override
  String get radioGenreOptionJazz => 'Jazz';

  @override
  String get radioGenreOptionDance => 'Dance';

  @override
  String get radioGenreOptionBlues => 'Blues';

  @override
  String get radioGenreOptionCountry => 'Country';

  @override
  String get radioGenreOptionHiphop => 'Hip-Hop';

  @override
  String get radioGenreOptionElectronic => 'Elektronisch';

  @override
  String get radioGenreOptionLatin => 'Latin';

  @override
  String get radioGenreOptionReggae => 'Reggae';

  @override
  String get radioGenreOptionMetal => 'Metal';

  @override
  String get radioGenreOptionFolk => 'Folk';

  @override
  String get radioGenreOptionReligion => 'Religion';

  @override
  String get radioGenreOptionLocal => 'Lokal';

  @override
  String get radioGenreOptionCulture => 'Kultur';

  @override
  String get radioGenreOptionOldies => '70er / 80er / 90er';

  @override
  String get radioGenreOptionKids => 'Kinder';

  @override
  String get radioGenreOptionAmbient => 'Ambient';

  @override
  String get radioCommunityLanguageItalian => 'Italienisch';

  @override
  String get radioCommunityLanguageEnglish => 'Englisch';

  @override
  String get radioCommunityLanguageSpanish => 'Spanisch';

  @override
  String get radioCommunityLanguageFrench => 'Französisch';

  @override
  String get radioCommunityLanguageGerman => 'Deutsch';

  @override
  String get radioCommunityLanguagePortuguese => 'Portugiesisch';

  @override
  String get radioCommunityLanguageSwedish => 'Schwedisch';

  @override
  String get radioCommunityLanguageVietnamese => 'Vietnamesisch';

  @override
  String get radioCommunityLanguageCzech => 'Tschechisch';

  @override
  String get radioCommunityLanguagePolish => 'Polnisch';

  @override
  String get radioCommunityLanguageSerbian => 'Serbisch';

  @override
  String get radioCommunityLanguageUkrainian => 'Ukrainisch';

  @override
  String get radioCommunityLanguageLithuanian => 'Litauisch';

  @override
  String get radioCommunityLanguageRussian => 'Russisch';

  @override
  String get radioCommunityLanguageChinese => 'Chinesisch';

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
    return '$minutes Min.';
  }

  @override
  String routeDurationHoursMinutes(int hours, int minutes) {
    return '$hours Std. $minutes Min.';
  }

  @override
  String get cinemaTitle => 'Filme im Kino';

  @override
  String get cinemaNoMovies => 'Zurzeit keine Filme gefunden.';

  @override
  String get cinemaError => 'Fehler beim Laden der Filme.';

  @override
  String cinemaReleased(String date) {
    return 'Veröffentlicht am: $date';
  }

  @override
  String get cinemaOverviewLabel => 'Übersicht:';

  @override
  String get cinemaUpcomingReleases => 'Kommende Veröffentlichungen';

  @override
  String cinemaWillRelease(String date) {
    return 'Erscheint am: $date';
  }

  @override
  String get cinemaOpenTrailer => 'Trailer öffnen';

  @override
  String get concertsArtist => 'Künstler, Mannschaft oder Veranstaltung';

  @override
  String get concertsAllCities => 'Leer lassen für alle Städte im Katalog';

  @override
  String get concertsDates => 'Nach Datum filtern';

  @override
  String get concertsFrom => 'Von';

  @override
  String get concertsTo => 'Bis';

  @override
  String get concertsDay => 'Tag';

  @override
  String get concertsMonth => 'Monat';

  @override
  String get concertsYear => 'Jahr';

  @override
  String get concertsQueryRequired =>
      'Gib für alle Veranstaltungen dieses Katalogs eine Stadt oder einen Namen ein oder wähle eine Kategorie.';

  @override
  String get concertsCategory => 'Kategorie';

  @override
  String get concertsAllEvents => 'Alle Veranstaltungen';

  @override
  String get concertsTitle => 'Konzert- und Veranstaltungssuche';

  @override
  String get concertsSearchHint => 'Stadt eingeben (z. B. Berlin, München)';

  @override
  String get concertsSearchLabel => 'Konzerte nach Stadt suchen';

  @override
  String get concertsSearchTooltip => 'Suchen';

  @override
  String get concertsInitialText =>
      'Das Land wählt den lokalen Eventim/TicketOne-Katalog, der auch Veranstaltungen im Ausland enthalten kann. Der Kauf erfolgt auf der Website des Anbieters; ein Konto kann erforderlich sein.';

  @override
  String get concertsEmpty => 'Keine Konzerte für diese Filter.';

  @override
  String get concertsVenue => 'Veranstaltungsort:';

  @override
  String get concertsBuyTickets => 'Website des Anbieters öffnen';

  @override
  String get podcastPlayedEpisodes => 'Abgespielte Episoden';

  @override
  String get podcastSelectDate => 'Datum auswählen';

  @override
  String get podcastNoDatesAvailable =>
      'Für diese Episoden sind keine Daten verfügbar.';

  @override
  String get podcastChapters => 'Kapitel';

  @override
  String get podcastChaptersUnavailable =>
      'Für diese Episode sind keine Kapitel verfügbar.';

  @override
  String get podcastUnplayed => 'Nicht abgespielte Episoden';

  @override
  String get routeReadAction => 'Route vorlesen';

  @override
  String get routeSaveAction => 'In Dokumente speichern';

  @override
  String get routeOpenAction => 'Route öffnen';

  @override
  String get routeAppleMapsAction => 'Karten';

  @override
  String get routeGoogleMapsAction => 'Google Maps';

  @override
  String get routeOpenError =>
      'Die Navigations-App konnte nicht geöffnet werden.';

  @override
  String get routeSaveSuccess => 'Route in Dokumente gespeichert';

  @override
  String get deleteItem => 'Löschen';

  @override
  String get audiobookMp3Format => 'Hörbuch MP3 (.mp3)';

  @override
  String get audiobookM4bFormat => 'Hörbuch M4B (.m4b)';

  @override
  String get exportCompleteTitle => 'Export abgeschlossen';

  @override
  String get exportCompleteMessage =>
      'Die Datei wurde erfolgreich erstellt. Möchtest du sie in Sonarpad speichern oder teilen?';

  @override
  String get saveInSonarpad => 'In Sonarpad speichern';

  @override
  String get exportSavedInSonarpad =>
      'Datei in Sonarpad-Dokumenten gespeichert.';

  @override
  String get audiobookResumeTitle => 'Hörbucherstellung unterbrochen';

  @override
  String audiobookResumeMessage(int percent) {
    return '$percent % der Audiodaten wurden bereits erzeugt. Möchtest du mit den ursprünglichen Einstellungen fortfahren?';
  }

  @override
  String get audiobookRestart => 'Von vorn beginnen';

  @override
  String get audiobookAnnouncement => 'Ansage am Anfang jedes Teils';

  @override
  String get audiobookAnnouncementNone => 'Keine Ansage';

  @override
  String get audiobookAnnouncementTitle => 'Buchtitel';

  @override
  String get audiobookAnnouncementTitleNumber => 'Buchtitel + Teilenummer';

  @override
  String get audiobookAnnouncementFileName => 'Dateiname';

  @override
  String get audiobookAnnouncementFileNameNumber => 'Dateiname + Teilenummer';

  @override
  String audiobookAnnouncePart(String label, int number) {
    return '$label, Teil $number';
  }

  @override
  String get audiobookSplit => 'Hörbuch aufteilen';

  @override
  String audiobookPartCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Teile',
      one: '1 Teil',
      zero: 'Keine Aufteilung',
    );
    return '$_temp0';
  }

  @override
  String get audiobookPartsReady =>
      'Du kannst alle Teile des Hörbuchs zusammen speichern oder teilen.';

  @override
  String get audiobookExportProgressTitle => 'Hörbuch wird erstellt';

  @override
  String get audiobookExportPreparing => 'Hörbuch wird vorbereitet…';

  @override
  String get audiobookExportGeneratingAudio => 'Audio wird erzeugt';

  @override
  String get audiobookExportConvertingAudio =>
      'Abschließende Audiokonvertierung…';

  @override
  String get audiobookExportFinalizing => 'Wird abgeschlossen…';

  @override
  String get routeRecentRoutes => 'Letzte Routen';

  @override
  String get routeRecentRoutesEmpty => 'Keine letzten Routen';

  @override
  String routeNavigationFromTo(Object from, Object to, Object date) {
    return 'Navigationsdetails von $from nach $to – $date';
  }

  @override
  String get sortPodcastsAlphabetically => 'Podcasts alphabetisch sortieren';

  @override
  String get sortRadioFavoritesAlphabetically =>
      'Favoriten alphabetisch sortieren';

  @override
  String get podcastsSortedAlphabetically => 'Podcasts alphabetisch sortiert.';

  @override
  String get radioFavoritesSortedAlphabetically =>
      'Radiofavoriten alphabetisch sortiert.';

  @override
  String get settingsIncludeFootnotesInText => 'Fußnoten im Text anzeigen';

  @override
  String get settingsIncludeFootnotesInTextHint =>
      'Bei unterstützten EPUB-Büchern wird jede Fußnote direkt nach dem Absatz angezeigt, der auf sie verweist.';

  @override
  String get documentFootnoteLabel => 'Fußnote';

  @override
  String get settingsMultipleDocumentBookmarks =>
      'Mehrere Lesezeichen in Dokumenten erlauben';

  @override
  String get settingsMultipleDocumentBookmarksHint =>
      'Wenn deaktiviert, behält jedes Dokument ein Lesezeichen. Wenn aktiviert, kannst du mehrere Lesezeichen im selben Dokument speichern.';

  @override
  String get documentGoToBookmarkAction => 'Zum Lesezeichen gehen';

  @override
  String get documentChooseBookmarkTitle => 'Lesezeichen auswählen';

  @override
  String get documentDeleteBookmarkAction => 'Lesezeichen löschen';

  @override
  String get documentKeepBookmarkTitle =>
      'Welches Lesezeichen möchtest du behalten?';

  @override
  String get documentKeepBookmarkMessage =>
      'Mehrere Lesezeichen sind deaktiviert. Wähle ein Lesezeichen aus, das behalten werden soll; die anderen werden gelöscht.';

  @override
  String documentBookmarkChoiceLabel(int order, int paragraph) {
    return 'Lesezeichen $order, Absatz $paragraph';
  }

  @override
  String documentBookmarkChoiceLabelWithPreview(
    int order,
    int paragraph,
    String preview,
  ) {
    return 'Lesezeichen $order, Absatz $paragraph. $preview';
  }

  @override
  String get settingsSonarTubePlayerActions =>
      'Schaltflächen und Verhalten von SonarTube';

  @override
  String get settingsSonarTubeAutoplay => 'Automatische Wiedergabe';

  @override
  String get settingsSonarTubeAutoplayHint =>
      'Wenn ein Video oder Titel endet, spielt SonarTube automatisch den nächsten ab, sofern verfügbar.';

  @override
  String get settingsVideoLandscapeFullscreen =>
      'Video im Querformat als Vollbild';

  @override
  String get settingsVideoLandscapeFullscreenHint =>
      'Wenn du Video aktivierst, wird es im Querformat als Vollbild angezeigt. Radios mit reinem Audio bleiben unverändert.';

  @override
  String get settingsPodcastCacheTitle => 'Podcast-Cache';

  @override
  String get settingsPodcastCacheHint =>
      'Löscht nur temporäre Podcast-Dateien. Abonnements, Verlauf und importierte Audiodateien bleiben erhalten.';

  @override
  String settingsPodcastCacheSize(String size) {
    return 'Belegter Speicher: $size';
  }

  @override
  String get clearPodcastCache => 'Podcast-Cache leeren';

  @override
  String get confirmClearPodcastCacheTitle => 'Podcast-Cache leeren?';

  @override
  String get confirmClearPodcastCacheMessage =>
      'Temporäre Podcast-Dateien werden gelöscht. Abonnements und Episodenverlauf werden nicht entfernt.';

  @override
  String podcastCacheCleared(String size) {
    return 'Podcast-Cache geleert: $size freigegeben.';
  }

  @override
  String get podcastCacheEmpty => 'Der Podcast-Cache ist bereits leer.';

  @override
  String get pharmacyFeatureTitle =>
      'Medikamente, Parapharmazeutika und Nahrungsergänzungsmittel';

  @override
  String get pharmacyProductsSectionTitle =>
      'Parapharmazeutika und Nahrungsergänzungsmittel';

  @override
  String get pharmacyProductsLoadingTitle =>
      'Parapharmazeutika und Nahrungsergänzungsmittel werden gesucht…';

  @override
  String get pharmacyProductsErrorTitle =>
      'Fehler bei der Suche nach Parapharmazeutika und Nahrungsergänzungsmitteln';

  @override
  String get pharmacyProductsNoResultsTitle =>
      'Kein Parapharmazeutikum oder Nahrungsergänzungsmittel gefunden';

  @override
  String get mediaCutterTitle => 'Mediendatei schneiden';

  @override
  String get mediaCutterInstruction1 =>
      'Öffne eine Audio- oder Videodatei, spiele sie ab und gehe zu der Stelle, an der du schneiden möchtest.';

  @override
  String get mediaCutterInstruction2 =>
      'Pausiere, drücke Teilen, lösche anschließend im Bereich Zu speichernde Teile die unerwünschten Teile und drücke Speichern.';

  @override
  String get mediaCutterOpenFile => 'Mediendatei öffnen';

  @override
  String mediaCutterSelectedFile(String fileName) {
    return 'Ausgewählte Datei: $fileName';
  }

  @override
  String get mediaCutterPosition => 'Schnittposition';

  @override
  String get mediaCutterPositionHint =>
      'Jeweils eine Sekunde vor- oder zurückgehen.';

  @override
  String get mediaCutterHideVideoPreview => 'Video ausblenden';

  @override
  String get mediaCutterVideoRotation => 'Videodrehung';

  @override
  String get mediaCutterVideoRotationNone => 'Keine Drehung';

  @override
  String get mediaCutterVideoRotationRight => 'Nach rechts drehen';

  @override
  String get mediaCutterVideoRotationLeft => 'Nach links drehen';

  @override
  String get mediaCutterVideoRotationUpsideDown => 'Um 180 Grad drehen';

  @override
  String get mediaCutterVideoPreview => 'Videovorschau';

  @override
  String get mediaCutterSplit => 'Teilen';

  @override
  String get mediaCutterPartsTitle => 'Zu speichernde Teile';

  @override
  String get mediaCutterPartsHint =>
      'Tippe auf einen Teil, um ihn anzuhören. Gelöschte Teile verschwinden aus der Liste, werden bei der Wiedergabe übersprungen und nicht gespeichert. Effekte werden erst beim Speichern auf den gesamten Teil angewendet.';

  @override
  String mediaCutterPartLabel(int index) {
    return 'Teil $index';
  }

  @override
  String mediaCutterPartRange(String start, String end) {
    return 'Von $start bis $end';
  }

  @override
  String get mediaCutterSave => 'Speichern';

  @override
  String get mediaCutterReady => 'Bereit.';

  @override
  String get mediaCutterUnsavedExitTitle => 'Nicht gespeicherte Datei';

  @override
  String get mediaCutterUnsavedExitMessage =>
      'Die Datei wurde nicht gespeichert. Möchtest du wirklich verlassen?';

  @override
  String get mediaCutterNoFile => 'Öffne zuerst eine Mediendatei.';

  @override
  String get mediaCutterInvalidSplitPoint =>
      'Wähle einen Punkt innerhalb der Datei, nicht den Anfang oder das Ende.';

  @override
  String get mediaCutterSplitAlreadyExists =>
      'An dieser Stelle gibt es bereits eine Teilung.';

  @override
  String mediaCutterSplitAdded(String position) {
    return 'Teilung bei $position hinzugefügt.';
  }

  @override
  String get mediaCutterSaving => 'Verarbeitung läuft…';

  @override
  String mediaCutterSaved(String fileName) {
    return 'Datei gespeichert: $fileName';
  }

  @override
  String mediaCutterLoadFailed(Object error) {
    return 'Datei konnte nicht geöffnet werden: $error';
  }

  @override
  String mediaCutterSaveFailed(Object error) {
    return 'Speichern fehlgeschlagen: $error';
  }

  @override
  String get mediaCutterNoPartsToSave =>
      'Behalte vor dem Speichern mindestens einen Teil.';

  @override
  String get mediaCutterRestoreDeletedPart =>
      'Gelöschten Teil wiederherstellen';

  @override
  String get mediaCutterNoDeletedParts =>
      'Es gibt keine gelöschten Teile zum Wiederherstellen.';

  @override
  String get mediaCutterPartDeleteAction => 'Löschen';

  @override
  String get mediaCutterPartTapHint =>
      'Doppeltippen, um diesen Teil vorzuhören. Verwende die Aktionen Teil bearbeiten, Löschen oder Effekte anpassen.';

  @override
  String mediaCutterPartDeleted(String start, String end) {
    return 'Teil von $start bis $end gelöscht.';
  }

  @override
  String mediaCutterPartRestored(String start, String end) {
    return 'Teil von $start bis $end wiederhergestellt.';
  }

  @override
  String get mediaCutterPartEffectsAction => 'Effekte anpassen';

  @override
  String get mediaCutterPartEditAction => 'Teil bearbeiten';

  @override
  String get mediaCutterPartEditDescription =>
      'Verschiebe Anfang oder Ende des Teils um 1 Sekunde und höre anschließend den bearbeiteten Teil an.';

  @override
  String mediaCutterPartAdjusted(String start, String end) {
    return 'Teil von $start bis $end bearbeitet.';
  }

  @override
  String get mediaCutterPartEffectsTitle => 'Effekte für Teil';

  @override
  String get mediaCutterPartEffectsDescription =>
      'Lautstärke und Effekt nur für diesen Teil anpassen.';

  @override
  String get mediaCutterPartVolumeLabel => 'Lautstärke des Teils';

  @override
  String mediaCutterPartVolumeValue(int percent) {
    return 'Lautstärke des Teils: $percent%';
  }

  @override
  String get mediaCutterPartEffect => 'Audioeffekt';

  @override
  String get mediaCutterPartEffectNone => 'Kein Effekt';

  @override
  String get mediaCutterPartEffectEcho => 'Leichtes Echo';

  @override
  String get mediaCutterPartEffectEchoRoom => 'Raumecho';

  @override
  String get mediaCutterPartEffectEchoChamber => 'Kammerecho';

  @override
  String get mediaCutterPartEffectEchoCathedral => 'Kathedralenecho';

  @override
  String get mediaCutterPartEffectLargeRoom => 'Großer Raum';

  @override
  String get mediaCutterPartEffectSmallRoom => 'Kleiner Raum';

  @override
  String get mediaCutterPartEffectBathroom => 'Badezimmer';

  @override
  String get mediaCutterPartEffectTunnel => 'Tunnel';

  @override
  String get mediaCutterPartEffectRepeatEcho => 'Wiederholendes Echo';

  @override
  String get mediaCutterPartEffectCorridor => 'Korridor';

  @override
  String get mediaCutterPartEffectDelay => 'Verzögerung';

  @override
  String get mediaCutterPartEffectReverb => 'Leichter Hall';

  @override
  String get mediaCutterPartEffectChorus => 'Chorus';

  @override
  String get mediaCutterPartEffectPitchLow => 'Tiefe Tonhöhe';

  @override
  String get mediaCutterPartEffectPitchVeryLow => 'Sehr tiefe Tonhöhe';

  @override
  String get mediaCutterPartEffectPitchHigh => 'Hohe Tonhöhe';

  @override
  String get mediaCutterPartEffectPitchVeryHigh => 'Sehr hohe Tonhöhe';

  @override
  String get mediaCutterPartEffectRobot => 'Roboterstimme';

  @override
  String get mediaCutterPartEffectSuperRobot => 'Superroboter';

  @override
  String get mediaCutterPartEffectHelicopter => 'Hubschrauber';

  @override
  String get mediaCutterPartEffectAlien => 'Alien-Vibrato';

  @override
  String get mediaCutterPartEffectBrightVoice => 'Klare Stimme';

  @override
  String get mediaCutterPartEffectDarkVoice => 'Dunkle Stimme';

  @override
  String get mediaCutterPartEffectGhost => 'Geist';

  @override
  String get mediaCutterPartEffectTelephone => 'Telefon';

  @override
  String get mediaCutterPartEffectOldRadio => 'Altes Radio';

  @override
  String get mediaCutterPartEffectMegaphone => 'Megafon';

  @override
  String get mediaCutterPartEffectUnderwater => 'Unter Wasser';

  @override
  String get mediaCutterPartEffectMonster => 'Monster';

  @override
  String get mediaCutterPartEffectChipmunk => 'Streifenhörnchen';

  @override
  String get mediaCutterPartEffectDream => 'Traum';

  @override
  String get mediaCutterPartEffectDistortion => 'Verzerrung';

  @override
  String get mediaCutterPartEffectLoFi => 'Lo-Fi';

  @override
  String get mediaCutterPartEffectReverseEcho => 'Rückwärtsecho';

  @override
  String get mediaCutterPartEffectFadeIn => 'Einblenden';

  @override
  String get mediaCutterPartEffectFadeOut => 'Ausblenden';

  @override
  String get mediaCutterPartEffectAmountLabel => 'Effektstärke';

  @override
  String mediaCutterPartEffectAmountValue(int percent) {
    return 'Effektstärke: $percent%';
  }

  @override
  String get mediaCutterPartPreviewAction => 'Vorschau';

  @override
  String get mediaCutterPartEffectsSavedOnly =>
      'Die Vorschau verwendet die gewählte Lautstärke. Audioeffekte werden beim Speichern angewendet.';

  @override
  String mediaCutterPartEffectsApplied(String start, String end) {
    return 'Effekte für den Teil von $start bis $end aktualisiert.';
  }

  @override
  String mediaCutterPartEffectsSummary(int percent, String effect) {
    return 'Lautstärke $percent%, Effekt $effect';
  }

  @override
  String get mediaCutterGuidedModeTitle => 'Geführter Schnitt';

  @override
  String get mediaCutterGuidedModeDescription =>
      'Für Einsteiger geeignet. Wähle einen Start- und einen Endpunkt, höre den Schnitt an und wende ihn anschließend an.';

  @override
  String get mediaCutterAdvancedModeTitle => 'Erweiterter Schnitt';

  @override
  String get mediaCutterAdvancedModeDescription =>
      'An gängigen Medienbearbeitungsprogrammen orientiert. Du kannst eine Mediendatei in mehrere Teile aufteilen und unerwünschte Teile entfernen.';

  @override
  String get mediaCutterChangeCutMode => 'Schnittart ändern';

  @override
  String get mediaCutterGuidedSetStart => 'Schnittanfang';

  @override
  String get mediaCutterGuidedSetEnd => 'Schnittende';

  @override
  String get mediaCutterGuidedApplyCut => 'Schnitt anwenden';

  @override
  String get mediaCutterGuidedListenCut => 'Schnitt anhören';

  @override
  String get mediaCutterGuidedModifyCut => 'Schnitt bearbeiten';

  @override
  String get mediaCutterGuidedMoveStartBackOneSecond =>
      'Schnittanfang um 1 Sekunde zurück verschieben';

  @override
  String get mediaCutterGuidedMoveStartForwardOneSecond =>
      'Schnittanfang um 1 Sekunde vor verschieben';

  @override
  String get mediaCutterGuidedMoveEndBackOneSecond =>
      'Schnittende um 1 Sekunde zurück verschieben';

  @override
  String get mediaCutterGuidedMoveEndForwardOneSecond =>
      'Schnittende um 1 Sekunde vor verschieben';

  @override
  String get mediaCutterCutEditPrecisionLabel =>
      'Genauigkeit der Schnittbearbeitung';

  @override
  String mediaCutterCutEditPrecisionValue(String value) {
    return 'Genauigkeit der Schnittbearbeitung: $value';
  }

  @override
  String get mediaCutterCutEditStepOneSecond => '1 Sekunde';

  @override
  String get mediaCutterCutEditStepHalfSecond => '0,5 Sekunden';

  @override
  String get mediaCutterCutEditStepQuarterSecond => '0,25 Sekunden';

  @override
  String get mediaCutterCutEditStepTenthSecond => '0,10 Sekunden';

  @override
  String mediaCutterMoveStartBackBy(String value) {
    return 'Schnittanfang um $value zurück verschieben';
  }

  @override
  String mediaCutterMoveStartForwardBy(String value) {
    return 'Schnittanfang um $value vor verschieben';
  }

  @override
  String mediaCutterMoveEndBackBy(String value) {
    return 'Schnittende um $value zurück verschieben';
  }

  @override
  String mediaCutterMoveEndForwardBy(String value) {
    return 'Schnittende um $value vor verschieben';
  }

  @override
  String mediaCutterGuidedCutAdjusted(String start, String end) {
    return 'Schnitt von $start bis $end geändert.';
  }

  @override
  String get mediaCutterGuidedNoCut => 'Kein Schnitt';

  @override
  String get mediaCutterGuidedEffectsAction => 'Dateieffekte anpassen';

  @override
  String get mediaCutterGuidedEffectsDescription =>
      'Lautstärke und Effekte für die gesamte Ergebnisdatei anpassen.';

  @override
  String get mediaCutterGuidedFileTapHint =>
      'Doppeltippen, um die Ergebnisdatei abzuspielen. Verwende Dateieffekte anpassen, um Effekte auf die gesamte Datei anzuwenden.';

  @override
  String mediaCutterGuidedStartSet(String start) {
    return 'Schnittanfang auf $start gesetzt.';
  }

  @override
  String mediaCutterGuidedEndSet(String start, String end) {
    return 'Schnittende auf $end gesetzt. Schnitt von $start bis $end.';
  }

  @override
  String mediaCutterGuidedCutApplied(String start, String end) {
    return 'Schnitt von $start bis $end angewendet.';
  }

  @override
  String get mediaCutterGuidedNeedStartEnd =>
      'Lege zuerst Schnittanfang und Schnittende fest.';

  @override
  String mediaCutterGuidedCutSummary(String start, String end) {
    return 'Schnitt von $start bis $end';
  }

  @override
  String mediaCutterGuidedMultipleCutSummary(int count, String cuts) {
    return '$count Schnitte: $cuts';
  }

  @override
  String get mediaCutterGuidedPendingCutExitMessage =>
      'Du hast einen geführten Schnitt, der noch nicht angewendet wurde. Möchtest du verlassen, ohne ihn zu übernehmen?';

  @override
  String mediaCutterSplitAddedAnnouncement(int partNumber) {
    return 'Teilung hinzugefügt. Teil $partNumber hinzugefügt.';
  }

  @override
  String get newsAddCommunitySource =>
      'Nachrichtenquelle zur Sonarpad-Community hinzufügen';

  @override
  String get newsBrowseCommunitySources => 'Nachrichtenquellen der Community';

  @override
  String get newsAddCommunityInstructions =>
      'Gib den Titel der Quelle und eine RSS-Feed-URL oder Website-URL ein. Sonarpad verwendet die ausgewählte Nachrichtensprache und versucht bei einer Website, den Feed automatisch zu finden.';

  @override
  String get newsCommunitySourceName => 'Titel der Quelle';

  @override
  String get newsCommunitySourceUrl => 'RSS-Feed- oder Website-URL';

  @override
  String get newsCommunitySubmit => 'Prüfen und hinzufügen';

  @override
  String get newsCommunityChecking => 'Feed oder Website wird geprüft…';

  @override
  String get newsCommunityMissingFields =>
      'Gib Titel und Feed- oder Website-URL ein.';

  @override
  String get newsCommunityAdded =>
      'Nachrichtenquelle erfolgreich zur Sonarpad-Community hinzugefügt.';

  @override
  String newsCommunityAddError(Object error) {
    return 'Fehler beim Hinzufügen der Nachrichtenquelle: $error';
  }

  @override
  String newsCommunitySelectedLanguage(Object language) {
    return 'Ausgewählte Sprache: $language';
  }

  @override
  String get newsCommunitySourcesTitle => 'Nachrichtenquellen der Community';

  @override
  String get searchDocuments => 'Dokumente suchen';

  @override
  String get searchSonarpadCommunitySources =>
      'Nach Nachrichtenquellen der Sonarpad-Community suchen';

  @override
  String get newsCommunitySourcesEmpty =>
      'Für diese Sprache sind keine Community-Nachrichtenquellen verfügbar.';

  @override
  String newsCommunitySourcesError(Object error) {
    return 'Fehler beim Laden der Community-Nachrichtenquellen: $error';
  }

  @override
  String newsCommunitySourceAddedToLibrary(Object name) {
    return '$name wurde zu deiner Nachrichtenbibliothek hinzugefügt.';
  }

  @override
  String newsCommunityAddToLibraryError(Object error) {
    return 'Fehler beim Hinzufügen zur Bibliothek: $error';
  }

  @override
  String get newsCommunitySourceTapHint =>
      'Tippen, um die Quelle zu deiner Nachrichtenbibliothek hinzuzufügen.';

  @override
  String get developerModeEnabled => 'Entwicklermodus aktiviert.';

  @override
  String get developerModeDisabled => 'Entwicklermodus deaktiviert.';

  @override
  String get developerSectionTitle => 'Entwickler';

  @override
  String get developerUseExperimentalFlutterRenderer =>
      'Experimentellen Flutter-Renderer verwenden';

  @override
  String get developerUseExperimentalFlutterRendererHint =>
      'Deaktiviert UIKit vorübergehend, um VoiceOver mit reinem Flutter zu vergleichen.';

  @override
  String get letterJumpSelectLetter => 'Buchstaben auswählen';

  @override
  String get letterJumpSelected => 'ausgewählt';

  @override
  String get settingsToggleOn => 'Ein';

  @override
  String get settingsToggleOff => 'Aus';

  @override
  String get radioDirectoryLoading =>
      'Radioländer und -sprachen werden aktualisiert...';

  @override
  String get recentRadios => 'Zuletzt gehörte Radiosender';

  @override
  String get radioNextPage => 'Weiter';

  @override
  String radioPageOf(Object current, Object total) {
    return 'Seite $current von $total';
  }

  @override
  String radioPageCurrent(Object current) {
    return 'Seite $current';
  }

  @override
  String get radioNoResultsWithQuery =>
      'Keine Radiosender gefunden. Versuche nur den Sendernamen ohne Genre oder ändere Sprache bzw. Land.';

  @override
  String get radioNoResultsGeneric =>
      'Keine Radiosender gefunden. Versuche eine andere Sprache, ein anderes Land oder Genre.';

  @override
  String radioSearchRawError(Object error) {
    return 'Fehler bei der Radiosuche: $error';
  }

  @override
  String get radioBrowserConnectionError =>
      'Verbindungsfehler mit Radio Browser. Bitte versuche es später erneut.';

  @override
  String get documentIndexLoadingMessage =>
      'Inhaltsverzeichnis wird geladen... Bitte warten.';

  @override
  String get documentIndexUnavailableMessage =>
      'Für dieses EPUB ist kein Inhaltsverzeichnis verfügbar.';

  @override
  String mediaCutterVolumeSummary(Object percent) {
    return 'Lautstärke $percent%';
  }

  @override
  String mediaCutterDurationSummary(Object duration) {
    return 'Dauer $duration';
  }

  @override
  String get mediaCutterDurationHourOne => 'Stunde';

  @override
  String get mediaCutterDurationHourFew => 'Stunden';

  @override
  String get mediaCutterDurationHourMany => 'Stunden';

  @override
  String get mediaCutterDurationMinuteOne => 'Minute';

  @override
  String get mediaCutterDurationMinuteFew => 'Minuten';

  @override
  String get mediaCutterDurationMinuteMany => 'Minuten';

  @override
  String get mediaCutterDurationSecondOne => 'Sekunde';

  @override
  String get mediaCutterDurationSecondFew => 'Sekunden';

  @override
  String get mediaCutterDurationSecondMany => 'Sekunden';

  @override
  String get mediaCutterDurationAnd => 'und';

  @override
  String mediaCutterSeekStepButton(Object step) {
    return 'Schrittweite der Mediendatei anpassen: $step';
  }

  @override
  String get mediaCutterSeekStepTitle => 'Schrittweite der Mediendatei';

  @override
  String mediaCutterSeekStepSelected(Object step) {
    return 'Schrittweite der Mediendatei auf $step eingestellt.';
  }

  @override
  String get mediaCutterPartEffectBackwards => 'Rückwärts';

  @override
  String get mediaCutterPartEffectTalkingGuitar => 'Sprechende Gitarre';

  @override
  String get mediaCutterPartEffectMosquito => 'Mücke';

  @override
  String get mediaCutterPartEffectOneOfMany => 'Eine Stimme, viele Sänger';

  @override
  String get mediaCutterPartEffectOrganVocoder => 'Sprechende Orgel';

  @override
  String get mediaCutterPartEffectWarped => 'Verformt';

  @override
  String get mediaCutterPartEffectSwirling => 'Stereo-Wirbel';

  @override
  String get mediaCutterPartEffectVader => 'Filmische dunkle Stimme';

  @override
  String get mediaCutterPartEffectMetallic => 'Metallisch';

  @override
  String get mediaCutterPartEffectSongbird => 'Singvogel';

  @override
  String get mediaCutterPartEffectExterminator => 'Exterminator';

  @override
  String get mediaCutterPartEffectRainAndThunder => 'Regen und Donner';

  @override
  String get mediaCutterPartEffectJungle => 'Dschungel';

  @override
  String get mediaCutterPartEffectCrowd => 'Menschenmenge';

  @override
  String get mediaCutterPartEffectSlotMachines => 'Spielautomaten';

  @override
  String get mediaCutterPartEffectTraffic => 'Verkehr';

  @override
  String get mediaCutterPartEffectSpaceship => 'Raumschiff';

  @override
  String get mediaCutterPartEffectCricket => 'Grille';

  @override
  String get mediaCutterPartEffectSiren => 'Sirene';

  @override
  String get mediaCutterPartEffectSleighBells => 'Schlittenglocken';

  @override
  String get mediaCutterPartEffectDj => 'DJ-Scratch';

  @override
  String get mediaCutterPartEffectApplause => 'Applaus';

  @override
  String get mediaCutterPartEffectBadMelody => 'Schräge Melodie';

  @override
  String get mediaCutterPartEffectBadHarmony => 'Dissonante Harmonie';

  @override
  String get mediaCutterPartEffectWarmVoice => 'Warme Stimme';

  @override
  String get mediaCutterPartEffectTurtle => 'Schildkröte';

  @override
  String get mediaCutterPartEffectHaunting => 'Gespenstisch';

  @override
  String get radioPreviousPage => 'Zurück';

  @override
  String get noRecentRadios => 'Keine zuletzt gehörten Radiosender.';

  @override
  String get radioBrowseByCity => 'Nach Stadt durchsuchen';

  @override
  String get radioCityInputHint => 'Stadt eingeben...';

  @override
  String get openItem => 'Öffnen';

  @override
  String get clearSearch => 'Suche löschen';

  @override
  String get clearText => 'Text löschen';

  @override
  String clearedTextAnnouncement(String value) {
    return '$value gelöscht.';
  }

  @override
  String get textDeletedAnnouncement => 'Text gelöscht.';

  @override
  String get fileTypeLabel => 'Datei';

  @override
  String get cinemaTrailerLoading => 'Trailer wird geladen';

  @override
  String get cinemaNoTrailer => 'Für diesen Film ist kein Trailer verfügbar';

  @override
  String get radioScheduleHours => 'Stunden';

  @override
  String get radioScheduleSelectHours => 'Stunden auswählen';

  @override
  String get radioScheduleMinutes => 'Minuten';

  @override
  String get radioScheduleSelectMinutes => 'Minuten auswählen';

  @override
  String radioScheduleLabeledValue(Object label, Object value) {
    return '$label: $value';
  }

  @override
  String get radioScheduleStopCurrentFirst =>
      'Beende die laufende Aufnahme, bevor du eine neue planst.';

  @override
  String get radioScheduleStartTime => 'Startzeit';

  @override
  String get radioScheduleEndTime => 'Endzeit';

  @override
  String get radioScheduleDialogTitle => 'Aufnahme planen';

  @override
  String get radioScheduleOpenRequirement =>
      'Die geplante Aufnahme funktioniert weiter, während du zu anderen Sonarpad-Bildschirmen wechselst. Sonarpad muss geöffnet bleiben; wenn die App geschlossen oder vom System angehalten wird, ist der Start der Aufnahme nicht garantiert.';

  @override
  String radioScheduleStartTimeValue(Object time) {
    return 'Startzeit: $time';
  }

  @override
  String radioScheduleEndTimeValue(Object time) {
    return 'Endzeit: $time';
  }

  @override
  String get radioScheduleOptionalTitle => 'Optionaler Titel';

  @override
  String get radioScheduleTitleHint =>
      'Leer lassen, um den Namen des Radiosenders oder TV-Senders zu verwenden';

  @override
  String get radioScheduleAction => 'Planen';

  @override
  String radioScheduledRecordingRange(Object start, Object end) {
    return 'Geplante Aufnahme: $start - $end.';
  }

  @override
  String get radioScheduledRecordingAlreadyActive =>
      'Geplante Aufnahme nicht gestartet: Es läuft bereits eine andere Aufnahme.';

  @override
  String get radioScheduledRecordingStarted => 'Geplante Aufnahme gestartet.';

  @override
  String radioScheduledRecordingError(Object error) {
    return 'Fehler bei der geplanten Aufnahme: $error';
  }

  @override
  String get radioScheduledRecordingSaved => 'Geplante Aufnahme gespeichert.';

  @override
  String radioScheduledRecordingSaveError(Object error) {
    return 'Fehler beim Speichern der geplanten Aufnahme: $error';
  }

  @override
  String get radioScheduledRecordingCancelled =>
      'Geplante Aufnahme abgebrochen.';

  @override
  String radioScheduledRecordingRangeWithTitle(
    Object start,
    Object end,
    Object title,
  ) {
    return 'Geplante Aufnahme: $start - $end. Titel: $title.';
  }

  @override
  String get radioScheduleCancelAction => 'Geplante Aufnahme abbrechen';

  @override
  String get radioLanguageTr => 'Türkisch';

  @override
  String get radioCountryOptionTr => 'Türkei';

  @override
  String get radioCommunityLanguageTurkish => 'Türkisch';

  @override
  String get simplifiedChineseLanguageName => 'Vereinfachtes Chinesisch';

  @override
  String get chinaCountryName => 'China';

  @override
  String get technicalErrorGeneric =>
      'Technischer Fehler. Bitte versuche es erneut.';

  @override
  String get onlineVideoPreparationFailed =>
      'Das Video konnte nicht vorbereitet werden.';

  @override
  String cinemaTrailerTitle(String title) {
    return 'Trailer: $title';
  }

  @override
  String mediaCutterExportPartProgress(int index, int total) {
    return 'Teil $index von $total';
  }

  @override
  String get mediaCutterExportFinalVerification => 'Abschließende Überprüfung';

  @override
  String get mediaCutterExportMergeParts => 'Teile zusammenführen';

  @override
  String get mediaCutterExportFileCheck => 'Dateiprüfung';

  @override
  String get mediaCutterExportPublishing => 'Veröffentlichung';

  @override
  String get mediaCutterExportCompletion => 'Abschluss';

  @override
  String get mediaCutterAddTrack => 'Neue Spur hinzufügen';

  @override
  String get mediaCutterChooseAudioTrack => 'Audiodatei auswählen';

  @override
  String mediaCutterAddedTrackSelected(String name) {
    return 'Ausgewählte Audiodatei: $name';
  }

  @override
  String get mediaCutterOriginalTrackVolume => 'Lautstärke der Originalspur';

  @override
  String get mediaCutterNewTrackVolume => 'Lautstärke der neuen Spur';

  @override
  String get mediaCutterLoopNewTrack => 'Neue Spur in Schleife wiedergeben';

  @override
  String get mediaCutterPreviewNewTrack => 'Vorschau anhören';

  @override
  String get mediaCutterFinalizeTrack => 'Fertigstellen';

  @override
  String mediaCutterAddedTrackApplied(String name) {
    return 'Neue Spur hinzugefügt: $name';
  }

  @override
  String get mediaCutterAddedTrackInvalidAudio =>
      'Die ausgewählte Datei enthält keine gültige Audiospur.';

  @override
  String get mediaCutterAddedTrackPreviewPreparing =>
      'Vorschau wird vorbereitet…';

  @override
  String get mediaCutterAddedTrackPreviewFailed =>
      'Vorschau konnte nicht erstellt werden.';

  @override
  String get mediaCutterMixingAddedTrack => 'Neue Spur wird gemischt';

  @override
  String get podcastImportIntoMediaCutter =>
      'In Mediendatei schneiden importieren';

  @override
  String get preserveMedia => 'Inhalt speichern';

  @override
  String get preserveMediaSaving => 'Inhalt wird gespeichert…';

  @override
  String get preserveMediaSaved => 'Inhalt in Sonarpad-Dokumenten gespeichert.';

  @override
  String get preserveMediaError =>
      'Der Inhalt konnte nicht gespeichert werden.';

  @override
  String get mediaProcessingCompleted => 'Verarbeitung abgeschlossen.';

  @override
  String get saveInSonarpadDocuments => 'In Sonarpad-Dokumenten speichern';

  @override
  String get mediaCutterProcess => 'Verarbeiten';

  @override
  String get sonarTubeGoToChannel => 'Zum Kanal';

  @override
  String get sonarTubeViewComments => 'Kommentare anzeigen';

  @override
  String get sonarTubeComments => 'Kommentare';

  @override
  String get sonarTubeNoComments => 'Keine Kommentare verfügbar.';

  @override
  String get sonarTubeLoadMoreComments => 'Weitere Kommentare laden';

  @override
  String get sonarTubeTranscribeVideo => 'Video transkribieren';

  @override
  String get sonarTubeTranscript => 'Transkript';

  @override
  String get sonarTubeNoTranscript =>
      'Für dieses Video ist kein Transkript verfügbar.';

  @override
  String get sonarTubeCopyTranscript => 'Transkript kopieren';

  @override
  String get sonarTubeTranscriptCopied =>
      'Transkript wurde in die Zwischenablage kopiert';

  @override
  String get sonarTubeTranscriptSavedInDocuments =>
      'Das Transkript wurde in Dokumente gespeichert.';

  @override
  String get copyToClipboard => 'In die Zwischenablage kopieren';

  @override
  String get textCopiedToClipboard => 'Text in die Zwischenablage kopiert';

  @override
  String get protectDocumentWithPassword => 'Mit Passwort schützen';

  @override
  String get removeDocumentPasswordProtection => 'Passwortschutz entfernen';

  @override
  String get documentPassword => 'Passwort';

  @override
  String get confirmDocumentPassword => 'Passwort bestätigen';

  @override
  String get chooseDocumentPassword =>
      'Gib ein Passwort ein und bestätige es. Vor dem Öffnen oder Teilen dieses Dokuments wird das Passwort abgefragt.';

  @override
  String get enterCurrentDocumentPassword =>
      'Gib das aktuelle Passwort ein, um den Schutz zu entfernen.';

  @override
  String get documentPasswordRequired => 'Gib ein Passwort ein.';

  @override
  String get documentPasswordsDoNotMatch =>
      'Die Passwörter stimmen nicht überein.';

  @override
  String get incorrectDocumentPassword => 'Falsches Passwort.';

  @override
  String get documentPasswordProtectionEnabled => 'Passwortschutz aktiviert.';

  @override
  String get documentPasswordProtectionRemoved => 'Passwortschutz entfernt.';

  @override
  String get documentPasswordRequiredTitle => 'Passwort erforderlich';

  @override
  String get enterDocumentPasswordToShare =>
      'Dieses Dokument ist geschützt. Gib das Passwort ein, um mit dem Teilen fortzufahren.';

  @override
  String get enterDocumentPasswordToOpen =>
      'Dieses Dokument ist geschützt. Gib das Passwort ein, um es zu öffnen.';

  @override
  String get documentPasswordProtectedStatus => 'Passwortgeschützt';

  @override
  String get rename => 'Umbenennen';

  @override
  String get renameRecording => 'Aufnahme umbenennen';

  @override
  String get newRecordingName => 'Neuer Name der Aufnahme';

  @override
  String get recordingCannotRenameWhileInProgress =>
      'Eine laufende Aufnahme kann nicht umbenannt werden.';

  @override
  String get recordingNameAlreadyExists =>
      'Eine Aufnahme mit diesem Namen ist bereits vorhanden.';

  @override
  String get renameDocument => 'Dokument umbenennen';

  @override
  String get newDocumentName => 'Neuer Dokumentname';

  @override
  String get documentNameAlreadyExists =>
      'Ein Dokument mit diesem Namen ist bereits vorhanden.';

  @override
  String get recordingExitPrompt =>
      'Die Aufnahme läuft. Möchtest du sie stoppen oder die Aufnahme fortsetzen?';

  @override
  String get continueRecording => 'Aufnahme fortsetzen';

  @override
  String get settingsShowOnlyMultilingualEdgeVoices =>
      'Nur mehrsprachige Stimmen anzeigen';

  @override
  String get weatherAirQuality => 'Luftqualität';

  @override
  String get weatherAirQualityGood => 'Gut';

  @override
  String get weatherAirQualityFair => 'Akzeptabel';

  @override
  String get weatherAirQualityModerate => 'Mäßig';

  @override
  String get weatherAirQualityPoor => 'Schlecht';

  @override
  String get weatherAirQualityVeryPoor => 'Sehr schlecht';

  @override
  String get weatherAirQualityExtremelyPoor => 'Extrem schlecht';

  @override
  String get sonarpadAudiodescriptionsTitle => 'Sonarpad-Audiodeskriptionen';

  @override
  String get sonarpadAudiodescriptionsAll => 'Alle Sonarpad-Audiodeskriptionen';

  @override
  String get sonarpadAudiodescriptionsSearchHint =>
      'Film, Serie oder Episode suchen';

  @override
  String get sortBy => 'Sortieren nach';

  @override
  String get sortAlphabetical => 'Alphabetisch';

  @override
  String get sortChronological => 'Chronologisch';

  @override
  String get contentUnavailable => 'Inhalt nicht verfügbar.';

  @override
  String get downloadUnavailable => 'Download nicht verfügbar.';

  @override
  String get sonarTubeChannelPlaylists => 'Playlists';

  @override
  String get sonarTubeChannelShorts => 'Shorts';

  @override
  String sonarTubeVideoCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Videos',
      one: '1 Video',
    );
    return '$_temp0';
  }

  @override
  String get sonarTubeViewDescription => 'Beschreibung anzeigen';

  @override
  String get sonarTubeDescription => 'Beschreibung';

  @override
  String get sonarTubeNoDescription =>
      'Für dieses Video ist keine Beschreibung verfügbar.';

  @override
  String get pyannoteTestTitle => 'Mobiler pyannote-Test';

  @override
  String get pyannoteTestInstructions =>
      'Dieser Test verwendet dasselbe pyannote-ONNX-Modell wie Windows. Verwende für den ersten Vergleich den Schnelltest mit den ersten 2 Minuten.';

  @override
  String get pyannoteQuickTest => 'Pyannote-Schnelltest: erste 2 Minuten';

  @override
  String get pyannoteFullTest => 'Vollständiger pyannote-Test: gesamte Datei';

  @override
  String get pyannoteShareArtifacts =>
      'Kanonische WAV-Datei und mobiles JSON-Ergebnis teilen';

  @override
  String get pyannoteInitialStatus =>
      'Wähle eine Audio- oder Videodatei. Verwende für den ersten Vergleich den Schnelltest.';

  @override
  String get pyannotePreparingQuick =>
      'Schnelltest für die ersten 2 Minuten wird vorbereitet...';

  @override
  String get pyannotePreparingFull => 'Vollständiger Test wird vorbereitet...';

  @override
  String get pyannoteCompletedStatus =>
      'Mobiler Test abgeschlossen. Teile WAV und JSON und verwende dieselbe WAV-Datei im Windows-Test.';

  @override
  String get pyannoteFilesUnavailable =>
      'Die Dateien des letzten Tests sind nicht mehr verfügbar.';

  @override
  String get pyannoteFailure => 'Pyannote-Test fehlgeschlagen.';

  @override
  String get pyannoteShareText =>
      'Sonarpad: mobiler pyannote-Paritätstest. Verwende die angehängte kanonische WAV-Datei auch im Windows-Test.';

  @override
  String get pyannoteShareSubject => 'Sonarpad pyannote-Test';

  @override
  String get pyannoteBenchmark10Min => 'Pyannote-Benchmark: erste 10 Minuten';

  @override
  String get pyannoteBenchmarkPreparing =>
      'Pyannote-Benchmark für die ersten 10 Minuten läuft...';

  @override
  String get pyannoteBenchmarkCompleted =>
      'Benchmark abgeschlossen. Die detaillierten Ergebnisse wurden im Sonarpad-Protokoll gespeichert.';

  @override
  String get pyannoteCandidateValidation5x10m =>
      'Schritt 2 + Padding 0,35 mit fünf 10-Minuten-Ausschnitten prüfen';

  @override
  String get pyannoteCandidateValidationPreparing =>
      'Pyannote-Validierung mit fünf Filmausschnitten läuft...';

  @override
  String get pyannoteCandidateValidationPassed =>
      'Validierung abgeschlossen: Schritt 2 + Padding 0,35 erfüllt die Sicherheitskriterien. Details stehen im Protokoll.';

  @override
  String get pyannoteCandidateValidationFailed =>
      'Validierung abgeschlossen: Schritt 2 + Padding 0,35 erfüllt nicht alle Sicherheitskriterien. Details stehen im Protokoll.';

  @override
  String get pyannoteXnnpackBenchmark10Min =>
      'CPU-vs.-XNNPACK-Benchmark: erste 10 Minuten';

  @override
  String get pyannoteXnnpackBenchmarkPreparing =>
      'CPU und XNNPACK werden in den ersten 10 Minuten verglichen...';

  @override
  String get pyannoteXnnpackBenchmarkCompleted =>
      'CPU-vs.-XNNPACK-Benchmark abgeschlossen. Prüfe das Protokoll auf Parität und Geschwindigkeit.';

  @override
  String get audioDescriptionCreateAiTitle =>
      'Audiodeskription mit KI erstellen';

  @override
  String get audioDescriptionChooseVideo => 'Video auswählen';

  @override
  String get audioDescriptionAiService => 'KI-Dienst';

  @override
  String get audioDescriptionUseGeminiKey => 'Gemini-API-Schlüssel verwenden';

  @override
  String get audioDescriptionUseSonarpadAi => 'Sonarpad-AI-Dienst verwenden';

  @override
  String get audioDescriptionGeminiApiKey => 'Gemini-API-Schlüssel';

  @override
  String get audioDescriptionGeminiModel => 'Gemini-Modell';

  @override
  String get audioDescriptionRefreshModels => 'Modellliste aktualisieren';

  @override
  String get audioDescriptionRefreshingModels =>
      'Modelle werden aktualisiert...';

  @override
  String get audioDescriptionSonarpadCode => 'Persönlicher Sonarpad-AI-Code';

  @override
  String get audioDescriptionActivateSonarpad =>
      'Sonarpad AI aktivieren / prüfen';

  @override
  String get audioDescriptionActivatingSonarpad =>
      'Sonarpad AI wird aktiviert...';

  @override
  String get audioDescriptionServerManagedModel =>
      'Vom Sonarpad-AI-Dienst verwaltet';

  @override
  String get audioDescriptionLanguage => 'Sprache der Audiodeskription';

  @override
  String get audioDescriptionCustomInstructions =>
      'Hinweise für Gemini (optional). Beschreibe zum Beispiel vor allem die Kleidung oder verwende einfachere Sprache.';

  @override
  String get audioDescriptionDetailLevel => 'Detailgrad';

  @override
  String get audioDescriptionDetailConcise => 'Kurz';

  @override
  String get audioDescriptionDetailNormal => 'Normal';

  @override
  String get audioDescriptionDetailDetailed => 'Detailliert';

  @override
  String get audioDescriptionDetailIntensive => 'Intensiv';

  @override
  String get audioDescriptionExtendedPauses =>
      'Erweiterte Pausen aktivieren, wenn eine Beschreibung nicht in eine Sprechpause passt';

  @override
  String get audioDescriptionRecognizeCharacters =>
      'Figuren möglichst erkennen und ihre Namen verwenden';

  @override
  String get audioDescriptionMp3Bitrate => 'MP3-Bitrate';

  @override
  String get audioDescriptionSourceVolume => 'Filmlautstärke';

  @override
  String get audioDescriptionSourceVolumeHint =>
      'Stelle die Grundlautstärke des Films ein. Während der Audiodeskription wird sie automatisch weiter abgesenkt.';

  @override
  String get audioDescriptionAudioNormal => 'Normal';

  @override
  String get audioDescriptionMixPreview =>
      'Hörprobe mit Film und Stimme abspielen';

  @override
  String get audioDescriptionMixPreviewPreparing => 'Hörprobe wird vorbereitet';

  @override
  String get audioDescriptionMixPreviewStop => 'Hörprobe stoppen';

  @override
  String get audioDescriptionMixPreviewPhrase =>
      'Audiodeskriptionstest mit automatischer Tonabsenkung.';

  @override
  String get audioDescriptionMixPreviewHint =>
      'Nach dem Anpassen der Lautstärke startet eine kurze Hörprobe mit einem Filmausschnitt, der gewählten Stimme und automatischer Absenkung des Filmtons.';

  @override
  String get audioDescriptionSaveProject =>
      'Projekt auch für spätere Bearbeitung speichern';

  @override
  String get audioDescriptionCreate => 'Audiodeskription erstellen';

  @override
  String get audioDescriptionVoiceTesting => 'Stimme wird getestet...';

  @override
  String get audioDescriptionApiKeyRequired =>
      'Gib einen Gemini-API-Schlüssel ein.';

  @override
  String get audioDescriptionModelsUpdated =>
      'Gemini-Modellliste aktualisiert.';

  @override
  String get audioDescriptionModelsError =>
      'Gemini-Modellliste konnte nicht aktualisiert werden.';

  @override
  String get audioDescriptionSonarpadCodeRequired =>
      'Gib deinen persönlichen Sonarpad-AI-Code ein.';

  @override
  String get audioDescriptionSonarpadActivated =>
      'Sonarpad AI ist auf diesem Gerät aktiv.';

  @override
  String get audioDescriptionSonarpadActivationError =>
      'Sonarpad AI konnte nicht aktiviert oder geprüft werden.';

  @override
  String get audioDescriptionSonarpadDeviceLimitReached =>
      'Die maximale Anzahl der mit diesem Sonarpad-AI-Code verknüpften Geräte wurde erreicht. Entferne ein bereits verknüpftes Gerät oder kontaktiere den Support.';

  @override
  String get audioDescriptionSonarpadBalance => 'Sonarpad-AI-Guthaben';

  @override
  String get audioDescriptionSonarpadBalanceUnavailable =>
      'Guthaben nicht verfügbar.';

  @override
  String get audioDescriptionSonarpadInsufficientCredit =>
      'Das Guthaben reicht nicht aus. Lade das Guthaben deines API-Schlüssels auf, um deine Inhalte weiter audiobeschreiben zu können.';

  @override
  String get audioDescriptionEdgeVoiceReady =>
      'Die ausgewählte Edge-Stimme ist verfügbar.';

  @override
  String get audioDescriptionChooseVideoFirst =>
      'Wähle zuerst eine Videodatei aus.';

  @override
  String get audioDescriptionStagePreparing => 'Video wird vorbereitet...';

  @override
  String get audioDescriptionStageDialogue =>
      'Dialoge werden mit pyannote erkannt...';

  @override
  String get audioDescriptionStageVideo =>
      'Videosegmente werden vorbereitet...';

  @override
  String get audioDescriptionStageGemini =>
      'Audiodeskriptionen werden mit KI erzeugt...';

  @override
  String get audioDescriptionStageTts => 'Stimmen werden erzeugt...';

  @override
  String get audioDescriptionStageMixing =>
      'Audiobeschriebenes MP3 wird erstellt...';

  @override
  String get audioDescriptionCompleted => 'Audiodeskription abgeschlossen.';

  @override
  String get audioDescriptionCancelled =>
      'Erstellung der Audiodeskription abgebrochen.';

  @override
  String get audioDescriptionCancelling => 'Abbruch läuft...';

  @override
  String get audioDescriptionGenerationFailed =>
      'Audiodeskription konnte nicht erstellt werden.';

  @override
  String get audioDescriptionGetGeminiKey => 'Gemini-API-Schlüssel abrufen';

  @override
  String get audioDescriptionKeepCharacterCatalog =>
      'Figurenkatalog speichern und aktualisieren: nützlich für Serien';

  @override
  String get audioDescriptionCharacterCatalogChoose =>
      'Gespeicherten Figurenkatalog auswählen';

  @override
  String get audioDescriptionCharacterCatalogNew => 'Neuer Katalog';

  @override
  String get audioDescriptionCharacterCatalogNameTitle => 'Figurenkatalog';

  @override
  String get audioDescriptionCharacterCatalogNamePrompt =>
      'Wie soll der Figurenkatalog heißen?';

  @override
  String get audioDescriptionCharacterCatalogNameError =>
      'Gib einen Namen für den Figurenkatalog ein.';

  @override
  String get audioDescriptionCharacterCatalogSaved =>
      'Figurenkatalog aktualisiert.';

  @override
  String get audioDescriptionCharacterCatalogSaveWarning =>
      'Die Audiodeskription wurde erstellt, aber der Figurenkatalog konnte nicht gespeichert werden:';

  @override
  String get audioDescriptionRecognizeScreenText =>
      'Wichtige Bildschirmtexte erkennen und in die Audiodeskription einbeziehen';

  @override
  String get audioDescriptionHighDemandTitle => 'KI-Dienst stark ausgelastet';

  @override
  String get audioDescriptionHighDemandMessage =>
      'Der KI-Dienst ist nach mehreren Versuchen weiterhin nicht verfügbar. Weiter warten und erneut versuchen?';

  @override
  String get audioDescriptionContinueWaiting => 'Weiter warten';

  @override
  String get audioDescriptionStopGeneration => 'Stoppen';

  @override
  String get audioDescriptionQuotaTitle => 'Gemini-Kontingent erschöpft';

  @override
  String get audioDescriptionQuotaMessage =>
      'Das aktuelle Gemini-Modell hat sein Kontingent ausgeschöpft. Du kannst ein anderes Modell wählen, weiter warten oder stoppen.';

  @override
  String get audioDescriptionSwitchModel => 'Anderes Modell wählen';

  @override
  String get audioDescriptionOverlapTitle => 'Letzter Fallback';

  @override
  String get audioDescriptionOverlapMessage =>
      'Keine erzeugte Beschreibung passt sicher in dialogfreie Stellen. Soll der letzte Fallback verwendet werden, der Erzählung über Dialog legen kann? Er wird niemals automatisch aktiviert.';

  @override
  String get audioDescriptionAllowOverlap => 'Letzten Fallback verwenden';

  @override
  String get audioDescriptionResumeTitle =>
      'Frühere Audiodeskriptionsarbeit gefunden';

  @override
  String get audioDescriptionResumeMessage =>
      'Sonarpad hat einen kompatiblen Prüfpunkt gefunden. Vom letzten fertigen Chunk fortsetzen oder von vorn beginnen?';

  @override
  String get audioDescriptionResume => 'Fortsetzen';

  @override
  String get audioDescriptionRestart => 'Neu starten';

  @override
  String get audioDescriptionStageBriefRetry =>
      'Analyse mit kurzen Beschreibungen wird wiederholt...';

  @override
  String get audioDescriptionBriefRetryTitle =>
      'Mit kurzen Beschreibungen erneut versuchen';

  @override
  String get audioDescriptionBriefRetryMessage =>
      'Keine erzeugte Beschreibung passt sicher in die dialogfreien Abschnitte. Soll die Analyse vor einer Überlagerung von Dialogen einmal mit sehr kurzen Beschreibungen wiederholt werden?';

  @override
  String get audioDescriptionRetryBrief => 'Im Modus Kurz erneut versuchen';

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
      'Möchten Sie die Erstellung der Audiodeskription wirklich abbrechen?';

  @override
  String get audioDescriptionEditProject => 'Vorhandenes Projekt bearbeiten';

  @override
  String get audioDescriptionFindProject => 'In Sonarpad-Dokumenten suchen';

  @override
  String get audioDescriptionBrowseProject => 'Durchsuchen…';

  @override
  String get audioDescriptionNoSavedProjects =>
      'Keine Projekte in Sonarpad-Dokumenten gefunden.';

  @override
  String get audioDescriptionContinueAi => 'KI-Audiodeskription fortsetzen';

  @override
  String get audioDescriptionNoCheckpoint =>
      'Für dieses Video wurde keine unterbrochene Audiodeskription gefunden. Wählen Sie das zuvor verwendete Originalvideo.';

  @override
  String get sonarTubeSaveFormatPrompt => 'Speicherformat auswählen';

  @override
  String get sonarTubeSaveAsMp4 => 'Als MP4 speichern';

  @override
  String get sonarTubeSaveAsMp3 => 'Als MP3 speichern';

  @override
  String get developerReportText => 'Beschreibung';

  @override
  String get audioDescriptionCreateVideoOutput =>
      'Audiodeskription im Video speichern';

  @override
  String get audioDescriptionLoadCharacterCatalog => 'Figurenkatalog laden';

  @override
  String get audioDescriptionImportCharacterCatalog =>
      'Katalog aus Datei importieren';

  @override
  String get audioDescriptionCharacterCatalogLoaded =>
      'Figurenkatalog geladen.';

  @override
  String get audioDescriptionCreateWithAi =>
      'Audiodeskription mit KI erstellen';

  @override
  String get settingsHomeCustomization => 'Startbildschirm anpassen';

  @override
  String get settingsHomeCustomizationHint =>
      'Wähle sichtbare Elemente und ohne Kategorien auch ihre Reihenfolge.';

  @override
  String get homeCategories => 'Kategorien';

  @override
  String get homeCategoriesHint =>
      'Elemente des Startbildschirms in Kategorien gruppieren.';

  @override
  String get homeVisibleItems => 'Sichtbare Elemente';

  @override
  String get homeReorderItems => 'Elemente neu anordnen';

  @override
  String get homeResetDefaults => 'Standardeinstellungen wiederherstellen';

  @override
  String get homeResetDefaultsConfirmTitle => 'Startbildschirm zurücksetzen?';

  @override
  String get homeResetDefaultsConfirmMessage =>
      'Alle verfügbaren Funktionen werden wieder angezeigt, Kategorien werden aktiviert und benutzerdefinierte Reihenfolgen werden gelöscht.';

  @override
  String get homeResetDefaultsDone =>
      'Der Startbildschirm wurde auf die Standardeinstellungen zurückgesetzt.';

  @override
  String get homeReorderTitle => 'Startbildschirm neu anordnen';

  @override
  String get homeMoveItem => 'Element verschieben';

  @override
  String get homeDigitalLibrary => 'Digitale Bibliothek';

  @override
  String get homeTv => 'TV';

  @override
  String get homeRaiPlay => 'RaiPlay';

  @override
  String get homeLa7Play => 'LA7 Play';

  @override
  String get homeRaiPlaySound => 'RaiPlay Sound';

  @override
  String get homeOpeningHours => 'Öffnungszeiten';

  @override
  String get homeDirectory => 'Orte und Unternehmen suchen';

  @override
  String get treccaniTitle => 'Treccani-Enzyklopädie';

  @override
  String get treccaniSearchLabel => 'In der Treccani-Enzyklopädie suchen';

  @override
  String get treccaniNoResults => 'Keine Treccani-Einträge gefunden';

  @override
  String get treccaniWholeEntry => 'Gesamter Eintrag';

  @override
  String get joinMediaTitle => 'Mediendateien zusammenfügen';

  @override
  String get joinMediaDescription =>
      'Füge zwei oder mehr Audio- oder Videodateien hinzu, wähle Reihenfolge und Ausgabeformat und verbinde sie zu einer Datei.';

  @override
  String get joinMediaAddFiles => 'Mediendateien hinzufügen';

  @override
  String get joinMediaLoadingFiles => 'Ausgewählte Dateien werden geprüft…';

  @override
  String get joinMediaFilesTitle => 'Zusammenzufügende Dateien';

  @override
  String get joinMediaNoFiles => 'Noch keine Dateien hinzugefügt.';

  @override
  String get joinMediaVideoLabel => 'Video';

  @override
  String get joinMediaAudioLabel => 'Audio';

  @override
  String get joinMediaActionsHint =>
      'Verfügbare Aktionen: Nach oben, Nach unten, Entfernen.';

  @override
  String get joinMediaRemove => 'Entfernen';

  @override
  String get joinMediaOutputMp4 =>
      'Ausgabeformat: MP4. Reine Audiodateien erhalten ein schwarzes Bild; Videos ohne Ton erhalten eine stumme Audiospur.';

  @override
  String get joinMediaOutputMp3 => 'Ausgabeformat: MP3.';

  @override
  String get joinMediaJoin => 'Zusammenfügen';

  @override
  String get joinMediaFileSkipped =>
      'Eine Datei wurde übersprungen, weil sie nicht zugänglich ist oder kein nutzbares Audio oder Video enthält.';

  @override
  String get joinMediaFilesAdded => 'Mediendateien hinzugefügt.';

  @override
  String get joinMediaRemoved => 'Element entfernt.';

  @override
  String get joinMediaNeedTwoFiles => 'Füge mindestens zwei Dateien hinzu.';

  @override
  String get joinMediaProcessing => 'Mediendateien werden zusammengefügt';

  @override
  String get joinMediaCancelled => 'Zusammenfügen abgebrochen.';

  @override
  String get joinMediaFailed =>
      'Die Mediendateien konnten nicht zusammengefügt werden.';

  @override
  String get joinMediaPreparing => 'Vorbereitung';

  @override
  String get joinMediaNormalizing => 'Datei vorbereiten';

  @override
  String get joinMediaMerging => 'Dateien zusammenfügen';

  @override
  String get joinMediaVerifying => 'Abschließende Prüfung';

  @override
  String get joinMediaCompleting => 'Abschluss';

  @override
  String get joinMediaCompleted =>
      'Zusammenfügen abgeschlossen. Wähle, wo die Datei gespeichert werden soll.';

  @override
  String get joinMediaFormat => 'Zusammenführungsformat';

  @override
  String get joinMediaChooseFormat => 'Zusammenführungsformat wählen';

  @override
  String get joinMediaAudioFormatHint =>
      'Bei reinen Audiodateien kannst du MP3, M4A, WAV, FLAC, OGG, OPUS, AAC, WMA oder AIFF wählen. Standard: MP3.';

  @override
  String get joinMediaVideoFormatHint =>
      'Bei Video- oder gemischten Dateien kannst du MP4, MKV, MOV, AVI, WMV, MPEG/MPG, FLV, 3GP oder TS wählen. Standard: MP4.';

  @override
  String get joinMediaCancelConfirmTitle => 'Zusammenführung abbrechen?';

  @override
  String get joinMediaCancelConfirmMessage =>
      'Möchtest du wirklich abbrechen? Der laufende FFmpeg-Prozess wird beendet.';

  @override
  String get joinMediaKeepWorking => 'Fortfahren';

  @override
  String get joinMediaConfirmCancel => 'Zusammenführung abbrechen';

  @override
  String get joinMediaCancelling => 'Wird abgebrochen…';

  @override
  String get selectDocuments => 'Dokumente auswählen';

  @override
  String get deleteSelectedDocumentsConfirmation =>
      'Ausgewählte Dokumente dauerhaft löschen?';

  @override
  String documentsRemovedCount(int count) {
    return 'Gelöschte Dokumente: $count.';
  }

  @override
  String get streamReconnecting => 'Verbindung wird erneut hergestellt…';

  @override
  String get streamPlaybackRetryMessage =>
      'Der Sender wurde nicht gestartet. Wähle „Erneut versuchen“, um die Stream-Adresse zu aktualisieren.';

  @override
  String get settingsMediaSpeedControl =>
      'Geschwindigkeitssteuerung für Medien aktivieren';

  @override
  String get settingsMediaSpeedControlHint =>
      'Zeigt die Geschwindigkeitssteuerung für Sonartube, Podcasts und andere aufgezeichnete Inhalte an. Livestreams sind ausgeschlossen.';

  @override
  String get settingsPreferRaiAudioDescription =>
      'Audiodeskription bevorzugen, wenn verfügbar';

  @override
  String get settingsPreferRaiAudioDescriptionHint =>
      'Bei Rai-Sendern wird automatisch die Audiodeskriptionsspur verwendet, wenn sie verfügbar ist. Deaktiviere diese Option, um den normalen italienischen Ton zu bevorzugen.';

  @override
  String get mediaPlaybackSpeed => 'Wiedergabegeschwindigkeit';

  @override
  String get mediaPlaybackSpeedNormal => 'Normal';

  @override
  String get mediaPlaybackSpeedUnavailable =>
      'Diese Geschwindigkeit wird für diesen Inhalt nicht unterstützt. Die vorherige Geschwindigkeit wurde wiederhergestellt.';

  @override
  String get mediaPlaybackSpeedRecoveryFailed =>
      'Die Geschwindigkeit konnte nicht wiederhergestellt werden. Öffne den Inhalt erneut, um es noch einmal zu versuchen.';

  @override
  String mediaPlaybackSpeedChanged(String speed) {
    return 'Wiedergabegeschwindigkeit: $speed';
  }

  @override
  String get routeServiceInvalidAddress => 'Ungültige Adresse';

  @override
  String routeServiceGeocodingNetworkError(int statusCode) {
    return 'Netzwerkfehler bei der Geokodierung: HTTP $statusCode';
  }

  @override
  String routeServiceNetworkError(int statusCode) {
    return 'Netzwerkfehler bei der Routenberechnung: HTTP $statusCode';
  }

  @override
  String get routeServiceServerError => 'Serverfehler';

  @override
  String get routeServiceCalculationError =>
      'Fehler bei der Routenberechnung auf dem Server';

  @override
  String get routeServiceUnauthorized =>
      'Nicht autorisierter Client. Aktualisiere Sonarpad oder überprüfe die App-Konfiguration.';

  @override
  String get routeServiceStartNotFound => 'Startadresse nicht gefunden';

  @override
  String get routeServiceDestinationNotFound => 'Zieladresse nicht gefunden';

  @override
  String get radioLanguageRo => 'Rumänisch';

  @override
  String get radioCountryOptionRo => 'Rumänien';

  @override
  String get sonarTubeServiceError => 'Errore SonarTube';

  @override
  String get sonarTubeServiceInvalidResponse =>
      'Risposta SonarTube non valida.';

  @override
  String get sonarTubeServiceInnerTubeError => 'Errore API InnerTube.';

  @override
  String get sonarTubeServiceInvalidInnerTubeResponse =>
      'Risposta InnerTube non valida.';

  @override
  String get sonarTubeServiceNoStream =>
      'Nessun flusso riproducibile disponibile.';

  @override
  String get sonarTubeServiceOnlyVideo =>
      'È possibile risolvere soltanto un video.';

  @override
  String get sonarTubeServiceNotCollection =>
      'Un video non è una raccolta SonarTube.';

  @override
  String get listTimestampToday => 'heute';

  @override
  String get listTimestampYesterday => 'gestern';

  @override
  String get listTimestampDayBeforeYesterday => 'vorgestern';

  @override
  String get listTimestampTomorrow => 'morgen';

  @override
  String get listTimestampDayAfterTomorrow => 'übermorgen';

  @override
  String get articleTitleNotFound => 'Titel nicht gefunden';

  @override
  String get articleUnknownTitle => 'Unbekannter Titel';

  @override
  String get articleAuthorPrefix => 'Von';

  @override
  String get audioDescriptionProjectEditorTitle =>
      'Audiodeskriptionsprojekt bearbeiten';

  @override
  String get audioDescriptionProjectOpen => 'Audiodeskriptionsprojekt öffnen';

  @override
  String get audioDescriptionProjectLabel => 'Project';

  @override
  String get audioDescriptionProjectChooseSource => 'Originalvideo auswählen';

  @override
  String get audioDescriptionProjectSource => 'Original video';

  @override
  String get audioDescriptionProjectDescription => 'Beschreibung';

  @override
  String get audioDescriptionProjectDescriptionText => 'Beschreibungstext';

  @override
  String get audioDescriptionProjectPreviewDescription =>
      'Beschreibung anhören';

  @override
  String get audioDescriptionProjectApplyText => 'Änderung anwenden';

  @override
  String get audioDescriptionProjectDeleteDescription => 'Beschreibung löschen';

  @override
  String get audioDescriptionProjectDeleteConfirmation =>
      'Delete the selected description from the project?';

  @override
  String get audioDescriptionProjectCannotDeleteLast =>
      'The only description in the project cannot be deleted.';

  @override
  String get audioDescriptionProjectApplyVoice => 'Stimme auf Projekt anwenden';

  @override
  String get audioDescriptionProjectReadingEngine => 'Reading engine';

  @override
  String get audioDescriptionProjectEdgeVoice => 'Microsoft Edge voice';

  @override
  String get audioDescriptionProjectSystemVoice =>
      'System / VoiceOver / Android voice';

  @override
  String get audioDescriptionProjectVoiceLanguage => 'Voice language';

  @override
  String get audioDescriptionProjectVoice => 'Voice';

  @override
  String get audioDescriptionProjectReexportMp3 => 'MP3 erneut exportieren';

  @override
  String get audioDescriptionProjectExportSrt => 'Als SRT exportieren';

  @override
  String get audioDescriptionProjectExportVtt => 'Als VTT exportieren';

  @override
  String get audioDescriptionProjectNormalWithDucking => 'normal with ducking';

  @override
  String get audioDescriptionProjectExtendedPause => 'extended pause';

  @override
  String get audioDescriptionProjectReady => 'Project ready.';

  @override
  String get audioDescriptionProjectDescriptionApplied =>
      'Description checked and saved in the project.';

  @override
  String get audioDescriptionProjectDescriptionDeleted =>
      'Description deleted and project saved.';

  @override
  String get audioDescriptionProjectVoiceChanged =>
      'Voice changed and all descriptions were checked.';

  @override
  String audioDescriptionProjectDescriptionTooLong(
    String actual,
    String available,
  ) {
    return 'The synthesized description lasts $actual seconds, but only $available seconds are available. The previous text was not changed.';
  }

  @override
  String get audioDescriptionProjectSourceMissing =>
      'The original video is not available. Choose it before re-exporting the MP3.';

  @override
  String get audioDescriptionProjectInvalid =>
      'The selected file is not a valid Sonarpad audio description project.';

  @override
  String get audioDescriptionProjectUnsavedText =>
      'Apply the current text before re-exporting the MP3.';

  @override
  String get audioDescriptionProjectWorking => 'Projekt wird verarbeitet…';

  @override
  String get audioDescriptionProjectExported => 'Projekt exportiert.';

  @override
  String get audioDescriptionProjectSelectFirst => 'Open a project first.';

  @override
  String get audioDescriptionProjectSelectDescription =>
      'Select a description.';

  @override
  String audioDescriptionProjectDescriptionDetails(
    String source,
    String start,
    String end,
    String duration,
    String mode,
  ) {
    return 'Scene $source s; MP3 $start-$end s; voice $duration s; $mode';
  }

  @override
  String get audioDescriptionProjectShare => 'Teilen';

  @override
  String get audioDescriptionProjectSaveDocuments =>
      'In Sonarpad-Dokumenten speichern';

  @override
  String get audioDescriptionProjectSavedDocuments =>
      'Files saved in Sonarpad Documents.';

  @override
  String get audioDescriptionProjectCancel => 'Cancel';

  @override
  String get audioDescriptionProjectChooseFromFiles =>
      'Video aus Dateien wählen';

  @override
  String get audioDescriptionProjectImportFromPhotos =>
      'Video aus Fotos importieren';

  @override
  String get newsCategoryWorld => 'World';

  @override
  String get newsCategoryBusiness => 'Business';

  @override
  String get newsCategoryTechnology => 'Technology';

  @override
  String get newsCategoryEntertainment => 'Entertainment';

  @override
  String get newsCategorySports => 'Sports';

  @override
  String get newsCategoryHealth => 'Health';

  @override
  String get newsArticleSubscribersOnly =>
      'Dieser Artikel ist Abonnenten vorbehalten.';

  @override
  String wikipediaSearchHttpError(int statusCode) {
    return 'Errore Wikipedia: $statusCode';
  }

  @override
  String wikipediaImportHttpError(int statusCode) {
    return 'Errore importazione Wikipedia: $statusCode';
  }

  @override
  String gutenbergSearchHttpError(int statusCode) {
    return 'Errore Gutenberg $statusCode';
  }

  @override
  String gutenbergDownloadHttpError(int statusCode) {
    return 'Errore download $statusCode';
  }

  @override
  String gutenbergEpubDownloadHttpError(int statusCode) {
    return 'Errore download EPUB $statusCode';
  }

  @override
  String get gutenbergInvalidBookId => 'ID Gutenberg non valido.';

  @override
  String get gutenbergDownloadTimeout =>
      'Download Gutenberg troppo lento. Riprova tra poco o scegli un altro formato.';

  @override
  String get gutenbergUnreadableArchive =>
      'Archivio ZIP Gutenberg senza file di testo leggibile.';

  @override
  String get gutenbergUntitledBook => 'Senza titolo';

  @override
  String get gutenbergUnknownAuthor => 'Autore sconosciuto';

  @override
  String get podcastCategoryAll => 'Alle Kategorien';

  @override
  String get podcastCategoryArts => 'Kunst';

  @override
  String get podcastCategoryBusiness => 'Wirtschaft';

  @override
  String get podcastCategoryComedy => 'Comedy';

  @override
  String get podcastCategoryEducation => 'Bildung';

  @override
  String get podcastCategoryFiction => 'Fiktion';

  @override
  String get podcastCategoryGovernment => 'Regierung';

  @override
  String get podcastCategoryHealthAndFitness => 'Gesundheit & Fitness';

  @override
  String get podcastCategoryHistory => 'Geschichte';

  @override
  String get podcastCategoryKidsAndFamily => 'Kinder & Familie';

  @override
  String get podcastCategoryLeisure => 'Freizeit';

  @override
  String get podcastCategoryMusic => 'Musik';

  @override
  String get podcastCategoryNews => 'Nachrichten';

  @override
  String get podcastCategoryReligionAndSpirituality =>
      'Religion & Spiritualität';

  @override
  String get podcastCategoryScience => 'Wissenschaft';

  @override
  String get podcastCategorySocietyAndCulture => 'Gesellschaft & Kultur';

  @override
  String get podcastCategorySports => 'Sport';

  @override
  String get podcastCategoryTechnology => 'Technologie';

  @override
  String get podcastCategoryTrueCrime => 'True Crime';

  @override
  String get podcastCategoryTvAndFilm => 'TV & Film';

  @override
  String get podcastCategoryBooks => 'Bücher';

  @override
  String get podcastCategoryDesign => 'Design';

  @override
  String get podcastCategoryFashionAndBeauty => 'Mode & Schönheit';

  @override
  String get podcastCategoryFood => 'Essen';

  @override
  String get podcastCategoryPerformingArts => 'Darstellende Kunst';

  @override
  String get podcastCategoryVisualArts => 'Bildende Kunst';

  @override
  String get podcastCategoryCareers => 'Karriere';

  @override
  String get podcastCategoryEntrepreneurship => 'Unternehmertum';

  @override
  String get podcastCategoryInvesting => 'Investieren';

  @override
  String get podcastCategoryManagement => 'Management';

  @override
  String get podcastCategoryMarketing => 'Marketing';

  @override
  String get podcastCategoryNonProfit => 'Gemeinnützig';

  @override
  String get podcastCategoryComedyInterviews => 'Comedy-Interviews';

  @override
  String get podcastCategoryImprov => 'Improvisation';

  @override
  String get podcastCategoryStandUp => 'Stand-up';

  @override
  String get podcastCategoryCourses => 'Kurse';

  @override
  String get podcastCategoryHowTo => 'Anleitungen';

  @override
  String get podcastCategoryLanguageLearning => 'Sprachenlernen';

  @override
  String get podcastCategorySelfImprovement => 'Persönlichkeitsentwicklung';

  @override
  String get podcastCategoryComedyFiction => 'Comedy-Fiktion';

  @override
  String get podcastCategoryDrama => 'Drama';

  @override
  String get podcastCategoryScienceFiction => 'Science-Fiction';

  @override
  String get podcastCategoryAlternativeHealth => 'Alternative Gesundheit';

  @override
  String get podcastCategoryFitness => 'Fitness';

  @override
  String get podcastCategoryMedicine => 'Medizin';

  @override
  String get podcastCategoryMentalHealth => 'Psychische Gesundheit';

  @override
  String get podcastCategoryNutrition => 'Ernährung';

  @override
  String get podcastCategorySexuality => 'Sexualität';

  @override
  String get podcastCategoryEducationForKids => 'Bildung für Kinder';

  @override
  String get podcastCategoryParenting => 'Elternschaft';

  @override
  String get podcastCategoryPetsAndAnimals => 'Haustiere & Tiere';

  @override
  String get podcastCategoryStoriesForKids => 'Geschichten für Kinder';

  @override
  String get podcastCategoryAnimationAndManga => 'Animation & Manga';

  @override
  String get podcastCategoryAutomotive => 'Autos';

  @override
  String get podcastCategoryAviation => 'Luftfahrt';

  @override
  String get podcastCategoryCrafts => 'Handwerk';

  @override
  String get podcastCategoryGames => 'Spiele';

  @override
  String get podcastCategoryHobbies => 'Hobbys';

  @override
  String get podcastCategoryHomeAndGarden => 'Haus & Garten';

  @override
  String get podcastCategoryVideoGames => 'Videospiele';

  @override
  String get podcastCategoryMusicCommentary => 'Musikkommentare';

  @override
  String get podcastCategoryMusicHistory => 'Musikgeschichte';

  @override
  String get podcastCategoryMusicInterviews => 'Musikinterviews';

  @override
  String get podcastCategoryBusinessNews => 'Wirtschaftsnachrichten';

  @override
  String get podcastCategoryDailyNews => 'Tagesnachrichten';

  @override
  String get podcastCategoryEntertainmentNews => 'Unterhaltungsnachrichten';

  @override
  String get podcastCategoryNewsCommentary => 'Nachrichtenkommentare';

  @override
  String get podcastCategoryPolitics => 'Politik';

  @override
  String get podcastCategorySportsNews => 'Sportnachrichten';

  @override
  String get podcastCategoryTechNews => 'Techniknachrichten';

  @override
  String get podcastCategoryBuddhism => 'Buddhismus';

  @override
  String get podcastCategoryChristianity => 'Christentum';

  @override
  String get podcastCategoryHinduism => 'Hinduismus';

  @override
  String get podcastCategoryIslam => 'Islam';

  @override
  String get podcastCategoryJudaism => 'Judentum';

  @override
  String get podcastCategoryReligion => 'Religion';

  @override
  String get podcastCategorySpirituality => 'Spiritualität';

  @override
  String get podcastCategoryAstronomy => 'Astronomie';

  @override
  String get podcastCategoryChemistry => 'Chemie';

  @override
  String get podcastCategoryEarthSciences => 'Geowissenschaften';

  @override
  String get podcastCategoryLifeSciences => 'Biowissenschaften';

  @override
  String get podcastCategoryMathematics => 'Mathematik';

  @override
  String get podcastCategoryNaturalSciences => 'Naturwissenschaften';

  @override
  String get podcastCategoryNature => 'Natur';

  @override
  String get podcastCategoryPhysics => 'Physik';

  @override
  String get podcastCategorySocialSciences => 'Sozialwissenschaften';

  @override
  String get podcastCategoryDocumentary => 'Dokumentation';

  @override
  String get podcastCategoryPersonalJournals => 'Persönliche Tagebücher';

  @override
  String get podcastCategoryPhilosophy => 'Philosophie';

  @override
  String get podcastCategoryPlacesAndTravel => 'Orte & Reisen';

  @override
  String get podcastCategoryRelationships => 'Beziehungen';

  @override
  String get podcastCategoryBaseball => 'Baseball';

  @override
  String get podcastCategoryBasketball => 'Basketball';

  @override
  String get podcastCategoryCricket => 'Cricket';

  @override
  String get podcastCategoryFantasySports => 'Fantasy-Sport';

  @override
  String get podcastCategoryFootball => 'American Football';

  @override
  String get podcastCategoryGolf => 'Golf';

  @override
  String get podcastCategoryHockey => 'Hockey';

  @override
  String get podcastCategoryRugby => 'Rugby';

  @override
  String get podcastCategoryRunning => 'Laufen';

  @override
  String get podcastCategorySoccer => 'Fußball';

  @override
  String get podcastCategorySwimming => 'Schwimmen';

  @override
  String get podcastCategoryTennis => 'Tennis';

  @override
  String get podcastCategoryVolleyball => 'Volleyball';

  @override
  String get podcastCategoryWilderness => 'Outdoor';

  @override
  String get podcastCategoryWrestling => 'Wrestling';

  @override
  String get podcastCategoryAfterShows => 'Aftershows';

  @override
  String get podcastCategoryFilmHistory => 'Filmgeschichte';

  @override
  String get podcastCategoryFilmInterviews => 'Filminterviews';

  @override
  String get podcastCategoryFilmReviews => 'Filmkritiken';

  @override
  String get podcastCategoryTvReviews => 'TV-Kritiken';

  @override
  String get weatherConditionClearSky => 'Klarer Himmel';

  @override
  String get weatherConditionMainlyClear => 'Überwiegend klar';

  @override
  String get weatherConditionPartlyCloudy => 'Teilweise bewölkt';

  @override
  String get weatherConditionOvercast => 'Bedeckt';

  @override
  String get weatherConditionFog => 'Nebel';

  @override
  String get weatherConditionRimeFog => 'Reifnebel';

  @override
  String get weatherConditionLightDrizzle => 'Leichter Nieselregen';

  @override
  String get weatherConditionModerateDrizzle => 'Mäßiger Nieselregen';

  @override
  String get weatherConditionDenseDrizzle => 'Starker Nieselregen';

  @override
  String get weatherConditionLightFreezingDrizzle =>
      'Leichter gefrierender Nieselregen';

  @override
  String get weatherConditionDenseFreezingDrizzle =>
      'Starker gefrierender Nieselregen';

  @override
  String get weatherConditionLightRain => 'Leichter Regen';

  @override
  String get weatherConditionModerateRain => 'Mäßiger Regen';

  @override
  String get weatherConditionHeavyRain => 'Starker Regen';

  @override
  String get weatherConditionLightFreezingRain => 'Leichter gefrierender Regen';

  @override
  String get weatherConditionHeavyFreezingRain => 'Starker gefrierender Regen';

  @override
  String get weatherConditionLightSnowfall => 'Leichter Schneefall';

  @override
  String get weatherConditionModerateSnowfall => 'Mäßiger Schneefall';

  @override
  String get weatherConditionHeavySnowfall => 'Starker Schneefall';

  @override
  String get weatherConditionSnowGrains => 'Schneegriesel';

  @override
  String get weatherConditionLightRainShowers => 'Leichte Regenschauer';

  @override
  String get weatherConditionModerateRainShowers => 'Mäßige Regenschauer';

  @override
  String get weatherConditionViolentRainShowers => 'Heftige Regenschauer';

  @override
  String get weatherConditionLightSnowShowers => 'Leichte Schneeschauer';

  @override
  String get weatherConditionHeavySnowShowers => 'Starke Schneeschauer';

  @override
  String get weatherConditionThunderstorm => 'Gewitter';

  @override
  String get weatherConditionThunderstormLightHail =>
      'Gewitter mit leichtem Hagel';

  @override
  String get weatherConditionThunderstormHeavyHail =>
      'Gewitter mit starkem Hagel';

  @override
  String get documentsImportFromFiles => 'Aus Dateien importieren';

  @override
  String get sonarTubeOpenUrl => 'URL öffnen';

  @override
  String get sonarTubeUrlPrompt => 'YouTube-Video-URL einfügen';

  @override
  String get sonarMusicAll => 'Alles';

  @override
  String get sonarMusicSong => 'Songs';

  @override
  String get sonarMusicVideo => 'Musikvideos';

  @override
  String get sonarMusicAlbum => 'Alben';

  @override
  String get sonarMusicAllAlbums => 'Alle Alben';

  @override
  String get sonarMusicArtist => 'Künstler';

  @override
  String get sonarMusicPlaylist => 'Playlists';

  @override
  String get sonarMusicFavorites => 'Favoriten';

  @override
  String get sonarMusicRecent => 'Zuletzt gehört';

  @override
  String get sonarMusicOpen => 'URL öffnen';

  @override
  String get sonarMusicLoad => 'Mehr laden';

  @override
  String get sonarMusicArtistOpen => 'Zum Künstler';

  @override
  String get sonarMusicAlbumOpen => 'Zum Album';

  @override
  String get sonarMusicPlayAll => 'Alles abspielen';

  @override
  String get sonarMusicShare => 'Teilen';

  @override
  String get sonarMusicAdd => 'Zu Favoriten';

  @override
  String get sonarMusicRemove => 'Aus Favoriten entfernen';

  @override
  String get sonarMusicEmpty => 'Keine Ergebnisse';

  @override
  String get sonarMusicInvalid => 'Kann nicht geöffnet werden';

  @override
  String get sonarMusicDescription => 'Beschreibung';

  @override
  String get sonarMusicShuffle => 'Zufällig';

  @override
  String get sonarMusicSave => 'Medien speichern';

  @override
  String get sonarMusicSuggest => 'Vorschläge';

  @override
  String get sonarMusicSearchHint => 'Titel, Künstler oder Album';

  @override
  String get catalogUntitled => 'Senza titolo';

  @override
  String get catalogUnknownAuthor => 'Autore sconosciuto';

  @override
  String get librivoxChapterFallback => 'Capitolo';

  @override
  String get internetArchiveAudioFallback => 'Audio';

  @override
  String librivoxHttpError(int statusCode) {
    return 'Errore LibriVox $statusCode';
  }

  @override
  String get librivoxBookNotFound => 'Audiolibro non trovato.';

  @override
  String internetArchiveHttpError(int statusCode) {
    return 'Internet Archive $statusCode';
  }

  @override
  String poetryDbHttpError(int statusCode) {
    return 'Errore PoetryDB $statusCode';
  }

  @override
  String get cloudFilePickerLoading => 'Datei wird geladen';

  @override
  String get cloudFilePickerPreparing => 'Cloud-Datei wird vorbereitet…';

  @override
  String get cloudFilePickerUnknownSize => 'Wird geladen…';

  @override
  String get cloudFilePickerCancelling => 'Wird abgebrochen…';

  @override
  String get audioPlaybackNotificationChannelName => 'Audiowiedergabe';

  @override
  String get documentExportFallbackName => 'Dokument';

  @override
  String get documentExportAudiobookSuffix => 'Hörbuch';

  @override
  String get convertMediaWavFloat32 => '32-Bit-Gleitkomma';

  @override
  String get cloudFilePickerCopying => 'Datei wird nach Sonarpad kopiert';

  @override
  String get audioDescriptionNonverbalVocals =>
      'Beschreibungen bei nichtsprachlichen Lautäußerungen erlauben';

  @override
  String get importVideoFromGallery => 'Aus Galerie auswählen';

  @override
  String get sharedVideoOpen => 'Video öffnen';

  @override
  String get videoTypeUnavailable =>
      'Dieser Videotyp kann nicht geöffnet werden.';

  @override
  String get developerReportEmailOptional =>
      'E-Mail (optional, für eine Rückmeldung)';

  @override
  String get developerReportEmailInvalid =>
      'Geben Sie eine gültige E-Mail-Adresse ein oder lassen Sie das Feld leer.';

  @override
  String get convertMediaDestination => 'Ziel für konvertierte Dateien';

  @override
  String get exportAskEveryTime => 'Jedes Mal fragen';

  @override
  String get selectAudioTrack => 'Audiospur auswählen';

  @override
  String get radioSearchSongWithSonarMusic => 'Titel mit SonarMusic suchen';

  @override
  String get radioRecognizeSong => 'Titel erkennen';

  @override
  String get radioSongListening => 'Titel wird erkannt…';

  @override
  String get radioSongNoMatch => 'Titel nicht erkannt.';

  @override
  String get radioSongFailed =>
      'Der Titel konnte nicht erkannt werden. Bitte erneut versuchen.';

  @override
  String get castToDevice => 'Auf ein Gerät übertragen';

  @override
  String get castAirPlay => 'AirPlay-Gerät auswählen';

  @override
  String get castFormatRejected => 'Dieses Gerät unterstützt das Format nicht.';

  @override
  String get castNoDevices =>
      'Keine Geräte gefunden. Prüfe, ob beide Geräte dasselbe WLAN verwenden, und versuche es erneut.';

  @override
  String get castFailure =>
      'Übertragung fehlgeschlagen oder Verbindung unterbrochen. Du kannst auf diesem Gerät fortfahren.';

  @override
  String get castResumeHere => 'Auf diesem Gerät fortsetzen';

  @override
  String get settingsShowCast =>
      '«Auf ein Gerät übertragen» in kompatiblen Playern anzeigen';

  @override
  String get castStop => 'Übertragung beenden';

  @override
  String get settingsHideCalendarSaints => 'Heilige im Kalender ausblenden';

  @override
  String get markdownFormat => 'Markdown (.md)';

  @override
  String get htmlFormat => 'HTML (.html)';

  @override
  String get recordingNotAdvancing =>
      'Die Aufnahme empfängt keine neuen Daten. Prüfe deine Verbindung und starte sie bei Bedarf neu.';

  @override
  String get sonarTubeChannelCourses => 'Kurse';

  @override
  String get sonarTubeChannelPodcasts => 'Podcasts';

  @override
  String get favoriteVideosLatest => 'Neueste Videos';

  @override
  String get favoriteVideosTitle => 'Neueste Videos aus Favoriten';

  @override
  String get favoriteVideosPartial =>
      'Einige Kanäle konnten nicht geladen werden. Videos der anderen Kanäle werden angezeigt.';

  @override
  String get favoritesSortAlphabetically => 'Alphabetisch sortieren';

  @override
  String get saveMediaContent => 'Inhalt speichern';

  @override
  String get saveMp4WithAudiodescription => 'MP4 mit Audiodeskription';

  @override
  String get audioDescriptionProjectSegment => 'Neu zu analysierendes Segment';

  @override
  String get audioDescriptionProjectReanalyze => 'Segment neu analysieren';

  @override
  String get audioDescriptionProjectReanalyzeConfirm =>
      'Ausgewähltes Segment neu analysieren? Neue Texte ersetzen passende Beschreibungen; gespeicherte Zeitpunkte bleiben erhalten. Zusätzliche Beschreibungen werden nur in freie Lücken eingefügt. Die audiodeskribierte Datei muss erneut exportiert werden.';

  @override
  String get convertMediaDocumentAudiobookHint =>
      'Um ein Dokument in ein Hörbuch umzuwandeln, öffne Dokumente → Aus Dateien importieren. Wähle nach dem Import Dokument exportieren → MP3-Hörbuch (.mp3).';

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
      'RaiPlay hat nach mehreren Versuchen keine abspielbare Adresse zurückgegeben. Der Inhalt ist möglicherweise vorübergehend nicht verfügbar. Bitte versuche es später erneut.';

  @override
  String get concertsTicketOneLogin => 'Mit deinem TicketOne-Konto anmelden';

  @override
  String get concertsTicketOneRegister => 'Neues TicketOne-Konto erstellen';

  @override
  String get savePdfWithoutPassword => 'PDF ohne Passwort speichern';

  @override
  String get pdfUnprotectedCopyDescription =>
      'Speichern Sie eine Kopie der PDF ohne Passwort mit unverändertem Layout und Inhalt. Die ursprüngliche PDF bleibt unverändert.';

  @override
  String get onlineDictionaryTitle => 'Online-Wörterbuch';

  @override
  String get onlineDictionaryWord => 'Wort:';

  @override
  String get onlineDictionaryLanguage => 'Wörterbuchsprache:';

  @override
  String get onlineDictionaryDefinitions => 'Definitionen';

  @override
  String get onlineDictionarySynonyms => 'Synonyme';

  @override
  String get onlineDictionaryNotFound => 'Wort nicht gefunden.';

  @override
  String get onlineDictionaryLimited =>
      'Das Ergebnis ist zu groß. Grenzen Sie die Suche ein.';

  @override
  String get onlineDictionaryTranslation =>
      'Übersetzungssprache des Wörterbuchs:';

  @override
  String get onlineDictionaryNone => 'Keine';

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
  String get podcastRecorderTitle => 'Podcast aufnehmen';

  @override
  String get podcastRecorderHint =>
      'Nur das Mikrofon wird aufgenommen. Optionale Hintergrundmusik wird anschließend hinzugefügt. Die Lautstärken gelten für die gesamte Aufnahme. Verwenden Sie Kopfhörer, damit die Sprachausgabe nicht über die Lautsprecher mit aufgenommen wird. Aktivieren Sie die Hintergrundaufnahme, um Apps zu wechseln oder den Bildschirm zu sperren; andernfalls pausiert die Aufnahme. Stereo hängt vom Mikrofon und Gerät ab.';

  @override
  String get podcastRecorderMicVolume => 'Mikrofonlautstärke';

  @override
  String get podcastRecorderMusicVolume => 'Lautstärke der Hintergrundmusik';

  @override
  String get podcastRecorderListenToMusic =>
      'Hintergrundmusik während der Aufnahme anhören. Verwende Kopfhörer, damit das Mikrofon die Hintergrundmusik nicht mit aufnimmt.';

  @override
  String get podcastRecorderChooseMusic =>
      'Hintergrundmusik auswählen (optional)';

  @override
  String get podcastRecorderRemoveMusic => 'Hintergrundmusik entfernen';

  @override
  String get podcastRecorderReady =>
      'Aufnahme bereit. Lautstärken einstellen, anhören und speichern.';

  @override
  String get podcastRecorderRecovered =>
      'Vorherige Aufnahme wiederhergestellt. Sie können sie anhören und speichern.';

  @override
  String get podcastRecorderPermission =>
      'Erlauben Sie den Mikrofonzugriff in den Geräteeinstellungen, um aufzunehmen.';

  @override
  String get podcastRecorderLeave =>
      'Diese Seite verlassen? Die Aufnahme wird beendet und bis zum nächsten Öffnen aufbewahrt.';

  @override
  String get podcastRecorderDiscard =>
      'Diese Aufnahme löschen? Bereits in Dokumente gespeicherte Kopien bleiben erhalten.';

  @override
  String get podcastRecorderChooseIntro => 'Intro auswählen (optional)';

  @override
  String get podcastRecorderChooseOutro => 'Outro auswählen (optional)';

  @override
  String get podcastRecorderRemoveIntro => 'Intro entfernen';

  @override
  String get podcastRecorderRemoveOutro => 'Outro entfernen';

  @override
  String get dutch => 'Niederländisch';

  @override
  String get newsTranslateToInterface => 'Ins Deutsche übersetzen';

  @override
  String get newsTranslationCompleted => 'Übersetzung abgeschlossen';

  @override
  String get newsTranslating => 'Übersetzung läuft';

  @override
  String get newsShowOriginal => 'Originalartikel anzeigen';

  @override
  String get newsTranslationFailed =>
      'Übersetzung fehlgeschlagen. Versuchen Sie es erneut; der Originalartikel ist weiterhin verfügbar.';

  @override
  String get newsTranslationPartial =>
      'Teilweise Übersetzung: Ein Fehler ist aufgetreten. Nur bereits übersetzte Teile werden angezeigt. Sie können zum Originalartikel zurückkehren.';

  @override
  String get translateDocument => 'Dokument übersetzen';

  @override
  String get translationTargetLanguage => 'Zielsprache';

  @override
  String get startTranslation => 'Übersetzung starten';

  @override
  String get documentTranslatedSuffix => 'übersetzt';

  @override
  String get documentTranslationPartial =>
      'Teilweise Übersetzung: Ein Fehler hat die Übersetzung unterbrochen. Das neue Dokument enthält die bereits übersetzten Teile. Das Original bleibt unverändert.';

  @override
  String get documentTranslationTextOnly =>
      'Die Übersetzung wird als neues Textdokument (.txt) ohne das ursprüngliche Layout gespeichert.';

  @override
  String get translatorTitle => 'Übersetzer';

  @override
  String get translationSourceLanguage => 'Ausgangssprache';

  @override
  String get translationDetectLanguage => 'Automatisch erkennen';

  @override
  String get translationInputText => 'Zu übersetzender Text';

  @override
  String get translationChooseFile => 'Datei auswählen';

  @override
  String get translationResult => 'Übersetzungsergebnis';

  @override
  String get translationTranslatedText => 'Übersetzter Text';

  @override
  String get translationOriginalText => 'Originaltext';

  @override
  String get translationSave => 'Übersetzung speichern';

  @override
  String get translationLibraryDocuments => 'Dokumente · Sonarpad';

  @override
  String get sonarTubeChooseTranscriptLanguage =>
      'Transkriptionssprache wählen';

  @override
  String get sonarTubeAutomaticCaptions => 'Automatisch generierte Untertitel';

  @override
  String get mediaCutterSaveScope => 'Speicherauswahl';

  @override
  String get mediaCutterSaveAll => 'Gesamte Datei speichern';

  @override
  String mediaCutterSaveOnlyPart(int part) {
    return 'Nur Teil $part speichern';
  }

  @override
  String get mediaCutterExportVideo => 'Audio als Video exportieren';

  @override
  String get mediaCutterAudioOnly => 'Nur Audio';

  @override
  String get mediaCutterBlackVideo => 'Video mit schwarzem Bild';

  @override
  String get mediaCutterImageVideo => 'Video mit ausgewähltem Bild';

  @override
  String get mediaCutterChooseImage => 'Bild auswählen';

  @override
  String get mediaCutterGoToTime => 'Zu Zeitpunkt springen…';

  @override
  String get mediaCutterTimeHint => 'Sekunden, mm:ss oder hh:mm:ss';

  @override
  String get mediaCutterInvalidTime =>
      'Geben Sie einen gültigen Zeitpunkt innerhalb der Dateidauer ein.';

  @override
  String get mediaCutterClearMarkers => 'Markierungen löschen';

  @override
  String get mediaCutterMarkersCleared =>
      'Markierungen gelöscht. Angewendete Schnitte bleiben erhalten.';

  @override
  String get mediaCutterInsertMedia => 'Weitere Datei einfügen…';

  @override
  String get mediaCutterInsertBefore => 'Einfügen vor…';

  @override
  String get mediaCutterAtEnd => 'Am Ende';

  @override
  String get mediaCutterMediaInserted =>
      'Datei eingefügt. Vorhandene Schnitte und Effekte bleiben erhalten.';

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
      'SonarPad konnte die Synchronisierungsdaten auf diesem Gerät nicht vollständig speichern. Bitte versuche es erneut.';

  @override
  String get cloudSyncFailed =>
      'Sync failed. Local data is preserved. Check your connection and retry. If this device was revoked, disconnect it and connect again.';

  @override
  String get cloudSyncBadCode =>
      'Invalid or expired code. Generate a new code on the other device.';

  @override
  String get cloudSyncCollections => 'Favoriten und Sammlungen';

  @override
  String get cloudSyncPreferences => 'Moduleinstellungen';

  @override
  String get sonarTubeSearchVideos => 'Videos';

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
  String get clearFavorites => 'Favoriten leeren';

  @override
  String get confirmClearFavorites =>
      'Möchten Sie wirklich alle Favoriten in diesem Bereich entfernen?';

  @override
  String get clearPodcastSubscriptions => 'Alle Abonnements entfernen';

  @override
  String get confirmClearPodcastSubscriptions =>
      'Möchten Sie wirklich alle Podcast-Abonnements entfernen? Heruntergeladene Dateien werden nicht gelöscht.';

  @override
  String get podcastRecorderChannels => 'Aufnahmekanäle';

  @override
  String get podcastRecorderMono => 'Mono';

  @override
  String get podcastRecorderStereo => 'Stereo';

  @override
  String get podcastRecorderBackground => 'Im Hintergrund weiter aufnehmen';

  @override
  String get alphabeticalSortCompleted =>
      'Alphabetische Sortierung abgeschlossen.';

  @override
  String get weatherDailySituation => 'Tagesvorhersage';

  @override
  String get podcastBookmarks => 'Podcast-Lesezeichen';

  @override
  String get podcastNoBookmarks => 'Keine Podcast-Lesezeichen.';

  @override
  String audioDescriptionRepairText(
    String time,
    String actual,
    String available,
  ) {
    return 'Die Beschreibung bei $time dauert $actual s; verfügbar sind $available s. Möchten Sie den Text kürzen?';
  }

  @override
  String get mediaCutterAudioCutMode => 'Audio-Schnittmodus';

  @override
  String get mediaCutterAudioCutAuto =>
      'Automatisch: möglichst ohne Neukodierung';

  @override
  String get mediaCutterAudioCutPrecise => 'Präziser Schnitt mit Neukodierung';

  @override
  String recordingScheduleMissed(String title) {
    return 'Die geplante Aufnahme von „$title“ wurde nicht abgeschlossen: Sonarpad wurde nach Ende der Sendung wieder geöffnet.';
  }

  @override
  String get manageAllBookmarks => 'Alle Lesezeichen verwalten';

  @override
  String get noSavedBookmarks => 'Keine gespeicherten Lesezeichen.';

  @override
  String get deleteAllBookmarks => 'Alle Lesezeichen löschen';

  @override
  String get deleteAllBookmarksConfirmation =>
      'Alle Lesezeichen löschen? Dokumente und Mediendateien werden nicht gelöscht.';

  @override
  String get splitDocument => 'Dokument teilen';

  @override
  String get splitMethod => 'Teilungsmethode';

  @override
  String get splitByParts => 'In Teile aufteilen';

  @override
  String get splitByCharacters => 'Nach Zeichenanzahl teilen';

  @override
  String get splitPartCount => 'Anzahl der Teile';

  @override
  String get splitCharacterCount => 'Zeichen pro Teil';

  @override
  String get splitCustom => 'Benutzerdefiniert';

  @override
  String splitRange(int max) {
    return 'Gib eine Zahl zwischen 1 und $max ein.';
  }

  @override
  String splitSaved(int count) {
    return 'In Dokumente gespeicherte Teile: $count.';
  }

  @override
  String get splitMediaFile => 'Mediendatei teilen';

  @override
  String get la7ProtectedContentTitle => 'Geschützter Inhalt';

  @override
  String get la7RetryInSafari => 'In Safari erneut versuchen';

  @override
  String get la7OpenProtectedEpisodePrompt =>
      'Möchtest du die Folge im integrierten Browser von Sonarpad abspielen? Wenn LA7 einen Cookie-Hinweis anzeigt, wählt Sonarpad die Option zum Fortfahren ohne Zustimmung.';
}
