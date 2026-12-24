// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get libraReadingTest => 'Prova lettura Libra TTS';

  @override
  String get libraReadingTestInfo =>
      'Nina leggerà due volte lo stesso breve notiziario in italiano. Puoi interrompere la prova con Stop. I tempi saranno salvati nella diagnostica.';

  @override
  String get libraExportEngine =>
      'Libra TTS. Voce di qualità, generata interamente sul dispositivo. La generazione può richiedere del tempo.';

  @override
  String get libraTtsName => 'Libra TTS';

  @override
  String get libraCpuChoose => 'Quanti thread vuoi usare per la lettura?';

  @override
  String libraCpuResult(int threads, String seconds) {
    return '$threads thread, tempo medio $seconds secondi';
  }

  @override
  String libraCpuApplied(int threads) {
    return 'Da ora Libra TTS usa $threads thread.';
  }

  @override
  String get libraCpuTest =>
      'Prova la velocità di Libra TTS con diversi thread';

  @override
  String get libraCpuTestDone =>
      'Prova completata. I tempi sono nel log che puoi condividere con «Invia segnalazione».';

  @override
  String get libraRemoveModel => 'Rimuovi il modello Libra TTS dal dispositivo';

  @override
  String get libraRemoveConfirmation =>
      'Vuoi eliminare il modello di Libra TTS? Potrai scaricarlo di nuovo quando userai una voce Libra.';

  @override
  String get libraModelRemoved =>
      'Modello di Libra TTS eliminato dal dispositivo.';

  @override
  String get libraModelBusy =>
      'Il modello di Libra TTS è in uso. Riprova al termine dell’operazione.';

  @override
  String get libraDownloadPrompt =>
      'Vuoi scaricare le voci di Libra TTS per leggere anche senza connessione? Il download è di 778 MB. Per l’installazione servono 3 GB liberi.';

  @override
  String get cinemaTrailerRegion =>
      'Questo trailer non è disponibile nel tuo Paese.';

  @override
  String get cinemaNoPlayableFormat =>
      'YouTube non offre un formato riproducibile per questo trailer.';

  @override
  String get convertMediaVideoQuality => 'Qualità video';

  @override
  String get convertMediaOriginalQuality => 'Qualità originale';

  @override
  String sonarTubeScheduledVideoUnavailable(String schedule) {
    return '$schedule. Il video attualmente non è disponibile.';
  }

  @override
  String get filterByLetter => 'Filtra per lettera';

  @override
  String get sonarpadAudiodescriptionsSearchLabel =>
      'Cerca audiodescrizioni di Sonarpad';

  @override
  String get goToPreviousFile => 'Vai al file precedente';

  @override
  String get goToNextFile => 'Vai al file successivo';

  @override
  String get playEntireFolder => 'Riproduci intera cartella';

  @override
  String get resumeFolderPlayback => 'Continua la riproduzione della cartella';

  @override
  String get documentsSortByDateAdded => 'Ordina per data di aggiunta';

  @override
  String get documentsSortedByDateAdded =>
      'Documenti ordinati per data di aggiunta, dal più recente.';

  @override
  String get hideVideoControls => 'Nascondi controlli video';

  @override
  String get showVideoControls => 'Mostra controlli video';

  @override
  String get audioDescriptionDialogueOverlap =>
      'Consenti audiodescrizioni durante i dialoghi e la telecronaca';

  @override
  String get placesPhoneQuery => 'Inserisci il numero di telefono';

  @override
  String get placesPhoneInvalid =>
      'Inserisci un numero di telefono valido, completo di prefisso.';

  @override
  String get routeDeparture => 'Partenza';

  @override
  String get routeLeaveNow => 'Partenza ora';

  @override
  String get routeLeaveAt => 'Parti alle';

  @override
  String get routeDepartureTimeZone => 'Fuso orario della partenza';

  @override
  String get placesPeopleSearch => 'Ricerca nominativi';

  @override
  String get placesPhoneSearch => 'Cerca un numero di telefono';

  @override
  String get cloudSyncConfirmDeletions => 'Conferma eliminazioni';

  @override
  String get cloudSyncDeleteOutgoing =>
      'Eliminare questi elementi dal cloud e dagli altri dispositivi? Scegli No se non hai richiesto queste rimozioni.';

  @override
  String get cloudSyncDeleteIncoming =>
      'Eliminare questi elementi da questo dispositivo, come richiesto dal cloud? Scegli No se non hai richiesto queste rimozioni.';

  @override
  String get cloudSyncDeletionPending =>
      'Rimozione inattesa bloccata. Nessuna eliminazione viene propagata senza un comando esplicito.';

  @override
  String get cloudSyncFavoriteArticles => 'Articoli preferiti';

  @override
  String get routeTransit => 'Mezzi pubblici';

  @override
  String get placesCategory => 'Categoria';

  @override
  String get placesAddress => 'Indirizzo';

  @override
  String get placesPhone => 'Telefono';

  @override
  String get placesWebsite => 'Sito web';

  @override
  String get placesRating => 'Valutazione: %stars% su 5 stelle';

  @override
  String get placesReviews => ' (%count% recensioni)';

  @override
  String get placesUnavailable => 'non disponibile';

  @override
  String get placesStatus => 'Stato apertura';

  @override
  String get placesHours => 'Orari di apertura';

  @override
  String get placesHoursMissing => 'Orari non disponibili';

  @override
  String get placesToday => 'Oggi';

  @override
  String get placesTomorrow => 'Domani';

  @override
  String get placesRange => 'dalle %start% alle %end%';

  @override
  String get placesNextDay => ' del giorno successivo';

  @override
  String get placesQuery => 'Inserisci luogo o attività';

  @override
  String get placesLocation => 'Città / Indirizzo (facoltativo)';

  @override
  String get appTitle => 'Sonarpad';

  @override
  String get appLanguage => 'Lingua dell\'app';

  @override
  String get settingsTheme => 'Tema app';

  @override
  String get settingsThemeSystem => 'Sistema';

  @override
  String get settingsThemeLight => 'Chiaro';

  @override
  String get settingsThemeDark => 'Scuro';

  @override
  String get settingsWeatherTemperatureUnit => 'Unità temperatura meteo';

  @override
  String get weatherTemperatureCelsius => 'Celsius (°C)';

  @override
  String get weatherTemperatureFahrenheit => 'Fahrenheit (°F)';

  @override
  String get homeSemanticsLabel => 'Sonarpad, schermata principale';

  @override
  String get settings => 'Impostazioni';

  @override
  String get settingsHint => 'Apre le impostazioni';

  @override
  String get info => 'Informazioni';

  @override
  String get infoHint => 'Apre le informazioni sull\'app';

  @override
  String get categoryReading => 'Lettura e documenti';

  @override
  String get categoryMedia => 'Media e intrattenimento';

  @override
  String get sonarTubeTitle => 'SonarTube';

  @override
  String get sonarTubeSearchLabel => 'Cerca video, canali o playlist';

  @override
  String get sonarTubeSearchType => 'Tipo di ricerca';

  @override
  String get sonarTubeSearchAll => 'Tutto';

  @override
  String get sonarTubeSearchPlaylists => 'Playlist';

  @override
  String get sonarTubeSearchChannels => 'Canali';

  @override
  String get calendarReminderHasTime => 'Imposta un orario';

  @override
  String get sonarTubeSearchPrompt =>
      'Inserisci una ricerca per trovare video, canali e playlist.';

  @override
  String get sonarTubeNoResults => 'Nessun video trovato.';

  @override
  String get sonarTubeLoadMore => 'Carica altri risultati';

  @override
  String get sonarTubeVideo => 'Video';

  @override
  String get sonarTubeChannel => 'Canale';

  @override
  String get sonarTubePlaylist => 'Playlist';

  @override
  String get sonarTubeLive => 'In diretta';

  @override
  String get sonarTubeResolving => 'Preparazione del video…';

  @override
  String get sonarTubeFavorites => 'Preferiti';

  @override
  String get sonarTubeSortVideos => 'Ordina video';

  @override
  String get sonarTubeSortNewest => 'Più recenti';

  @override
  String get sonarTubeSortOldest => 'Meno recenti';

  @override
  String get sonarTubeSortPopular => 'Popolari';

  @override
  String get sonarTubeVideoFavorites => 'Video preferiti';

  @override
  String get sonarTubeChannelFavorites => 'Canali preferiti';

  @override
  String get sonarTubeNoVideoFavorites => 'Nessun video o playlist preferito.';

  @override
  String get sonarTubeNoChannelFavorites => 'Nessun canale preferito.';

  @override
  String get sonarTubeAddChannelFavorite => 'Aggiungi canale ai preferiti';

  @override
  String get sonarTubeRemoveChannelFavorite => 'Rimuovi canale dai preferiti';

  @override
  String get sonarTubeRecentVideos => 'Video recenti';

  @override
  String get sonarTubeDeleteRecentVideo => 'Elimina video';

  @override
  String get sonarTubeNoRecentVideos => 'Nessun video recente.';

  @override
  String get sonarTubeConfirmClearHistory =>
      'Vuoi davvero svuotare la cronologia dei video recenti?';

  @override
  String get sonarTubeNoFavorites =>
      'Nessun video, canale o playlist preferito.';

  @override
  String get sonarTubeAddFavorite => 'Aggiungi ai preferiti';

  @override
  String get sonarTubeShareVideo => 'Condividi video';

  @override
  String get sonarTubePreviousTrack => 'Vai al video precedente';

  @override
  String get sonarTubeNextTrack => 'Vai al video successivo';

  @override
  String get sonarTubeShareChannel => 'Condividi canale';

  @override
  String get sonarTubeSharePlaylist => 'Condividi playlist';

  @override
  String get sonarTubeRemoveFavorite => 'Rimuovi dai preferiti';

  @override
  String sonarTubeFavoriteAdded(String name) {
    return '$name aggiunto ai preferiti.';
  }

  @override
  String sonarTubeFavoriteRemoved(String name) {
    return '$name rimosso dai preferiti.';
  }

  @override
  String get categoryUtilities => 'Ricerche e utilità';

  @override
  String get voiceDictionaryTitle => 'Dizionario vocale';

  @override
  String get voiceDictionaryAdd => 'Aggiungi voci al dizionario';

  @override
  String get voiceDictionaryOriginalWord => 'Parola originale';

  @override
  String get voiceDictionaryReplacementWord => 'Parola sostitutiva';

  @override
  String get voiceDictionaryMatchCase => 'Distingui maiuscole e minuscole';

  @override
  String get voiceDictionaryIgnoreCase => 'Ignora maiuscole e minuscole';

  @override
  String get voiceDictionaryEntries => 'Voci del dizionario';

  @override
  String get voiceDictionaryEmpty => 'Nessuna voce nel dizionario.';

  @override
  String get voiceDictionaryRemove => 'Rimuovi voce selezionata';

  @override
  String get voiceDictionaryOriginalRequired =>
      'Inserisci la parola originale.';

  @override
  String get convertMediaTitle => 'Converti media';

  @override
  String get convertMediaInput => 'File da convertire';

  @override
  String get convertMediaOutput => 'Cartella di salvataggio';

  @override
  String get convertMediaImage => 'Immagine';

  @override
  String get convertMediaBrowse => 'Sfoglia...';

  @override
  String get convertMediaFormat => 'Formato';

  @override
  String get convertMediaBitrate => 'Bitrate (kbps)';

  @override
  String get convertMediaOggQuality => 'Qualità (q)';

  @override
  String get convertMediaFlacCompression => 'Livello di compressione';

  @override
  String get convertMediaWavBitDepth => 'Profondità bit WAV';

  @override
  String get convertMediaReady => 'Pronto.';

  @override
  String get convertMediaRunning => 'Conversione in corso...';

  @override
  String get convertMediaDone => 'Conversione completata.';

  @override
  String get convertMediaButton => 'Converti';

  @override
  String get convertMediaNoInput => 'Seleziona un file da convertire.';

  @override
  String get convertMediaNoOutput => 'Scegli una cartella di salvataggio.';

  @override
  String get convertMediaOutputNotWritable =>
      'La cartella scelta non è accessibile direttamente. Il file verrà salvato nella cartella interna di Sonarpad; al termine potrai condividerlo o salvarlo nell’app File.';

  @override
  String get convertMediaNoImage => 'Seleziona un\'immagine per il video.';

  @override
  String get convertMediaSamePath =>
      'Il file convertito deve essere diverso dal file sorgente.';

  @override
  String get convertMediaInvalidBitrate =>
      'Bitrate non valido. Inserisci un valore tra 64 e 320 kbps.';

  @override
  String convertMediaFailed(Object error) {
    return 'Conversione non riuscita: $error';
  }

  @override
  String get donations => 'Donazioni';

  @override
  String get donationsHint => 'Sostieni lo sviluppo di Sonarpad';

  @override
  String get loading => 'Caricamento';

  @override
  String get ttsVoiceLanguage => 'Lingua della voce TTS';

  @override
  String get ttsVoice => 'Voce TTS';

  @override
  String get saveSettings => 'Salva impostazioni';

  @override
  String get settingsSaved => 'Impostazioni salvate.';

  @override
  String get settingsSavedTitle => 'Impostazioni salvate';

  @override
  String get sonarpadCodeValidTitle => 'Codice valido';

  @override
  String get sonarpadCodeValidMessage =>
      'Il codice Sonarpad è corretto. Impostazioni salvate.';

  @override
  String get sonarpadCodeInvalidTitle => 'Codice non valido';

  @override
  String get sonarpadCodeInvalidMessage =>
      'Il codice Sonarpad inserito non è valido. Verifica di averlo copiato senza spazi aggiuntivi.';

  @override
  String get streamingEditionChanges =>
      'Ampliato il supporto per la riproduzione di audio e video in streaming.';

  @override
  String get audioCatalogChanges =>
      'Ascolta in streaming gli audiolibri di LibriVox e gli audio di Internet Archive. Nelle radio puoi riconoscere i brani con Shazam.';

  @override
  String get saveCatalogLink => 'Salva il collegamento nei Documenti';

  @override
  String get catalogLinkSaved => 'Collegamento salvato nei Documenti.';

  @override
  String get podcastEditionChanges =>
      'Puoi creare audiodescrizioni con l’IA per i tuoi video, usare TMDB per identificare i personaggi e registrare podcast con il microfono. Puoi cercare podcast su Apple Podcasts e Spreaker e ascoltare gli episodi in streaming, senza salvarli sul dispositivo.';

  @override
  String get localMediaEditionDescription =>
      'Con Sonarpad puoi leggere e modificare documenti, ascoltare testi e consultare le notizie. Puoi riprodurre, convertire, tagliare e unire i tuoi file audio e video e riprendere la riproduzione dai segnalibri.';

  @override
  String get readingEditionDescription =>
      'Questa versione di Sonarpad permette di leggere e modificare documenti, ascoltare testi con la sintesi vocale e consultare le notizie. La sezione Media e i cataloghi audio di LibriVox e Internet Archive sono esclusi.';

  @override
  String get infoDescription =>
      'Sonarpad è un’app semplice, ma ricca di funzioni. È pensata per essere accessibile con VoiceOver alle persone non vedenti e ipovedenti: permette di ascoltare le notizie, cercare podcast e iscriversi, importare articoli da Wikipedia, aggiungere documenti alla libreria, salvarli e modificarli. Sonarpad è in continuo aggiornamento e ogni funzione è progettata per rendere più semplice la vita quotidiana.';

  @override
  String get infoAuthor => 'Autore: Ambrogio Riili';

  @override
  String get donationsIntro =>
      'Sonarpad è nato inizialmente per rispondere a esigenze personali, ma nel tempo è diventato un’app più completa. Il suo sviluppo richiede un lavoro costante: migliorare le funzionalità, correggere bug, cercare nuove idee e testare con attenzione ogni funzione.\n\nSe Sonarpad ti è utile e vuoi sostenerne lo sviluppo, puoi effettuare una donazione.';

  @override
  String get donationsPaypalDesc =>
      'Puoi donare tramite PayPal al seguente link:\nhttps://www.paypal.me/ambrogio86\nSe possibile, indica come causale “Sonarpad”.';

  @override
  String get donationsBankDesc =>
      'È possibile contribuire anche tramite bonifico bancario sul conto intestato a Ambrogio Riili.\nIBAN: IT77W0306901020100000064149\nSe possibile, indica una causale chiara, ad esempio “Sonarpad”.';

  @override
  String get donationsThanks =>
      'Chiunque decida di sostenere il progetto verrà ringraziato nell’app e nel repository GitHub, nella sezione sostenitori, salvo richiesta di anonimato o utilizzo di un nickname.\n\nRingrazio Jiri Holzinger e Paola Vagata per il loro contributo.\nPer la traduzione in ceco ringrazio Radek Žalud e Jiri Holzinger.\nPer la traduzione in spagnolo ringrazio Arturo Fernandez Rivas.\n\nUn grande ringraziamento a Leonardo Graziano, Paolo Marcelli, Tiziano Ferraro e a tutto il gruppo Tecnologia accessibile per tutto il loro supporto nel migliorare ogni giorno questo meraviglioso progetto.';

  @override
  String get news => 'Notizie';

  @override
  String get newsHint => 'Apre le notizie da Google News RSS';

  @override
  String get podcasts => 'Podcast';

  @override
  String get podcastsHint =>
      'Iscriviti ai podcast, riproduci o scarica episodi';

  @override
  String get importFromWikipedia => 'Wikipedia';

  @override
  String get wikipediaHint => 'Cerca un articolo Wikipedia e importa il testo';

  @override
  String get newsCategoryTop => 'Principali';

  @override
  String get settingsHomeGrouping =>
      'Attiva il raggruppamento delle icone in categorie';

  @override
  String get settingsHomeGroupingHint =>
      'Se disattivato, le icone principali saranno mostrate come elenco singolo senza sottocartelle';

  @override
  String get newsCategoryMyCity => 'La mia città';

  @override
  String get newsLocalCityLabel => 'Inserisci la tua città';

  @override
  String get newsLocalCityHint =>
      'Correggi la città usata per le notizie locali';

  @override
  String get update => 'Aggiorna';

  @override
  String get moveUp => 'Sposta in alto';

  @override
  String get moveDown => 'Sposta in basso';

  @override
  String get hide => 'Elimina';

  @override
  String get moveToPosition => 'Sposta alla posizione';

  @override
  String positionLabel(int position, String targetName) {
    return 'Posizione $position: prima di $targetName';
  }

  @override
  String get positionLabelLast => 'Ultima posizione';

  @override
  String get restoreHiddenSources => 'Ripristina testate eliminate';

  @override
  String get addCustomNewsSource => 'Aggiungi sorgente RSS personalizzata';

  @override
  String get newsSourceName => 'Nome testata/sito';

  @override
  String get newsSourceUrlOrSearch => 'URL sito, feed RSS o parola di ricerca';

  @override
  String get deleteNewsSource => 'Rimuovi';

  @override
  String get importRssSourcesFromOpml => 'Importa sorgenti RSS da OPML';

  @override
  String get exportRssSourcesToOpml => 'Esporta sorgenti RSS in OPML';

  @override
  String rssImportComplete(int count) {
    return 'Sorgenti RSS importate: $count';
  }

  @override
  String rssImportError(Object error) {
    return 'Errore importazione RSS: $error';
  }

  @override
  String get rssExportComplete => 'Sorgenti RSS esportate';

  @override
  String rssExportError(Object error) {
    return 'Errore esportazione RSS: $error';
  }

  @override
  String get articleTextSemantics => 'Testo articolo';

  @override
  String get newsLanguage => 'Lingua notizie';

  @override
  String get loadingNews => 'Caricamento notizie';

  @override
  String error(Object error) {
    return 'Errore: $error';
  }

  @override
  String get noNewsFound => 'Nessuna notizia trovata';

  @override
  String get loadingArticle => 'Caricamento articolo';

  @override
  String get noFullArticleFound =>
      'Articolo integrale non disponibile. Mostro il riassunto del feed.';

  @override
  String get italian => 'Italiano';

  @override
  String get english => 'Inglese';

  @override
  String get french => 'Francese';

  @override
  String get spanish => 'Spagnolo';

  @override
  String get german => 'Tedesco';

  @override
  String get newsSource => 'Fonte notizie';

  @override
  String get article => 'Articolo';

  @override
  String get articlePreview => 'Anteprima articolo';

  @override
  String get readFullArticle => 'Leggi articolo completo';

  @override
  String get extractingReaderArticleText =>
      'Estraggo il testo in modalità lettura...';

  @override
  String get extractingVisibleArticleText =>
      'Estraggo il testo visibile dalla pagina...';

  @override
  String source(String source) {
    return 'Fonte: $source';
  }

  @override
  String get readyStatus => 'Pronto.';

  @override
  String get preparingEdgeTts => 'Preparo lettura Edge TTS a blocchi...';

  @override
  String get noTextToRead => 'Nessun testo da leggere.';

  @override
  String chunkCreated(int index, int total) {
    return 'Blocco $index di $total creato. Lettura in corso...';
  }

  @override
  String playingChunk(int index, int total, int size) {
    return 'Riproduco blocco $index di $total ($size byte)...';
  }

  @override
  String readingFinished(int readyChunks, int totalChunks, String libraryPath) {
    return 'Lettura terminata. Blocchi creati: $readyChunks/$totalChunks. Libreria: $libraryPath';
  }

  @override
  String get libraryNotSpecified => 'non indicata';

  @override
  String get readingStopped => 'Lettura interrotta.';

  @override
  String edgeTtsError(Object error) {
    return 'Errore Edge TTS: $error';
  }

  @override
  String audioChunksReady(int readyChunks, int totalChunks) {
    return 'Blocchi audio pronti: $readyChunks / $totalChunks';
  }

  @override
  String get readingInProgress => 'Lettura in corso...';

  @override
  String get readWithEdgeTts => 'Avvia lettura';

  @override
  String get stopReading => 'Interrompi lettura';

  @override
  String get startReading => 'Avvia lettura';

  @override
  String get resumeReading => 'Riprendi lettura';

  @override
  String get pauseReading => 'Pausa lettura';

  @override
  String get openOriginalArticle => 'Apri articolo originale';

  @override
  String get searchPodcasts => 'Cerca podcast';

  @override
  String get podcastName => 'Nome podcast';

  @override
  String get podcastSearchHint =>
      'Esempio: tecnologia, storia, il nome del podcast...';

  @override
  String get searchCountry => 'Paese di ricerca';

  @override
  String get browsePodcastCountries => 'Sfoglia per nazione';

  @override
  String get podcastCountries => 'Nazioni podcast';

  @override
  String get podcastCategory => 'Categoria podcast';

  @override
  String get browsePodcastCategories => 'Sfoglia categorie';

  @override
  String get selectedPodcastCategory => 'Categoria selezionata';

  @override
  String get selectedRecently => 'scelta recente';

  @override
  String get podcastCategories => 'Categorie podcast';

  @override
  String get countryItaly => 'Italia';

  @override
  String get countryUnitedStatesEnglish => 'Stati Uniti / inglese';

  @override
  String get countryUnitedKingdom => 'Regno Unito';

  @override
  String get countrySpain => 'Spagna';

  @override
  String get countryFrance => 'Francia';

  @override
  String get searchInProgress => 'Ricerca in corso...';

  @override
  String get newsReadArticles => 'Articoli letti';

  @override
  String get weatherRecentCities => 'Città recenti';

  @override
  String podcastResultsFound(int count) {
    return 'Trovati $count podcast';
  }

  @override
  String podcastSearchError(Object error) {
    return 'Errore ricerca podcast: $error';
  }

  @override
  String subscribedTo(String title) {
    return 'Iscritto a $title';
  }

  @override
  String subscriptionError(Object error) {
    return 'Errore iscrizione: $error';
  }

  @override
  String podcastSubscriptionError(Object error) {
    return 'Errore iscrizione podcast: $error';
  }

  @override
  String get searchResults => 'Risultati ricerca';

  @override
  String get podcastInfo => 'Informazioni sul podcast';

  @override
  String get podcastQuickSubscribe => 'Iscrizione rapida';

  @override
  String get subscribe => 'Iscriviti';

  @override
  String get openPodcast => 'Apri podcast';

  @override
  String get viewEpisodes => 'Vedi episodi';

  @override
  String get podcastAuthor => 'Autore';

  @override
  String get noPodcastDescription => 'Nessuna descrizione disponibile.';

  @override
  String get noPodcastResults => 'Nessun podcast trovato.';

  @override
  String get loadingPodcastInfo => 'Caricamento info podcast';

  @override
  String get podcastArtwork => 'Copertina podcast';

  @override
  String get addFeedUrlManually => 'Aggiungi manualmente URL feed RSS';

  @override
  String get podcastFeedUrl => 'URL feed podcast RSS';

  @override
  String get subscribeFromUrl => 'Iscriviti da URL';

  @override
  String get subscribedPodcasts => 'Podcast sottoscritti';

  @override
  String get noSubscribedPodcasts =>
      'Nessun podcast sottoscritto. Cerca un podcast e tocca un risultato per iscriverti.';

  @override
  String get localAudioFiles => 'File audio locali';

  @override
  String get noLocalAudioFiles => 'Nessun file audio locale trovato.';

  @override
  String get importAudioFromITunes => 'Importa file audio locali';

  @override
  String localAudioFilesFound(int count) {
    return 'File audio locali trovati: $count';
  }

  @override
  String get importPodcastsFromFile => 'Importa podcast da file';

  @override
  String get exportPodcastsToFile => 'Esporta podcast in file OPML';

  @override
  String podcastImportComplete(int count) {
    return 'Podcast importati: $count';
  }

  @override
  String podcastImportError(Object error) {
    return 'Errore importazione podcast: $error';
  }

  @override
  String get podcastInvalidOpmlFile =>
      'File non valido. Seleziona un file OPML o XML.';

  @override
  String get podcastExportComplete => 'Podcast esportati';

  @override
  String podcastExportError(Object error) {
    return 'Errore esportazione podcast: $error';
  }

  @override
  String get loadingEpisodes => 'Caricamento episodi';

  @override
  String get noAudioEpisodesFound => 'Nessun episodio audio trovato nel feed.';

  @override
  String get episodes => 'Episodi';

  @override
  String get episodeActions => 'Azioni episodio';

  @override
  String downloaded(String path) {
    return 'Scaricato: $path';
  }

  @override
  String episodeError(Object error) {
    return 'Errore episodio: $error';
  }

  @override
  String get play => 'Riproduci';

  @override
  String get pause => 'Pausa';

  @override
  String get rewind15s => 'Indietro 15s';

  @override
  String get forward15s => 'Avanti 15s';

  @override
  String get stop => 'Stop';

  @override
  String get back => 'Indietro';

  @override
  String get goToHome => 'Vai alla Home';

  @override
  String get episodePlayer => 'Lettore episodio';

  @override
  String nowPlayingTitle(String title) {
    return 'In riproduzione: $title';
  }

  @override
  String get loadingEpisodeAudio => 'Caricamento audio episodio';

  @override
  String get playbackPosition => 'Posizione';

  @override
  String playbackPositionValue(String position, String duration) {
    return '$position di $duration';
  }

  @override
  String get adjustVolume => 'Regola il volume';

  @override
  String volumeValue(int percentage) {
    return 'Volume: $percentage%';
  }

  @override
  String get download => 'Scarica';

  @override
  String get searchWikipedia => 'Cerca su Wikipedia';

  @override
  String get wikipediaLanguage => 'Lingua Wikipedia';

  @override
  String get search => 'Cerca';

  @override
  String get wikipediaSearch => 'Ricerca Wikipedia';

  @override
  String get wikipediaImporting => 'Importazione Wikipedia';

  @override
  String get noWikipediaResults => 'Nessun risultato Wikipedia trovato';

  @override
  String get wikipediaImportMode => 'Modalità di importazione';

  @override
  String get wikipediaImportWholeArticle => 'Tutto l\'articolo';

  @override
  String get documents => 'Documenti';

  @override
  String get documentsHint => 'Apre la libreria documenti';

  @override
  String get documentLibrary => 'Libreria documenti';

  @override
  String get addToLibrary => 'Aggiungi alla libreria';

  @override
  String get documentImportSelectionMode =>
      'Vuoi selezionare un solo documento o più documenti?';

  @override
  String get documentImportSingle => 'Un documento';

  @override
  String get documentImportMultiple => 'Più documenti';

  @override
  String get noDocuments => 'Nessun documento. Aggiungi un file.';

  @override
  String get noDocumentsInLibrary =>
      'Nessun documento presente nella libreria.';

  @override
  String get documentAdded => 'Documento aggiunto';

  @override
  String get documentsAdded => 'Documenti aggiunti';

  @override
  String get importDocumentsFromITunes =>
      'Importa documenti da iTunes / Apple Devices';

  @override
  String sharedDocumentsImportComplete(int count) {
    return 'Documenti importati da iTunes / Apple Devices: $count';
  }

  @override
  String libraryLoadError(Object error) {
    return 'Errore caricamento libreria: $error';
  }

  @override
  String fileOpenError(Object error) {
    return 'Errore apertura file: $error';
  }

  @override
  String get filePathUnavailable => 'Percorso file non disponibile.';

  @override
  String fileInaccessible(String name) {
    return 'File inaccessibile: $name';
  }

  @override
  String documentAddError(Object error) {
    return 'Errore aggiunta documento: $error';
  }

  @override
  String documentRemoveError(Object error) {
    return 'Errore rimozione: $error';
  }

  @override
  String get noExportableTextFound => 'Nessun testo esportabile trovato.';

  @override
  String get modifiedDocumentNoExportableText =>
      'Il documento modificato non contiene testo esportabile.';

  @override
  String get documentRemoved => 'Documento rimosso';

  @override
  String get folderRemoved => 'Cartella rimossa';

  @override
  String get removeFolder => 'Rimuovi cartella';

  @override
  String get removeDocument => 'Rimuovi documento';

  @override
  String get writeNewDocument => 'Scrivi nuovo documento';

  @override
  String get addDocumentToLibraryHint =>
      'Aggiungi documento alla libreria. Sfoglia i file del dispositivo e aggiungili.';

  @override
  String get documentTypeLabel => 'Documento';

  @override
  String get documentPosition => 'Posizione documento';

  @override
  String get documentRemainingLessThanOneMinute => 'meno di 1 minuto rimanente';

  @override
  String documentRemainingMinutes(int minutes) {
    return 'circa $minutes minuti rimanenti';
  }

  @override
  String documentRemainingHours(int hours) {
    return 'circa $hours ore rimanenti';
  }

  @override
  String documentRemainingHoursMinutes(int hours, int minutes) {
    return 'circa $hours ore e $minutes minuti rimanenti';
  }

  @override
  String get folderTypeLabel => 'Cartella';

  @override
  String documentAddedOn(String date) {
    return 'aggiunto il $date';
  }

  @override
  String documentTypeDescription(String extension) {
    return 'tipo $extension';
  }

  @override
  String get openFolderHint => 'Tocca due volte per aprire la cartella';

  @override
  String get openDocumentHint =>
      'Tocca due volte per aprire e leggere il documento';

  @override
  String removeItem(String name) {
    return 'Rimuovi $name';
  }

  @override
  String get removePodcast => 'Rimuovi podcast';

  @override
  String get podcastRemoved => 'Podcast rimosso';

  @override
  String get documentPickerError => 'Errore apertura file';

  @override
  String get readDocument => 'Leggi documento';

  @override
  String get documentReaderTitle => 'Lettore documento';

  @override
  String get documentReaderEditHint =>
      'Tocca un paragrafo per modificarlo. Scorri verso l’alto o verso il basso per aggiungere un segnalibro.';

  @override
  String get goToDocumentStart => 'Vai a inizio documento';

  @override
  String get goToDocumentEnd => 'Vai a fine documento';

  @override
  String get documentParagraphSelectionStartAction =>
      'Avvia selezione paragrafi';

  @override
  String get documentParagraphSelectionTapHint =>
      'Modalità selezione attiva. Tocca due volte per selezionare o deselezionare questo paragrafo.';

  @override
  String get documentParagraphSelectionStarted =>
      'Modalità selezione attiva. Paragrafo selezionato. Tocca due volte sugli altri paragrafi per selezionarli.';

  @override
  String documentParagraphSelectedAnnouncement(int count) {
    return 'Paragrafo selezionato. Totale selezionati: $count.';
  }

  @override
  String documentParagraphDeselectedAnnouncement(int count) {
    return 'Paragrafo deselezionato. Totale selezionati: $count.';
  }

  @override
  String documentParagraphSelectionCount(int count) {
    return 'Selezionati: $count';
  }

  @override
  String get documentDeleteSelectedParagraphs =>
      'Elimina paragrafi selezionati';

  @override
  String documentDeleteSelectedParagraphsConfirmation(int count) {
    return 'Eliminare i paragrafi selezionati? Totale: $count.';
  }

  @override
  String documentSelectedParagraphsDeleted(int count) {
    return 'Paragrafi eliminati: $count.';
  }

  @override
  String get documentExitParagraphSelection => 'Esci dalla selezione paragrafi';

  @override
  String get documentParagraphSelectionExited =>
      'Modalità selezione disattivata.';

  @override
  String get documentBookmarkHintSet =>
      'Scorri verso l’alto o verso il basso per impostare un segnalibro.';

  @override
  String get documentEditParagraphActionHint =>
      'Tocca due volte per modificare questo paragrafo. ';

  @override
  String get documentBookmarkHintReplace =>
      'Scorri verso l’alto o verso il basso per rimuovere il segnalibro esistente o sostituirlo con questo paragrafo.';

  @override
  String get documentSetBookmarkAction => 'Aggiungi nuovo segnalibro';

  @override
  String get documentRemoveBookmarkAction => 'Rimuovi segnalibro';

  @override
  String get documentReplaceBookmarkAction =>
      'Rimuovi e aggiungi un nuovo segnalibro';

  @override
  String get searchInDocument => 'Cerca nel documento';

  @override
  String get documentIndex => 'Indice';

  @override
  String get documentSearchFieldLabel => 'Testo da cercare';

  @override
  String get documentSearchFieldHint => 'Parola o frase da trovare';

  @override
  String get documentSearchEmptyQuery => 'Inserisci il testo da cercare.';

  @override
  String get documentSearchResultsTitle => 'Risultati ricerca nel documento';

  @override
  String noDocumentSearchResults(String query) {
    return 'Nessun risultato trovato per $query.';
  }

  @override
  String documentSearchResultParagraph(int number) {
    return 'Paragrafo $number';
  }

  @override
  String get edit => 'Modifica';

  @override
  String get save => 'Salva';

  @override
  String get cancel => 'Annulla';

  @override
  String get settingsReadingEngine => 'Motore di lettura';

  @override
  String get settingsEdgeTtsQuality => 'Edge TTS (Alta qualità online)';

  @override
  String get settingsSystemVoices => 'Voci di sistema (VoiceOver / Google)';

  @override
  String get settingsNoSystemVoices => 'Nessuna voce di sistema disponibile.';

  @override
  String get settingsDefaultVoiceHint => 'Voce predefinita';

  @override
  String get settingsDefaultVoice => 'Predefinita';

  @override
  String get settingsVoiceSpeed => 'Velocità lettura: ';

  @override
  String get settingsVoicePitch => 'Tono: ';

  @override
  String get settingsVoiceSpeedLabel => 'Velocità lettura';

  @override
  String get settingsVoicePitchLabel => 'Tono';

  @override
  String get settingsTestVoice => 'Testa voce';

  @override
  String get settingsTestingVoice => 'Riproduzione in corso...';

  @override
  String get settingsVoiceTestText =>
      'Questo è un test della voce selezionata.';

  @override
  String settingsVoiceTestError(Object error) {
    return 'Errore test voce: $error';
  }

  @override
  String settingsVoiceSaveError(Object error) {
    return 'Errore salvataggio voce TTS: $error';
  }

  @override
  String get settingsUnsavedTitle => 'Modifiche non salvate';

  @override
  String get settingsUnsavedMessage =>
      'Vuoi salvare le modifiche prima di uscire dalle impostazioni?';

  @override
  String get settingsExitWithoutSaving => 'Esci senza salvare';

  @override
  String get settingsSystemLanguage => 'Lingua di sistema';

  @override
  String get settingsSystemVoice => 'Voce di sistema';

  @override
  String get settingsAutoBookmark => 'Segnalibro automatico';

  @override
  String get settingsDocumentBookmarkHint =>
      'Riprendi la lettura dei documenti dal punto interrotto.';

  @override
  String get manageDocumentBookmarks => 'Gestisci i segnalibri dei documenti';

  @override
  String get settingsLandscapeVideoHint =>
      'Mostra i video a schermo intero in orizzontale.';

  @override
  String get settingsPodcastMediaSpeedHint =>
      'Mostra il controllo della velocità per file multimediali.';

  @override
  String get settingsAutoBookmarkHint =>
      'Riprendi documenti, podcast, RaiPlay e audiodescrizioni dal punto interrotto.';

  @override
  String get settingsDocumentSliderStep => 'Intervallo slider documenti';

  @override
  String get settingsDocumentSliderStepHint =>
      'Regola di quanto avanza o arretra il cursore della posizione documento con il flick verso l’alto o verso il basso.';

  @override
  String get settingsReadingSleepTimer => 'Timer spegnimento lettura';

  @override
  String get settingsReadingSleepTimerOff => 'Disattivo';

  @override
  String settingsReadingSleepTimerMinutes(int minutes) {
    return '$minutes minuti';
  }

  @override
  String get settingsReadingSleepTimerHint =>
      'Ferma automaticamente la lettura del documento dopo il tempo scelto e salva il punto di arresto. Il conteggio riparte ogni volta che avvii la lettura di un documento.';

  @override
  String get documentReadingSleepTimerStopped =>
      'Timer di spegnimento: lettura interrotta e punto salvato.';

  @override
  String get settingsSeekStep => 'Intervallo indietro / avanti nei media';

  @override
  String get aiChatIntro =>
      'Sono l’intelligenza artificiale di Sonarpad. Come posso aiutarti?';

  @override
  String get meteoTitle => 'Meteo';

  @override
  String get weatherCity => 'Città';

  @override
  String get weatherCityHint => 'Esempio: Roma';

  @override
  String get weatherCityNotFound => 'Città non trovata';

  @override
  String get weatherSearchError => 'Errore durante la ricerca';

  @override
  String get weatherToday => 'Oggi';

  @override
  String get weatherCurrentSituation => 'Situazione attuale';

  @override
  String get weatherTomorrow => 'Domani';

  @override
  String get weatherChooseDay => 'Scegli il giorno';

  @override
  String get tvRecordingChooseDay => 'Scegli il giorno';

  @override
  String get weatherCurrentTemperature => 'Temperatura attuale';

  @override
  String get weatherMaxTemperature => 'Temperatura massima';

  @override
  String get weatherMinTemperature => 'Temperatura minima';

  @override
  String get weatherPrecipitation => 'Precipitazioni';

  @override
  String get weatherPrecipitationProbability => 'Probabilità di precipitazioni';

  @override
  String get weatherWind => 'Vento';

  @override
  String get weatherRelativeHumidity => 'Umidità relativa';

  @override
  String get settingsSecretCode => 'Codice Sonarpad per funzioni aggiuntive';

  @override
  String get settingsRequestCode => 'Richiedi codice all\'autore';

  @override
  String get settingsPasteCode => 'Incolla codice';

  @override
  String get settingsCancel => 'Annulla';

  @override
  String get settingsSend => 'Invia';

  @override
  String get settingsFillFieldsCode =>
      'Compila tutti i campi per richiedere il codice.';

  @override
  String get settingsName => 'Nome';

  @override
  String get settingsSurname => 'Cognome';

  @override
  String get settingsEmail => 'Email';

  @override
  String get settingsOperatingSystem => 'Sistema operativo';

  @override
  String settingsCodeRequestBody(
    String name,
    String surname,
    String email,
    String os,
  ) {
    return 'Nome: $name; Cognome: $surname; Email: $email; Sistema operativo: $os';
  }

  @override
  String get settingsNameOptional => 'Nome (opzionale)';

  @override
  String get settingsMessageOptional => 'Messaggio (opzionale)';

  @override
  String get settingsVerifyCodeAndSave => 'Verifica codice e salvataggio...';

  @override
  String get settingsViewSysLog => 'Visualizza log di sistema';

  @override
  String settingsMailOpenError(Object error) {
    return 'Errore apertura mail: $error';
  }

  @override
  String get ok => 'OK';

  @override
  String get yes => 'Si';

  @override
  String get no => 'No';

  @override
  String get invia => 'Invia';

  @override
  String get saveArticle => 'Salva l\'articolo';

  @override
  String get shareArticle => 'Condividi l\'articolo';

  @override
  String get shareArticleAsTxt => 'Condividi articolo come TXT';

  @override
  String get articleSavedSuccess => 'Articolo salvato nei Documenti';

  @override
  String get annulla => 'Annulla';

  @override
  String get compilaTuttiICampiPerRichiedereIlCodice =>
      'Compila tutti i campi per richiedere il codice.';

  @override
  String get selectFolder => 'Seleziona cartella';

  @override
  String get shareOriginalFile => 'Condividi file originale';

  @override
  String get exportDocument => 'Esporta documento';

  @override
  String get exportFolderZip => 'Esporta cartella come ZIP';

  @override
  String get exportFormatPrompt =>
      'In quale formato desideri esportare il documento?';

  @override
  String get textFormat => 'Testo (.txt)';

  @override
  String get pdfFormat => 'PDF (.pdf)';

  @override
  String get docxFormat => 'DOCX (.docx)';

  @override
  String get epubFormat => 'EPUB (.epub)';

  @override
  String get exportError => 'Errore esportazione';

  @override
  String get newFolder => 'Nuova cartella';

  @override
  String get folderNameHint => 'Nome cartella';

  @override
  String get create => 'Crea';

  @override
  String get createNewFolder => 'Crea nuova cartella';

  @override
  String get importExternalSources => 'Importa da fonti esterne';

  @override
  String get importExternalSourcesTitle => 'Fonti esterne';

  @override
  String get importFromDropbox => 'Importa documenti da Dropbox';

  @override
  String get importFromProjectGutenberg => 'Importa da Project Gutenberg';

  @override
  String get projectGutenbergImportUnavailable =>
      'L\'importazione da Project Gutenberg non è ancora disponibile.';

  @override
  String get importFromInternetArchive => 'Importa da Internet Archive';

  @override
  String get internetArchiveTitle => 'Internet Archive';

  @override
  String get internetArchiveSearchLabel => 'Cerca audio';

  @override
  String get internetArchiveSourceLabel => 'Fonte';

  @override
  String get internetArchiveOldTimeRadio => 'Old Time Radio';

  @override
  String get internetArchiveSpeeches => 'Discorsi storici';

  @override
  String get internetArchiveLiveMusic => 'Live Music Archive';

  @override
  String get internetArchiveNoItemsFound => 'Nessun elemento audio trovato.';

  @override
  String get saveAudioInDocuments => 'Salva audio nei Documenti';

  @override
  String get audioSavedInDocuments => 'Audio salvato nei Documenti.';

  @override
  String get noAudioTracksAvailable => 'Nessuna traccia audio disponibile.';

  @override
  String get importFromLibriVox => 'Importa da LibriVox';

  @override
  String get gutenbergSearchLabel => 'Cerca libro o autore';

  @override
  String get sourceLanguageLabel => 'Lingua';

  @override
  String get noGutenbergBooksFound => 'Nessun libro trovato.';

  @override
  String get loadMore => 'Carica altri';

  @override
  String sourceLanguageValue(String language) {
    return 'Lingua: $language';
  }

  @override
  String get gutenbergImportAndRead => 'Importa e leggi';

  @override
  String get gutenbergImporting => 'Importazione...';

  @override
  String get librivoxSearchLabel => 'Cerca audiolibro';

  @override
  String get noLibrivoxAudiobooksFound => 'Nessun audiolibro trovato.';

  @override
  String get librivoxAudiobookSaved => 'Audiolibro salvato nei Documenti.';

  @override
  String get librivoxSaveAudiobook => 'Salva audiolibro nei Documenti';

  @override
  String get librivoxSaving => 'Salvataggio...';

  @override
  String get librivoxNoAudioTracks => 'Nessuna traccia audio disponibile.';

  @override
  String get librivoxNotTextExportable =>
      'Gli audiolibri LibriVox non sono esportabili come testo.';

  @override
  String sourceDurationValue(String duration) {
    return 'Durata: $duration';
  }

  @override
  String get importFromPoetryDb => 'Importa da PoetryDB';

  @override
  String get poetryDbSearchLabel => 'Cerca poesia';

  @override
  String get poetryDbSearchBy => 'Cerca per';

  @override
  String get poetryDbSearchByTitle => 'Titolo';

  @override
  String get poetryDbSearchByAuthor => 'Autore';

  @override
  String get poetryDbNoPoemsFound => 'Nessuna poesia trovata.';

  @override
  String poetryDbLineCount(int count) {
    return '$count versi';
  }

  @override
  String get moveDocument => 'Sposta documento';

  @override
  String get documentMoved => 'Spostato correttamente';

  @override
  String get outOfFolder => 'Fuori dalla cartella';

  @override
  String get moveToAnotherFolder => 'Sposta in un\'altra cartella...';

  @override
  String get ttsError => 'Errore sintesi vocale';

  @override
  String get editParagraph => 'Modifica paragrafo';

  @override
  String get editParagraphTextField =>
      'Campo di testo per la modifica del paragrafo';

  @override
  String get editParagraphHint => 'Modifica il testo del paragrafo';

  @override
  String get applyAndSave => 'Applica e salva';

  @override
  String get textEditedAndSaved =>
      'Testo modificato e salvato nel documento corrente.';

  @override
  String get saveError => 'Errore durante il salvataggio';

  @override
  String get docSavedInLibrary => 'Documento salvato nella libreria';

  @override
  String get saveInLibrary => 'Salva nella libreria';

  @override
  String get documentTextLabel => 'Testo documento';

  @override
  String get modifiedInSonarpad => 'Modificato in Sonarpad';

  @override
  String get noTextAvailableForDocument =>
      'Nessun testo disponibile per questo documento.';

  @override
  String bookmarkSet(int index) {
    return 'Segnalibro impostato al paragrafo $index.';
  }

  @override
  String get bookmarkRemoved => 'Segnalibro rimosso.';

  @override
  String get docEmpty => 'Il documento è vuoto';

  @override
  String get docSavedSuccessfully => 'Documento salvato correttamente.';

  @override
  String get writeDocument => 'Scrivi documento';

  @override
  String get documentTitleOptional => 'Titolo (opzionale)';

  @override
  String get documentTitleHint => 'Esempio: lista della spesa';

  @override
  String get documentTextField => 'Testo del documento';

  @override
  String get documentTextHint => 'Inizia a scrivere qui...';

  @override
  String get newDocumentDefaultName => 'Nuovo_Documento';

  @override
  String get saving => 'Salvataggio...';

  @override
  String get saveDocument => 'Salva documento';

  @override
  String get addRssSource => 'Aggiungi sorgente RSS';

  @override
  String get add => 'Aggiungi';

  @override
  String get errorPrefix => 'Errore';

  @override
  String versionBuild(String version, String buildNumber) {
    return 'Versione $version (Build $buildNumber)';
  }

  @override
  String get whatIsNew => 'Novità';

  @override
  String whatIsNewInVersion(String version) {
    return 'Novità della versione $version';
  }

  @override
  String changelogLoadError(Object error) {
    return 'Errore caricamento novità: $error';
  }

  @override
  String get visitSonarpadSite => 'Visita il sito di Sonarpad';

  @override
  String visitSonarpadSiteWithUrl(String url) {
    return 'Visita il sito di Sonarpad: $url';
  }

  @override
  String get nowPlaying => 'In riproduzione';

  @override
  String openImportedDocument(String name) {
    return 'Vuoi aprire «$name»?';
  }

  @override
  String get fileImported => 'File importato';

  @override
  String importZipError(Object error) {
    return 'Errore importazione zip: $error';
  }

  @override
  String get dropboxLoginPrompt =>
      'Accedi a Dropbox per importare i tuoi documenti.';

  @override
  String get loginToDropbox => 'Accedi a Dropbox';

  @override
  String get logoutFromDropbox => 'Disconnetti';

  @override
  String get dropboxLoginFailed => 'Accesso fallito o annullato';

  @override
  String dropboxLoadFolderError(Object error) {
    return 'Errore caricamento cartella: $error';
  }

  @override
  String dropboxImportError(Object error) {
    return 'Errore importazione: $error';
  }

  @override
  String get retry => 'Riprova';

  @override
  String get goBack => '.. Torna indietro';

  @override
  String get noSupportedFilesInFolder =>
      'Nessun file supportato in questa cartella.';

  @override
  String get articleNotFound => 'Articolo non trovato.';

  @override
  String get errorOpening => 'Errore durante l\'apertura';

  @override
  String get recentSearches => 'Ricerche recenti';

  @override
  String get recentArticles => 'Articoli recenti';

  @override
  String get clearHistory => 'Cancella cronologia';

  @override
  String get confirmClearHistory =>
      'Vuoi davvero cancellare tutte le ricerche recenti?';

  @override
  String get clear => 'Cancella';

  @override
  String get noRecentSearches => 'Nessuna ricerca recente.';

  @override
  String get logCopiedToClipboard => 'Log copiato negli appunti';

  @override
  String get logCleared => 'Log svuotato';

  @override
  String get parafarmacoDetailReadyAnnouncement =>
      'Scheda prodotto caricata. Scorri verso destra per scegliere le sezioni.';

  @override
  String get systemLog => 'Log di sistema';

  @override
  String get clearSystemLog => 'Svuota log';

  @override
  String get copySystemLog => 'Copia log';

  @override
  String get sendLogToDeveloper => 'Invia segnalazione';

  @override
  String get developerLogNameOptional => 'Nome (facoltativo)';

  @override
  String get developerLogSend => 'Invia';

  @override
  String get developerLogSending => 'Invio della segnalazione...';

  @override
  String get developerLogSent => 'Segnalazione inviata allo sviluppatore.';

  @override
  String get developerLogSendFailed =>
      'Impossibile inviare la segnalazione. Riprova più tardi.';

  @override
  String get donateWithPaypal => 'Dona con PayPal';

  @override
  String get bankTransferTitle => 'Bonifico bancario';

  @override
  String get enableVideo => 'Attiva video';

  @override
  String get calendar => 'Calendario';

  @override
  String get calendarHint =>
      'Apri il calendario con santi, festività e promemoria';

  @override
  String get saintOfTheDay => 'Santo del giorno';

  @override
  String get quoteOfTheDay => 'Citazione del giorno';

  @override
  String get reminders => 'Promemoria';

  @override
  String get addReminder => 'Aggiungi promemoria';

  @override
  String get removeReminder => 'Rimuovi promemoria';

  @override
  String get noReminders => 'Nessun promemoria';

  @override
  String get writeReminder => 'Scrivi qui il tuo promemoria...';

  @override
  String get saveReminder => 'Salva';

  @override
  String get cancelReminder => 'Annulla';

  @override
  String get backToToday => 'Torna a oggi';

  @override
  String get calendarToday => 'Oggi';

  @override
  String get calendarTomorrow => 'Domani';

  @override
  String get calendarYesterday => 'Ieri';

  @override
  String get share => 'Condividi';

  @override
  String get shareCalendarDayOptions => 'Opzioni di condivisione';

  @override
  String get shareCalendarDayOnly => 'Condividi solo il giorno';

  @override
  String get shareCalendarDayWithReminder => 'Condividi giorno e promemoria';

  @override
  String get listenToAll => 'Ascolta tutto';

  @override
  String reminderSaved(int count) {
    return '$count promemoria';
  }

  @override
  String get audiodescriptionTitle => 'Audiodescrizioni Rai';

  @override
  String get audiodescriptionRecent => 'Recenti';

  @override
  String get audiodescriptionAll => 'Tutte le audiodescrizioni';

  @override
  String get audiodescriptionFilm => 'Film';

  @override
  String get audiodescriptionSearch => 'Cerca audiodescrizioni Rai';

  @override
  String get audiodescriptionLoading => 'Caricamento in corso...';

  @override
  String get audiodescriptionError => 'Errore nel caricamento del catalogo';

  @override
  String get audiodescriptionEmpty => 'Nessun elemento trovato';

  @override
  String get radio => 'Radio';

  @override
  String get radioHint =>
      'Cerca stazioni radio, ascolta streaming e gestisci le preferite';

  @override
  String get radioTitle => 'Radio da tutto il mondo';

  @override
  String get radioFavoritesButton => 'Radio preferite';

  @override
  String get radioNoFavorites => 'Nessuna radio preferita.';

  @override
  String get radioSearchText => 'Cerca radio';

  @override
  String get radioSearchHint => 'Nome della stazione o città...';

  @override
  String get radioLanguage => 'Lingua';

  @override
  String get radioBrowseBy => 'Sfoglia per';

  @override
  String get radioBrowseByLanguage => 'Sfoglia per lingua';

  @override
  String get radioBrowseByCountry => 'Sfoglia per nazione';

  @override
  String get radioCountry => 'Nazione';

  @override
  String get radioGenre => 'Genere';

  @override
  String get radioActiveFilters => 'Filtri attivi';

  @override
  String get radioResetFilters => 'Reimposta filtri';

  @override
  String get radioFiltersReset => 'Filtri reimpostati.';

  @override
  String get radioCity => 'Città';

  @override
  String get radioSearch => 'Ricerca';

  @override
  String get radioSearching => 'Caricamento radio...';

  @override
  String get radioSearchResults => 'Risultati radio';

  @override
  String get radioNoResults => 'Nessuna radio trovata.';

  @override
  String radioResultsFound(int count) {
    return 'Trovate $count radio';
  }

  @override
  String radioSearchError(Object error) {
    return 'Errore ricerca radio: $error';
  }

  @override
  String radioNowPlaying(String name) {
    return 'Riproduco $name';
  }

  @override
  String radioPlayError(Object error) {
    return 'Errore streaming radio: $error';
  }

  @override
  String get radioAddFavorite => 'Aggiungi ai preferiti';

  @override
  String get radioRemoveFavorite => 'Rimuovi dai preferiti';

  @override
  String radioFavoriteAdded(String name) {
    return '$name aggiunta ai preferiti.';
  }

  @override
  String radioFavoriteRemoved(String name) {
    return '$name rimossa dai preferiti.';
  }

  @override
  String get tvSearchFieldLabel => 'Cerca canali TV';

  @override
  String get tvSearchFieldHint => 'Nome del canale...';

  @override
  String get tvSearchButton => 'Cerca';

  @override
  String get tvSearchResults => 'Risultati canali TV';

  @override
  String get tvSearchEmptyQuery =>
      'Inserisci il nome di un canale TV da cercare.';

  @override
  String tvSearchNoResults(String query) {
    return 'Nessun canale TV trovato per $query.';
  }

  @override
  String get tvOpenChannelHint => 'Tocca per riprodurre il canale TV';

  @override
  String tvNowOnAir(String title) {
    return 'Ora in onda: $title';
  }

  @override
  String get radioAddCommunity => 'Aggiungi radio alla comunità Sonarpad';

  @override
  String get radioAddName => 'Nome radio';

  @override
  String get radioAddUrl => 'Indirizzo streaming';

  @override
  String get radioAddSubmit => 'Verifica e aggiungi';

  @override
  String get radioAddMissingFields =>
      'Inserisci nome radio e indirizzo streaming.';

  @override
  String get radioCommunityAdded =>
      'Radio aggiunta correttamente alla comunità Sonarpad.';

  @override
  String radioCommunityAddError(Object error) {
    return 'Errore durante l\'aggiunta della radio: $error';
  }

  @override
  String get radioPlay => 'Riproduci';

  @override
  String get tvPreviousChannel => 'Canale precedente';

  @override
  String get tvNextChannel => 'Canale successivo';

  @override
  String get tvPlayLive => 'Riproduci diretta';

  @override
  String get playAndRecord => 'Riproduci e registra';

  @override
  String get startRecording => 'Avvia registrazione';

  @override
  String get pauseRecording => 'Pausa registrazione';

  @override
  String get resumeRecording => 'Riprendi registrazione';

  @override
  String get stopRecording => 'Ferma registrazione';

  @override
  String get recordings => 'Registrazioni';

  @override
  String get recordingInProgressStatus => 'Registrazione in corso';

  @override
  String get scheduledRecordingInProgressStatus =>
      'Registrazione programmata in corso';

  @override
  String scheduledRecordingPendingStatus(Object dateTime) {
    return 'Programmata per $dateTime';
  }

  @override
  String recordingCannotOpenBeforeScheduledStart(Object dateTime) {
    return 'La registrazione non è ancora iniziata. Inizierà il $dateTime.';
  }

  @override
  String get recordingCannotOpenWhileInProgress =>
      'Non è possibile aprire questa registrazione perché la registrazione è ancora in corso.';

  @override
  String get blindLibrarySearchCatalog => 'Cerca nel catalogo';

  @override
  String get selectRecordings => 'Seleziona registrazioni';

  @override
  String get selectAll => 'Seleziona tutto';

  @override
  String get deselectAll => 'Deseleziona tutto';

  @override
  String selectionActionCount(String action, int count) {
    return '$action ($count)';
  }

  @override
  String deleteRecordingsConfirmation(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Vuoi eliminare definitivamente $count registrazioni?',
      one: 'Vuoi eliminare definitivamente una registrazione?',
    );
    return '$_temp0';
  }

  @override
  String get recordingDeleted => 'Registrazione eliminata.';

  @override
  String get recordingsDeleted => 'Registrazioni eliminate.';

  @override
  String get noRecordings => 'Nessuna registrazione.';

  @override
  String get recordingStarted => 'Registrazione avviata.';

  @override
  String recordingSaved(Object path) {
    return 'Registrazione salvata: $path';
  }

  @override
  String recordingError(Object error) {
    return 'Errore registrazione: $error';
  }

  @override
  String get routeTitle => 'Percorsi';

  @override
  String get routeFrom => 'Partenza';

  @override
  String get routeTo => 'Destinazione';

  @override
  String get routeCountry => 'Paese';

  @override
  String get routeCountryItaly => 'Italia';

  @override
  String get routeCountryFrance => 'Francia';

  @override
  String get routeCountrySpain => 'Spagna';

  @override
  String get routeCountryCzechRepublic => 'Repubblica Ceca';

  @override
  String get routeVehicle => 'Mezzo di trasporto';

  @override
  String get routeType => 'Tipo';

  @override
  String get routeIncludeMunicipalities => 'Includi comuni attraversati';

  @override
  String get routeWalking => 'A piedi';

  @override
  String get routeCycling => 'In bicicletta';

  @override
  String get routeDriving => 'In auto';

  @override
  String get routeWheelchair => 'In sedia a rotelle';

  @override
  String get routeFastest => 'Più veloce';

  @override
  String get routeShortest => 'Più corto';

  @override
  String get routeCalculate => 'Calcola percorso';

  @override
  String get routeCalculating => 'Calcolo in corso...';

  @override
  String get routeChooseFrom => 'Scegli il punto di partenza';

  @override
  String get routeChooseTo => 'Scegli la destinazione';

  @override
  String get routeCancel => 'Annulla';

  @override
  String get routeErrorMissingFields =>
      'Inserisci punto di partenza e destinazione';

  @override
  String get routeErrorFromNotFound =>
      'Nessun risultato trovato per l\'indirizzo di partenza';

  @override
  String get routeErrorToNotFound =>
      'Nessun risultato trovato per l\'indirizzo di arrivo';

  @override
  String get routeResultsTitle => 'Percorsi disponibili';

  @override
  String get routeDistance => 'Distanza';

  @override
  String get routeDuration => 'Durata';

  @override
  String get routeNavigation => 'Dettagli navigazione';

  @override
  String get routeStartMunicipality => 'Comune di partenza';

  @override
  String get routeEnterMunicipality => 'Entri nel comune di';

  @override
  String routeError(Object error) {
    return 'Errore: $error';
  }

  @override
  String get radioLanguageIt => 'Italiano';

  @override
  String get radioLanguageEn => 'Inglese';

  @override
  String get radioLanguageDe => 'Tedesco';

  @override
  String get radioLanguageCountryCh => 'Svizzera';

  @override
  String get radioLanguageEs => 'Spagnolo';

  @override
  String get radioLanguagePt => 'Portoghese';

  @override
  String get radioLanguageSv => 'Svedese';

  @override
  String get radioLanguageVi => 'Vietnamita';

  @override
  String get radioLanguageCs => 'Ceco';

  @override
  String get radioLanguagePl => 'Polacco';

  @override
  String get radioLanguageFr => 'Francese';

  @override
  String get radioLanguageSr => 'Serbo';

  @override
  String get radioLanguageUk => 'Ucraino';

  @override
  String get radioLanguageHi => 'Hindi';

  @override
  String get radioLanguageLt => 'Lituano';

  @override
  String get radioLanguageRu => 'Russo';

  @override
  String get radioLanguageZh => 'Cinese';

  @override
  String get radioCountryOptionIt => 'Italia';

  @override
  String get radioCountryOptionUs => 'Stati Uniti';

  @override
  String get radioCountryOptionGb => 'Regno Unito';

  @override
  String get radioCountryOptionFr => 'Francia';

  @override
  String get radioCountryOptionEs => 'Spagna';

  @override
  String get radioCountryOptionDe => 'Germania';

  @override
  String get radioCountryOptionCh => 'Svizzera';

  @override
  String get radioCountryOptionAt => 'Austria';

  @override
  String get radioCountryOptionBe => 'Belgio';

  @override
  String get radioCountryOptionNl => 'Paesi Bassi';

  @override
  String get radioCountryOptionPt => 'Portogallo';

  @override
  String get radioCountryOptionBr => 'Brasile';

  @override
  String get radioCountryOptionAr => 'Argentina';

  @override
  String get radioCountryOptionMx => 'Messico';

  @override
  String get radioCountryOptionCa => 'Canada';

  @override
  String get radioCountryOptionAu => 'Australia';

  @override
  String get radioCountryOptionIe => 'Irlanda';

  @override
  String get radioCountryOptionSe => 'Svezia';

  @override
  String get radioCountryOptionPl => 'Polonia';

  @override
  String get radioCountryOptionJp => 'Giappone';

  @override
  String get radioGenreOptionAll => 'Tutti i generi';

  @override
  String get radioGenreOptionNews => 'Notizie';

  @override
  String get radioGenreOptionMusic => 'Musica';

  @override
  String get radioGenreOptionSport => 'Sport';

  @override
  String get radioGenreOptionTalk => 'Talk e approfondimenti';

  @override
  String get radioGenreOptionPop => 'Pop';

  @override
  String get radioGenreOptionRock => 'Rock';

  @override
  String get radioGenreOptionClassical => 'Classica';

  @override
  String get radioGenreOptionJazz => 'Jazz';

  @override
  String get radioGenreOptionDance => 'Dance';

  @override
  String get radioGenreOptionBlues => 'Blues';

  @override
  String get radioGenreOptionCountry => 'Country';

  @override
  String get radioGenreOptionHiphop => 'Hip hop';

  @override
  String get radioGenreOptionElectronic => 'Elettronica';

  @override
  String get radioGenreOptionLatin => 'Latina';

  @override
  String get radioGenreOptionReggae => 'Reggae';

  @override
  String get radioGenreOptionMetal => 'Metal';

  @override
  String get radioGenreOptionFolk => 'Folk';

  @override
  String get radioGenreOptionReligion => 'Religione';

  @override
  String get radioGenreOptionLocal => 'Locale';

  @override
  String get radioGenreOptionCulture => 'Cultura';

  @override
  String get radioGenreOptionOldies => 'Anni 70 / 80 / 90';

  @override
  String get radioGenreOptionKids => 'Bambini';

  @override
  String get radioGenreOptionAmbient => 'Ambient';

  @override
  String get radioCommunityLanguageItalian => 'Italiano';

  @override
  String get radioCommunityLanguageEnglish => 'Inglese';

  @override
  String get radioCommunityLanguageSpanish => 'Spagnolo';

  @override
  String get radioCommunityLanguageFrench => 'Francese';

  @override
  String get radioCommunityLanguageGerman => 'Tedesco';

  @override
  String get radioCommunityLanguagePortuguese => 'Portoghese';

  @override
  String get radioCommunityLanguageSwedish => 'Svedese';

  @override
  String get radioCommunityLanguageVietnamese => 'Vietnamita';

  @override
  String get radioCommunityLanguageCzech => 'Ceco';

  @override
  String get radioCommunityLanguagePolish => 'Polacco';

  @override
  String get radioCommunityLanguageSerbian => 'Serbo';

  @override
  String get radioCommunityLanguageUkrainian => 'Ucraino';

  @override
  String get radioCommunityLanguageLithuanian => 'Lituano';

  @override
  String get radioCommunityLanguageRussian => 'Russo';

  @override
  String get radioCommunityLanguageChinese => 'Cinese';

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
    return '${hours}h ${minutes}m';
  }

  @override
  String get cinemaTitle => 'Film al cinema';

  @override
  String get cinemaNoMovies => 'Nessun film trovato al momento.';

  @override
  String get cinemaError => 'Errore durante il caricamento dei film.';

  @override
  String cinemaReleased(String date) {
    return 'Uscito il: $date';
  }

  @override
  String get cinemaOverviewLabel => 'Trama:';

  @override
  String get cinemaUpcomingReleases => 'Prossime uscite';

  @override
  String cinemaWillRelease(String date) {
    return 'Uscirà il: $date';
  }

  @override
  String get cinemaOpenTrailer => 'Apri trailer';

  @override
  String get concertsArtist => 'Artista, squadra o evento';

  @override
  String get concertsAllCities =>
      'Lascia vuoto per tutte le città del catalogo';

  @override
  String get concertsDates => 'Filtra per date';

  @override
  String get concertsFrom => 'Dal giorno';

  @override
  String get concertsTo => 'Al giorno';

  @override
  String get concertsDay => 'Giorno';

  @override
  String get concertsMonth => 'Mese';

  @override
  String get concertsYear => 'Anno';

  @override
  String get concertsQueryRequired =>
      'Per cercare tutti gli eventi di questo catalogo, inserisci una città o il nome di un evento. In alternativa, scegli una categoria.';

  @override
  String get concertsCategory => 'Categoria';

  @override
  String get concertsAllEvents => 'Tutti gli eventi';

  @override
  String get concertsTitle => 'Ricerca concerti ed eventi';

  @override
  String get concertsSearchHint => 'Inserisci una città (es. Milano, Roma)';

  @override
  String get concertsSearchLabel => 'Cerca concerti per città';

  @override
  String get concertsSearchTooltip => 'Cerca';

  @override
  String get concertsInitialText =>
      'La nazione seleziona il catalogo locale Eventim/TicketOne, che può includere eventi esteri. Per acquistare prosegui sul sito del venditore; può essere richiesto un account.';

  @override
  String get concertsEmpty => 'Nessun concerto per questi filtri.';

  @override
  String get concertsVenue => 'Luogo del concerto:';

  @override
  String get concertsBuyTickets => 'Apri sul sito del venditore';

  @override
  String get podcastPlayedEpisodes => 'Episodi ascoltati';

  @override
  String get podcastSelectDate => 'Seleziona data';

  @override
  String get podcastNoDatesAvailable =>
      'Nessuna data disponibile per questi episodi.';

  @override
  String get podcastChapters => 'Capitoli';

  @override
  String get podcastChaptersUnavailable =>
      'Capitoli non disponibili per questo episodio.';

  @override
  String get podcastUnplayed => 'Episodi non ascoltati';

  @override
  String get routeReadAction => 'Leggi percorso';

  @override
  String get routeSaveAction => 'Salva nei documenti';

  @override
  String get routeOpenAction => 'Apri percorso';

  @override
  String get routeAppleMapsAction => 'Mappe';

  @override
  String get routeGoogleMapsAction => 'Google Maps';

  @override
  String get routeOpenError => 'Impossibile aprire il navigatore.';

  @override
  String get routeSaveSuccess => 'Percorso salvato nei documenti';

  @override
  String get deleteItem => 'Elimina';

  @override
  String get audiobookMp3Format => 'Audiolibro MP3 (.mp3)';

  @override
  String get audiobookM4bFormat => 'Audiolibro M4B (.m4b)';

  @override
  String get exportCompleteTitle => 'Esportazione completata';

  @override
  String get exportCompleteMessage =>
      'Il file è stato creato correttamente. Vuoi salvarlo in Sonarpad o condividerlo?';

  @override
  String get saveInSonarpad => 'Salva in Sonarpad';

  @override
  String get exportSavedInSonarpad => 'File salvato nei Documenti di Sonarpad.';

  @override
  String get audiobookResumeTitle => 'Creazione audiolibro interrotta';

  @override
  String audiobookResumeMessage(int percent) {
    return 'È già stato generato il $percent% dell’audio. Vuoi riprendere con le impostazioni originali?';
  }

  @override
  String get audiobookRestart => 'Ricomincia dall’inizio';

  @override
  String get audiobookAnnouncement => 'Annuncio all\'inizio di ogni parte';

  @override
  String get audiobookAnnouncementNone => 'Nessun annuncio';

  @override
  String get audiobookAnnouncementTitle => 'Titolo del libro';

  @override
  String get audiobookAnnouncementTitleNumber =>
      'Titolo del libro + numero della parte';

  @override
  String get audiobookAnnouncementFileName => 'Nome del file';

  @override
  String get audiobookAnnouncementFileNameNumber =>
      'Nome del file + numero della parte';

  @override
  String audiobookAnnouncePart(String label, int number) {
    return '$label, parte $number';
  }

  @override
  String get audiobookSplit => 'Dividi audiolibro';

  @override
  String audiobookPartCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count parti',
      one: '1 parte',
      zero: 'Nessuna divisione',
    );
    return '$_temp0';
  }

  @override
  String get audiobookPartsReady =>
      'Puoi salvare o condividere tutte le parti dell’audiolibro insieme.';

  @override
  String get audiobookExportProgressTitle => 'Creazione audiolibro';

  @override
  String get audiobookExportPreparing => 'Preparazione dell’audiolibro...';

  @override
  String get audiobookExportGeneratingAudio => 'Generazione audio';

  @override
  String get audiobookExportConvertingAudio =>
      'Conversione finale del file audio...';

  @override
  String get audiobookExportFinalizing => 'Finalizzazione...';

  @override
  String get routeRecentRoutes => 'Percorsi recenti';

  @override
  String get routeRecentRoutesEmpty => 'Nessun percorso recente';

  @override
  String routeNavigationFromTo(Object from, Object to, Object date) {
    return 'Dettagli navigazione da $from a $to - $date';
  }

  @override
  String get sortPodcastsAlphabetically => 'Ordina podcast alfabeticamente';

  @override
  String get sortRadioFavoritesAlphabetically =>
      'Ordina preferite alfabeticamente';

  @override
  String get podcastsSortedAlphabetically =>
      'Podcast ordinati alfabeticamente.';

  @override
  String get radioFavoritesSortedAlphabetically =>
      'Radio preferite ordinate alfabeticamente.';

  @override
  String get settingsIncludeFootnotesInText =>
      'Includi le note a piè di pagina nel testo';

  @override
  String get settingsIncludeFootnotesInTextHint =>
      'Per gli EPUB supportati, mostra il testo della nota subito dopo il paragrafo che la richiama.';

  @override
  String get documentFootnoteLabel => 'Nota a piè di pagina';

  @override
  String get settingsMultipleDocumentBookmarks =>
      'Permetti segnalibri multipli nei documenti';

  @override
  String get settingsMultipleDocumentBookmarksHint =>
      'Se disattivato, resta un solo segnalibro per documento. Se attivato, puoi salvare più segnalibri nello stesso documento.';

  @override
  String get documentGoToBookmarkAction => 'Vai al segnalibro';

  @override
  String get documentChooseBookmarkTitle => 'Scegli segnalibro';

  @override
  String get documentDeleteBookmarkAction => 'Elimina segnalibro';

  @override
  String get documentKeepBookmarkTitle => 'Quale segnalibro vuoi mantenere?';

  @override
  String get documentKeepBookmarkMessage =>
      'I segnalibri multipli sono disattivati. Scegli un segnalibro da mantenere: gli altri verranno eliminati.';

  @override
  String documentBookmarkChoiceLabel(int order, int paragraph) {
    return 'Segnalibro $order, paragrafo $paragraph';
  }

  @override
  String documentBookmarkChoiceLabelWithPreview(
    int order,
    int paragraph,
    String preview,
  ) {
    return 'Segnalibro $order, paragrafo $paragraph. $preview';
  }

  @override
  String get settingsSonarTubePlayerActions =>
      'Pulsanti e comportamento di SonarTube';

  @override
  String get settingsSonarTubeAutoplay => 'Riproduzione automatica';

  @override
  String get settingsSonarTubeAutoplayHint =>
      'Quando un video o brano termina, SonarTube passa automaticamente al successivo, se disponibile.';

  @override
  String get settingsVideoLandscapeFullscreen =>
      'Video orizzontale a schermo intero';

  @override
  String get settingsVideoLandscapeFullscreenHint =>
      'Quando attivi il video, viene mostrato a schermo intero in orizzontale. Le radio solo audio non cambiano.';

  @override
  String get settingsPodcastCacheTitle => 'Cache podcast';

  @override
  String get settingsPodcastCacheHint =>
      'Rimuove solo i file temporanei dei podcast. Abbonamenti, cronologia e audio importati restano intatti.';

  @override
  String settingsPodcastCacheSize(String size) {
    return 'Spazio usato: $size';
  }

  @override
  String get clearPodcastCache => 'Svuota cache podcast';

  @override
  String get confirmClearPodcastCacheTitle => 'Svuotare la cache podcast?';

  @override
  String get confirmClearPodcastCacheMessage =>
      'I file temporanei dei podcast verranno eliminati. Gli abbonamenti e la cronologia degli episodi resteranno invariati.';

  @override
  String podcastCacheCleared(String size) {
    return 'Cache podcast svuotata: liberati $size.';
  }

  @override
  String get podcastCacheEmpty => 'La cache podcast è già vuota.';

  @override
  String get pharmacyFeatureTitle => 'Farmaci, parafarmaci e integratori';

  @override
  String get pharmacyProductsSectionTitle => 'Parafarmaci e integratori';

  @override
  String get pharmacyProductsLoadingTitle =>
      'Ricerca parafarmaci e integratori in corso...';

  @override
  String get pharmacyProductsErrorTitle =>
      'Errore nella ricerca parafarmaci e integratori';

  @override
  String get pharmacyProductsNoResultsTitle =>
      'Nessun parafarmaco o integratore trovato';

  @override
  String get mediaCutterTitle => 'Taglia file media';

  @override
  String get mediaCutterInstruction1 =>
      'Carica un file audio o video, poi riproducilo e vai al punto in cui vuoi fare il taglio.';

  @override
  String get mediaCutterInstruction2 =>
      'Metti in pausa, premi Dividi, poi nella sezione Parti da salvare elimina le parti che non vuoi e premi Salva.';

  @override
  String get mediaCutterOpenFile => 'Apri file media';

  @override
  String mediaCutterSelectedFile(String fileName) {
    return 'File selezionato: $fileName';
  }

  @override
  String get mediaCutterPosition => 'Posizione di taglio';

  @override
  String get mediaCutterPositionHint =>
      'Scorri avanti o indietro di un secondo alla volta.';

  @override
  String get mediaCutterHideVideoPreview => 'Nascondi video';

  @override
  String get mediaCutterVideoRotation => 'Rotazione video';

  @override
  String get mediaCutterVideoRotationNone => 'Nessuna rotazione';

  @override
  String get mediaCutterVideoRotationRight => 'Ruota a destra';

  @override
  String get mediaCutterVideoRotationLeft => 'Ruota a sinistra';

  @override
  String get mediaCutterVideoRotationUpsideDown => 'Ruota di 180 gradi';

  @override
  String get mediaCutterVideoPreview => 'Anteprima video';

  @override
  String get mediaCutterSplit => 'Dividi';

  @override
  String get mediaCutterPartsTitle => 'Parti da salvare';

  @override
  String get mediaCutterPartsHint =>
      'Tocca una parte per ascoltarla. Le parti eliminate scompaiono dall’elenco, vengono saltate durante la riproduzione e non saranno salvate. Gli effetti vengono applicati all\'intera parte soltanto una volta salvato il media.';

  @override
  String mediaCutterPartLabel(int index) {
    return 'Parte $index';
  }

  @override
  String mediaCutterPartRange(String start, String end) {
    return 'Da $start a $end';
  }

  @override
  String get mediaCutterSave => 'Salva';

  @override
  String get mediaCutterReady => 'Pronto.';

  @override
  String get mediaCutterUnsavedExitTitle => 'File non salvato';

  @override
  String get mediaCutterUnsavedExitMessage =>
      'Il file non e stato salvato. Sei sicuro di voler uscire?';

  @override
  String get mediaCutterNoFile => 'Apri prima un file media.';

  @override
  String get mediaCutterInvalidSplitPoint =>
      'Scegli un punto interno al file, non l’inizio o la fine.';

  @override
  String get mediaCutterSplitAlreadyExists =>
      'In questo punto c’è già una divisione.';

  @override
  String mediaCutterSplitAdded(String position) {
    return 'Divisione aggiunta a $position.';
  }

  @override
  String get mediaCutterSaving => 'Elaborazione in corso...';

  @override
  String mediaCutterSaved(String fileName) {
    return 'File salvato: $fileName';
  }

  @override
  String mediaCutterLoadFailed(Object error) {
    return 'Impossibile aprire il file: $error';
  }

  @override
  String mediaCutterSaveFailed(Object error) {
    return 'Salvataggio non riuscito: $error';
  }

  @override
  String get mediaCutterNoPartsToSave => 'Lascia almeno una parte da salvare.';

  @override
  String get mediaCutterRestoreDeletedPart => 'Ripristina parte eliminata';

  @override
  String get mediaCutterNoDeletedParts =>
      'Non ci sono parti eliminate da ripristinare.';

  @override
  String get mediaCutterPartDeleteAction => 'Elimina';

  @override
  String get mediaCutterPartTapHint =>
      'Tocca due volte per ascoltare questa parte. Usa le azioni Modifica parte, Elimina o Regola effetti.';

  @override
  String mediaCutterPartDeleted(String start, String end) {
    return 'Parte eliminata da $start a $end.';
  }

  @override
  String mediaCutterPartRestored(String start, String end) {
    return 'Parte ripristinata da $start a $end.';
  }

  @override
  String get mediaCutterPartEffectsAction => 'Regola effetti';

  @override
  String get mediaCutterPartEditAction => 'Modifica parte';

  @override
  String get mediaCutterPartEditDescription =>
      'Sposta di 1 secondo l’inizio o la fine della parte, poi ascolta la parte modificata.';

  @override
  String mediaCutterPartAdjusted(String start, String end) {
    return 'Parte modificata da $start a $end.';
  }

  @override
  String get mediaCutterPartEffectsTitle => 'Effetti della parte';

  @override
  String get mediaCutterPartEffectsDescription =>
      'Regola volume ed effetto solo per questa parte.';

  @override
  String get mediaCutterPartVolumeLabel => 'Volume parte';

  @override
  String mediaCutterPartVolumeValue(int percent) {
    return 'Volume parte: $percent%';
  }

  @override
  String get mediaCutterPartEffect => 'Effetto audio';

  @override
  String get mediaCutterPartEffectNone => 'Nessun effetto';

  @override
  String get mediaCutterPartEffectEcho => 'Eco leggero';

  @override
  String get mediaCutterPartEffectEchoRoom => 'Eco stanza';

  @override
  String get mediaCutterPartEffectEchoChamber => 'Eco camera';

  @override
  String get mediaCutterPartEffectEchoCathedral => 'Eco cattedrale';

  @override
  String get mediaCutterPartEffectLargeRoom => 'Stanza grande';

  @override
  String get mediaCutterPartEffectSmallRoom => 'Stanza piccola';

  @override
  String get mediaCutterPartEffectBathroom => 'Effetto bagno';

  @override
  String get mediaCutterPartEffectTunnel => 'Tunnel';

  @override
  String get mediaCutterPartEffectRepeatEcho => 'Eco ripetizione parole';

  @override
  String get mediaCutterPartEffectCorridor => 'Corridoio';

  @override
  String get mediaCutterPartEffectDelay => 'Delay';

  @override
  String get mediaCutterPartEffectReverb => 'Riverbero leggero';

  @override
  String get mediaCutterPartEffectChorus => 'Chorus';

  @override
  String get mediaCutterPartEffectPitchLow => 'Pitch basso';

  @override
  String get mediaCutterPartEffectPitchVeryLow => 'Pitch molto basso';

  @override
  String get mediaCutterPartEffectPitchHigh => 'Pitch alto';

  @override
  String get mediaCutterPartEffectPitchVeryHigh => 'Pitch molto alto';

  @override
  String get mediaCutterPartEffectRobot => 'Voce robot';

  @override
  String get mediaCutterPartEffectSuperRobot => 'Super robot';

  @override
  String get mediaCutterPartEffectHelicopter => 'Elicottero';

  @override
  String get mediaCutterPartEffectAlien => 'Vibrato alieno';

  @override
  String get mediaCutterPartEffectBrightVoice => 'Voce più chiara';

  @override
  String get mediaCutterPartEffectDarkVoice => 'Voce più scura';

  @override
  String get mediaCutterPartEffectGhost => 'Fantasma';

  @override
  String get mediaCutterPartEffectTelephone => 'Telefono';

  @override
  String get mediaCutterPartEffectOldRadio => 'Radio vecchia';

  @override
  String get mediaCutterPartEffectMegaphone => 'Megafono';

  @override
  String get mediaCutterPartEffectUnderwater => 'Sott’acqua';

  @override
  String get mediaCutterPartEffectMonster => 'Mostro';

  @override
  String get mediaCutterPartEffectChipmunk => 'Scoiattolo';

  @override
  String get mediaCutterPartEffectDream => 'Sogno';

  @override
  String get mediaCutterPartEffectDistortion => 'Distorsione';

  @override
  String get mediaCutterPartEffectLoFi => 'Lo-fi';

  @override
  String get mediaCutterPartEffectReverseEcho => 'Reverse echo';

  @override
  String get mediaCutterPartEffectFadeIn => 'Fade in';

  @override
  String get mediaCutterPartEffectFadeOut => 'Fade out';

  @override
  String get mediaCutterPartEffectAmountLabel => 'Intensità effetto';

  @override
  String mediaCutterPartEffectAmountValue(int percent) {
    return 'Intensità effetto: $percent%';
  }

  @override
  String get mediaCutterPartPreviewAction => 'Ascolta anteprima';

  @override
  String get mediaCutterPartEffectsSavedOnly =>
      'L’anteprima usa il volume scelto. Gli effetti audio vengono applicati durante il salvataggio.';

  @override
  String mediaCutterPartEffectsApplied(String start, String end) {
    return 'Effetti aggiornati per la parte da $start a $end.';
  }

  @override
  String mediaCutterPartEffectsSummary(int percent, String effect) {
    return 'Volume $percent%, effetto $effect';
  }

  @override
  String get mediaCutterGuidedModeTitle => 'Taglio guidato';

  @override
  String get mediaCutterGuidedModeDescription =>
      'Adatto per chi comincia. È sufficiente selezionare un punto iniziale e un punto finale, ascoltare il taglio e poi applicarlo.';

  @override
  String get mediaCutterAdvancedModeTitle => 'Taglio avanzato';

  @override
  String get mediaCutterAdvancedModeDescription =>
      'Ispirato ai programmi di manipolazione media più famosi, permette di dividere un file media in diverse parti ed eliminare le parti non volute.';

  @override
  String get mediaCutterChangeCutMode => 'Cambia tipo di taglio';

  @override
  String get mediaCutterGuidedSetStart => 'Inizio taglio';

  @override
  String get mediaCutterGuidedSetEnd => 'Fine taglio';

  @override
  String get mediaCutterGuidedApplyCut => 'Applica taglio';

  @override
  String get mediaCutterGuidedListenCut => 'Ascolta taglio';

  @override
  String get mediaCutterGuidedModifyCut => 'Modifica taglio';

  @override
  String get mediaCutterGuidedMoveStartBackOneSecond =>
      'Sposta inizio taglio indietro di 1 secondo';

  @override
  String get mediaCutterGuidedMoveStartForwardOneSecond =>
      'Sposta inizio taglio avanti di 1 secondo';

  @override
  String get mediaCutterGuidedMoveEndBackOneSecond =>
      'Sposta fine taglio indietro di 1 secondo';

  @override
  String get mediaCutterGuidedMoveEndForwardOneSecond =>
      'Sposta fine taglio avanti di 1 secondo';

  @override
  String get mediaCutterCutEditPrecisionLabel => 'Precisione modifica taglio';

  @override
  String mediaCutterCutEditPrecisionValue(String value) {
    return 'Precisione modifica taglio: $value';
  }

  @override
  String get mediaCutterCutEditStepOneSecond => '1 secondo';

  @override
  String get mediaCutterCutEditStepHalfSecond => '0,5 secondi';

  @override
  String get mediaCutterCutEditStepQuarterSecond => '0,25 secondi';

  @override
  String get mediaCutterCutEditStepTenthSecond => '0,10 secondi';

  @override
  String mediaCutterMoveStartBackBy(String value) {
    return 'Sposta inizio taglio indietro di $value';
  }

  @override
  String mediaCutterMoveStartForwardBy(String value) {
    return 'Sposta inizio taglio avanti di $value';
  }

  @override
  String mediaCutterMoveEndBackBy(String value) {
    return 'Sposta fine taglio indietro di $value';
  }

  @override
  String mediaCutterMoveEndForwardBy(String value) {
    return 'Sposta fine taglio avanti di $value';
  }

  @override
  String mediaCutterGuidedCutAdjusted(String start, String end) {
    return 'Taglio modificato da $start a $end.';
  }

  @override
  String get mediaCutterGuidedNoCut => 'Nessun taglio';

  @override
  String get mediaCutterGuidedEffectsAction => 'Regola effetti del file';

  @override
  String get mediaCutterGuidedEffectsDescription =>
      'Regola volume ed effetti per tutto il file risultante.';

  @override
  String get mediaCutterGuidedFileTapHint =>
      'Tocca due volte per riprodurre il file risultante. Usa l’azione Regola effetti del file per applicare effetti a tutto il file.';

  @override
  String mediaCutterGuidedStartSet(String start) {
    return 'Inizio taglio impostato a $start.';
  }

  @override
  String mediaCutterGuidedEndSet(String start, String end) {
    return 'Fine taglio impostata a $end. Taglio da $start a $end.';
  }

  @override
  String mediaCutterGuidedCutApplied(String start, String end) {
    return 'Taglio applicato da $start a $end.';
  }

  @override
  String get mediaCutterGuidedNeedStartEnd =>
      'Imposta prima inizio e fine taglio.';

  @override
  String mediaCutterGuidedCutSummary(String start, String end) {
    return 'Taglio da $start a $end';
  }

  @override
  String mediaCutterGuidedMultipleCutSummary(int count, String cuts) {
    return '$count tagli: $cuts';
  }

  @override
  String get mediaCutterGuidedPendingCutExitMessage =>
      'Hai un taglio guidato non applicato. Vuoi uscire senza conservarlo?';

  @override
  String mediaCutterSplitAddedAnnouncement(int partNumber) {
    return 'Divisione aggiunta. Parte $partNumber aggiunta.';
  }

  @override
  String get newsAddCommunitySource =>
      'Aggiungi testata alla comunità di Sonarpad';

  @override
  String get newsBrowseCommunitySources => 'Testate della comunità';

  @override
  String get newsAddCommunityInstructions =>
      'Inserisci il titolo della testata e l’URL del feed RSS oppure del sito web. Sonarpad userà la lingua notizie selezionata e, se inserisci un sito, proverà a trovare automaticamente il feed.';

  @override
  String get newsCommunitySourceName => 'Titolo testata';

  @override
  String get newsCommunitySourceUrl => 'URL feed RSS o sito web';

  @override
  String get newsCommunitySubmit => 'Verifica e aggiungi';

  @override
  String get newsCommunityChecking => 'Controllo feed o sito...';

  @override
  String get newsCommunityMissingFields =>
      'Inserisci titolo e URL del feed o del sito.';

  @override
  String get newsCommunityAdded =>
      'Testata aggiunta correttamente alla comunità Sonarpad.';

  @override
  String newsCommunityAddError(Object error) {
    return 'Errore durante l’aggiunta della testata: $error';
  }

  @override
  String newsCommunitySelectedLanguage(Object language) {
    return 'Lingua selezionata: $language';
  }

  @override
  String get newsCommunitySourcesTitle => 'Testate della comunità';

  @override
  String get searchDocuments => 'Cerca documenti';

  @override
  String get searchSonarpadCommunitySources =>
      'Cerca testate della comunità di Sonarpad';

  @override
  String get newsCommunitySourcesEmpty =>
      'Nessuna testata della comunità disponibile per questa lingua.';

  @override
  String newsCommunitySourcesError(Object error) {
    return 'Errore caricamento testate della comunità: $error';
  }

  @override
  String newsCommunitySourceAddedToLibrary(Object name) {
    return '$name aggiunta alla tua libreria notizie.';
  }

  @override
  String newsCommunityAddToLibraryError(Object error) {
    return 'Errore durante l’aggiunta alla libreria: $error';
  }

  @override
  String get newsCommunitySourceTapHint =>
      'Tocca per aggiungerla alla tua libreria notizie.';

  @override
  String get developerModeEnabled => 'Modalità sviluppatore attiva.';

  @override
  String get developerModeDisabled => 'Modalità sviluppatore disattivata.';

  @override
  String get developerSectionTitle => 'Sviluppatore';

  @override
  String get developerUseExperimentalFlutterRenderer =>
      'Usa renderer Flutter sperimentale';

  @override
  String get developerUseExperimentalFlutterRendererHint =>
      'Disattiva temporaneamente UIKit per confrontare VoiceOver con Flutter puro.';

  @override
  String get letterJumpSelectLetter => 'Seleziona lettera';

  @override
  String get letterJumpSelected => 'selezionata';

  @override
  String get settingsToggleOn => 'Attivo';

  @override
  String get settingsToggleOff => 'Disattivo';

  @override
  String get radioDirectoryLoading =>
      'Aggiornamento di paesi e lingue radio...';

  @override
  String get recentRadios => 'Radio recenti';

  @override
  String get radioNextPage => 'Successivi';

  @override
  String radioPageOf(Object current, Object total) {
    return 'Pagina $current di $total';
  }

  @override
  String radioPageCurrent(Object current) {
    return 'Pagina $current';
  }

  @override
  String get radioNoResultsWithQuery =>
      'Nessuna radio trovata. Prova solo con il nome della stazione, senza genere, oppure cambia lingua o nazione.';

  @override
  String get radioNoResultsGeneric =>
      'Nessuna radio trovata. Prova con un’altra lingua, nazione o genere.';

  @override
  String radioSearchRawError(Object error) {
    return 'Errore ricerca radio: $error';
  }

  @override
  String get radioBrowserConnectionError =>
      'Errore di connessione a Radio Browser. Riprova più tardi.';

  @override
  String get documentIndexLoadingMessage =>
      'Caricamento indice in corso... Attendere.';

  @override
  String get documentIndexUnavailableMessage =>
      'Indice non disponibile per questo EPUB.';

  @override
  String mediaCutterVolumeSummary(Object percent) {
    return 'volume $percent%';
  }

  @override
  String mediaCutterDurationSummary(Object duration) {
    return 'durata $duration';
  }

  @override
  String get mediaCutterDurationHourOne => 'ora';

  @override
  String get mediaCutterDurationHourFew => 'ore';

  @override
  String get mediaCutterDurationHourMany => 'ore';

  @override
  String get mediaCutterDurationMinuteOne => 'minuto';

  @override
  String get mediaCutterDurationMinuteFew => 'minuti';

  @override
  String get mediaCutterDurationMinuteMany => 'minuti';

  @override
  String get mediaCutterDurationSecondOne => 'secondo';

  @override
  String get mediaCutterDurationSecondFew => 'secondi';

  @override
  String get mediaCutterDurationSecondMany => 'secondi';

  @override
  String get mediaCutterDurationAnd => 'e';

  @override
  String mediaCutterSeekStepButton(Object step) {
    return 'Regola lo spostamento del file media: $step';
  }

  @override
  String get mediaCutterSeekStepTitle => 'Spostamento del file media';

  @override
  String mediaCutterSeekStepSelected(Object step) {
    return 'Spostamento del file media impostato a $step.';
  }

  @override
  String get mediaCutterPartEffectBackwards => 'Al contrario';

  @override
  String get mediaCutterPartEffectTalkingGuitar => 'Chitarra parlante';

  @override
  String get mediaCutterPartEffectMosquito => 'Zanzara';

  @override
  String get mediaCutterPartEffectOneOfMany => 'Una voce in molte';

  @override
  String get mediaCutterPartEffectOrganVocoder => 'Organo parlante';

  @override
  String get mediaCutterPartEffectWarped => 'Deformato';

  @override
  String get mediaCutterPartEffectSwirling => 'Vortice stereo';

  @override
  String get mediaCutterPartEffectVader => 'Voce oscura cinematografica';

  @override
  String get mediaCutterPartEffectMetallic => 'Metallico';

  @override
  String get mediaCutterPartEffectSongbird => 'Uccellino';

  @override
  String get mediaCutterPartEffectExterminator => 'Exterminator';

  @override
  String get mediaCutterPartEffectRainAndThunder => 'Pioggia e tuoni';

  @override
  String get mediaCutterPartEffectJungle => 'Giungla';

  @override
  String get mediaCutterPartEffectCrowd => 'Folla';

  @override
  String get mediaCutterPartEffectSlotMachines => 'Slot machine';

  @override
  String get mediaCutterPartEffectTraffic => 'Traffico';

  @override
  String get mediaCutterPartEffectSpaceship => 'Astronave';

  @override
  String get mediaCutterPartEffectCricket => 'Grillo';

  @override
  String get mediaCutterPartEffectSiren => 'Sirena';

  @override
  String get mediaCutterPartEffectSleighBells => 'Campanelli';

  @override
  String get mediaCutterPartEffectDj => 'DJ e scratch';

  @override
  String get mediaCutterPartEffectApplause => 'Applausi';

  @override
  String get mediaCutterPartEffectBadMelody => 'Melodia stonata';

  @override
  String get mediaCutterPartEffectBadHarmony => 'Armonia dissonante';

  @override
  String get mediaCutterPartEffectWarmVoice => 'Voce calda';

  @override
  String get mediaCutterPartEffectTurtle => 'Tartaruga';

  @override
  String get mediaCutterPartEffectHaunting => 'Infestato';

  @override
  String get radioPreviousPage => 'Precedenti';

  @override
  String get noRecentRadios => 'Nessuna radio recente.';

  @override
  String get radioBrowseByCity => 'Sfoglia per città';

  @override
  String get radioCityInputHint => 'Inserisci il nome della città...';

  @override
  String get openItem => 'Apri';

  @override
  String get clearSearch => 'Cancella ricerca';

  @override
  String get clearText => 'Cancella testo';

  @override
  String clearedTextAnnouncement(String value) {
    return '$value eliminato.';
  }

  @override
  String get textDeletedAnnouncement => 'Testo eliminato.';

  @override
  String get fileTypeLabel => 'File';

  @override
  String get cinemaTrailerLoading => 'Caricamento trailer';

  @override
  String get cinemaNoTrailer => 'Nessun trailer disponibile per questo film';

  @override
  String get radioScheduleHours => 'Ore';

  @override
  String get radioScheduleSelectHours => 'Seleziona le ore';

  @override
  String get radioScheduleMinutes => 'Minuti';

  @override
  String get radioScheduleSelectMinutes => 'Seleziona i minuti';

  @override
  String radioScheduleLabeledValue(Object label, Object value) {
    return '$label: $value';
  }

  @override
  String get radioScheduleStopCurrentFirst =>
      'Termina la registrazione in corso prima di programmarne una nuova.';

  @override
  String get radioScheduleStartTime => 'Ora di inizio';

  @override
  String get radioScheduleEndTime => 'Ora di fine';

  @override
  String get radioScheduleDialogTitle => 'Programma registrazione';

  @override
  String get radioScheduleOpenRequirement =>
      'La registrazione programmata continua a funzionare mentre navighi nelle altre schermate di Sonarpad. Sonarpad deve restare aperto; se l’app viene chiusa o sospesa dal sistema, l’avvio non è garantito.';

  @override
  String radioScheduleStartTimeValue(Object time) {
    return 'Ora di inizio: $time';
  }

  @override
  String radioScheduleEndTimeValue(Object time) {
    return 'Ora di fine: $time';
  }

  @override
  String get radioScheduleOptionalTitle => 'Titolo facoltativo';

  @override
  String get radioScheduleTitleHint =>
      'Lascia vuoto per usare il nome della radio o TV';

  @override
  String get radioScheduleAction => 'Programma';

  @override
  String radioScheduledRecordingRange(Object start, Object end) {
    return 'Registrazione programmata: $start - $end.';
  }

  @override
  String get radioScheduledRecordingAlreadyActive =>
      'Registrazione programmata non avviata: una registrazione è già in corso.';

  @override
  String get radioScheduledRecordingStarted =>
      'Registrazione programmata avviata.';

  @override
  String radioScheduledRecordingError(Object error) {
    return 'Errore registrazione programmata: $error';
  }

  @override
  String get radioScheduledRecordingSaved =>
      'Registrazione programmata salvata.';

  @override
  String radioScheduledRecordingSaveError(Object error) {
    return 'Errore salvataggio registrazione programmata: $error';
  }

  @override
  String get radioScheduledRecordingCancelled =>
      'Registrazione programmata annullata.';

  @override
  String radioScheduledRecordingRangeWithTitle(
    Object start,
    Object end,
    Object title,
  ) {
    return 'Registrazione programmata: $start - $end. Titolo: $title.';
  }

  @override
  String get radioScheduleCancelAction => 'Annulla registrazione programmata';

  @override
  String get radioLanguageTr => 'Turco';

  @override
  String get radioCountryOptionTr => 'Turchia';

  @override
  String get radioCommunityLanguageTurkish => 'Turco';

  @override
  String get simplifiedChineseLanguageName => 'Cinese semplificato';

  @override
  String get chinaCountryName => 'Cina';

  @override
  String get technicalErrorGeneric => 'Errore tecnico. Riprova.';

  @override
  String get onlineVideoPreparationFailed => 'Impossibile preparare il video.';

  @override
  String cinemaTrailerTitle(String title) {
    return 'Trailer: $title';
  }

  @override
  String mediaCutterExportPartProgress(int index, int total) {
    return 'Parte $index di $total';
  }

  @override
  String get mediaCutterExportFinalVerification => 'Verifica finale';

  @override
  String get mediaCutterExportMergeParts => 'Unione delle parti';

  @override
  String get mediaCutterExportFileCheck => 'Controllo del file';

  @override
  String get mediaCutterExportPublishing => 'Pubblicazione';

  @override
  String get mediaCutterExportCompletion => 'Completamento';

  @override
  String get mediaCutterAddTrack => 'Aggiungi nuova traccia';

  @override
  String get mediaCutterChooseAudioTrack => 'Scegli file audio';

  @override
  String mediaCutterAddedTrackSelected(String name) {
    return 'File audio selezionato: $name';
  }

  @override
  String get mediaCutterOriginalTrackVolume => 'Volume traccia originale';

  @override
  String get mediaCutterNewTrackVolume => 'Volume nuova traccia';

  @override
  String get mediaCutterLoopNewTrack => 'Riproduci la nuova traccia in loop';

  @override
  String get mediaCutterPreviewNewTrack => 'Ascolta anteprima';

  @override
  String get mediaCutterFinalizeTrack => 'Finalizza';

  @override
  String mediaCutterAddedTrackApplied(String name) {
    return 'Nuova traccia aggiunta: $name';
  }

  @override
  String get mediaCutterAddedTrackInvalidAudio =>
      'Il file selezionato non contiene una traccia audio valida.';

  @override
  String get mediaCutterAddedTrackPreviewPreparing => 'Preparazione anteprima…';

  @override
  String get mediaCutterAddedTrackPreviewFailed =>
      'Impossibile creare l’anteprima.';

  @override
  String get mediaCutterMixingAddedTrack => 'Mix della nuova traccia';

  @override
  String get podcastImportIntoMediaCutter => 'Importa in Taglia file media';

  @override
  String get preserveMedia => 'Conserva contenuto';

  @override
  String get preserveMediaSaving => 'Conservazione del contenuto…';

  @override
  String get preserveMediaSaved =>
      'Contenuto salvato nei Documenti di Sonarpad.';

  @override
  String get preserveMediaError => 'Impossibile conservare il contenuto.';

  @override
  String get mediaProcessingCompleted => 'Elaborazione completata.';

  @override
  String get saveInSonarpadDocuments => 'Salva nei Documenti di Sonarpad';

  @override
  String get mediaCutterProcess => 'Elabora';

  @override
  String get sonarTubeGoToChannel => 'Vai al canale';

  @override
  String get sonarTubeViewComments => 'Visualizza commenti';

  @override
  String get sonarTubeComments => 'Commenti';

  @override
  String get sonarTubeNoComments => 'Nessun commento disponibile.';

  @override
  String get sonarTubeLoadMoreComments => 'Carica altri commenti';

  @override
  String get sonarTubeTranscribeVideo => 'Trascrivi video';

  @override
  String get sonarTubeTranscript => 'Trascrizione';

  @override
  String get sonarTubeNoTranscript =>
      'Nessuna trascrizione disponibile per questo video.';

  @override
  String get sonarTubeCopyTranscript => 'Copia trascrizione';

  @override
  String get sonarTubeTranscriptCopied => 'Trascrizione copiata negli appunti';

  @override
  String get sonarTubeTranscriptSavedInDocuments =>
      'La trascrizione è stata salvata nei Documenti.';

  @override
  String get copyToClipboard => 'Copia negli appunti';

  @override
  String get textCopiedToClipboard => 'Testo copiato negli appunti';

  @override
  String get protectDocumentWithPassword => 'Proteggi con password';

  @override
  String get removeDocumentPasswordProtection => 'Rimuovi protezione password';

  @override
  String get documentPassword => 'Password';

  @override
  String get confirmDocumentPassword => 'Conferma password';

  @override
  String get chooseDocumentPassword =>
      'Inserisci una password e confermala. La password sarà richiesta prima di aprire o condividere questo documento.';

  @override
  String get enterCurrentDocumentPassword =>
      'Inserisci la password corrente per rimuovere la protezione.';

  @override
  String get documentPasswordRequired => 'Inserisci una password.';

  @override
  String get documentPasswordsDoNotMatch => 'Le password non coincidono.';

  @override
  String get incorrectDocumentPassword => 'Password non corretta.';

  @override
  String get documentPasswordProtectionEnabled =>
      'Protezione con password attivata.';

  @override
  String get documentPasswordProtectionRemoved =>
      'Protezione con password rimossa.';

  @override
  String get documentPasswordRequiredTitle => 'Password richiesta';

  @override
  String get enterDocumentPasswordToShare =>
      'Questo documento è protetto. Inserisci la password per continuare con la condivisione.';

  @override
  String get enterDocumentPasswordToOpen =>
      'Questo documento è protetto. Inserisci la password per aprirlo.';

  @override
  String get documentPasswordProtectedStatus => 'Protetto da password';

  @override
  String get rename => 'Rinomina';

  @override
  String get renameRecording => 'Rinomina registrazione';

  @override
  String get newRecordingName => 'Nuovo nome della registrazione';

  @override
  String get recordingCannotRenameWhileInProgress =>
      'Non è possibile rinominare una registrazione in corso.';

  @override
  String get recordingNameAlreadyExists =>
      'Esiste già una registrazione con questo nome.';

  @override
  String get renameDocument => 'Rinomina documento';

  @override
  String get newDocumentName => 'Nuovo nome del documento';

  @override
  String get documentNameAlreadyExists =>
      'Esiste già un documento con questo nome.';

  @override
  String get recordingExitPrompt =>
      'La registrazione è in corso. Vuoi fermarla o continuare la registrazione?';

  @override
  String get continueRecording => 'Continua registrazione';

  @override
  String get settingsShowOnlyMultilingualEdgeVoices =>
      'Visualizza solo le voci multilingue';

  @override
  String get weatherAirQuality => 'Qualità dell’aria';

  @override
  String get weatherAirQualityGood => 'Buona';

  @override
  String get weatherAirQualityFair => 'Discreta';

  @override
  String get weatherAirQualityModerate => 'Moderata';

  @override
  String get weatherAirQualityPoor => 'Scarsa';

  @override
  String get weatherAirQualityVeryPoor => 'Molto scarsa';

  @override
  String get weatherAirQualityExtremelyPoor => 'Estremamente scarsa';

  @override
  String get sonarpadAudiodescriptionsTitle => 'Audiodescrizioni Sonarpad';

  @override
  String get sonarpadAudiodescriptionsAll =>
      'Tutte le audiodescrizioni Sonarpad';

  @override
  String get sonarpadAudiodescriptionsSearchHint =>
      'Cerca un film, una serie o una puntata';

  @override
  String get sortBy => 'Ordina per';

  @override
  String get sortAlphabetical => 'Alfabetico';

  @override
  String get sortChronological => 'Cronologico';

  @override
  String get contentUnavailable => 'Contenuto non disponibile.';

  @override
  String get downloadUnavailable => 'Download non disponibile.';

  @override
  String get sonarTubeChannelPlaylists => 'Playlist';

  @override
  String get sonarTubeChannelShorts => 'Shorts';

  @override
  String sonarTubeVideoCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count video',
      one: '1 video',
    );
    return '$_temp0';
  }

  @override
  String get sonarTubeViewDescription => 'Visualizza descrizione';

  @override
  String get sonarTubeDescription => 'Descrizione';

  @override
  String get sonarTubeNoDescription =>
      'Nessuna descrizione disponibile per questo video.';

  @override
  String get pyannoteTestTitle => 'Test pyannote mobile';

  @override
  String get pyannoteTestInstructions =>
      'Questo test usa lo stesso modello ONNX pyannote di Windows. Per il primo confronto usa il test rapido sui primi 2 minuti.';

  @override
  String get pyannoteQuickTest => 'Test rapido pyannote: primi 2 minuti';

  @override
  String get pyannoteFullTest => 'Test completo pyannote: intero file';

  @override
  String get pyannoteShareArtifacts =>
      'Condividi WAV canonico e risultato JSON mobile';

  @override
  String get pyannoteInitialStatus =>
      'Scegli un file audio o video. Per il primo confronto usa il test rapido.';

  @override
  String get pyannotePreparingQuick =>
      'Preparazione del test rapido sui primi 2 minuti...';

  @override
  String get pyannotePreparingFull => 'Preparazione del test completo...';

  @override
  String get pyannoteCompletedStatus =>
      'Test mobile completato. Condividi WAV e JSON e usa lo stesso WAV nel test Windows.';

  @override
  String get pyannoteFilesUnavailable =>
      'I file dell’ultimo test non sono più disponibili.';

  @override
  String get pyannoteFailure => 'Test pyannote non riuscito.';

  @override
  String get pyannoteShareText =>
      'Sonarpad: test di parità pyannote mobile. Usa il WAV canonico allegato anche nel test Windows.';

  @override
  String get pyannoteShareSubject => 'Test pyannote Sonarpad';

  @override
  String get pyannoteBenchmark10Min => 'Benchmark pyannote: primi 10 minuti';

  @override
  String get pyannoteBenchmarkPreparing =>
      'Benchmark pyannote in corso sui primi 10 minuti...';

  @override
  String get pyannoteBenchmarkCompleted =>
      'Benchmark completato. I risultati dettagliati sono stati registrati nel log di Sonarpad.';

  @override
  String get pyannoteCandidateValidation5x10m =>
      'Valida step 2 + padding 0,35 su 5 spezzoni da 10 minuti';

  @override
  String get pyannoteCandidateValidationPreparing =>
      'Validazione pyannote in corso su 5 spezzoni del film...';

  @override
  String get pyannoteCandidateValidationPassed =>
      'Validazione completata: step 2 + padding 0,35 ha superato i criteri di sicurezza. Controlla il log per i dettagli.';

  @override
  String get pyannoteCandidateValidationFailed =>
      'Validazione completata: step 2 + padding 0,35 non ha superato tutti i criteri di sicurezza. Controlla il log per i dettagli.';

  @override
  String get pyannoteXnnpackBenchmark10Min =>
      'Benchmark CPU vs XNNPACK: primi 10 minuti';

  @override
  String get pyannoteXnnpackBenchmarkPreparing =>
      'Confronto CPU e XNNPACK sui primi 10 minuti...';

  @override
  String get pyannoteXnnpackBenchmarkCompleted =>
      'Benchmark CPU vs XNNPACK completato. Controlla il log per parità e velocità.';

  @override
  String get audioDescriptionCreateAiTitle => 'Crea audiodescrizione con IA';

  @override
  String get audioDescriptionChooseVideo => 'Scegli video';

  @override
  String get audioDescriptionAiService => 'Servizio IA';

  @override
  String get audioDescriptionUseGeminiKey => 'Usa chiave API Gemini';

  @override
  String get audioDescriptionUseSonarpadAi => 'Usa servizio Sonarpad AI';

  @override
  String get audioDescriptionGeminiApiKey => 'Chiave API Gemini';

  @override
  String get audioDescriptionGeminiModel => 'Modello Gemini';

  @override
  String get audioDescriptionRefreshModels => 'Aggiorna elenco modelli';

  @override
  String get audioDescriptionRefreshingModels =>
      'Aggiornamento modelli in corso...';

  @override
  String get audioDescriptionSonarpadCode => 'Codice personale Sonarpad AI';

  @override
  String get audioDescriptionActivateSonarpad =>
      'Attiva / verifica Sonarpad AI';

  @override
  String get audioDescriptionActivatingSonarpad =>
      'Attivazione Sonarpad AI in corso...';

  @override
  String get audioDescriptionServerManagedModel =>
      'Gestito dal servizio Sonarpad AI';

  @override
  String get audioDescriptionLanguage => 'Lingua dell’audiodescrizione';

  @override
  String get audioDescriptionCustomInstructions =>
      'Istruzioni per Gemini (facoltative). Ad esempio, descrivi soprattutto gli abiti oppure utilizza un linguaggio più semplice.';

  @override
  String get audioDescriptionDetailLevel => 'Livello di dettaglio';

  @override
  String get audioDescriptionDetailConcise => 'Breve';

  @override
  String get audioDescriptionDetailNormal => 'Normale';

  @override
  String get audioDescriptionDetailDetailed => 'Dettagliata';

  @override
  String get audioDescriptionDetailIntensive => 'Intensiva';

  @override
  String get audioDescriptionExtendedPauses =>
      'Abilita pause estese quando una descrizione non entra nel silenzio';

  @override
  String get audioDescriptionRecognizeCharacters =>
      'Prova a riconoscere i personaggi e usa i loro nomi';

  @override
  String get audioDescriptionMp3Bitrate => 'Bitrate MP3';

  @override
  String get audioDescriptionSourceVolume => 'Volume del film';

  @override
  String get audioDescriptionSourceVolumeHint =>
      'Regola il volume di base del film. Durante l’audiodescrizione viene abbassato ulteriormente in automatico.';

  @override
  String get audioDescriptionAudioNormal => 'Normale';

  @override
  String get audioDescriptionMixPreview => 'Ascolta prova con film e voce';

  @override
  String get audioDescriptionMixPreviewPreparing =>
      'Preparazione della prova audio';

  @override
  String get audioDescriptionMixPreviewStop => 'Interrompi prova audio';

  @override
  String get audioDescriptionMixPreviewPhrase =>
      'Prova audiodescrizione con ducking.';

  @override
  String get audioDescriptionMixPreviewHint =>
      'Dopo la regolazione del volume, parte una breve prova con un tratto del film, la voce scelta e l’abbassamento automatico dell’audio.';

  @override
  String get audioDescriptionSaveProject =>
      'Salva anche il progetto per modifiche future';

  @override
  String get audioDescriptionCreate => 'Crea audiodescrizione';

  @override
  String get audioDescriptionVoiceTesting => 'Test voce in corso...';

  @override
  String get audioDescriptionApiKeyRequired =>
      'Inserisci una chiave API Gemini.';

  @override
  String get audioDescriptionModelsUpdated =>
      'Elenco modelli Gemini aggiornato.';

  @override
  String get audioDescriptionModelsError =>
      'Impossibile aggiornare l’elenco dei modelli Gemini.';

  @override
  String get audioDescriptionSonarpadCodeRequired =>
      'Inserisci il codice personale Sonarpad AI.';

  @override
  String get audioDescriptionSonarpadActivated =>
      'Sonarpad AI è attivo su questo dispositivo.';

  @override
  String get audioDescriptionSonarpadActivationError =>
      'Impossibile attivare o verificare Sonarpad AI.';

  @override
  String get audioDescriptionSonarpadDeviceLimitReached =>
      'È stato raggiunto il numero massimo di dispositivi associati a questo codice Sonarpad AI. Rimuovi un dispositivo già associato oppure contatta l’assistenza.';

  @override
  String get audioDescriptionSonarpadBalance => 'Credito Sonarpad AI';

  @override
  String get audioDescriptionSonarpadBalanceUnavailable =>
      'Credito non disponibile.';

  @override
  String get audioDescriptionSonarpadInsufficientCredit =>
      'Il credito è insufficiente. Ricarica la tua chiave API per continuare ad audiodescrivere i tuoi contenuti.';

  @override
  String get audioDescriptionEdgeVoiceReady =>
      'La voce Edge selezionata è disponibile.';

  @override
  String get audioDescriptionChooseVideoFirst => 'Scegli prima un file video.';

  @override
  String get audioDescriptionStagePreparing => 'Preparazione del video...';

  @override
  String get audioDescriptionStageDialogue =>
      'Rilevamento dialoghi con pyannote...';

  @override
  String get audioDescriptionStageVideo => 'Preparazione dei segmenti video...';

  @override
  String get audioDescriptionStageGemini =>
      'Generazione delle audiodescrizioni con IA...';

  @override
  String get audioDescriptionStageTts => 'Creazione delle voci...';

  @override
  String get audioDescriptionStageMixing =>
      'Creazione dell’MP3 audiodescritto...';

  @override
  String get audioDescriptionCompleted => 'Audiodescrizione completata.';

  @override
  String get audioDescriptionCancelled =>
      'Creazione audiodescrizione annullata.';

  @override
  String get audioDescriptionCancelling => 'Annullamento in corso...';

  @override
  String get audioDescriptionGenerationFailed =>
      'Creazione audiodescrizione non riuscita.';

  @override
  String get audioDescriptionGetGeminiKey => 'Ottieni una chiave API Gemini';

  @override
  String get audioDescriptionKeepCharacterCatalog =>
      'Salva e aggiorna il catalogo dei personaggi: utile per una serie';

  @override
  String get audioDescriptionCharacterCatalogChoose =>
      'Scegli un catalogo dei personaggi salvato';

  @override
  String get audioDescriptionCharacterCatalogNew => 'Nuovo catalogo';

  @override
  String get audioDescriptionCharacterCatalogNameTitle =>
      'Catalogo dei personaggi';

  @override
  String get audioDescriptionCharacterCatalogNamePrompt =>
      'Come vuoi chiamare il catalogo dei personaggi?';

  @override
  String get audioDescriptionCharacterCatalogNameError =>
      'Inserisci un nome per il catalogo dei personaggi.';

  @override
  String get audioDescriptionCharacterCatalogSaved =>
      'Catalogo dei personaggi aggiornato.';

  @override
  String get audioDescriptionCharacterCatalogSaveWarning =>
      'Audiodescrizione creata, ma non è stato possibile salvare il catalogo dei personaggi:';

  @override
  String get audioDescriptionRecognizeScreenText =>
      'Riconosci il testo importante sullo schermo e includilo nell’audiodescrizione';

  @override
  String get audioDescriptionHighDemandTitle => 'Servizio IA molto occupato';

  @override
  String get audioDescriptionHighDemandMessage =>
      'Il servizio IA è ancora indisponibile dopo diversi tentativi. Continuare ad attendere e riprovare?';

  @override
  String get audioDescriptionContinueWaiting => 'Continua ad attendere';

  @override
  String get audioDescriptionStopGeneration => 'Interrompi';

  @override
  String get audioDescriptionQuotaTitle => 'Quota Gemini esaurita';

  @override
  String get audioDescriptionQuotaMessage =>
      'Il modello Gemini attuale ha esaurito la quota. Puoi scegliere un altro modello, continuare ad attendere oppure interrompere.';

  @override
  String get audioDescriptionSwitchModel => 'Scegli un altro modello';

  @override
  String get audioDescriptionOverlapTitle => 'Fallback finale';

  @override
  String get audioDescriptionOverlapMessage =>
      'Nessuna descrizione generata entra in modo sicuro negli spazi senza dialogo. Vuoi usare il fallback finale che può inserire la narrazione sopra i dialoghi? Non viene mai attivato automaticamente.';

  @override
  String get audioDescriptionAllowOverlap => 'Usa fallback finale';

  @override
  String get audioDescriptionResumeTitle =>
      'Trovato un lavoro di audiodescrizione precedente';

  @override
  String get audioDescriptionResumeMessage =>
      'Sonarpad ha trovato un checkpoint compatibile. Riprendere dall’ultimo chunk completato oppure ricominciare dall’inizio?';

  @override
  String get audioDescriptionResume => 'Riprendi';

  @override
  String get audioDescriptionRestart => 'Ricomincia';

  @override
  String get audioDescriptionStageBriefRetry =>
      'Nuova analisi con descrizioni brevi...';

  @override
  String get audioDescriptionBriefRetryTitle => 'Riprova con descrizioni brevi';

  @override
  String get audioDescriptionBriefRetryMessage =>
      'Nessuna descrizione generata entra in modo sicuro negli spazi senza dialogo. Prima di consentire la narrazione sopra i dialoghi, vuoi ripetere una volta l’analisi usando descrizioni molto brevi?';

  @override
  String get audioDescriptionRetryBrief => 'Riprova in modalità Breve';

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
      'Sei sicuro di voler annullare la creazione dell’audiodescrizione?';

  @override
  String get audioDescriptionEditProject => 'Modifica progetto esistente';

  @override
  String get audioDescriptionFindProject => 'Cerca nei Documenti Sonarpad';

  @override
  String get audioDescriptionBrowseProject => 'Sfoglia…';

  @override
  String get audioDescriptionNoSavedProjects =>
      'Nessun progetto trovato nei Documenti Sonarpad.';

  @override
  String get audioDescriptionContinueAi => 'Continua audiodescrizione con IA';

  @override
  String get audioDescriptionNoCheckpoint =>
      'Nessuna audiodescrizione interrotta trovata per questo video. Seleziona il video originale usato in precedenza.';

  @override
  String get sonarTubeSaveFormatPrompt => 'Scegli il formato di salvataggio';

  @override
  String get sonarTubeSaveAsMp4 => 'Salva in MP4';

  @override
  String get sonarTubeSaveAsMp3 => 'Salva in MP3';

  @override
  String get developerReportText => 'Testo della segnalazione';

  @override
  String get audioDescriptionCreateVideoOutput =>
      'Salva l’audiodescrizione nel video';

  @override
  String get audioDescriptionLoadCharacterCatalog =>
      'Carica catalogo dei personaggi';

  @override
  String get audioDescriptionImportCharacterCatalog =>
      'Importa catalogo da file';

  @override
  String get audioDescriptionCharacterCatalogLoaded =>
      'Catalogo dei personaggi caricato.';

  @override
  String get audioDescriptionCreateWithAi => 'Crea audiodescrizione con IA';

  @override
  String get settingsHomeCustomization =>
      'Personalizzazione schermata principale';

  @override
  String get settingsHomeCustomizationHint =>
      'Scegli quali elementi mostrare e, senza categorie, il loro ordine.';

  @override
  String get homeCategories => 'Categorie';

  @override
  String get homeCategoriesHint =>
      'Raggruppa gli elementi della schermata principale in categorie.';

  @override
  String get homeVisibleItems => 'Elementi visibili';

  @override
  String get homeReorderItems => 'Riordina elementi';

  @override
  String get homeResetDefaults => 'Ripristina valori predefiniti';

  @override
  String get homeResetDefaultsConfirmTitle =>
      'Ripristinare la schermata principale?';

  @override
  String get homeResetDefaultsConfirmMessage =>
      'Tutte le funzioni disponibili torneranno visibili, le categorie verranno attivate e gli ordini personalizzati saranno cancellati.';

  @override
  String get homeResetDefaultsDone =>
      'Schermata principale ripristinata ai valori predefiniti.';

  @override
  String get homeReorderTitle => 'Riordina schermata principale';

  @override
  String get homeMoveItem => 'Sposta elemento';

  @override
  String get homeDigitalLibrary => 'Biblioteca digitale';

  @override
  String get homeTv => 'TV';

  @override
  String get homeRaiPlay => 'RaiPlay';

  @override
  String get homeLa7Play => 'LA7 Play';

  @override
  String get homeRaiPlaySound => 'RaiPlay Sound';

  @override
  String get homeOpeningHours => 'Orari di apertura';

  @override
  String get homeDirectory => 'Cerca luoghi e attività';

  @override
  String get treccaniTitle => 'Enciclopedia Treccani';

  @override
  String get treccaniSearchLabel => 'Cerca nell’Enciclopedia Treccani';

  @override
  String get treccaniNoResults => 'Nessuna voce Treccani trovata';

  @override
  String get treccaniWholeEntry => 'Intera voce';

  @override
  String get joinMediaTitle => 'Unisci file media';

  @override
  String get joinMediaDescription =>
      'Aggiungi due o più file audio o video, scegli l’ordine, il formato di uscita e uniscili in un unico file.';

  @override
  String get joinMediaAddFiles => 'Aggiungi file media';

  @override
  String get joinMediaLoadingFiles => 'Controllo dei file selezionati…';

  @override
  String get joinMediaFilesTitle => 'File da unire';

  @override
  String get joinMediaNoFiles => 'Nessun file aggiunto.';

  @override
  String get joinMediaVideoLabel => 'Video';

  @override
  String get joinMediaAudioLabel => 'Audio';

  @override
  String get joinMediaActionsHint =>
      'Azioni disponibili: Sposta su, Sposta giù, Rimuovi.';

  @override
  String get joinMediaRemove => 'Rimuovi';

  @override
  String get joinMediaOutputMp4 =>
      'Formato di uscita: MP4. I file solo audio useranno uno schermo nero; ai video senza audio verrà aggiunto silenzio.';

  @override
  String get joinMediaOutputMp3 => 'Formato di uscita: MP3.';

  @override
  String get joinMediaJoin => 'Unisci';

  @override
  String get joinMediaFileSkipped =>
      'Un file è stato ignorato perché non è accessibile o non contiene audio o video utilizzabile.';

  @override
  String get joinMediaFilesAdded => 'File media aggiunti.';

  @override
  String get joinMediaRemoved => 'Elemento rimosso.';

  @override
  String get joinMediaNeedTwoFiles => 'Aggiungi almeno due file da unire.';

  @override
  String get joinMediaProcessing => 'Unione file media';

  @override
  String get joinMediaCancelled => 'Unione annullata.';

  @override
  String get joinMediaFailed => 'Impossibile unire i file media.';

  @override
  String get joinMediaPreparing => 'Preparazione';

  @override
  String get joinMediaNormalizing => 'Preparazione file';

  @override
  String get joinMediaMerging => 'Unione file';

  @override
  String get joinMediaVerifying => 'Verifica finale';

  @override
  String get joinMediaCompleting => 'Completamento';

  @override
  String get joinMediaCompleted =>
      'Unione completata. Scegli dove salvare il file.';

  @override
  String get joinMediaFormat => 'Formato di unione';

  @override
  String get joinMediaChooseFormat => 'Scegli formato di unione';

  @override
  String get joinMediaAudioFormatHint =>
      'Con soli file audio puoi scegliere MP3, M4A, WAV, FLAC, OGG, OPUS, AAC, WMA o AIFF. Predefinito: MP3.';

  @override
  String get joinMediaVideoFormatHint =>
      'Con file video o misti puoi scegliere MP4, MKV, MOV, AVI, WMV, MPEG/MPG, FLV, 3GP o TS. Predefinito: MP4.';

  @override
  String get joinMediaCancelConfirmTitle => 'Annullare l’unione?';

  @override
  String get joinMediaCancelConfirmMessage =>
      'Sei sicuro di voler annullare? Il processo FFmpeg in corso verrà interrotto.';

  @override
  String get joinMediaKeepWorking => 'Continua';

  @override
  String get joinMediaConfirmCancel => 'Annulla unione';

  @override
  String get joinMediaCancelling => 'Annullamento…';

  @override
  String get selectDocuments => 'Seleziona documenti';

  @override
  String get deleteSelectedDocumentsConfirmation =>
      'Vuoi eliminare definitivamente i documenti selezionati?';

  @override
  String documentsRemovedCount(int count) {
    return 'Documenti eliminati: $count.';
  }

  @override
  String get streamReconnecting => 'Tentativo di riconnessione…';

  @override
  String get streamPlaybackRetryMessage =>
      'Il canale non si è avviato. Premi Riprova per aggiornare il collegamento.';

  @override
  String get settingsMediaSpeedControl =>
      'Attiva il controllo della velocità dei file media';

  @override
  String get settingsMediaSpeedControlHint =>
      'Mostra il controllo della velocità per Sonartube, podcast e altri contenuti registrati. Le dirette sono escluse.';

  @override
  String get settingsPreferRaiAudioDescription =>
      'Preferisci l\'audiodescrizione quando disponibile';

  @override
  String get settingsPreferRaiAudioDescriptionHint =>
      'Nei canali Rai usa automaticamente la traccia audiodescritta se presente. Disattiva questa opzione per preferire l\'audio italiano normale.';

  @override
  String get mediaPlaybackSpeed => 'Velocità di riproduzione';

  @override
  String get mediaPlaybackSpeedNormal => 'Normale';

  @override
  String get mediaPlaybackSpeedUnavailable =>
      'Questa velocità non è supportata per il contenuto. È stata ripristinata la velocità precedente.';

  @override
  String get mediaPlaybackSpeedRecoveryFailed =>
      'Non è stato possibile ripristinare la velocità. Riapri il contenuto per riprovare.';

  @override
  String mediaPlaybackSpeedChanged(String speed) {
    return 'Velocità di riproduzione: $speed';
  }

  @override
  String get routeServiceInvalidAddress => 'Indirizzo non valido';

  @override
  String routeServiceGeocodingNetworkError(int statusCode) {
    return 'Errore di rete geocode: HTTP $statusCode';
  }

  @override
  String routeServiceNetworkError(int statusCode) {
    return 'Errore di rete route: HTTP $statusCode';
  }

  @override
  String get routeServiceServerError => 'Errore dal server';

  @override
  String get routeServiceCalculationError =>
      'Errore di calcolo percorso dal server';

  @override
  String get routeServiceUnauthorized =>
      'Client non autorizzato. Aggiorna Sonarpad o verifica la configurazione dell\'app.';

  @override
  String get routeServiceStartNotFound => 'Indirizzo di partenza non trovato';

  @override
  String get routeServiceDestinationNotFound =>
      'Indirizzo di arrivo non trovato';

  @override
  String get radioLanguageRo => 'Romena';

  @override
  String get radioCountryOptionRo => 'Romania';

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
  String get listTimestampToday => 'oggi';

  @override
  String get listTimestampYesterday => 'ieri';

  @override
  String get listTimestampDayBeforeYesterday => 'l\'altro ieri';

  @override
  String get listTimestampTomorrow => 'domani';

  @override
  String get listTimestampDayAfterTomorrow => 'dopodomani';

  @override
  String get articleTitleNotFound => 'Titolo non trovato';

  @override
  String get articleUnknownTitle => 'Titolo sconosciuto';

  @override
  String get articleAuthorPrefix => 'Di';

  @override
  String get audioDescriptionProjectEditorTitle =>
      'Modifica progetto audiodescrizione';

  @override
  String get audioDescriptionProjectOpen => 'Apri progetto audiodescrizione';

  @override
  String get audioDescriptionProjectLabel => 'Progetto';

  @override
  String get audioDescriptionProjectChooseSource => 'Scegli video originale';

  @override
  String get audioDescriptionProjectSource => 'Video originale';

  @override
  String get audioDescriptionProjectDescription => 'Descrizione';

  @override
  String get audioDescriptionProjectDescriptionText =>
      'Testo della descrizione';

  @override
  String get audioDescriptionProjectPreviewDescription =>
      'Riproduci descrizione';

  @override
  String get audioDescriptionProjectApplyText => 'Applica modifica';

  @override
  String get audioDescriptionProjectDeleteDescription => 'Elimina descrizione';

  @override
  String get audioDescriptionProjectDeleteConfirmation =>
      'Eliminare la descrizione selezionata dal progetto?';

  @override
  String get audioDescriptionProjectCannotDeleteLast =>
      'Non è possibile eliminare l’unica descrizione del progetto.';

  @override
  String get audioDescriptionProjectApplyVoice => 'Applica voce al progetto';

  @override
  String get audioDescriptionProjectReadingEngine => 'Motore di lettura';

  @override
  String get audioDescriptionProjectEdgeVoice => 'Voce Microsoft Edge';

  @override
  String get audioDescriptionProjectSystemVoice =>
      'Voce di sistema / VoiceOver / Android';

  @override
  String get audioDescriptionProjectVoiceLanguage => 'Lingua della voce';

  @override
  String get audioDescriptionProjectVoice => 'Voce';

  @override
  String get audioDescriptionProjectReexportMp3 => 'Esporta nuovamente MP3';

  @override
  String get audioDescriptionProjectExportSrt => 'Esporta come SRT';

  @override
  String get audioDescriptionProjectExportVtt => 'Esporta come VTT';

  @override
  String get audioDescriptionProjectNormalWithDucking => 'normale con ducking';

  @override
  String get audioDescriptionProjectExtendedPause => 'pausa estesa';

  @override
  String get audioDescriptionProjectReady => 'Progetto pronto.';

  @override
  String get audioDescriptionProjectDescriptionApplied =>
      'Descrizione verificata e salvata nel progetto.';

  @override
  String get audioDescriptionProjectDescriptionDeleted =>
      'Descrizione eliminata e progetto salvato.';

  @override
  String get audioDescriptionProjectVoiceChanged =>
      'Voce cambiata e tutte le descrizioni sono state verificate.';

  @override
  String audioDescriptionProjectDescriptionTooLong(
    String actual,
    String available,
  ) {
    return 'La descrizione sintetizzata dura $actual secondi, ma sono disponibili solo $available secondi. Il testo precedente non è stato modificato.';
  }

  @override
  String get audioDescriptionProjectSourceMissing =>
      'Il video originale non è disponibile. Sceglilo prima di riesportare l’MP3.';

  @override
  String get audioDescriptionProjectInvalid =>
      'Il file selezionato non è un progetto audiodescrizione Sonarpad valido.';

  @override
  String get audioDescriptionProjectUnsavedText =>
      'Applica prima la modifica corrente, poi riesporta l’MP3.';

  @override
  String get audioDescriptionProjectWorking => 'Elaborazione progetto…';

  @override
  String get audioDescriptionProjectExported => 'Progetto esportato.';

  @override
  String get audioDescriptionProjectSelectFirst => 'Apri prima un progetto.';

  @override
  String get audioDescriptionProjectSelectDescription =>
      'Seleziona una descrizione.';

  @override
  String audioDescriptionProjectDescriptionDetails(
    String source,
    String start,
    String end,
    String duration,
    String mode,
  ) {
    return 'Scena $source s; MP3 $start-$end s; voce $duration s; $mode';
  }

  @override
  String get audioDescriptionProjectShare => 'Condividi';

  @override
  String get audioDescriptionProjectSaveDocuments =>
      'Salva in Documenti Sonarpad';

  @override
  String get audioDescriptionProjectSavedDocuments =>
      'File salvati in Documenti Sonarpad.';

  @override
  String get audioDescriptionProjectCancel => 'Annulla';

  @override
  String get audioDescriptionProjectChooseFromFiles => 'Scegli video da File';

  @override
  String get audioDescriptionProjectImportFromPhotos => 'Importa video da Foto';

  @override
  String get newsCategoryWorld => 'Mondo';

  @override
  String get newsCategoryBusiness => 'Economia';

  @override
  String get newsCategoryTechnology => 'Tecnologia';

  @override
  String get newsCategoryEntertainment => 'Intrattenimento';

  @override
  String get newsCategorySports => 'Sport';

  @override
  String get newsCategoryHealth => 'Salute';

  @override
  String get newsArticleSubscribersOnly =>
      'Questo articolo è riservato agli abbonati.';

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
  String get podcastCategoryAll => 'Tutte le categorie';

  @override
  String get podcastCategoryArts => 'Arti';

  @override
  String get podcastCategoryBusiness => 'Affari';

  @override
  String get podcastCategoryComedy => 'Commedia';

  @override
  String get podcastCategoryEducation => 'Istruzione';

  @override
  String get podcastCategoryFiction => 'Narrativa';

  @override
  String get podcastCategoryGovernment => 'Governo';

  @override
  String get podcastCategoryHealthAndFitness => 'Salute e fitness';

  @override
  String get podcastCategoryHistory => 'Storia';

  @override
  String get podcastCategoryKidsAndFamily => 'Bambini e famiglia';

  @override
  String get podcastCategoryLeisure => 'Tempo libero';

  @override
  String get podcastCategoryMusic => 'Musica';

  @override
  String get podcastCategoryNews => 'Notizie';

  @override
  String get podcastCategoryReligionAndSpirituality =>
      'Religione e spiritualità';

  @override
  String get podcastCategoryScience => 'Scienza';

  @override
  String get podcastCategorySocietyAndCulture => 'Società e cultura';

  @override
  String get podcastCategorySports => 'Sport';

  @override
  String get podcastCategoryTechnology => 'Tecnologia';

  @override
  String get podcastCategoryTrueCrime => 'True crime';

  @override
  String get podcastCategoryTvAndFilm => 'TV e film';

  @override
  String get podcastCategoryBooks => 'Libri';

  @override
  String get podcastCategoryDesign => 'Design';

  @override
  String get podcastCategoryFashionAndBeauty => 'Moda e bellezza';

  @override
  String get podcastCategoryFood => 'Cibo';

  @override
  String get podcastCategoryPerformingArts => 'Arti performative';

  @override
  String get podcastCategoryVisualArts => 'Arti visive';

  @override
  String get podcastCategoryCareers => 'Carriere';

  @override
  String get podcastCategoryEntrepreneurship => 'Imprenditoria';

  @override
  String get podcastCategoryInvesting => 'Investimenti';

  @override
  String get podcastCategoryManagement => 'Management';

  @override
  String get podcastCategoryMarketing => 'Marketing';

  @override
  String get podcastCategoryNonProfit => 'Non profit';

  @override
  String get podcastCategoryComedyInterviews => 'Interviste comiche';

  @override
  String get podcastCategoryImprov => 'Improvvisazione';

  @override
  String get podcastCategoryStandUp => 'Stand-up';

  @override
  String get podcastCategoryCourses => 'Corsi';

  @override
  String get podcastCategoryHowTo => 'Come fare';

  @override
  String get podcastCategoryLanguageLearning => 'Apprendimento lingue';

  @override
  String get podcastCategorySelfImprovement => 'Crescita personale';

  @override
  String get podcastCategoryComedyFiction => 'Narrativa comica';

  @override
  String get podcastCategoryDrama => 'Dramma';

  @override
  String get podcastCategoryScienceFiction => 'Fantascienza';

  @override
  String get podcastCategoryAlternativeHealth => 'Salute alternativa';

  @override
  String get podcastCategoryFitness => 'Fitness';

  @override
  String get podcastCategoryMedicine => 'Medicina';

  @override
  String get podcastCategoryMentalHealth => 'Salute mentale';

  @override
  String get podcastCategoryNutrition => 'Nutrizione';

  @override
  String get podcastCategorySexuality => 'Sessualità';

  @override
  String get podcastCategoryEducationForKids => 'Educazione per bambini';

  @override
  String get podcastCategoryParenting => 'Genitorialità';

  @override
  String get podcastCategoryPetsAndAnimals => 'Animali domestici';

  @override
  String get podcastCategoryStoriesForKids => 'Storie per bambini';

  @override
  String get podcastCategoryAnimationAndManga => 'Animazione e manga';

  @override
  String get podcastCategoryAutomotive => 'Automobili';

  @override
  String get podcastCategoryAviation => 'Aviazione';

  @override
  String get podcastCategoryCrafts => 'Artigianato';

  @override
  String get podcastCategoryGames => 'Giochi';

  @override
  String get podcastCategoryHobbies => 'Hobby';

  @override
  String get podcastCategoryHomeAndGarden => 'Casa e giardino';

  @override
  String get podcastCategoryVideoGames => 'Videogiochi';

  @override
  String get podcastCategoryMusicCommentary => 'Commenti musicali';

  @override
  String get podcastCategoryMusicHistory => 'Storia della musica';

  @override
  String get podcastCategoryMusicInterviews => 'Interviste musicali';

  @override
  String get podcastCategoryBusinessNews => 'Notizie di economia';

  @override
  String get podcastCategoryDailyNews => 'Notizie quotidiane';

  @override
  String get podcastCategoryEntertainmentNews => 'Notizie di spettacolo';

  @override
  String get podcastCategoryNewsCommentary => 'Commenti alle notizie';

  @override
  String get podcastCategoryPolitics => 'Politica';

  @override
  String get podcastCategorySportsNews => 'Notizie sportive';

  @override
  String get podcastCategoryTechNews => 'Notizie tecnologiche';

  @override
  String get podcastCategoryBuddhism => 'Buddismo';

  @override
  String get podcastCategoryChristianity => 'Cristianesimo';

  @override
  String get podcastCategoryHinduism => 'Induismo';

  @override
  String get podcastCategoryIslam => 'Islam';

  @override
  String get podcastCategoryJudaism => 'Ebraismo';

  @override
  String get podcastCategoryReligion => 'Religione';

  @override
  String get podcastCategorySpirituality => 'Spiritualità';

  @override
  String get podcastCategoryAstronomy => 'Astronomia';

  @override
  String get podcastCategoryChemistry => 'Chimica';

  @override
  String get podcastCategoryEarthSciences => 'Scienze della terra';

  @override
  String get podcastCategoryLifeSciences => 'Scienze della vita';

  @override
  String get podcastCategoryMathematics => 'Matematica';

  @override
  String get podcastCategoryNaturalSciences => 'Scienze naturali';

  @override
  String get podcastCategoryNature => 'Natura';

  @override
  String get podcastCategoryPhysics => 'Fisica';

  @override
  String get podcastCategorySocialSciences => 'Scienze sociali';

  @override
  String get podcastCategoryDocumentary => 'Documentari';

  @override
  String get podcastCategoryPersonalJournals => 'Diari personali';

  @override
  String get podcastCategoryPhilosophy => 'Filosofia';

  @override
  String get podcastCategoryPlacesAndTravel => 'Luoghi e viaggi';

  @override
  String get podcastCategoryRelationships => 'Relazioni';

  @override
  String get podcastCategoryBaseball => 'Baseball';

  @override
  String get podcastCategoryBasketball => 'Pallacanestro';

  @override
  String get podcastCategoryCricket => 'Cricket';

  @override
  String get podcastCategoryFantasySports => 'Fantasy sport';

  @override
  String get podcastCategoryFootball => 'Football americano';

  @override
  String get podcastCategoryGolf => 'Golf';

  @override
  String get podcastCategoryHockey => 'Hockey';

  @override
  String get podcastCategoryRugby => 'Rugby';

  @override
  String get podcastCategoryRunning => 'Corsa';

  @override
  String get podcastCategorySoccer => 'Calcio';

  @override
  String get podcastCategorySwimming => 'Nuoto';

  @override
  String get podcastCategoryTennis => 'Tennis';

  @override
  String get podcastCategoryVolleyball => 'Pallavolo';

  @override
  String get podcastCategoryWilderness => 'Natura selvaggia';

  @override
  String get podcastCategoryWrestling => 'Lotta';

  @override
  String get podcastCategoryAfterShows => 'Dopo show';

  @override
  String get podcastCategoryFilmHistory => 'Storia del cinema';

  @override
  String get podcastCategoryFilmInterviews => 'Interviste sul cinema';

  @override
  String get podcastCategoryFilmReviews => 'Recensioni di film';

  @override
  String get podcastCategoryTvReviews => 'Recensioni TV';

  @override
  String get weatherConditionClearSky => 'Sereno';

  @override
  String get weatherConditionMainlyClear => 'Prevalentemente sereno';

  @override
  String get weatherConditionPartlyCloudy => 'Parzialmente nuvoloso';

  @override
  String get weatherConditionOvercast => 'Coperto';

  @override
  String get weatherConditionFog => 'Nebbia';

  @override
  String get weatherConditionRimeFog => 'Nebbia con brina';

  @override
  String get weatherConditionLightDrizzle => 'Pioviggine leggera';

  @override
  String get weatherConditionModerateDrizzle => 'Pioviggine moderata';

  @override
  String get weatherConditionDenseDrizzle => 'Pioviggine intensa';

  @override
  String get weatherConditionLightFreezingDrizzle =>
      'Pioviggine gelata leggera';

  @override
  String get weatherConditionDenseFreezingDrizzle =>
      'Pioviggine gelata intensa';

  @override
  String get weatherConditionLightRain => 'Pioggia leggera';

  @override
  String get weatherConditionModerateRain => 'Pioggia moderata';

  @override
  String get weatherConditionHeavyRain => 'Pioggia intensa';

  @override
  String get weatherConditionLightFreezingRain => 'Pioggia gelata leggera';

  @override
  String get weatherConditionHeavyFreezingRain => 'Pioggia gelata intensa';

  @override
  String get weatherConditionLightSnowfall => 'Neve leggera';

  @override
  String get weatherConditionModerateSnowfall => 'Neve moderata';

  @override
  String get weatherConditionHeavySnowfall => 'Neve intensa';

  @override
  String get weatherConditionSnowGrains => 'Granelli di neve';

  @override
  String get weatherConditionLightRainShowers => 'Rovesci leggeri';

  @override
  String get weatherConditionModerateRainShowers => 'Rovesci moderati';

  @override
  String get weatherConditionViolentRainShowers => 'Rovesci violenti';

  @override
  String get weatherConditionLightSnowShowers => 'Rovesci di neve leggeri';

  @override
  String get weatherConditionHeavySnowShowers => 'Rovesci di neve intensi';

  @override
  String get weatherConditionThunderstorm => 'Temporale';

  @override
  String get weatherConditionThunderstormLightHail =>
      'Temporale con grandine leggera';

  @override
  String get weatherConditionThunderstormHeavyHail =>
      'Temporale con grandine intensa';

  @override
  String get documentsImportFromFiles => 'Importa da File';

  @override
  String get sonarTubeOpenUrl => 'Apri URL';

  @override
  String get sonarTubeUrlPrompt => 'Incolla l’URL di un video YouTube';

  @override
  String get sonarMusicAll => 'Tutto';

  @override
  String get sonarMusicSong => 'Brani';

  @override
  String get sonarMusicVideo => 'Video musicali';

  @override
  String get sonarMusicAlbum => 'Album';

  @override
  String get sonarMusicAllAlbums => 'Tutti gli album';

  @override
  String get sonarMusicArtist => 'Artisti';

  @override
  String get sonarMusicPlaylist => 'Playlist';

  @override
  String get sonarMusicFavorites => 'Preferiti';

  @override
  String get sonarMusicRecent => 'Ascoltati di recente';

  @override
  String get sonarMusicOpen => 'Apri URL';

  @override
  String get sonarMusicLoad => 'Carica altri risultati';

  @override
  String get sonarMusicArtistOpen => 'Vai all’artista';

  @override
  String get sonarMusicAlbumOpen => 'Vai all’album';

  @override
  String get sonarMusicPlayAll => 'Riproduci tutto';

  @override
  String get sonarMusicShare => 'Condividi';

  @override
  String get sonarMusicAdd => 'Aggiungi ai preferiti';

  @override
  String get sonarMusicRemove => 'Rimuovi dai preferiti';

  @override
  String get sonarMusicEmpty => 'Nessun risultato';

  @override
  String get sonarMusicInvalid => 'Impossibile aprire questo elemento';

  @override
  String get sonarMusicDescription => 'Descrizione';

  @override
  String get sonarMusicShuffle => 'Riproduzione casuale';

  @override
  String get sonarMusicSave => 'Salva media';

  @override
  String get sonarMusicSuggest => 'Suggerimenti';

  @override
  String get sonarMusicSearchHint => 'Titolo, artista o album';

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
  String get cloudFilePickerLoading => 'Caricamento del file in corso';

  @override
  String get cloudFilePickerPreparing => 'Preparazione del file dal cloud…';

  @override
  String get cloudFilePickerUnknownSize => 'Caricamento in corso…';

  @override
  String get cloudFilePickerCancelling => 'Annullamento in corso…';

  @override
  String get audioPlaybackNotificationChannelName => 'Riproduzione audio';

  @override
  String get documentExportFallbackName => 'Documento';

  @override
  String get documentExportAudiobookSuffix => 'audiolibro';

  @override
  String get convertMediaWavFloat32 => '32 bit a virgola mobile';

  @override
  String get cloudFilePickerCopying => 'Copia del file in Sonarpad';

  @override
  String get audioDescriptionNonverbalVocals =>
      'Consenti descrizioni su suoni vocali non verbali';

  @override
  String get importVideoFromGallery => 'Scegli dalla galleria';

  @override
  String get sharedVideoOpen => 'Apri video';

  @override
  String get videoTypeUnavailable =>
      'Non è possibile aprire questo tipo di video.';

  @override
  String get developerReportEmailOptional =>
      'Email (facoltativa, per essere ricontattati)';

  @override
  String get developerReportEmailInvalid =>
      'Inserisci un indirizzo email valido oppure lascia il campo vuoto.';

  @override
  String get convertMediaDestination => 'Destinazione dei file convertiti';

  @override
  String get exportAskEveryTime => 'Chiedi ogni volta';

  @override
  String get selectAudioTrack => 'Seleziona traccia audio';

  @override
  String get radioSearchSongWithSonarMusic => 'Cerca il brano con SonarMusic';

  @override
  String get radioRecognizeSong => 'Riconosci brano';

  @override
  String get radioSongListening => 'Riconoscimento in corso…';

  @override
  String get radioSongNoMatch => 'Brano non riconosciuto.';

  @override
  String get radioSongFailed => 'Impossibile riconoscere il brano. Riprova.';

  @override
  String get castToDevice => 'Trasmetti a un dispositivo';

  @override
  String get castAirPlay => 'Scegli un dispositivo AirPlay';

  @override
  String get castFormatRejected =>
      'Il dispositivo non supporta questo formato.';

  @override
  String get castNoDevices =>
      'Nessun dispositivo trovato. Verifica la connessione alla stessa rete Wi-Fi e riprova.';

  @override
  String get castFailure =>
      'Trasmissione non riuscita o connessione interrotta. Puoi riprendere su questo dispositivo.';

  @override
  String get castResumeHere => 'Riprendi su questo dispositivo';

  @override
  String get settingsShowCast =>
      'Mostra «Trasmetti a un dispositivo» nei player compatibili';

  @override
  String get castStop => 'Interrompi trasmissione';

  @override
  String get settingsHideCalendarSaints => 'Nascondi i santi nel calendario';

  @override
  String get markdownFormat => 'Markdown (.md)';

  @override
  String get htmlFormat => 'HTML (.html)';

  @override
  String get recordingNotAdvancing =>
      'La registrazione non sta acquisendo nuovi dati. Controlla la connessione e riavviala se necessario.';

  @override
  String get sonarTubeChannelCourses => 'Corsi';

  @override
  String get sonarTubeChannelPodcasts => 'Podcast';

  @override
  String get favoriteVideosLatest => 'Ultimi video';

  @override
  String get favoriteVideosTitle => 'Ultimi video dai preferiti';

  @override
  String get favoriteVideosPartial =>
      'Non è stato possibile caricare alcuni canali. Sono mostrati i video degli altri canali.';

  @override
  String get favoritesSortAlphabetically => 'Ordina alfabeticamente';

  @override
  String get saveMediaContent => 'Salva contenuto';

  @override
  String get saveMp4WithAudiodescription => 'MP4 con audiodescrizione';

  @override
  String get audioDescriptionProjectSegment => 'Segmento da rianalizzare';

  @override
  String get audioDescriptionProjectReanalyze => 'Rianalizza segmento';

  @override
  String get audioDescriptionProjectReanalyzeConfirm =>
      'Rianalizzare il segmento selezionato? I testi aggiornati sostituiranno quelli corrispondenti, mantenendo i tempi salvati. Saranno aggiunte nuove descrizioni solo negli spazi disponibili. Il file audiodescritto andrà riesportato.';

  @override
  String get convertMediaDocumentAudiobookHint =>
      'Per trasformare un documento in audiolibro, vai in Documenti → Importa da File. Dopo averlo importato, scegli Esporta documento → Audiolibro MP3 (.mp3).';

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
      'RaiPlay non ha restituito un indirizzo riproducibile dopo più tentativi. Il contenuto potrebbe essere temporaneamente non disponibile. Riprova più tardi.';

  @override
  String get concertsTicketOneLogin => 'Accedi con il tuo account TicketOne';

  @override
  String get concertsTicketOneRegister => 'Registra un nuovo account TicketOne';

  @override
  String get savePdfWithoutPassword => 'Salva PDF senza password';

  @override
  String get pdfUnprotectedCopyDescription =>
      'Salva una copia del PDF senza password, mantenendo impaginazione e contenuti. Il PDF originale rimane invariato.';

  @override
  String get onlineDictionaryTitle => 'Dizionario online';

  @override
  String get onlineDictionaryWord => 'Parola:';

  @override
  String get onlineDictionaryLanguage => 'Lingua dizionario:';

  @override
  String get onlineDictionaryDefinitions => 'Definizioni';

  @override
  String get onlineDictionarySynonyms => 'Sinonimi';

  @override
  String get onlineDictionaryNotFound => 'Parola non trovata.';

  @override
  String get onlineDictionaryLimited =>
      'Risultato troppo lungo, raffina la ricerca.';

  @override
  String get onlineDictionaryTranslation => 'Lingua traduzione dizionario:';

  @override
  String get onlineDictionaryNone => 'Nessuna';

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
  String get podcastRecorderTitle => 'Registra podcast';

  @override
  String get podcastRecorderHint =>
      'Registra solo il microfono. La base musicale facoltativa viene aggiunta al termine. I volumi si applicano a tutta la registrazione. Usa le cuffie per non registrare VoiceOver dagli altoparlanti. Con l’opzione background attiva puoi cambiare app o bloccare lo schermo; altrimenti la registrazione va in pausa. Lo stereo dipende dal microfono e dal dispositivo.';

  @override
  String get podcastRecorderMicVolume => 'Volume microfono';

  @override
  String get podcastRecorderMusicVolume => 'Volume base musicale';

  @override
  String get podcastRecorderListenToMusic =>
      'Ascolta la base musicale durante la registrazione. Usa le cuffie per evitare che il microfono registri anche la base musicale.';

  @override
  String get podcastRecorderChooseMusic => 'Scegli base musicale (facoltativa)';

  @override
  String get podcastRecorderRemoveMusic => 'Rimuovi base musicale';

  @override
  String get podcastRecorderReady =>
      'Registrazione pronta. Regola i volumi, ascolta e salva.';

  @override
  String get podcastRecorderRecovered =>
      'Registrazione precedente recuperata. Puoi ascoltarla e salvarla.';

  @override
  String get podcastRecorderPermission =>
      'Consenti l’accesso al microfono nelle impostazioni del dispositivo per registrare.';

  @override
  String get podcastRecorderLeave =>
      'Vuoi uscire? La registrazione verrà fermata e conservata per la prossima apertura.';

  @override
  String get podcastRecorderDiscard =>
      'Vuoi eliminare questa registrazione? La copia eventualmente già salvata in Documenti resta disponibile.';

  @override
  String get podcastRecorderChooseIntro =>
      'Scegli sigla iniziale (facoltativa)';

  @override
  String get podcastRecorderChooseOutro => 'Scegli sigla finale (facoltativa)';

  @override
  String get podcastRecorderRemoveIntro => 'Rimuovi sigla iniziale';

  @override
  String get podcastRecorderRemoveOutro => 'Rimuovi sigla finale';

  @override
  String get dutch => 'Olandese';

  @override
  String get newsTranslateToInterface => 'Traduci in italiano';

  @override
  String get newsTranslationCompleted => 'Traduzione completata';

  @override
  String get newsTranslating => 'Traduzione in corso';

  @override
  String get newsShowOriginal => 'Mostra articolo originale';

  @override
  String get newsTranslationFailed =>
      'Traduzione non riuscita. Riprova: l’articolo originale è ancora disponibile.';

  @override
  String get newsTranslationPartial =>
      'Traduzione parziale: si è verificato un errore. Sono mostrate soltanto le parti già tradotte. Puoi tornare all’articolo originale.';

  @override
  String get translateDocument => 'Traduci documento';

  @override
  String get translationTargetLanguage => 'Lingua di destinazione';

  @override
  String get startTranslation => 'Avvia traduzione';

  @override
  String get documentTranslatedSuffix => 'tradotto';

  @override
  String get documentTranslationPartial =>
      'Traduzione parziale: un errore ha interrotto la traduzione. Il nuovo documento contiene le parti già tradotte. L’originale è rimasto intatto.';

  @override
  String get documentTranslationTextOnly =>
      'La traduzione sarà salvata in un nuovo documento di testo (.txt), senza conservare l’impaginazione originale.';

  @override
  String get translatorTitle => 'Traduttore';

  @override
  String get translationSourceLanguage => 'Lingua di partenza';

  @override
  String get translationDetectLanguage => 'Rileva automaticamente';

  @override
  String get translationInputText => 'Testo da tradurre';

  @override
  String get translationChooseFile => 'Scegli file';

  @override
  String get translationResult => 'Risultato della traduzione';

  @override
  String get translationTranslatedText => 'Testo tradotto';

  @override
  String get translationOriginalText => 'Testo originale';

  @override
  String get translationSave => 'Salva traduzione';

  @override
  String get translationLibraryDocuments => 'Documenti · Sonarpad';

  @override
  String get sonarTubeChooseTranscriptLanguage =>
      'Scegli la lingua di trascrizione';

  @override
  String get sonarTubeAutomaticCaptions =>
      'Sottotitoli generati automaticamente';

  @override
  String get mediaCutterSaveScope => 'Cosa salvare';

  @override
  String get mediaCutterSaveAll => 'Salva tutto il file';

  @override
  String mediaCutterSaveOnlyPart(int part) {
    return 'Salva solo la parte $part';
  }

  @override
  String get mediaCutterExportVideo => 'Esporta audio come video';

  @override
  String get mediaCutterAudioOnly => 'Solo audio';

  @override
  String get mediaCutterBlackVideo => 'Video con immagine nera';

  @override
  String get mediaCutterImageVideo => 'Video con immagine scelta';

  @override
  String get mediaCutterChooseImage => 'Scegli immagine';

  @override
  String get mediaCutterGoToTime => 'Vai al tempo…';

  @override
  String get mediaCutterTimeHint => 'Secondi, mm:ss oppure hh:mm:ss';

  @override
  String get mediaCutterInvalidTime =>
      'Inserisci un tempo valido entro la durata del file.';

  @override
  String get mediaCutterClearMarkers => 'Azzera marcatori';

  @override
  String get mediaCutterMarkersCleared =>
      'Marcatori azzerati. I tagli applicati sono conservati.';

  @override
  String get mediaCutterInsertMedia => 'Inserisci un altro file…';

  @override
  String get mediaCutterInsertBefore => 'Inserisci prima di…';

  @override
  String get mediaCutterAtEnd => 'Alla fine';

  @override
  String get mediaCutterMediaInserted =>
      'File inserito. I tagli e gli effetti esistenti sono conservati.';

  @override
  String get cloudSyncTitle => 'Sincronizzazione cloud';

  @override
  String get cloudSyncDescription =>
      'Sincronizza radio, notizie, TV, podcast e SonarTube. I file e le password restano sul dispositivo.';

  @override
  String get cloudSyncCreate => 'Inizia da questo dispositivo';

  @override
  String get cloudSyncJoin => 'Collega con un codice';

  @override
  String get cloudSyncCode => 'Codice di collegamento';

  @override
  String get cloudSyncNow => 'Sincronizza ora';

  @override
  String get cloudSyncInvite => 'Collega un altro dispositivo';

  @override
  String get cloudSyncCodeHelp =>
      'Sull’altro dispositivo apri Sincronizzazione cloud, scegli Ho già un codice e inserisci questo codice. È monouso e vale 10 minuti.';

  @override
  String get cloudSyncDisconnect => 'Scollega questo dispositivo';

  @override
  String get cloudSyncDisconnectConfirm =>
      'Scollegare questo dispositivo? I preferiti rimangono disponibili qui.';

  @override
  String get cloudSyncReady => 'Dispositivo collegato';

  @override
  String get cloudSyncDone => 'Sincronizzazione completata';

  @override
  String get cloudSyncLocalSaveFailed =>
      'SonarPad non è riuscito a completare il salvataggio dei dati di sincronizzazione su questo dispositivo. Riprova.';

  @override
  String get cloudSyncFailed =>
      'Sincronizzazione non riuscita. I dati locali sono conservati. Controlla la connessione e riprova. Se il dispositivo è stato revocato, scollegalo e collegalo di nuovo.';

  @override
  String get cloudSyncBadCode =>
      'Codice non valido o scaduto. Generane uno nuovo sull’altro dispositivo.';

  @override
  String get cloudSyncCollections => 'Preferiti e raccolte';

  @override
  String get cloudSyncPreferences => 'Preferenze dei moduli';

  @override
  String get sonarTubeSearchVideos => 'Video';

  @override
  String get cloudSyncHaveCode => 'Ho già un codice';

  @override
  String get cloudSyncOptions => 'Opzioni di sincronizzazione';

  @override
  String get cloudSyncFirstHelp =>
      'È il primo dispositivo? Scegli Inizia da questo dispositivo: riceverai un codice da inserire sugli altri. Se hai già un codice, scegli Ho già un codice.';

  @override
  String get cloudSyncConnectedHelp =>
      'Scegli Sincronizza ora per aggiornare preferiti e preferenze. Per collegare un altro dispositivo, genera un codice.';

  @override
  String get cloudSyncOptionsHelp =>
      'Qui puoi scegliere cosa sincronizzare o scollegare questo dispositivo. Normalmente non serve cambiare queste opzioni.';

  @override
  String get cloudSyncJoinHelp =>
      'Inserisci il codice di 8 cifre generato sull’altro dispositivo.';

  @override
  String get cloudSyncWorking => 'Sincronizzazione in corso…';

  @override
  String get cloudSyncPending => 'Modifiche in attesa di sincronizzazione.';

  @override
  String get cloudSyncUpToDate => 'Tutto sincronizzato.';

  @override
  String get cloudSyncRetrying =>
      'Sincronizzazione in attesa. Riproverò automaticamente.';

  @override
  String get cloudSyncPaused => 'Sincronizzazione disattivata nelle opzioni.';

  @override
  String cloudSyncLastUpdate(String dateTime) {
    return 'Ultima sincronizzazione: $dateTime.';
  }

  @override
  String get cloudSyncAutomaticHelp =>
      'La sincronizzazione è automatica quando usi l’app. Puoi anche scegliere Sincronizza ora.';

  @override
  String get clearFavorites => 'Svuota preferiti';

  @override
  String get confirmClearFavorites =>
      'Sei sicuro di voler rimuovere tutti i preferiti di questa sezione?';

  @override
  String get clearPodcastSubscriptions => 'Rimuovi tutte le iscrizioni';

  @override
  String get confirmClearPodcastSubscriptions =>
      'Sei sicuro di voler rimuovere tutte le iscrizioni ai podcast? I file scaricati non verranno eliminati.';

  @override
  String get podcastRecorderChannels => 'Canali di registrazione';

  @override
  String get podcastRecorderMono => 'Mono';

  @override
  String get podcastRecorderStereo => 'Stereo';

  @override
  String get podcastRecorderBackground => 'Continua a registrare in background';

  @override
  String get alphabeticalSortCompleted => 'Ordinamento alfabetico completato.';

  @override
  String get weatherDailySituation => 'Previsioni della giornata';

  @override
  String get podcastBookmarks => 'Segnalibri podcast';

  @override
  String get podcastNoBookmarks => 'Nessun segnalibro podcast.';

  @override
  String audioDescriptionRepairText(
    String time,
    String actual,
    String available,
  ) {
    return 'La descrizione a $time dura $actual s; lo spazio disponibile è $available s. Vuoi accorciare il testo?';
  }

  @override
  String get mediaCutterAudioCutMode => 'Modalità taglio audio';

  @override
  String get mediaCutterAudioCutAuto =>
      'Automatico: senza ricodifica quando possibile';

  @override
  String get mediaCutterAudioCutPrecise => 'Taglio preciso con ricodifica';

  @override
  String recordingScheduleMissed(String title) {
    return 'La registrazione programmata di «$title» non è stata completata: Sonarpad è stato riaperto dopo la fine del programma.';
  }

  @override
  String get manageAllBookmarks => 'Gestisci tutti i segnalibri';

  @override
  String get noSavedBookmarks => 'Nessun segnalibro salvato.';

  @override
  String get deleteAllBookmarks => 'Elimina tutti i segnalibri';

  @override
  String get deleteAllBookmarksConfirmation =>
      'Vuoi eliminare tutti i segnalibri? I documenti e i file multimediali non saranno eliminati.';

  @override
  String get splitDocument => 'Dividi documento';

  @override
  String get splitMethod => 'Metodo di divisione';

  @override
  String get splitByParts => 'Dividi in parti';

  @override
  String get splitByCharacters => 'Dividi in base ai caratteri';

  @override
  String get splitPartCount => 'Numero di parti';

  @override
  String get splitCharacterCount => 'Caratteri per parte';

  @override
  String get splitCustom => 'Personalizzato';

  @override
  String splitRange(int max) {
    return 'Inserisci un numero tra 1 e $max.';
  }

  @override
  String splitSaved(int count) {
    return 'Parti salvate in Documenti: $count.';
  }

  @override
  String get splitMediaFile => 'Dividi file media';

  @override
  String get la7ProtectedContentTitle => 'Contenuto protetto';

  @override
  String get la7RetryInSafari => 'Riprova in Safari';

  @override
  String get la7OpenProtectedEpisodePrompt =>
      'Vuoi riprodurre la puntata nel browser interno di Sonarpad? Se LA7 mostra il banner dei cookie, Sonarpad sceglierà «Continua senza accettare».';
}
