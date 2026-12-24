// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get libraReadingTest => 'Przetestuj czytanie za pomocą Libra TTS';

  @override
  String get libraReadingTestInfo =>
      'Nina dwukrotnie przeczyta ten sam krótki serwis informacyjny po włosku. Test można zatrzymać w każdej chwili. Czasy zostaną zapisane w diagnostyce.';

  @override
  String get libraExportEngine =>
      'Libra TTS. Wysokiej jakości głos generowany w całości na urządzeniu. Generowanie może chwilę potrwać.';

  @override
  String get libraTtsName => 'Libra TTS';

  @override
  String get libraCpuChoose => 'Ilu wątków ma używać Libra do czytania?';

  @override
  String libraCpuResult(int threads, String seconds) {
    return 'Liczba wątków: $threads, średni czas: $seconds s';
  }

  @override
  String libraCpuApplied(int threads) {
    return 'Ustawiono liczbę wątków Libra TTS na $threads.';
  }

  @override
  String get libraCpuTest =>
      'Sprawdź szybkość Libra TTS przy różnej liczbie wątków';

  @override
  String get libraCpuTestDone =>
      'Test zakończony. Czasy zapisano w dzienniku, który możesz udostępnić, wysyłając diagnostykę.';

  @override
  String get libraRemoveModel => 'Usuń model Libra TTS z urządzenia';

  @override
  String get libraRemoveConfirmation =>
      'Czy usunąć model Libra TTS? Możesz pobrać go ponownie przy kolejnym użyciu głosu Libra.';

  @override
  String get libraModelRemoved =>
      'Model Libra TTS został usunięty z urządzenia.';

  @override
  String get libraModelBusy =>
      'Model Libra TTS jest w użyciu. Spróbuj ponownie po zakończeniu operacji.';

  @override
  String get libraDownloadPrompt =>
      'Pobrać głosy Libra TTS do czytania offline? Rozmiar pobieranych danych to 778 MB. Instalacja wymaga 3 GB wolnego miejsca.';

  @override
  String get cinemaTrailerRegion =>
      'Ten zwiastun nie jest dostępny w Twoim kraju.';

  @override
  String get cinemaNoPlayableFormat =>
      'YouTube nie udostępnia tego zwiastuna w formacie, który można odtworzyć.';

  @override
  String get convertMediaVideoQuality => 'Jakość wideo';

  @override
  String get convertMediaOriginalQuality => 'Oryginalna jakość';

  @override
  String sonarTubeScheduledVideoUnavailable(String schedule) {
    return '$schedule. Ten film jest obecnie niedostępny.';
  }

  @override
  String get filterByLetter => 'Filtruj według pierwszej litery';

  @override
  String get sonarpadAudiodescriptionsSearchLabel =>
      'Szukaj audiodeskrypcji Sonarpad';

  @override
  String get goToPreviousFile => 'Przejdź do poprzedniego pliku';

  @override
  String get goToNextFile => 'Przejdź do następnego pliku';

  @override
  String get playEntireFolder => 'Odtwórz cały folder';

  @override
  String get resumeFolderPlayback => 'Wznów odtwarzanie folderu';

  @override
  String get documentsSortByDateAdded => 'Sortuj według daty dodania';

  @override
  String get documentsSortedByDateAdded =>
      'Dokumenty posortowane według daty dodania, od najnowszych.';

  @override
  String get hideVideoControls => 'Ukryj elementy sterujące wideo';

  @override
  String get showVideoControls => 'Pokaż elementy sterujące wideo';

  @override
  String get audioDescriptionDialogueOverlap =>
      'Zezwalaj na audiodeskrypcję podczas dialogów i komentarza';

  @override
  String get placesPhoneQuery => 'Wpisz numer telefonu';

  @override
  String get placesPhoneInvalid =>
      'Wpisz prawidłowy numer telefonu wraz z numerem kierunkowym.';

  @override
  String get routeDeparture => 'Odjazd';

  @override
  String get routeLeaveNow => 'Odjedź teraz';

  @override
  String get routeLeaveAt => 'Odjazd o';

  @override
  String get routeDepartureTimeZone => 'Strefa czasowa odjazdu';

  @override
  String get placesPeopleSearch => 'Szukaj osób';

  @override
  String get placesPhoneSearch => 'Szukaj numeru telefonu';

  @override
  String get cloudSyncConfirmDeletions => 'Potwierdź usunięcia';

  @override
  String get cloudSyncDeleteOutgoing =>
      'Usunąć te elementy z chmury i innych urządzeń? Wybierz Nie, jeśli nie proszono o te usunięcia.';

  @override
  String get cloudSyncDeleteIncoming =>
      'Usunąć te elementy z tego urządzenia zgodnie z chmurą? Wybierz Nie, jeśli nie proszono o te usunięcia.';

  @override
  String get cloudSyncDeletionPending =>
      'Zablokowano nieoczekiwane usunięcie. Usunięcia są synchronizowane tylko po wyraźnym poleceniu.';

  @override
  String get cloudSyncFavoriteArticles => 'Ulubione artykuły';

  @override
  String get routeTransit => 'Transport publiczny';

  @override
  String get placesCategory => 'Kategoria';

  @override
  String get placesAddress => 'Adres';

  @override
  String get placesPhone => 'Telefon';

  @override
  String get placesWebsite => 'Strona internetowa';

  @override
  String get placesRating => 'Ocena: %stars% na 5 gwiazdek';

  @override
  String get placesReviews => ' (liczba opinii: %count%)';

  @override
  String get placesUnavailable => 'brak danych';

  @override
  String get placesStatus => 'Status otwarcia';

  @override
  String get placesHours => 'Godziny otwarcia';

  @override
  String get placesHoursMissing => 'Godziny otwarcia niedostępne';

  @override
  String get placesToday => 'Dzisiaj';

  @override
  String get placesTomorrow => 'Jutro';

  @override
  String get placesRange => 'od %start% do %end%';

  @override
  String get placesNextDay => ' następnego dnia';

  @override
  String get placesQuery => 'Wpisz miejsce lub firmę';

  @override
  String get placesLocation => 'Miasto / Adres (opcjonalnie)';

  @override
  String get appTitle => 'Sonarpad';

  @override
  String get appLanguage => 'Język aplikacji';

  @override
  String get settingsTheme => 'Motyw aplikacji';

  @override
  String get settingsThemeSystem => 'Systemowy';

  @override
  String get settingsThemeLight => 'Jasny';

  @override
  String get settingsThemeDark => 'Ciemny';

  @override
  String get settingsWeatherTemperatureUnit => 'Jednostka temperatury pogody';

  @override
  String get weatherTemperatureCelsius => 'Celsjusz (°C)';

  @override
  String get weatherTemperatureFahrenheit => 'Fahrenheit (°F)';

  @override
  String get homeSemanticsLabel => 'Sonarpad, ekran główny';

  @override
  String get settings => 'Ustawienia';

  @override
  String get settingsHint => 'Otwórz ustawienia';

  @override
  String get info => 'Informacje';

  @override
  String get infoHint => 'Otwórz informacje o aplikacji';

  @override
  String get categoryReading => 'Czytanie i dokumenty';

  @override
  String get categoryMedia => 'Media i rozrywka';

  @override
  String get sonarTubeTitle => 'SonarTube';

  @override
  String get sonarTubeSearchLabel => 'Szukaj filmów, kanałów lub playlist';

  @override
  String get sonarTubeSearchType => 'Typ wyszukiwania';

  @override
  String get sonarTubeSearchAll => 'Wszystko';

  @override
  String get sonarTubeSearchPlaylists => 'Playlisty';

  @override
  String get sonarTubeSearchChannels => 'Kanały';

  @override
  String get calendarReminderHasTime => 'Ustaw godzinę';

  @override
  String get sonarTubeSearchPrompt =>
      'Wpisz wyszukiwanie, aby znaleźć filmy, kanały i playlisty.';

  @override
  String get sonarTubeNoResults => 'Nie znaleziono filmów.';

  @override
  String get sonarTubeLoadMore => 'Wczytaj więcej wyników';

  @override
  String get sonarTubeVideo => 'Film';

  @override
  String get sonarTubeChannel => 'Kanał';

  @override
  String get sonarTubePlaylist => 'Playlista';

  @override
  String get sonarTubeLive => 'Na żywo';

  @override
  String get sonarTubeResolving => 'Przygotowywanie filmu…';

  @override
  String get sonarTubeFavorites => 'Ulubione';

  @override
  String get sonarTubeSortVideos => 'Sortuj filmy';

  @override
  String get sonarTubeSortNewest => 'Najnowsze';

  @override
  String get sonarTubeSortOldest => 'Najstarsze';

  @override
  String get sonarTubeSortPopular => 'Popularne';

  @override
  String get sonarTubeVideoFavorites => 'Ulubione filmy';

  @override
  String get sonarTubeChannelFavorites => 'Ulubione kanały';

  @override
  String get sonarTubeNoVideoFavorites =>
      'Brak ulubionych filmów lub playlist.';

  @override
  String get sonarTubeNoChannelFavorites => 'Brak ulubionych kanałów.';

  @override
  String get sonarTubeAddChannelFavorite => 'Dodaj kanał do ulubionych';

  @override
  String get sonarTubeRemoveChannelFavorite => 'Usuń kanał z ulubionych';

  @override
  String get sonarTubeRecentVideos => 'Ostatnie filmy';

  @override
  String get sonarTubeDeleteRecentVideo => 'Usuń film';

  @override
  String get sonarTubeNoRecentVideos => 'Brak ostatnio oglądanych filmów.';

  @override
  String get sonarTubeConfirmClearHistory =>
      'Czy na pewno chcesz wyczyścić historię ostatnio oglądanych filmów?';

  @override
  String get sonarTubeNoFavorites =>
      'Brak ulubionych filmów, kanałów lub playlist.';

  @override
  String get sonarTubeAddFavorite => 'Dodaj do ulubionych';

  @override
  String get sonarTubeShareVideo => 'Udostępnij film';

  @override
  String get sonarTubePreviousTrack => 'Przejdź do poprzedniego filmu';

  @override
  String get sonarTubeNextTrack => 'Przejdź do następnego filmu';

  @override
  String get sonarTubeShareChannel => 'Udostępnij kanał';

  @override
  String get sonarTubeSharePlaylist => 'Udostępnij playlistę';

  @override
  String get sonarTubeRemoveFavorite => 'Usuń z ulubionych';

  @override
  String sonarTubeFavoriteAdded(String name) {
    return 'Dodano $name do ulubionych.';
  }

  @override
  String sonarTubeFavoriteRemoved(String name) {
    return 'Usunięto $name z ulubionych.';
  }

  @override
  String get categoryUtilities => 'Wyszukiwanie i narzędzia';

  @override
  String get voiceDictionaryTitle => 'Słownik głosowy';

  @override
  String get voiceDictionaryAdd => 'Dodaj wpis do słownika';

  @override
  String get voiceDictionaryOriginalWord => 'Oryginalne słowo';

  @override
  String get voiceDictionaryReplacementWord => 'Słowo zastępcze';

  @override
  String get voiceDictionaryMatchCase => 'Rozróżniaj wielkie i małe litery';

  @override
  String get voiceDictionaryIgnoreCase => 'Ignoruj wielkość liter';

  @override
  String get voiceDictionaryEntries => 'Wpisy słownika';

  @override
  String get voiceDictionaryEmpty => 'Brak wpisów w słowniku.';

  @override
  String get voiceDictionaryRemove => 'Usuń wybrany wpis';

  @override
  String get voiceDictionaryOriginalRequired => 'Wpisz oryginalne słowo.';

  @override
  String get convertMediaTitle => 'Konwertuj multimedia';

  @override
  String get convertMediaInput => 'Plik do konwersji';

  @override
  String get convertMediaOutput => 'Folder zapisu';

  @override
  String get convertMediaImage => 'Obraz';

  @override
  String get convertMediaBrowse => 'Przeglądaj...';

  @override
  String get convertMediaFormat => 'Format';

  @override
  String get convertMediaBitrate => 'Przepływność (kbps)';

  @override
  String get convertMediaOggQuality => 'Jakość (q)';

  @override
  String get convertMediaFlacCompression => 'Poziom kompresji';

  @override
  String get convertMediaWavBitDepth => 'Głębia bitowa WAV';

  @override
  String get convertMediaReady => 'Gotowe.';

  @override
  String get convertMediaRunning => 'Konwersja w toku...';

  @override
  String get convertMediaDone => 'Konwersja zakończona.';

  @override
  String get convertMediaButton => 'Konwertuj';

  @override
  String get convertMediaNoInput => 'Wybierz plik do konwersji.';

  @override
  String get convertMediaNoOutput => 'Wybierz folder zapisu.';

  @override
  String get convertMediaOutputNotWritable =>
      'Wybrany folder nie jest bezpośrednio dostępny. Plik zostanie zapisany w wewnętrznym folderze Sonarpad; po zakończeniu konwersji możesz go udostępnić lub zapisać w aplikacji Pliki.';

  @override
  String get convertMediaNoImage => 'Wybierz obraz dla filmu.';

  @override
  String get convertMediaSamePath =>
      'Plik po konwersji musi być inny niż plik źródłowy.';

  @override
  String get convertMediaInvalidBitrate =>
      'Nieprawidłowa przepływność. Wpisz wartość od 64 do 320 kbps.';

  @override
  String convertMediaFailed(Object error) {
    return 'Konwersja nie powiodła się: $error';
  }

  @override
  String get donations => 'Darowizny';

  @override
  String get donationsHint => 'Wesprzyj rozwój Sonarpad';

  @override
  String get loading => 'Ładowanie';

  @override
  String get ttsVoiceLanguage => 'Język głosu TTS';

  @override
  String get ttsVoice => 'Głos TTS';

  @override
  String get saveSettings => 'Zapisz ustawienia';

  @override
  String get settingsSaved => 'Ustawienia zapisane.';

  @override
  String get settingsSavedTitle => 'Ustawienia zapisane';

  @override
  String get sonarpadCodeValidTitle => 'Kod prawidłowy';

  @override
  String get sonarpadCodeValidMessage =>
      'Kod Sonarpad jest prawidłowy. Ustawienia zapisane.';

  @override
  String get sonarpadCodeInvalidTitle => 'Kod nieprawidłowy';

  @override
  String get sonarpadCodeInvalidMessage =>
      'Wpisany kod Sonarpad jest nieprawidłowy. Sprawdź, czy został skopiowany bez dodatkowych spacji.';

  @override
  String get streamingEditionChanges =>
      'Rozszerzono obsługę strumieniowego odtwarzania dźwięku i wideo.';

  @override
  String get audioCatalogChanges =>
      'Słuchaj online audiobooków z LibriVox i nagrań z Internet Archive. Rozpoznawaj utwory w radiu za pomocą Shazam.';

  @override
  String get saveCatalogLink => 'Zapisz link w Dokumentach';

  @override
  String get catalogLinkSaved => 'Link zapisano w Dokumentach.';

  @override
  String get podcastEditionChanges =>
      'Twórz audiodeskrypcję własnych filmów za pomocą AI, identyfikuj postacie z TMDB i nagrywaj podcasty mikrofonem. Wyszukuj podcasty w Apple Podcasts i Spreaker i słuchaj odcinków online bez zapisywania ich na urządzeniu.';

  @override
  String get localMediaEditionDescription =>
      'W Sonarpad możesz czytać i edytować dokumenty, słuchać tekstów i przeglądać wiadomości. Możesz też odtwarzać, konwertować, przycinać i łączyć własne pliki audio i wideo oraz wznawiać odtwarzanie od zakładek.';

  @override
  String get readingEditionDescription =>
      'Ta wersja Sonarpad umożliwia czytanie i edytowanie dokumentów, słuchanie tekstów za pomocą syntezy mowy i przeglądanie wiadomości. Nie zawiera sekcji Media ani katalogów audio LibriVox i Internet Archive.';

  @override
  String get infoDescription =>
      'Sonarpad to prosta aplikacja, ale bogata w funkcje. Została zaprojektowana tak, aby była dostępna z VoiceOver dla osób niewidomych i słabowidzących: pozwala słuchać wiadomości, wyszukiwać podcasty i subskrybować je, importować artykuły z Wikipedii, dodawać dokumenty do biblioteki, zapisywać je i edytować. Sonarpad jest stale aktualizowany, a każda funkcja ma ułatwiać codzienne życie.';

  @override
  String get infoAuthor => 'Autor: Ambrogio Riili';

  @override
  String get donationsIntro =>
      'Sonarpad powstał początkowo z osobistych potrzeb, ale z czasem stał się bardziej rozbudowaną aplikacją. Jego rozwój wymaga stałej pracy: ulepszania funkcji, poprawiania błędów, szukania nowych pomysłów i dokładnego testowania każdej funkcji.\n\nJeśli Sonarpad jest dla Ciebie przydatny i chcesz wesprzeć jego rozwój, możesz przekazać darowiznę.';

  @override
  String get donationsPaypalDesc =>
      'Możesz przekazać darowiznę przez PayPal pod tym linkiem:\nhttps://www.paypal.me/ambrogio86\nJeśli to możliwe, wpisz w tytule płatności „Sonarpad”.';

  @override
  String get donationsBankDesc =>
      'Możesz także wesprzeć projekt przelewem bankowym na konto należące do Ambrogio Riili.\nIBAN: IT77W0306901020100000064149\nJeśli to możliwe, podaj jasny tytuł płatności, na przykład „Sonarpad”.';

  @override
  String get donationsThanks =>
      'Każda osoba wspierająca projekt zostanie wymieniona w aplikacji i w repozytorium GitHub w sekcji wspierających, chyba że poprosi o anonimowość lub użycie pseudonimu.\n\nDziękuję Jiriemu Holzingerowi i Paoli Vagata za ich wkład.\nZa tłumaczenie na czeski dziękuję Radkowi Žaludowi i Jiriemu Holzingerowi.\nZa tłumaczenie na hiszpański dziękuję Arturo Fernandezowi Rivasowi.\n\nOgromne podziękowania dla Leonardo Graziano, Paolo Marcelli, Tiziano Ferraro oraz całej grupy Tecnologia accessibile za całe wsparcie w codziennym ulepszaniu tego wspaniałego projektu.';

  @override
  String get news => 'Wiadomości';

  @override
  String get newsHint => 'Otwórz wiadomości z Google News RSS';

  @override
  String get podcasts => 'Podcasty';

  @override
  String get podcastsHint =>
      'Subskrybuj podcasty, odtwarzaj lub pobieraj odcinki';

  @override
  String get importFromWikipedia => 'Wikipedia';

  @override
  String get wikipediaHint => 'Wyszukaj artykuł w Wikipedii i zaimportuj tekst';

  @override
  String get newsCategoryTop => 'Najważniejsze';

  @override
  String get settingsHomeGrouping =>
      'Włącz grupowanie ikon na ekranie głównym w kategorie';

  @override
  String get settingsHomeGroupingHint =>
      'Po wyłączeniu główne ikony będą pokazane jako jedna lista bez podfolderów';

  @override
  String get newsCategoryMyCity => 'Moje miasto';

  @override
  String get newsLocalCityLabel => 'Wpisz swoje miasto';

  @override
  String get newsLocalCityHint =>
      'Popraw miasto używane dla wiadomości lokalnych';

  @override
  String get update => 'Aktualizuj';

  @override
  String get moveUp => 'Przenieś w górę';

  @override
  String get moveDown => 'Przenieś w dół';

  @override
  String get hide => 'Ukryj';

  @override
  String get moveToPosition => 'Przenieś na pozycję';

  @override
  String positionLabel(int position, String targetName) {
    return 'Pozycja $position: przed $targetName';
  }

  @override
  String get positionLabelLast => 'Ostatnia pozycja';

  @override
  String get restoreHiddenSources => 'Przywróć ukryte źródła';

  @override
  String get addCustomNewsSource => 'Dodaj własne źródło RSS';

  @override
  String get newsSourceName => 'Nazwa źródła lub strony';

  @override
  String get newsSourceUrlOrSearch =>
      'URL strony, kanał RSS albo słowo do wyszukania';

  @override
  String get deleteNewsSource => 'Usuń';

  @override
  String get importRssSourcesFromOpml => 'Importuj źródła RSS z OPML';

  @override
  String get exportRssSourcesToOpml => 'Eksportuj źródła RSS do OPML';

  @override
  String rssImportComplete(int count) {
    return 'Zaimportowane źródła RSS: $count';
  }

  @override
  String rssImportError(Object error) {
    return 'Błąd importu RSS: $error';
  }

  @override
  String get rssExportComplete => 'Źródła RSS wyeksportowane';

  @override
  String rssExportError(Object error) {
    return 'Błąd eksportu RSS: $error';
  }

  @override
  String get articleTextSemantics => 'Tekst artykułu';

  @override
  String get newsLanguage => 'Język wiadomości';

  @override
  String get loadingNews => 'Ładowanie wiadomości';

  @override
  String error(Object error) {
    return 'Błąd: $error';
  }

  @override
  String get noNewsFound => 'Nie znaleziono wiadomości';

  @override
  String get loadingArticle => 'Ładowanie artykułu';

  @override
  String get noFullArticleFound =>
      'Pełny artykuł jest niedostępny. Pokazuję streszczenie z kanału.';

  @override
  String get italian => 'Włoski';

  @override
  String get english => 'Angielski';

  @override
  String get french => 'Francuski';

  @override
  String get spanish => 'Hiszpański';

  @override
  String get german => 'Niemiecki';

  @override
  String get newsSource => 'Źródło wiadomości';

  @override
  String get article => 'Artykuł';

  @override
  String get articlePreview => 'Podgląd artykułu';

  @override
  String get readFullArticle => 'Przeczytaj cały artykuł';

  @override
  String get extractingReaderArticleText =>
      'Wyodrębniam tekst w trybie czytania...';

  @override
  String get extractingVisibleArticleText =>
      'Wyodrębniam widoczny tekst ze strony...';

  @override
  String source(String source) {
    return 'Źródło: $source';
  }

  @override
  String get readyStatus => 'Gotowe.';

  @override
  String get preparingEdgeTts => 'Przygotowuję czytanie Edge TTS w blokach...';

  @override
  String get noTextToRead => 'Brak tekstu do przeczytania.';

  @override
  String chunkCreated(int index, int total) {
    return 'Utworzono blok $index z $total. Trwa czytanie...';
  }

  @override
  String playingChunk(int index, int total, int size) {
    return 'Odtwarzam blok $index z $total ($size bajtów)...';
  }

  @override
  String readingFinished(int readyChunks, int totalChunks, String libraryPath) {
    return 'Czytanie zakończone. Utworzone bloki: $readyChunks/$totalChunks. Biblioteka: $libraryPath';
  }

  @override
  String get libraryNotSpecified => 'nie podano';

  @override
  String get readingStopped => 'Czytanie przerwane.';

  @override
  String edgeTtsError(Object error) {
    return 'Błąd Edge TTS: $error';
  }

  @override
  String audioChunksReady(int readyChunks, int totalChunks) {
    return 'Gotowe bloki audio: $readyChunks / $totalChunks';
  }

  @override
  String get readingInProgress => 'Czytanie w toku...';

  @override
  String get readWithEdgeTts => 'Rozpocznij czytanie';

  @override
  String get stopReading => 'Zatrzymaj czytanie';

  @override
  String get startReading => 'Rozpocznij czytanie';

  @override
  String get resumeReading => 'Wznów czytanie';

  @override
  String get pauseReading => 'Pauza';

  @override
  String get openOriginalArticle => 'Otwórz oryginalny artykuł';

  @override
  String get searchPodcasts => 'Szukaj podcastów';

  @override
  String get podcastName => 'Nazwa podcastu';

  @override
  String get podcastSearchHint =>
      'Przykład: technologia, historia, nazwa podcastu...';

  @override
  String get searchCountry => 'Kraj wyszukiwania';

  @override
  String get browsePodcastCountries => 'Przeglądaj według kraju';

  @override
  String get podcastCountries => 'Kraje podcastów';

  @override
  String get podcastCategory => 'Kategoria podcastu';

  @override
  String get browsePodcastCategories => 'Przeglądaj kategorie';

  @override
  String get selectedPodcastCategory => 'Wybrana kategoria';

  @override
  String get selectedRecently => 'ostatnio wybrane';

  @override
  String get podcastCategories => 'Kategorie podcastów';

  @override
  String get countryItaly => 'Włochy';

  @override
  String get countryUnitedStatesEnglish => 'Stany Zjednoczone / angielski';

  @override
  String get countryUnitedKingdom => 'Wielka Brytania';

  @override
  String get countrySpain => 'Hiszpania';

  @override
  String get countryFrance => 'Francja';

  @override
  String get searchInProgress => 'Wyszukiwanie w toku...';

  @override
  String get newsReadArticles => 'Przeczytane artykuły';

  @override
  String get weatherRecentCities => 'Ostatnie miasta';

  @override
  String podcastResultsFound(int count) {
    return 'Znaleziono podcasty: $count';
  }

  @override
  String podcastSearchError(Object error) {
    return 'Błąd wyszukiwania podcastów: $error';
  }

  @override
  String subscribedTo(String title) {
    return 'Zasubskrybowano $title';
  }

  @override
  String subscriptionError(Object error) {
    return 'Błąd subskrypcji: $error';
  }

  @override
  String podcastSubscriptionError(Object error) {
    return 'Błąd subskrypcji podcastu: $error';
  }

  @override
  String get searchResults => 'Wyniki wyszukiwania';

  @override
  String get podcastInfo => 'Informacje o podcaście';

  @override
  String get podcastQuickSubscribe => 'Szybka subskrypcja';

  @override
  String get subscribe => 'Subskrybuj';

  @override
  String get openPodcast => 'Otwórz podcast';

  @override
  String get viewEpisodes => 'Zobacz odcinki';

  @override
  String get podcastAuthor => 'Autor';

  @override
  String get noPodcastDescription => 'Brak opisu.';

  @override
  String get noPodcastResults => 'Nie znaleziono podcastów.';

  @override
  String get loadingPodcastInfo => 'Ładowanie informacji o podcaście';

  @override
  String get podcastArtwork => 'Okładka podcastu';

  @override
  String get addFeedUrlManually => 'Dodaj ręcznie adres kanału RSS';

  @override
  String get podcastFeedUrl => 'Adres kanału RSS podcastu';

  @override
  String get subscribeFromUrl => 'Subskrybuj z URL';

  @override
  String get subscribedPodcasts => 'Subskrybowane podcasty';

  @override
  String get noSubscribedPodcasts =>
      'Brak subskrybowanych podcastów. Wyszukaj podcast i dotknij wyniku, aby go subskrybować.';

  @override
  String get localAudioFiles => 'Lokalne pliki audio';

  @override
  String get noLocalAudioFiles => 'Nie znaleziono lokalnych plików audio.';

  @override
  String get importAudioFromITunes => 'Importuj lokalne pliki audio';

  @override
  String localAudioFilesFound(int count) {
    return 'Znaleziono lokalne pliki audio: $count';
  }

  @override
  String get importPodcastsFromFile => 'Importuj podcasty z pliku';

  @override
  String get exportPodcastsToFile => 'Eksportuj podcasty do pliku OPML';

  @override
  String podcastImportComplete(int count) {
    return 'Zaimportowane podcasty: $count';
  }

  @override
  String podcastImportError(Object error) {
    return 'Błąd importu podcastów: $error';
  }

  @override
  String get podcastInvalidOpmlFile =>
      'Nieprawidłowy plik. Wybierz plik OPML lub XML.';

  @override
  String get podcastExportComplete => 'Podcasty wyeksportowane';

  @override
  String podcastExportError(Object error) {
    return 'Błąd eksportu podcastów: $error';
  }

  @override
  String get loadingEpisodes => 'Ładowanie odcinków';

  @override
  String get noAudioEpisodesFound => 'Nie znaleziono odcinków audio w kanale.';

  @override
  String get episodes => 'Odcinki';

  @override
  String get episodeActions => 'Akcje odcinka';

  @override
  String downloaded(String path) {
    return 'Pobrano: $path';
  }

  @override
  String episodeError(Object error) {
    return 'Błąd odcinka: $error';
  }

  @override
  String get play => 'Odtwórz';

  @override
  String get pause => 'Pauza';

  @override
  String get rewind15s => 'Cofnij 15 s';

  @override
  String get forward15s => 'Do przodu 15 s';

  @override
  String get stop => 'Stop';

  @override
  String get back => 'Wstecz';

  @override
  String get goToHome => 'Przejdź do strony głównej';

  @override
  String get episodePlayer => 'Odtwarzacz odcinka';

  @override
  String nowPlayingTitle(String title) {
    return 'Teraz odtwarzane: $title';
  }

  @override
  String get loadingEpisodeAudio => 'Ładowanie dźwięku odcinka';

  @override
  String get playbackPosition => 'Pozycja';

  @override
  String playbackPositionValue(String position, String duration) {
    return '$position z $duration';
  }

  @override
  String get adjustVolume => 'Reguluj głośność';

  @override
  String volumeValue(int percentage) {
    return 'Głośność: $percentage%';
  }

  @override
  String get download => 'Pobierz';

  @override
  String get searchWikipedia => 'Szukaj w Wikipedii';

  @override
  String get wikipediaLanguage => 'Język Wikipedii';

  @override
  String get search => 'Szukaj';

  @override
  String get wikipediaSearch => 'Wyszukiwanie w Wikipedii';

  @override
  String get wikipediaImporting => 'Import z Wikipedii';

  @override
  String get noWikipediaResults => 'Nie znaleziono wyników w Wikipedii';

  @override
  String get wikipediaImportMode => 'Tryb importu';

  @override
  String get wikipediaImportWholeArticle => 'Cały artykuł';

  @override
  String get documents => 'Dokumenty';

  @override
  String get documentsHint => 'Otwórz bibliotekę dokumentów';

  @override
  String get documentLibrary => 'Biblioteka dokumentów';

  @override
  String get addToLibrary => 'Dodaj do biblioteki';

  @override
  String get documentImportSelectionMode =>
      'Czy chcesz wybrać jeden dokument czy wiele dokumentów?';

  @override
  String get documentImportSingle => 'Jeden dokument';

  @override
  String get documentImportMultiple => 'Wiele dokumentów';

  @override
  String get noDocuments => 'Brak dokumentów. Dodaj plik.';

  @override
  String get noDocumentsInLibrary => 'Brak dokumentów w bibliotece.';

  @override
  String get documentAdded => 'Dokument dodany';

  @override
  String get documentsAdded => 'Dokumenty dodane';

  @override
  String get importDocumentsFromITunes =>
      'Importuj dokumenty z iTunes / Apple Devices';

  @override
  String sharedDocumentsImportComplete(int count) {
    return 'Dokumenty zaimportowane z iTunes / Apple Devices: $count';
  }

  @override
  String libraryLoadError(Object error) {
    return 'Błąd ładowania biblioteki: $error';
  }

  @override
  String fileOpenError(Object error) {
    return 'Błąd otwierania pliku: $error';
  }

  @override
  String get filePathUnavailable => 'Ścieżka pliku niedostępna.';

  @override
  String fileInaccessible(String name) {
    return 'Plik niedostępny: $name';
  }

  @override
  String documentAddError(Object error) {
    return 'Błąd dodawania dokumentu: $error';
  }

  @override
  String documentRemoveError(Object error) {
    return 'Błąd usuwania: $error';
  }

  @override
  String get noExportableTextFound => 'Nie znaleziono tekstu do eksportu.';

  @override
  String get modifiedDocumentNoExportableText =>
      'Zmodyfikowany dokument nie zawiera tekstu do eksportu.';

  @override
  String get documentRemoved => 'Dokument usunięty';

  @override
  String get folderRemoved => 'Folder usunięty';

  @override
  String get removeFolder => 'Usuń folder';

  @override
  String get removeDocument => 'Usuń dokument';

  @override
  String get writeNewDocument => 'Napisz nowy dokument';

  @override
  String get addDocumentToLibraryHint =>
      'Dodaj dokument do biblioteki. Przeglądaj pliki urządzenia i dodaj je.';

  @override
  String get documentTypeLabel => 'Dokument';

  @override
  String get documentPosition => 'Pozycja dokumentu';

  @override
  String get documentRemainingLessThanOneMinute =>
      'pozostało mniej niż 1 minuta';

  @override
  String documentRemainingMinutes(int minutes) {
    return 'pozostało około $minutes minut';
  }

  @override
  String documentRemainingHours(int hours) {
    return 'pozostało około $hours godzin';
  }

  @override
  String documentRemainingHoursMinutes(int hours, int minutes) {
    return 'pozostało około $hours godz. i $minutes min';
  }

  @override
  String get folderTypeLabel => 'Folder';

  @override
  String documentAddedOn(String date) {
    return 'dodano $date';
  }

  @override
  String documentTypeDescription(String extension) {
    return 'typ $extension';
  }

  @override
  String get openFolderHint => 'Dotknij dwukrotnie, aby otworzyć folder';

  @override
  String get openDocumentHint =>
      'Dotknij dwukrotnie, aby otworzyć i przeczytać dokument';

  @override
  String removeItem(String name) {
    return 'Usuń $name';
  }

  @override
  String get removePodcast => 'Usuń podcast';

  @override
  String get podcastRemoved => 'Podcast usunięty';

  @override
  String get documentPickerError => 'Błąd otwierania pliku';

  @override
  String get readDocument => 'Czytaj dokument';

  @override
  String get documentReaderTitle => 'Czytnik dokumentów';

  @override
  String get documentReaderEditHint =>
      'Dotknij akapitu, aby go edytować. Przesuń w górę lub w dół, aby dodać zakładkę.';

  @override
  String get goToDocumentStart => 'Przejdź do początku dokumentu';

  @override
  String get goToDocumentEnd => 'Przejdź do końca dokumentu';

  @override
  String get documentParagraphSelectionStartAction =>
      'Rozpocznij zaznaczanie akapitów';

  @override
  String get documentParagraphSelectionTapHint =>
      'Tryb zaznaczania jest aktywny. Stuknij dwukrotnie, aby zaznaczyć lub odznaczyć ten akapit.';

  @override
  String get documentParagraphSelectionStarted =>
      'Tryb zaznaczania jest aktywny. Akapit zaznaczony. Stuknij dwukrotnie inne akapity, aby je zaznaczyć.';

  @override
  String documentParagraphSelectedAnnouncement(int count) {
    return 'Akapit zaznaczony. Łącznie zaznaczono: $count.';
  }

  @override
  String documentParagraphDeselectedAnnouncement(int count) {
    return 'Akapit odznaczony. Łącznie zaznaczono: $count.';
  }

  @override
  String documentParagraphSelectionCount(int count) {
    return 'Zaznaczone: $count';
  }

  @override
  String get documentDeleteSelectedParagraphs => 'Usuń zaznaczone akapity';

  @override
  String documentDeleteSelectedParagraphsConfirmation(int count) {
    return 'Usunąć zaznaczone akapity? Łącznie: $count.';
  }

  @override
  String documentSelectedParagraphsDeleted(int count) {
    return 'Usunięte akapity: $count.';
  }

  @override
  String get documentExitParagraphSelection => 'Zakończ zaznaczanie akapitów';

  @override
  String get documentParagraphSelectionExited => 'Tryb zaznaczania wyłączony.';

  @override
  String get documentBookmarkHintSet =>
      'Przesuń w górę lub w dół, aby ustawić zakładkę.';

  @override
  String get documentEditParagraphActionHint =>
      'Dotknij dwukrotnie, aby edytować ten akapit. ';

  @override
  String get documentBookmarkHintReplace =>
      'Przesuń w górę lub w dół, aby usunąć istniejącą zakładkę albo zastąpić ją tym akapitem.';

  @override
  String get documentSetBookmarkAction => 'Dodaj nową zakładkę';

  @override
  String get documentRemoveBookmarkAction => 'Usuń zakładkę';

  @override
  String get documentReplaceBookmarkAction => 'Usuń i dodaj nową zakładkę';

  @override
  String get searchInDocument => 'Szukaj w dokumencie';

  @override
  String get documentIndex => 'Spis treści';

  @override
  String get documentSearchFieldLabel => 'Szukany tekst';

  @override
  String get documentSearchFieldHint => 'Słowo lub fraza do znalezienia';

  @override
  String get documentSearchEmptyQuery => 'Wpisz tekst do wyszukania.';

  @override
  String get documentSearchResultsTitle => 'Wyniki wyszukiwania w dokumencie';

  @override
  String noDocumentSearchResults(String query) {
    return 'Nie znaleziono wyników dla $query.';
  }

  @override
  String documentSearchResultParagraph(int number) {
    return 'Akapit $number';
  }

  @override
  String get edit => 'Edytuj';

  @override
  String get save => 'Zapisz';

  @override
  String get cancel => 'Anuluj';

  @override
  String get settingsReadingEngine => 'Silnik czytania';

  @override
  String get settingsEdgeTtsQuality => 'Edge TTS (wysoka jakość online)';

  @override
  String get settingsSystemVoices => 'Głosy systemowe (VoiceOver / Google)';

  @override
  String get settingsNoSystemVoices => 'Brak dostępnych głosów systemowych.';

  @override
  String get settingsDefaultVoiceHint => 'Głos domyślny';

  @override
  String get settingsDefaultVoice => 'Domyślny';

  @override
  String get settingsVoiceSpeed => 'Prędkość: ';

  @override
  String get settingsVoicePitch => 'Wysokość głosu: ';

  @override
  String get settingsVoiceSpeedLabel => 'Prędkość czytania';

  @override
  String get settingsVoicePitchLabel => 'Wysokość głosu';

  @override
  String get settingsTestVoice => 'Testuj głos';

  @override
  String get settingsTestingVoice => 'Odtwarzanie...';

  @override
  String get settingsVoiceTestText => 'To jest test wybranego głosu.';

  @override
  String settingsVoiceTestError(Object error) {
    return 'Błąd testu głosu: $error';
  }

  @override
  String settingsVoiceSaveError(Object error) {
    return 'Błąd zapisu głosu TTS: $error';
  }

  @override
  String get settingsUnsavedTitle => 'Niezapisane zmiany';

  @override
  String get settingsUnsavedMessage =>
      'Czy chcesz zapisać zmiany przed opuszczeniem ustawień?';

  @override
  String get settingsExitWithoutSaving => 'Wyjdź bez zapisywania';

  @override
  String get settingsSystemLanguage => 'Język systemowy';

  @override
  String get settingsSystemVoice => 'Głos systemowy';

  @override
  String get settingsAutoBookmark => 'Automatyczne wznawianie';

  @override
  String get settingsDocumentBookmarkHint =>
      'Wznów czytanie dokumentów od miejsca przerwania.';

  @override
  String get manageDocumentBookmarks => 'Zarządzaj zakładkami dokumentów';

  @override
  String get settingsLandscapeVideoHint =>
      'Wyświetlaj filmy na pełnym ekranie w orientacji poziomej.';

  @override
  String get settingsPodcastMediaSpeedHint =>
      'Pokaż regulację prędkości odtwarzania plików multimedialnych.';

  @override
  String get settingsAutoBookmarkHint =>
      'Wznawiaj dokumenty, podcasty i multimedia od miejsca przerwania.';

  @override
  String get settingsDocumentSliderStep => 'Krok suwaka dokumentu';

  @override
  String get settingsDocumentSliderStepHint =>
      'Określa, o ile przesuwa się suwak pozycji dokumentu po przesunięciu palcem w górę lub w dół.';

  @override
  String get settingsReadingSleepTimer => 'Timer wyłączania czytania';

  @override
  String get settingsReadingSleepTimerOff => 'Wyłączony';

  @override
  String settingsReadingSleepTimerMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String get settingsReadingSleepTimerHint =>
      'Automatycznie zatrzymuje czytanie bieżącego dokumentu po wybranym czasie i zapisuje miejsce zatrzymania. Odliczanie zaczyna się od nowa przy każdym uruchomieniu czytania dokumentu.';

  @override
  String get documentReadingSleepTimerStopped =>
      'Timer wyłączania: czytanie zatrzymane, a pozycja zapisana.';

  @override
  String get settingsSeekStep =>
      'Krok przewijania wstecz / do przodu dla mediów';

  @override
  String get aiChatIntro => 'Jestem Sonarpad AI. Jak mogę pomóc?';

  @override
  String get meteoTitle => 'Pogoda';

  @override
  String get weatherCity => 'Miasto';

  @override
  String get weatherCityHint => 'Przykład: Warszawa';

  @override
  String get weatherCityNotFound => 'Nie znaleziono miasta';

  @override
  String get weatherSearchError => 'Błąd podczas wyszukiwania';

  @override
  String get weatherToday => 'Dzisiaj';

  @override
  String get weatherCurrentSituation => 'Aktualna sytuacja';

  @override
  String get weatherTomorrow => 'Jutro';

  @override
  String get weatherChooseDay => 'Wybierz dzień';

  @override
  String get tvRecordingChooseDay => 'Wybierz dzień';

  @override
  String get weatherCurrentTemperature => 'Aktualna temperatura';

  @override
  String get weatherMaxTemperature => 'Temperatura maksymalna';

  @override
  String get weatherMinTemperature => 'Temperatura minimalna';

  @override
  String get weatherPrecipitation => 'Opady';

  @override
  String get weatherPrecipitationProbability => 'Prawdopodobieństwo opadów';

  @override
  String get weatherWind => 'Wiatr';

  @override
  String get weatherRelativeHumidity => 'Wilgotność względna';

  @override
  String get settingsSecretCode => 'Kod Sonarpad dla dodatkowych funkcji';

  @override
  String get settingsRequestCode => 'Poproś autora o kod';

  @override
  String get settingsPasteCode => 'Wklej kod';

  @override
  String get settingsCancel => 'Anuluj';

  @override
  String get settingsSend => 'Wyślij';

  @override
  String get settingsFillFieldsCode =>
      'Wypełnij wszystkie pola, aby poprosić o kod.';

  @override
  String get settingsName => 'Imię';

  @override
  String get settingsSurname => 'Nazwisko';

  @override
  String get settingsEmail => 'Email';

  @override
  String get settingsOperatingSystem => 'System operacyjny';

  @override
  String settingsCodeRequestBody(
    String name,
    String surname,
    String email,
    String os,
  ) {
    return 'Imię: $name; Nazwisko: $surname; Email: $email; System operacyjny: $os';
  }

  @override
  String get settingsNameOptional => 'Imię (opcjonalnie)';

  @override
  String get settingsMessageOptional => 'Wiadomość (opcjonalnie)';

  @override
  String get settingsVerifyCodeAndSave => 'Sprawdzanie kodu i zapisywanie...';

  @override
  String get settingsViewSysLog => 'Pokaż dziennik systemowy';

  @override
  String settingsMailOpenError(Object error) {
    return 'Błąd otwierania poczty: $error';
  }

  @override
  String get ok => 'OK';

  @override
  String get yes => 'Tak';

  @override
  String get no => 'Nie';

  @override
  String get invia => 'Wyślij';

  @override
  String get saveArticle => 'Zapisz artykuł';

  @override
  String get shareArticle => 'Udostępnij artykuł';

  @override
  String get shareArticleAsTxt => 'Udostępnij artykuł jako TXT';

  @override
  String get articleSavedSuccess => 'Artykuł zapisany w Dokumentach';

  @override
  String get annulla => 'Anuluj';

  @override
  String get compilaTuttiICampiPerRichiedereIlCodice =>
      'Wypełnij wszystkie pola, aby poprosić o kod.';

  @override
  String get selectFolder => 'Wybierz folder';

  @override
  String get shareOriginalFile => 'Udostępnij oryginalny plik';

  @override
  String get exportDocument => 'Eksportuj dokument';

  @override
  String get exportFolderZip => 'Eksportuj folder jako ZIP';

  @override
  String get exportFormatPrompt =>
      'W jakim formacie chcesz wyeksportować dokument?';

  @override
  String get textFormat => 'Tekst (.txt)';

  @override
  String get pdfFormat => 'PDF (.pdf)';

  @override
  String get docxFormat => 'DOCX (.docx)';

  @override
  String get epubFormat => 'EPUB (.epub)';

  @override
  String get exportError => 'Błąd eksportu';

  @override
  String get newFolder => 'Nowy folder';

  @override
  String get folderNameHint => 'Nazwa folderu';

  @override
  String get create => 'Utwórz';

  @override
  String get createNewFolder => 'Utwórz nowy folder';

  @override
  String get importExternalSources => 'Importuj ze źródeł zewnętrznych';

  @override
  String get importExternalSourcesTitle => 'Źródła zewnętrzne';

  @override
  String get importFromDropbox => 'Importuj dokumenty z Dropbox';

  @override
  String get importFromProjectGutenberg => 'Importuj z Project Gutenberg';

  @override
  String get projectGutenbergImportUnavailable =>
      'Import z Project Gutenberg nie jest jeszcze dostępny.';

  @override
  String get importFromInternetArchive => 'Importuj z Internet Archive';

  @override
  String get internetArchiveTitle => 'Internet Archive';

  @override
  String get internetArchiveSearchLabel => 'Szukaj audio';

  @override
  String get internetArchiveSourceLabel => 'Źródło';

  @override
  String get internetArchiveOldTimeRadio => 'Old Time Radio';

  @override
  String get internetArchiveSpeeches => 'Przemówienia historyczne';

  @override
  String get internetArchiveLiveMusic => 'Live Music Archive';

  @override
  String get internetArchiveNoItemsFound => 'Nie znaleziono elementów audio.';

  @override
  String get saveAudioInDocuments => 'Zapisz dźwięk w Dokumentach';

  @override
  String get audioSavedInDocuments => 'Dźwięk zapisany w Dokumentach.';

  @override
  String get noAudioTracksAvailable => 'Brak dostępnych ścieżek audio.';

  @override
  String get importFromLibriVox => 'Importuj z LibriVox';

  @override
  String get gutenbergSearchLabel => 'Szukaj książki lub autora';

  @override
  String get sourceLanguageLabel => 'Język';

  @override
  String get noGutenbergBooksFound => 'Nie znaleziono książek.';

  @override
  String get loadMore => 'Załaduj więcej';

  @override
  String sourceLanguageValue(String language) {
    return 'Język: $language';
  }

  @override
  String get gutenbergImportAndRead => 'Importuj i czytaj';

  @override
  String get gutenbergImporting => 'Importowanie...';

  @override
  String get librivoxSearchLabel => 'Szukaj audiobooka';

  @override
  String get noLibrivoxAudiobooksFound => 'Nie znaleziono audiobooków.';

  @override
  String get librivoxAudiobookSaved => 'Audiobook zapisany w Dokumentach.';

  @override
  String get librivoxSaveAudiobook => 'Zapisz audiobook w Dokumentach';

  @override
  String get librivoxSaving => 'Zapisywanie...';

  @override
  String get librivoxNoAudioTracks => 'Brak dostępnych ścieżek audio.';

  @override
  String get librivoxNotTextExportable =>
      'Audiobooków LibriVox nie można eksportować jako tekstu.';

  @override
  String sourceDurationValue(String duration) {
    return 'Czas trwania: $duration';
  }

  @override
  String get importFromPoetryDb => 'Importuj z PoetryDB';

  @override
  String get poetryDbSearchLabel => 'Szukaj wiersza';

  @override
  String get poetryDbSearchBy => 'Szukaj według';

  @override
  String get poetryDbSearchByTitle => 'Tytuł';

  @override
  String get poetryDbSearchByAuthor => 'Autor';

  @override
  String get poetryDbNoPoemsFound => 'Nie znaleziono wierszy.';

  @override
  String poetryDbLineCount(int count) {
    return '$count wersów';
  }

  @override
  String get moveDocument => 'Przenieś dokument';

  @override
  String get documentMoved => 'Przeniesiono poprawnie';

  @override
  String get outOfFolder => 'Poza folderem';

  @override
  String get moveToAnotherFolder => 'Przenieś do innego folderu...';

  @override
  String get ttsError => 'Błąd TTS';

  @override
  String get editParagraph => 'Edytuj akapit';

  @override
  String get editParagraphTextField => 'Pole tekstowe do edycji akapitu';

  @override
  String get editParagraphHint => 'Edytuj tekst akapitu';

  @override
  String get applyAndSave => 'Zastosuj i zapisz';

  @override
  String get textEditedAndSaved =>
      'Tekst zmieniony i zapisany w bieżącym dokumencie.';

  @override
  String get saveError => 'Błąd podczas zapisywania';

  @override
  String get docSavedInLibrary => 'Dokument zapisany w bibliotece';

  @override
  String get saveInLibrary => 'Zapisz w bibliotece';

  @override
  String get documentTextLabel => 'Tekst dokumentu';

  @override
  String get modifiedInSonarpad => 'Zmodyfikowano w Sonarpad';

  @override
  String get noTextAvailableForDocument => 'Brak tekstu dla tego dokumentu.';

  @override
  String bookmarkSet(int index) {
    return 'Zakładka ustawiona przy akapicie $index.';
  }

  @override
  String get bookmarkRemoved => 'Zakładka usunięta.';

  @override
  String get docEmpty => 'Dokument jest pusty';

  @override
  String get docSavedSuccessfully => 'Dokument zapisany poprawnie!';

  @override
  String get writeDocument => 'Napisz dokument';

  @override
  String get documentTitleOptional => 'Tytuł (opcjonalnie)';

  @override
  String get documentTitleHint => 'Przykład: notatki zakupowe';

  @override
  String get documentTextField => 'Tekst dokumentu';

  @override
  String get documentTextHint => 'Zacznij pisać tutaj...';

  @override
  String get newDocumentDefaultName => 'Nowy_Dokument';

  @override
  String get saving => 'Zapisywanie...';

  @override
  String get saveDocument => 'Zapisz dokument';

  @override
  String get addRssSource => 'Dodaj źródło RSS';

  @override
  String get add => 'Dodaj';

  @override
  String get errorPrefix => 'Błąd';

  @override
  String versionBuild(String version, String buildNumber) {
    return 'Wersja $version (Build $buildNumber)';
  }

  @override
  String get whatIsNew => 'Co nowego';

  @override
  String whatIsNewInVersion(String version) {
    return 'Co nowego w wersji $version';
  }

  @override
  String changelogLoadError(Object error) {
    return 'Błąd ładowania nowości: $error';
  }

  @override
  String get visitSonarpadSite => 'Odwiedź stronę Sonarpad';

  @override
  String visitSonarpadSiteWithUrl(String url) {
    return 'Odwiedź stronę Sonarpad: $url';
  }

  @override
  String get nowPlaying => 'Teraz odtwarzane';

  @override
  String openImportedDocument(String name) {
    return 'Czy chcesz otworzyć „$name”?';
  }

  @override
  String get fileImported => 'Plik zaimportowany';

  @override
  String importZipError(Object error) {
    return 'Błąd importu ZIP: $error';
  }

  @override
  String get dropboxLoginPrompt =>
      'Zaloguj się do Dropbox, aby importować dokumenty.';

  @override
  String get loginToDropbox => 'Zaloguj się do Dropbox';

  @override
  String get logoutFromDropbox => 'Wyloguj';

  @override
  String get dropboxLoginFailed =>
      'Logowanie nie powiodło się albo zostało anulowane';

  @override
  String dropboxLoadFolderError(Object error) {
    return 'Błąd ładowania folderu: $error';
  }

  @override
  String dropboxImportError(Object error) {
    return 'Błąd importu: $error';
  }

  @override
  String get retry => 'Spróbuj ponownie';

  @override
  String get goBack => 'Wróć';

  @override
  String get noSupportedFilesInFolder =>
      'Brak obsługiwanych plików w tym folderze.';

  @override
  String get articleNotFound => 'Nie znaleziono artykułu.';

  @override
  String get errorOpening => 'Błąd podczas otwierania';

  @override
  String get recentSearches => 'Ostatnie wyszukiwania';

  @override
  String get recentArticles => 'Ostatnie artykuły';

  @override
  String get clearHistory => 'Wyczyść historię';

  @override
  String get confirmClearHistory =>
      'Czy na pewno chcesz wyczyścić wszystkie ostatnie wyszukiwania?';

  @override
  String get clear => 'Wyczyść';

  @override
  String get noRecentSearches => 'Brak ostatnich wyszukiwań.';

  @override
  String get logCopiedToClipboard => 'Log skopiowany do schowka';

  @override
  String get logCleared => 'Dziennik wyczyszczony';

  @override
  String get parafarmacoDetailReadyAnnouncement =>
      'Karta produktu wczytana. Przesuń w prawo, aby wybrać sekcje.';

  @override
  String get systemLog => 'Dziennik systemowy';

  @override
  String get clearSystemLog => 'Wyczyść log';

  @override
  String get copySystemLog => 'Kopiuj log';

  @override
  String get sendLogToDeveloper => 'Wyślij zgłoszenie';

  @override
  String get developerLogNameOptional => 'Imię (opcjonalnie)';

  @override
  String get developerLogSend => 'Wyślij';

  @override
  String get developerLogSending => 'Wysyłanie zgłoszenia...';

  @override
  String get developerLogSent => 'Zgłoszenie zostało wysłane do dewelopera.';

  @override
  String get developerLogSendFailed =>
      'Nie udało się wysłać zgłoszenia. Spróbuj ponownie później.';

  @override
  String get donateWithPaypal => 'Przekaż darowiznę przez PayPal';

  @override
  String get bankTransferTitle => 'Przelew bankowy';

  @override
  String get enableVideo => 'Włącz wideo';

  @override
  String get calendar => 'Kalendarz';

  @override
  String get calendarHint =>
      'Otwórz kalendarz ze świętami, świętym dnia i przypomnieniami';

  @override
  String get saintOfTheDay => 'Święty dnia';

  @override
  String get quoteOfTheDay => 'Cytat dnia';

  @override
  String get reminders => 'Przypomnienia';

  @override
  String get addReminder => 'Dodaj przypomnienie';

  @override
  String get removeReminder => 'Usuń przypomnienie';

  @override
  String get noReminders => 'Brak przypomnień';

  @override
  String get writeReminder => 'Wpisz tutaj swoje przypomnienie...';

  @override
  String get saveReminder => 'Zapisz';

  @override
  String get cancelReminder => 'Anuluj';

  @override
  String get backToToday => 'Wróć do dzisiaj';

  @override
  String get calendarToday => 'Dzisiaj';

  @override
  String get calendarTomorrow => 'Jutro';

  @override
  String get calendarYesterday => 'Wczoraj';

  @override
  String get share => 'Udostępnij';

  @override
  String get shareCalendarDayOptions => 'Opcje udostępniania';

  @override
  String get shareCalendarDayOnly => 'Udostępnij tylko dzień';

  @override
  String get shareCalendarDayWithReminder => 'Udostępnij dzień i przypomnienie';

  @override
  String get listenToAll => 'Posłuchaj wszystkiego';

  @override
  String reminderSaved(int count) {
    return '$count przypomnień';
  }

  @override
  String get audiodescriptionTitle => 'Audiodeskrypcje';

  @override
  String get audiodescriptionRecent => 'Ostatnie';

  @override
  String get audiodescriptionAll => 'Wszystkie audiodeskrypcje';

  @override
  String get audiodescriptionFilm => 'Filmy';

  @override
  String get audiodescriptionSearch => 'Szukaj audiodeskrypcji Rai';

  @override
  String get audiodescriptionLoading => 'Ładowanie...';

  @override
  String get audiodescriptionError => 'Błąd ładowania katalogu';

  @override
  String get audiodescriptionEmpty => 'Nie znaleziono elementów';

  @override
  String get radio => 'Radio';

  @override
  String get radioHint =>
      'Szukaj stacji radiowych, słuchaj strumieni i zarządzaj ulubionymi';

  @override
  String get radioTitle => 'Stacje radiowe z całego świata';

  @override
  String get radioFavoritesButton => 'Ulubione stacje radiowe';

  @override
  String get radioNoFavorites => 'Brak ulubionych stacji radiowych.';

  @override
  String get radioSearchText => 'Szukaj stacji radiowej';

  @override
  String get radioSearchHint => 'Nazwa stacji radiowej albo miasto...';

  @override
  String get radioLanguage => 'Język';

  @override
  String get radioBrowseBy => 'Przeglądaj według';

  @override
  String get radioBrowseByLanguage => 'Przeglądaj według języka';

  @override
  String get radioBrowseByCountry => 'Przeglądaj według kraju';

  @override
  String get radioCountry => 'Kraj';

  @override
  String get radioGenre => 'Gatunek';

  @override
  String get radioActiveFilters => 'Aktywne filtry';

  @override
  String get radioResetFilters => 'Resetuj filtry';

  @override
  String get radioFiltersReset => 'Filtry zresetowane.';

  @override
  String get radioCity => 'Miasto';

  @override
  String get radioSearch => 'Szukaj';

  @override
  String get radioSearching => 'Ładowanie stacji radiowych...';

  @override
  String get radioSearchResults => 'Wyniki wyszukiwania radia';

  @override
  String get radioNoResults => 'Nie znaleziono stacji radiowych.';

  @override
  String radioResultsFound(int count) {
    return 'Znaleziono stacje radiowe: $count';
  }

  @override
  String radioSearchError(Object error) {
    return 'Błąd wyszukiwania radia: $error';
  }

  @override
  String radioNowPlaying(String name) {
    return 'Odtwarzam $name';
  }

  @override
  String radioPlayError(Object error) {
    return 'Błąd strumienia radia: $error';
  }

  @override
  String get radioAddFavorite => 'Dodaj do ulubionych';

  @override
  String get radioRemoveFavorite => 'Usuń z ulubionych';

  @override
  String radioFavoriteAdded(String name) {
    return '$name dodano do ulubionych.';
  }

  @override
  String radioFavoriteRemoved(String name) {
    return '$name usunięto z ulubionych.';
  }

  @override
  String get tvSearchFieldLabel => 'Szukaj kanałów TV';

  @override
  String get tvSearchFieldHint => 'Nazwa kanału...';

  @override
  String get tvSearchButton => 'Szukaj';

  @override
  String get tvSearchResults => 'Wyniki kanałów TV';

  @override
  String get tvSearchEmptyQuery => 'Wpisz nazwę kanału TV do wyszukania.';

  @override
  String tvSearchNoResults(String query) {
    return 'Nie znaleziono kanałów TV dla $query.';
  }

  @override
  String get tvOpenChannelHint => 'Dotknij, aby odtworzyć kanał TV';

  @override
  String tvNowOnAir(String title) {
    return 'Teraz na antenie: $title';
  }

  @override
  String get radioAddCommunity =>
      'Dodaj stację radiową do społeczności Sonarpad';

  @override
  String get radioAddName => 'Nazwa radia';

  @override
  String get radioAddUrl => 'Adres strumienia';

  @override
  String get radioAddSubmit => 'Sprawdź i dodaj';

  @override
  String get radioAddMissingFields => 'Wpisz nazwę radia i adres strumienia.';

  @override
  String get radioCommunityAdded =>
      'Stacja radiowa została poprawnie dodana do społeczności Sonarpad.';

  @override
  String radioCommunityAddError(Object error) {
    return 'Błąd podczas dodawania radia: $error';
  }

  @override
  String get radioPlay => 'Odtwórz';

  @override
  String get tvPreviousChannel => 'Poprzedni kanał';

  @override
  String get tvNextChannel => 'Następny kanał';

  @override
  String get tvPlayLive => 'Odtwórz transmisję na żywo';

  @override
  String get playAndRecord => 'Odtwórz i nagrywaj';

  @override
  String get startRecording => 'Rozpocznij nagrywanie';

  @override
  String get pauseRecording => 'Wstrzymaj nagrywanie';

  @override
  String get resumeRecording => 'Wznów nagrywanie';

  @override
  String get stopRecording => 'Zatrzymaj nagrywanie';

  @override
  String get recordings => 'Nagrania';

  @override
  String get recordingInProgressStatus => 'Nagrywanie w toku';

  @override
  String get scheduledRecordingInProgressStatus =>
      'Trwa zaplanowane nagrywanie';

  @override
  String scheduledRecordingPendingStatus(Object dateTime) {
    return 'Zaplanowano na $dateTime';
  }

  @override
  String recordingCannotOpenBeforeScheduledStart(Object dateTime) {
    return 'To nagranie jeszcze się nie rozpoczęło. Rozpocznie się $dateTime.';
  }

  @override
  String get recordingCannotOpenWhileInProgress =>
      'Nie można otworzyć tego nagrania, ponieważ nagrywanie nadal trwa.';

  @override
  String get blindLibrarySearchCatalog => 'Przeszukaj katalog';

  @override
  String get selectRecordings => 'Wybierz nagrania';

  @override
  String get selectAll => 'Zaznacz wszystko';

  @override
  String get deselectAll => 'Odznacz wszystko';

  @override
  String selectionActionCount(String action, int count) {
    return '$action ($count)';
  }

  @override
  String deleteRecordingsConfirmation(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Trwale usunąć $count nagrań?',
      one: 'Trwale usunąć jedno nagranie?',
    );
    return '$_temp0';
  }

  @override
  String get recordingDeleted => 'Nagranie usunięte.';

  @override
  String get recordingsDeleted => 'Nagrania usunięte.';

  @override
  String get noRecordings => 'Brak nagrań.';

  @override
  String get recordingStarted => 'Nagrywanie rozpoczęte.';

  @override
  String recordingSaved(Object path) {
    return 'Nagranie zapisane: $path';
  }

  @override
  String recordingError(Object error) {
    return 'Błąd nagrywania: $error';
  }

  @override
  String get routeTitle => 'Trasy';

  @override
  String get routeFrom => 'Punkt początkowy';

  @override
  String get routeTo => 'Cel';

  @override
  String get routeCountry => 'Kraj';

  @override
  String get routeCountryItaly => 'Włochy';

  @override
  String get routeCountryFrance => 'Francja';

  @override
  String get routeCountrySpain => 'Hiszpania';

  @override
  String get routeCountryCzechRepublic => 'Czechy';

  @override
  String get routeVehicle => 'Środek transportu';

  @override
  String get routeType => 'Typ';

  @override
  String get routeIncludeMunicipalities => 'Uwzględnij mijane miejscowości';

  @override
  String get routeWalking => 'Pieszo';

  @override
  String get routeCycling => 'Rowerem';

  @override
  String get routeDriving => 'Samochodem';

  @override
  String get routeWheelchair => 'Na wózku inwalidzkim';

  @override
  String get routeFastest => 'Najszybsza';

  @override
  String get routeShortest => 'Najkrótsza';

  @override
  String get routeCalculate => 'Oblicz trasę';

  @override
  String get routeCalculating => 'Obliczanie...';

  @override
  String get routeChooseFrom => 'Wybierz punkt początkowy';

  @override
  String get routeChooseTo => 'Wybierz cel';

  @override
  String get routeCancel => 'Anuluj';

  @override
  String get routeErrorMissingFields => 'Wpisz punkt początkowy i cel';

  @override
  String get routeErrorFromNotFound =>
      'Nie znaleziono wyniku dla adresu początkowego';

  @override
  String get routeErrorToNotFound =>
      'Nie znaleziono wyniku dla adresu docelowego';

  @override
  String get routeResultsTitle => 'Dostępne trasy';

  @override
  String get routeDistance => 'Odległość';

  @override
  String get routeDuration => 'Czas trwania';

  @override
  String get routeNavigation => 'Szczegóły nawigacji';

  @override
  String get routeStartMunicipality => 'Miejscowość początkowa';

  @override
  String get routeEnterMunicipality => 'Wjeżdżasz do miejscowości';

  @override
  String routeError(Object error) {
    return 'Błąd: $error';
  }

  @override
  String get radioLanguageIt => 'Włoski';

  @override
  String get radioLanguageEn => 'Angielski';

  @override
  String get radioLanguageDe => 'Niemiecki';

  @override
  String get radioLanguageCountryCh => 'Szwajcaria';

  @override
  String get radioLanguageEs => 'Hiszpański';

  @override
  String get radioLanguagePt => 'Portugalski';

  @override
  String get radioLanguageSv => 'Szwedzki';

  @override
  String get radioLanguageVi => 'Wietnamski';

  @override
  String get radioLanguageCs => 'Czeski';

  @override
  String get radioLanguagePl => 'Polski';

  @override
  String get radioLanguageFr => 'Francuski';

  @override
  String get radioLanguageSr => 'Serbski';

  @override
  String get radioLanguageUk => 'Ukraiński';

  @override
  String get radioLanguageHi => 'Hindi';

  @override
  String get radioLanguageLt => 'Litewski';

  @override
  String get radioLanguageRu => 'Rosyjski';

  @override
  String get radioLanguageZh => 'Chiński';

  @override
  String get radioCountryOptionIt => 'Włochy';

  @override
  String get radioCountryOptionUs => 'Stany Zjednoczone';

  @override
  String get radioCountryOptionGb => 'Wielka Brytania';

  @override
  String get radioCountryOptionFr => 'Francja';

  @override
  String get radioCountryOptionEs => 'Hiszpania';

  @override
  String get radioCountryOptionDe => 'Niemcy';

  @override
  String get radioCountryOptionCh => 'Szwajcaria';

  @override
  String get radioCountryOptionAt => 'Austria';

  @override
  String get radioCountryOptionBe => 'Belgia';

  @override
  String get radioCountryOptionNl => 'Holandia';

  @override
  String get radioCountryOptionPt => 'Portugalia';

  @override
  String get radioCountryOptionBr => 'Brazylia';

  @override
  String get radioCountryOptionAr => 'Argentyna';

  @override
  String get radioCountryOptionMx => 'Meksyk';

  @override
  String get radioCountryOptionCa => 'Kanada';

  @override
  String get radioCountryOptionAu => 'Australia';

  @override
  String get radioCountryOptionIe => 'Irlandia';

  @override
  String get radioCountryOptionSe => 'Szwecja';

  @override
  String get radioCountryOptionPl => 'Polska';

  @override
  String get radioCountryOptionJp => 'Japonia';

  @override
  String get radioGenreOptionAll => 'Wszystkie gatunki';

  @override
  String get radioGenreOptionNews => 'Wiadomości';

  @override
  String get radioGenreOptionMusic => 'Muzyka';

  @override
  String get radioGenreOptionSport => 'Sport';

  @override
  String get radioGenreOptionTalk => 'Rozmowy i komentarze';

  @override
  String get radioGenreOptionPop => 'Pop';

  @override
  String get radioGenreOptionRock => 'Rock';

  @override
  String get radioGenreOptionClassical => 'Klasyczna';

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
  String get radioGenreOptionElectronic => 'Elektronika';

  @override
  String get radioGenreOptionLatin => 'Latynoska';

  @override
  String get radioGenreOptionReggae => 'Reggae';

  @override
  String get radioGenreOptionMetal => 'Metal';

  @override
  String get radioGenreOptionFolk => 'Folk';

  @override
  String get radioGenreOptionReligion => 'Religia';

  @override
  String get radioGenreOptionLocal => 'Lokalne';

  @override
  String get radioGenreOptionCulture => 'Kultura';

  @override
  String get radioGenreOptionOldies => 'Lata 70. / 80. / 90.';

  @override
  String get radioGenreOptionKids => 'Dla dzieci';

  @override
  String get radioGenreOptionAmbient => 'Ambient';

  @override
  String get radioCommunityLanguageItalian => 'Włoski';

  @override
  String get radioCommunityLanguageEnglish => 'Angielski';

  @override
  String get radioCommunityLanguageSpanish => 'Hiszpański';

  @override
  String get radioCommunityLanguageFrench => 'Francuski';

  @override
  String get radioCommunityLanguageGerman => 'Niemiecki';

  @override
  String get radioCommunityLanguagePortuguese => 'Portugalski';

  @override
  String get radioCommunityLanguageSwedish => 'Szwedzki';

  @override
  String get radioCommunityLanguageVietnamese => 'Wietnamski';

  @override
  String get radioCommunityLanguageCzech => 'Czeski';

  @override
  String get radioCommunityLanguagePolish => 'Polski';

  @override
  String get radioCommunityLanguageSerbian => 'Serbski';

  @override
  String get radioCommunityLanguageUkrainian => 'Ukraiński';

  @override
  String get radioCommunityLanguageLithuanian => 'Litewski';

  @override
  String get radioCommunityLanguageRussian => 'Rosyjski';

  @override
  String get radioCommunityLanguageChinese => 'Chiński';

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
    return '$hours godz. $minutes min';
  }

  @override
  String get cinemaTitle => 'Filmy w kinach';

  @override
  String get cinemaNoMovies => 'Obecnie nie znaleziono filmów.';

  @override
  String get cinemaError => 'Błąd podczas ładowania filmów.';

  @override
  String cinemaReleased(String date) {
    return 'Premiera: $date';
  }

  @override
  String get cinemaOverviewLabel => 'Opis:';

  @override
  String get cinemaUpcomingReleases => 'Nadchodzące premiery';

  @override
  String cinemaWillRelease(String date) {
    return 'Premiera: $date';
  }

  @override
  String get cinemaOpenTrailer => 'Otwórz zwiastun';

  @override
  String get concertsArtist => 'Wykonawca, drużyna lub wydarzenie';

  @override
  String get concertsAllCities =>
      'Pozostaw puste, aby wyszukać wszystkie miasta w katalogu';

  @override
  String get concertsDates => 'Filtruj według dat';

  @override
  String get concertsFrom => 'Od';

  @override
  String get concertsTo => 'Do';

  @override
  String get concertsDay => 'Dzień';

  @override
  String get concertsMonth => 'Miesiąc';

  @override
  String get concertsYear => 'Rok';

  @override
  String get concertsQueryRequired =>
      'Aby wyszukać wszystkie wydarzenia w tym katalogu, wpisz miasto lub nazwę albo wybierz kategorię.';

  @override
  String get concertsCategory => 'Kategoria';

  @override
  String get concertsAllEvents => 'Wszystkie wydarzenia';

  @override
  String get concertsTitle => 'Wyszukiwanie koncertów i wydarzeń';

  @override
  String get concertsSearchHint => 'Wpisz miasto (np. Warszawa, Kraków)';

  @override
  String get concertsSearchLabel => 'Szukaj koncertów według miasta';

  @override
  String get concertsSearchTooltip => 'Szukaj';

  @override
  String get concertsInitialText =>
      'Kraj wybiera lokalny katalog Eventim/TicketOne, który może zawierać wydarzenia za granicą. Zakup odbywa się na stronie sprzedawcy; może być wymagane konto.';

  @override
  String get concertsEmpty => 'Brak koncertów dla tych filtrów.';

  @override
  String get concertsVenue => 'Miejsce koncertu:';

  @override
  String get concertsBuyTickets => 'Otwórz stronę sprzedawcy';

  @override
  String get podcastPlayedEpisodes => 'Odtworzone odcinki';

  @override
  String get podcastSelectDate => 'Wybierz datę';

  @override
  String get podcastNoDatesAvailable =>
      'Brak dostępnych dat dla tych odcinków.';

  @override
  String get podcastChapters => 'Rozdziały';

  @override
  String get podcastChaptersUnavailable => 'Brak rozdziałów dla tego odcinka.';

  @override
  String get podcastUnplayed => 'Nieodtworzone odcinki';

  @override
  String get routeReadAction => 'Przeczytaj trasę';

  @override
  String get routeSaveAction => 'Zapisz w Dokumentach';

  @override
  String get routeOpenAction => 'Otwórz trasę';

  @override
  String get routeAppleMapsAction => 'Mapy';

  @override
  String get routeGoogleMapsAction => 'Google Maps';

  @override
  String get routeOpenError => 'Nie można otworzyć aplikacji nawigacyjnej.';

  @override
  String get routeSaveSuccess => 'Trasa zapisana w Dokumentach';

  @override
  String get deleteItem => 'Usuń';

  @override
  String get audiobookMp3Format => 'Audiobook MP3 (.mp3)';

  @override
  String get audiobookM4bFormat => 'Audiobook M4B (.m4b)';

  @override
  String get exportCompleteTitle => 'Eksport zakończony';

  @override
  String get exportCompleteMessage =>
      'Plik został utworzony poprawnie. Czy chcesz zapisać go w Sonarpad czy udostępnić?';

  @override
  String get saveInSonarpad => 'Zapisz w Sonarpad';

  @override
  String get exportSavedInSonarpad => 'Plik zapisano w Dokumentach Sonarpad.';

  @override
  String get audiobookResumeTitle => 'Przerwano tworzenie audiobooka';

  @override
  String audiobookResumeMessage(int percent) {
    return 'Wygenerowano już $percent% nagrania. Czy chcesz wznowić tworzenie z pierwotnymi ustawieniami?';
  }

  @override
  String get audiobookRestart => 'Zacznij od początku';

  @override
  String get audiobookAnnouncement => 'Zapowiedź na początku każdej części';

  @override
  String get audiobookAnnouncementNone => 'Bez zapowiedzi';

  @override
  String get audiobookAnnouncementTitle => 'Tytuł książki';

  @override
  String get audiobookAnnouncementTitleNumber => 'Tytuł książki + numer części';

  @override
  String get audiobookAnnouncementFileName => 'Nazwa pliku';

  @override
  String get audiobookAnnouncementFileNameNumber =>
      'Nazwa pliku + numer części';

  @override
  String audiobookAnnouncePart(String label, int number) {
    return '$label, część $number';
  }

  @override
  String get audiobookSplit => 'Podziel audiobook';

  @override
  String audiobookPartCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count części',
      one: '1 część',
      zero: 'Bez podziału',
    );
    return '$_temp0';
  }

  @override
  String get audiobookPartsReady =>
      'Możesz zapisać lub udostępnić wszystkie części audiobooka jednocześnie.';

  @override
  String get audiobookExportProgressTitle => 'Tworzenie audiobooka';

  @override
  String get audiobookExportPreparing => 'Przygotowywanie audiobooka...';

  @override
  String get audiobookExportGeneratingAudio => 'Generowanie dźwięku';

  @override
  String get audiobookExportConvertingAudio =>
      'Końcowa konwersja pliku audio...';

  @override
  String get audiobookExportFinalizing => 'Finalizowanie...';

  @override
  String get routeRecentRoutes => 'Ostatnie trasy';

  @override
  String get routeRecentRoutesEmpty => 'Brak ostatnich tras';

  @override
  String routeNavigationFromTo(Object from, Object to, Object date) {
    return 'Szczegóły nawigacji z $from do $to - $date';
  }

  @override
  String get sortPodcastsAlphabetically => 'Sortuj podcasty alfabetycznie';

  @override
  String get sortRadioFavoritesAlphabetically =>
      'Sortuj ulubione alfabetycznie';

  @override
  String get podcastsSortedAlphabetically =>
      'Podcasty posortowane alfabetycznie.';

  @override
  String get radioFavoritesSortedAlphabetically =>
      'Ulubione stacje radiowe posortowane alfabetycznie.';

  @override
  String get settingsIncludeFootnotesInText =>
      'Uwzględniaj przypisy dolne w tekście';

  @override
  String get settingsIncludeFootnotesInTextHint =>
      'W obsługiwanych plikach EPUB pokazuje przypis zaraz po akapicie, który się do niego odwołuje.';

  @override
  String get documentFootnoteLabel => 'Przypis dolny';

  @override
  String get settingsMultipleDocumentBookmarks =>
      'Zezwalaj na wiele zakładek w dokumentach';

  @override
  String get settingsMultipleDocumentBookmarksHint =>
      'Gdy opcja jest wyłączona, każdy dokument ma tylko jedną zakładkę. Gdy jest włączona, możesz zapisać wiele zakładek w tym samym dokumencie.';

  @override
  String get documentGoToBookmarkAction => 'Przejdź do zakładki';

  @override
  String get documentChooseBookmarkTitle => 'Wybierz zakładkę';

  @override
  String get documentDeleteBookmarkAction => 'Usuń zakładkę';

  @override
  String get documentKeepBookmarkTitle => 'Którą zakładkę chcesz zachować?';

  @override
  String get documentKeepBookmarkMessage =>
      'Wiele zakładek jest wyłączone. Wybierz zakładkę do zachowania: pozostałe zostaną usunięte.';

  @override
  String documentBookmarkChoiceLabel(int order, int paragraph) {
    return 'Zakładka $order, akapit $paragraph';
  }

  @override
  String documentBookmarkChoiceLabelWithPreview(
    int order,
    int paragraph,
    String preview,
  ) {
    return 'Zakładka $order, akapit $paragraph. $preview';
  }

  @override
  String get settingsSonarTubePlayerActions =>
      'Przyciski i zachowanie SonarTube';

  @override
  String get settingsSonarTubeAutoplay => 'Automatyczne odtwarzanie';

  @override
  String get settingsSonarTubeAutoplayHint =>
      'Po zakończeniu filmu lub utworu SonarTube automatycznie odtworzy następny, jeśli jest dostępny.';

  @override
  String get settingsVideoLandscapeFullscreen =>
      'Wideo poziome na pełnym ekranie';

  @override
  String get settingsVideoLandscapeFullscreenHint =>
      'Po włączeniu wideo jest ono wyświetlane na pełnym ekranie w orientacji poziomej. Radia tylko audio pozostają bez zmian.';

  @override
  String get settingsPodcastCacheTitle => 'Pamięć podręczna podcastów';

  @override
  String get settingsPodcastCacheHint =>
      'Usuwa tylko tymczasowe pliki podcastów. Subskrypcje, historia i zaimportowane audio pozostają bez zmian.';

  @override
  String settingsPodcastCacheSize(String size) {
    return 'Zajęte miejsce: $size';
  }

  @override
  String get clearPodcastCache => 'Wyczyść pamięć podręczną podcastów';

  @override
  String get confirmClearPodcastCacheTitle =>
      'Wyczyścić pamięć podręczną podcastów?';

  @override
  String get confirmClearPodcastCacheMessage =>
      'Tymczasowe pliki podcastów zostaną usunięte. Subskrypcje i historia odcinków pozostaną bez zmian.';

  @override
  String podcastCacheCleared(String size) {
    return 'Pamięć podręczna podcastów wyczyszczona: zwolniono $size.';
  }

  @override
  String get podcastCacheEmpty => 'Pamięć podręczna podcastów jest już pusta.';

  @override
  String get pharmacyFeatureTitle => 'Leki, parafarmaceutyki i suplementy';

  @override
  String get pharmacyProductsSectionTitle => 'Parafarmaceutyki i suplementy';

  @override
  String get pharmacyProductsLoadingTitle =>
      'Wyszukiwanie parafarmaceutyków i suplementów...';

  @override
  String get pharmacyProductsErrorTitle =>
      'Błąd podczas wyszukiwania parafarmaceutyków i suplementów';

  @override
  String get pharmacyProductsNoResultsTitle =>
      'Nie znaleziono parafarmaceutyku ani suplementu';

  @override
  String get mediaCutterTitle => 'Przytnij plik multimedialny';

  @override
  String get mediaCutterInstruction1 =>
      'Otwórz plik audio lub wideo, odtwórz go i przejdź do miejsca, w którym chcesz wykonać cięcie.';

  @override
  String get mediaCutterInstruction2 =>
      'Wstrzymaj odtwarzanie, naciśnij Podziel, następnie usuń niepotrzebne części w sekcji Części do zapisania i naciśnij Zapisz.';

  @override
  String get mediaCutterOpenFile => 'Otwórz plik multimedialny';

  @override
  String mediaCutterSelectedFile(String fileName) {
    return 'Wybrany plik: $fileName';
  }

  @override
  String get mediaCutterPosition => 'Pozycja cięcia';

  @override
  String get mediaCutterPositionHint =>
      'Przesuwaj do przodu lub do tyłu o jedną sekundę.';

  @override
  String get mediaCutterHideVideoPreview => 'Ukryj wideo';

  @override
  String get mediaCutterVideoRotation => 'Obrót wideo';

  @override
  String get mediaCutterVideoRotationNone => 'Bez obrotu';

  @override
  String get mediaCutterVideoRotationRight => 'Obróć w prawo';

  @override
  String get mediaCutterVideoRotationLeft => 'Obróć w lewo';

  @override
  String get mediaCutterVideoRotationUpsideDown => 'Obróć o 180 stopni';

  @override
  String get mediaCutterVideoPreview => 'Podgląd wideo';

  @override
  String get mediaCutterSplit => 'Podziel';

  @override
  String get mediaCutterPartsTitle => 'Części do zapisania';

  @override
  String get mediaCutterPartsHint =>
      'Stuknij część, aby jej posłuchać. Usunięte części znikają z listy, są pomijane podczas odtwarzania i nie zostaną zapisane. Efekty są stosowane do całej części dopiero po zapisaniu multimediów.';

  @override
  String mediaCutterPartLabel(int index) {
    return 'Część $index';
  }

  @override
  String mediaCutterPartRange(String start, String end) {
    return 'Od $start do $end';
  }

  @override
  String get mediaCutterSave => 'Zapisz';

  @override
  String get mediaCutterReady => 'Gotowe.';

  @override
  String get mediaCutterUnsavedExitTitle => 'Plik nie został zapisany';

  @override
  String get mediaCutterUnsavedExitMessage =>
      'Plik nie został zapisany. Czy na pewno chcesz wyjść?';

  @override
  String get mediaCutterNoFile => 'Najpierw otwórz plik multimedialny.';

  @override
  String get mediaCutterInvalidSplitPoint =>
      'Wybierz punkt wewnątrz pliku, nie początek ani koniec.';

  @override
  String get mediaCutterSplitAlreadyExists =>
      'W tym miejscu już istnieje podział.';

  @override
  String mediaCutterSplitAdded(String position) {
    return 'Dodano podział w $position.';
  }

  @override
  String get mediaCutterSaving => 'Przetwarzanie...';

  @override
  String mediaCutterSaved(String fileName) {
    return 'Plik zapisany: $fileName';
  }

  @override
  String mediaCutterLoadFailed(Object error) {
    return 'Nie udało się otworzyć pliku: $error';
  }

  @override
  String mediaCutterSaveFailed(Object error) {
    return 'Zapisywanie nie powiodło się: $error';
  }

  @override
  String get mediaCutterNoPartsToSave =>
      'Pozostaw co najmniej jedną część przed zapisaniem.';

  @override
  String get mediaCutterRestoreDeletedPart => 'Przywróć usuniętą część';

  @override
  String get mediaCutterNoDeletedParts =>
      'Nie ma usuniętych części do przywrócenia.';

  @override
  String get mediaCutterPartDeleteAction => 'Usuń';

  @override
  String get mediaCutterPartTapHint =>
      'Stuknij dwukrotnie, aby odsłuchać tę część. Użyj akcji Edytuj część, Usuń albo Dostosuj efekty.';

  @override
  String mediaCutterPartDeleted(String start, String end) {
    return 'Usunięto część od $start do $end.';
  }

  @override
  String mediaCutterPartRestored(String start, String end) {
    return 'Przywrócono część od $start do $end.';
  }

  @override
  String get mediaCutterPartEffectsAction => 'Dostosuj efekty';

  @override
  String get mediaCutterPartEditAction => 'Edytuj część';

  @override
  String get mediaCutterPartEditDescription =>
      'Przesuń początek lub koniec części o 1 sekundę, a potem odsłuchaj zmienioną część.';

  @override
  String mediaCutterPartAdjusted(String start, String end) {
    return 'Część zmieniona od $start do $end.';
  }

  @override
  String get mediaCutterPartEffectsTitle => 'Efekty części';

  @override
  String get mediaCutterPartEffectsDescription =>
      'Dostosuj głośność i efekt tylko dla tej części.';

  @override
  String get mediaCutterPartVolumeLabel => 'Głośność części';

  @override
  String mediaCutterPartVolumeValue(int percent) {
    return 'Głośność części: $percent%';
  }

  @override
  String get mediaCutterPartEffect => 'Efekt audio';

  @override
  String get mediaCutterPartEffectNone => 'Bez efektu';

  @override
  String get mediaCutterPartEffectEcho => 'Lekkie echo';

  @override
  String get mediaCutterPartEffectEchoRoom => 'Echo pokoju';

  @override
  String get mediaCutterPartEffectEchoChamber => 'Echo komory';

  @override
  String get mediaCutterPartEffectEchoCathedral => 'Echo katedry';

  @override
  String get mediaCutterPartEffectLargeRoom => 'Duży pokój';

  @override
  String get mediaCutterPartEffectSmallRoom => 'Mały pokój';

  @override
  String get mediaCutterPartEffectBathroom => 'Łazienka';

  @override
  String get mediaCutterPartEffectTunnel => 'Tunel';

  @override
  String get mediaCutterPartEffectRepeatEcho => 'Powtarzające echo';

  @override
  String get mediaCutterPartEffectCorridor => 'Korytarz';

  @override
  String get mediaCutterPartEffectDelay => 'Delay';

  @override
  String get mediaCutterPartEffectReverb => 'Lekki pogłos';

  @override
  String get mediaCutterPartEffectChorus => 'Chorus';

  @override
  String get mediaCutterPartEffectPitchLow => 'Niski ton';

  @override
  String get mediaCutterPartEffectPitchVeryLow => 'Bardzo niski ton';

  @override
  String get mediaCutterPartEffectPitchHigh => 'Wysoki ton';

  @override
  String get mediaCutterPartEffectPitchVeryHigh => 'Bardzo wysoki ton';

  @override
  String get mediaCutterPartEffectRobot => 'Głos robota';

  @override
  String get mediaCutterPartEffectSuperRobot => 'Super robot';

  @override
  String get mediaCutterPartEffectHelicopter => 'Helikopter';

  @override
  String get mediaCutterPartEffectAlien => 'Obcy vibrato';

  @override
  String get mediaCutterPartEffectBrightVoice => 'Jaśniejszy głos';

  @override
  String get mediaCutterPartEffectDarkVoice => 'Ciemniejszy głos';

  @override
  String get mediaCutterPartEffectGhost => 'Duch';

  @override
  String get mediaCutterPartEffectTelephone => 'Telefon';

  @override
  String get mediaCutterPartEffectOldRadio => 'Stare radio';

  @override
  String get mediaCutterPartEffectMegaphone => 'Megafon';

  @override
  String get mediaCutterPartEffectUnderwater => 'Pod wodą';

  @override
  String get mediaCutterPartEffectMonster => 'Potwór';

  @override
  String get mediaCutterPartEffectChipmunk => 'Wiewiórka';

  @override
  String get mediaCutterPartEffectDream => 'Sen';

  @override
  String get mediaCutterPartEffectDistortion => 'Przester';

  @override
  String get mediaCutterPartEffectLoFi => 'Lo-fi';

  @override
  String get mediaCutterPartEffectReverseEcho => 'Odwrócone echo';

  @override
  String get mediaCutterPartEffectFadeIn => 'Narastanie';

  @override
  String get mediaCutterPartEffectFadeOut => 'Wyciszenie';

  @override
  String get mediaCutterPartEffectAmountLabel => 'Intensywność efektu';

  @override
  String mediaCutterPartEffectAmountValue(int percent) {
    return 'Intensywność efektu: $percent%';
  }

  @override
  String get mediaCutterPartPreviewAction => 'Odsłuchaj podgląd';

  @override
  String get mediaCutterPartEffectsSavedOnly =>
      'Podgląd używa wybranej głośności. Efekty audio zostaną zastosowane podczas zapisywania.';

  @override
  String mediaCutterPartEffectsApplied(String start, String end) {
    return 'Zaktualizowano efekty dla części od $start do $end.';
  }

  @override
  String mediaCutterPartEffectsSummary(int percent, String effect) {
    return 'Głośność $percent%, efekt $effect';
  }

  @override
  String get mediaCutterGuidedModeTitle => 'Cięcie z przewodnikiem';

  @override
  String get mediaCutterGuidedModeDescription =>
      'Dobre dla początkujących. Wybierz punkt początkowy i końcowy, odsłuchaj wycinany fragment, a potem zastosuj cięcie.';

  @override
  String get mediaCutterAdvancedModeTitle => 'Cięcie zaawansowane';

  @override
  String get mediaCutterAdvancedModeDescription =>
      'Inspirowane popularnymi programami do edycji multimediów. Pozwala podzielić plik na części i usunąć niechciane fragmenty.';

  @override
  String get mediaCutterChangeCutMode => 'Zmień typ cięcia';

  @override
  String get mediaCutterGuidedSetStart => 'Początek cięcia';

  @override
  String get mediaCutterGuidedSetEnd => 'Koniec cięcia';

  @override
  String get mediaCutterGuidedApplyCut => 'Zastosuj cięcie';

  @override
  String get mediaCutterGuidedListenCut => 'Odsłuchaj wycinany fragment';

  @override
  String get mediaCutterGuidedModifyCut => 'Edytuj cięcie';

  @override
  String get mediaCutterGuidedMoveStartBackOneSecond =>
      'Przesuń początek cięcia o 1 sekundę wstecz';

  @override
  String get mediaCutterGuidedMoveStartForwardOneSecond =>
      'Przesuń początek cięcia o 1 sekundę do przodu';

  @override
  String get mediaCutterGuidedMoveEndBackOneSecond =>
      'Przesuń koniec cięcia o 1 sekundę wstecz';

  @override
  String get mediaCutterGuidedMoveEndForwardOneSecond =>
      'Przesuń koniec cięcia o 1 sekundę do przodu';

  @override
  String get mediaCutterCutEditPrecisionLabel => 'Precyzja edycji cięcia';

  @override
  String mediaCutterCutEditPrecisionValue(String value) {
    return 'Precyzja edycji cięcia: $value';
  }

  @override
  String get mediaCutterCutEditStepOneSecond => '1 sekunda';

  @override
  String get mediaCutterCutEditStepHalfSecond => '0,5 sekundy';

  @override
  String get mediaCutterCutEditStepQuarterSecond => '0,25 sekundy';

  @override
  String get mediaCutterCutEditStepTenthSecond => '0,10 sekundy';

  @override
  String mediaCutterMoveStartBackBy(String value) {
    return 'Przesuń początek cięcia wstecz o $value';
  }

  @override
  String mediaCutterMoveStartForwardBy(String value) {
    return 'Przesuń początek cięcia do przodu o $value';
  }

  @override
  String mediaCutterMoveEndBackBy(String value) {
    return 'Przesuń koniec cięcia wstecz o $value';
  }

  @override
  String mediaCutterMoveEndForwardBy(String value) {
    return 'Przesuń koniec cięcia do przodu o $value';
  }

  @override
  String mediaCutterGuidedCutAdjusted(String start, String end) {
    return 'Zmieniono cięcie od $start do $end.';
  }

  @override
  String get mediaCutterGuidedNoCut => 'Brak cięcia';

  @override
  String get mediaCutterGuidedEffectsAction => 'Dostosuj efekty pliku';

  @override
  String get mediaCutterGuidedEffectsDescription =>
      'Dostosuj głośność i efekty dla całego pliku wynikowego.';

  @override
  String get mediaCutterGuidedFileTapHint =>
      'Stuknij dwukrotnie, aby odtworzyć wynikowy plik. Użyj opcji dostosowania efektów, aby zastosować je do całego pliku.';

  @override
  String mediaCutterGuidedStartSet(String start) {
    return 'Początek cięcia ustawiony na $start.';
  }

  @override
  String mediaCutterGuidedEndSet(String start, String end) {
    return 'Koniec cięcia ustawiony na $end. Cięcie od $start do $end.';
  }

  @override
  String mediaCutterGuidedCutApplied(String start, String end) {
    return 'Zastosowano cięcie od $start do $end.';
  }

  @override
  String get mediaCutterGuidedNeedStartEnd =>
      'Najpierw ustaw początek i koniec cięcia.';

  @override
  String mediaCutterGuidedCutSummary(String start, String end) {
    return 'Cięcie od $start do $end';
  }

  @override
  String mediaCutterGuidedMultipleCutSummary(int count, String cuts) {
    return '$count cięć: $cuts';
  }

  @override
  String get mediaCutterGuidedPendingCutExitMessage =>
      'Masz niezastosowane cięcie z przewodnikiem. Czy chcesz wyjść bez jego zachowania?';

  @override
  String mediaCutterSplitAddedAnnouncement(int partNumber) {
    return 'Dodano podział. Dodano część $partNumber.';
  }

  @override
  String get newsAddCommunitySource => 'Dodaj źródło do społeczności Sonarpad';

  @override
  String get newsBrowseCommunitySources => 'Źródła społeczności';

  @override
  String get newsAddCommunityInstructions =>
      'Wpisz tytuł źródła oraz adres kanału RSS albo strony internetowej. Sonarpad użyje wybranego języka wiadomości, a jeśli wpiszesz stronę, spróbuje automatycznie znaleźć kanał.';

  @override
  String get newsCommunitySourceName => 'Tytuł źródła';

  @override
  String get newsCommunitySourceUrl => 'Adres kanału RSS lub strony';

  @override
  String get newsCommunitySubmit => 'Sprawdź i dodaj';

  @override
  String get newsCommunityChecking => 'Sprawdzanie kanału lub strony...';

  @override
  String get newsCommunityMissingFields =>
      'Wpisz tytuł i adres kanału lub strony.';

  @override
  String get newsCommunityAdded => 'Źródło dodane do społeczności Sonarpad.';

  @override
  String newsCommunityAddError(Object error) {
    return 'Błąd podczas dodawania źródła: $error';
  }

  @override
  String newsCommunitySelectedLanguage(Object language) {
    return 'Wybrany język: $language';
  }

  @override
  String get newsCommunitySourcesTitle => 'Źródła społeczności';

  @override
  String get searchDocuments => 'Szukaj dokumentów';

  @override
  String get searchSonarpadCommunitySources =>
      'Szukaj źródeł wiadomości społeczności Sonarpad';

  @override
  String get newsCommunitySourcesEmpty =>
      'Brak źródeł społeczności dla tego języka.';

  @override
  String newsCommunitySourcesError(Object error) {
    return 'Błąd ładowania źródeł społeczności: $error';
  }

  @override
  String newsCommunitySourceAddedToLibrary(Object name) {
    return 'Dodano $name do biblioteki wiadomości.';
  }

  @override
  String newsCommunityAddToLibraryError(Object error) {
    return 'Błąd podczas dodawania do biblioteki: $error';
  }

  @override
  String get newsCommunitySourceTapHint =>
      'Stuknij, aby dodać do swojej biblioteki wiadomości.';

  @override
  String get developerModeEnabled => 'Tryb programisty włączony.';

  @override
  String get developerModeDisabled => 'Tryb programisty wyłączony.';

  @override
  String get developerSectionTitle => 'Deweloper';

  @override
  String get developerUseExperimentalFlutterRenderer =>
      'Użyj eksperymentalnego renderera Flutter';

  @override
  String get developerUseExperimentalFlutterRendererHint =>
      'Tymczasowo wyłącza UIKit, aby porównać VoiceOver z czystym Flutterem.';

  @override
  String get letterJumpSelectLetter => 'Wybierz literę';

  @override
  String get letterJumpSelected => 'wybrano';

  @override
  String get settingsToggleOn => 'Włączone';

  @override
  String get settingsToggleOff => 'Wyłączone';

  @override
  String get radioDirectoryLoading => 'Aktualizuję kraje i języki radia...';

  @override
  String get recentRadios => 'Ostatnie radia';

  @override
  String get radioNextPage => 'Następne';

  @override
  String radioPageOf(Object current, Object total) {
    return 'Strona $current z $total';
  }

  @override
  String radioPageCurrent(Object current) {
    return 'Strona $current';
  }

  @override
  String get radioNoResultsWithQuery =>
      'Nie znaleziono stacji. Spróbuj wpisać tylko nazwę stacji, bez gatunku, albo zmień język/kraj.';

  @override
  String get radioNoResultsGeneric =>
      'Nie znaleziono stacji. Spróbuj innego języka, kraju albo gatunku.';

  @override
  String radioSearchRawError(Object error) {
    return 'Błąd wyszukiwania radia: $error';
  }

  @override
  String get radioBrowserConnectionError =>
      'Błąd połączenia z Radio Browser. Spróbuj ponownie później.';

  @override
  String get documentIndexLoadingMessage =>
      'Ładowanie spisu treści... Proszę czekać.';

  @override
  String get documentIndexUnavailableMessage =>
      'Spis treści nie jest dostępny dla tego EPUB-a.';

  @override
  String mediaCutterVolumeSummary(Object percent) {
    return 'głośność $percent%';
  }

  @override
  String mediaCutterDurationSummary(Object duration) {
    return 'czas trwania $duration';
  }

  @override
  String get mediaCutterDurationHourOne => 'godzina';

  @override
  String get mediaCutterDurationHourFew => 'godziny';

  @override
  String get mediaCutterDurationHourMany => 'godzin';

  @override
  String get mediaCutterDurationMinuteOne => 'minuta';

  @override
  String get mediaCutterDurationMinuteFew => 'minuty';

  @override
  String get mediaCutterDurationMinuteMany => 'minut';

  @override
  String get mediaCutterDurationSecondOne => 'sekunda';

  @override
  String get mediaCutterDurationSecondFew => 'sekundy';

  @override
  String get mediaCutterDurationSecondMany => 'sekund';

  @override
  String get mediaCutterDurationAnd => 'i';

  @override
  String mediaCutterSeekStepButton(Object step) {
    return 'Dostosuj przesuwanie pliku multimedialnego: $step';
  }

  @override
  String get mediaCutterSeekStepTitle => 'Przesuwanie pliku multimedialnego';

  @override
  String mediaCutterSeekStepSelected(Object step) {
    return 'Przesuwanie pliku multimedialnego ustawione na $step.';
  }

  @override
  String get mediaCutterPartEffectBackwards => 'Wstecz';

  @override
  String get mediaCutterPartEffectTalkingGuitar => 'Mówiąca gitara';

  @override
  String get mediaCutterPartEffectMosquito => 'Komar';

  @override
  String get mediaCutterPartEffectOneOfMany => 'Jeden głos, wielu śpiewaków';

  @override
  String get mediaCutterPartEffectOrganVocoder => 'Mówiące organy';

  @override
  String get mediaCutterPartEffectWarped => 'Zniekształcony';

  @override
  String get mediaCutterPartEffectSwirling => 'Wir stereo';

  @override
  String get mediaCutterPartEffectVader => 'Filmowy ciemny głos';

  @override
  String get mediaCutterPartEffectMetallic => 'Metaliczny';

  @override
  String get mediaCutterPartEffectSongbird => 'Ptak śpiewający';

  @override
  String get mediaCutterPartEffectExterminator => 'Eksterminator';

  @override
  String get mediaCutterPartEffectRainAndThunder => 'Deszcz i grzmoty';

  @override
  String get mediaCutterPartEffectJungle => 'Dżungla';

  @override
  String get mediaCutterPartEffectCrowd => 'Tłum';

  @override
  String get mediaCutterPartEffectSlotMachines => 'Automaty do gry';

  @override
  String get mediaCutterPartEffectTraffic => 'Ruch uliczny';

  @override
  String get mediaCutterPartEffectSpaceship => 'Statek kosmiczny';

  @override
  String get mediaCutterPartEffectCricket => 'Świerszcz';

  @override
  String get mediaCutterPartEffectSiren => 'Syrena';

  @override
  String get mediaCutterPartEffectSleighBells => 'Dzwonki sań';

  @override
  String get mediaCutterPartEffectDj => 'DJ i scratch';

  @override
  String get mediaCutterPartEffectApplause => 'Oklaski';

  @override
  String get mediaCutterPartEffectBadMelody => 'Fałszywa melodia';

  @override
  String get mediaCutterPartEffectBadHarmony => 'Dysonansowa harmonia';

  @override
  String get mediaCutterPartEffectWarmVoice => 'Ciepły głos';

  @override
  String get mediaCutterPartEffectTurtle => 'Żółw';

  @override
  String get mediaCutterPartEffectHaunting => 'Nawiedzony';

  @override
  String get radioPreviousPage => 'Poprzednie';

  @override
  String get noRecentRadios => 'Brak ostatnich stacji radiowych.';

  @override
  String get radioBrowseByCity => 'Przeglądaj według miasta';

  @override
  String get radioCityInputHint => 'Wpisz miasto...';

  @override
  String get openItem => 'Otwórz';

  @override
  String get clearSearch => 'Wyczyść wyszukiwanie';

  @override
  String get clearText => 'Wyczyść tekst';

  @override
  String clearedTextAnnouncement(String value) {
    return 'Usunięto: $value.';
  }

  @override
  String get textDeletedAnnouncement => 'Tekst usunięty.';

  @override
  String get fileTypeLabel => 'Plik';

  @override
  String get cinemaTrailerLoading => 'Ładowanie zwiastuna';

  @override
  String get cinemaNoTrailer => 'Brak dostępnego zwiastuna dla tego filmu';

  @override
  String get radioScheduleHours => 'Godziny';

  @override
  String get radioScheduleSelectHours => 'Wybierz godziny';

  @override
  String get radioScheduleMinutes => 'Minuty';

  @override
  String get radioScheduleSelectMinutes => 'Wybierz minuty';

  @override
  String radioScheduleLabeledValue(Object label, Object value) {
    return '$label: $value';
  }

  @override
  String get radioScheduleStopCurrentFirst =>
      'Zakończ bieżące nagrywanie przed zaplanowaniem nowego.';

  @override
  String get radioScheduleStartTime => 'Godzina rozpoczęcia';

  @override
  String get radioScheduleEndTime => 'Godzina zakończenia';

  @override
  String get radioScheduleDialogTitle => 'Zaplanuj nagrywanie';

  @override
  String get radioScheduleOpenRequirement =>
      'Zaplanowane nagrywanie działa nadal podczas przechodzenia do innych ekranów Sonarpad. Sonarpad musi pozostać otwarty; jeśli aplikacja zostanie zamknięta lub wstrzymana przez system, rozpoczęcie nagrywania nie jest gwarantowane.';

  @override
  String radioScheduleStartTimeValue(Object time) {
    return 'Godzina rozpoczęcia: $time';
  }

  @override
  String radioScheduleEndTimeValue(Object time) {
    return 'Godzina zakończenia: $time';
  }

  @override
  String get radioScheduleOptionalTitle => 'Tytuł opcjonalny';

  @override
  String get radioScheduleTitleHint =>
      'Pozostaw puste, aby użyć nazwy radia lub TV';

  @override
  String get radioScheduleAction => 'Zaplanuj';

  @override
  String radioScheduledRecordingRange(Object start, Object end) {
    return 'Zaplanowane nagrywanie: $start - $end.';
  }

  @override
  String get radioScheduledRecordingAlreadyActive =>
      'Zaplanowane nagrywanie nie zostało uruchomione: trwa już inne nagrywanie.';

  @override
  String get radioScheduledRecordingStarted =>
      'Zaplanowane nagrywanie rozpoczęte.';

  @override
  String radioScheduledRecordingError(Object error) {
    return 'Błąd zaplanowanego nagrywania: $error';
  }

  @override
  String get radioScheduledRecordingSaved => 'Zaplanowane nagrywanie zapisane.';

  @override
  String radioScheduledRecordingSaveError(Object error) {
    return 'Błąd zapisywania zaplanowanego nagrywania: $error';
  }

  @override
  String get radioScheduledRecordingCancelled =>
      'Zaplanowane nagrywanie anulowane.';

  @override
  String radioScheduledRecordingRangeWithTitle(
    Object start,
    Object end,
    Object title,
  ) {
    return 'Zaplanowane nagrywanie: $start - $end. Tytuł: $title.';
  }

  @override
  String get radioScheduleCancelAction => 'Anuluj zaplanowane nagrywanie';

  @override
  String get radioLanguageTr => 'Turecki';

  @override
  String get radioCountryOptionTr => 'Turcja';

  @override
  String get radioCommunityLanguageTurkish => 'Turecki';

  @override
  String get simplifiedChineseLanguageName => 'Chiński uproszczony';

  @override
  String get chinaCountryName => 'Chiny';

  @override
  String get technicalErrorGeneric => 'Błąd techniczny. Spróbuj ponownie.';

  @override
  String get onlineVideoPreparationFailed => 'Nie można przygotować wideo.';

  @override
  String cinemaTrailerTitle(String title) {
    return 'Zwiastun: $title';
  }

  @override
  String mediaCutterExportPartProgress(int index, int total) {
    return 'Część $index z $total';
  }

  @override
  String get mediaCutterExportFinalVerification => 'Końcowa weryfikacja';

  @override
  String get mediaCutterExportMergeParts => 'Łączenie części';

  @override
  String get mediaCutterExportFileCheck => 'Sprawdzanie pliku';

  @override
  String get mediaCutterExportPublishing => 'Publikowanie';

  @override
  String get mediaCutterExportCompletion => 'Kończenie';

  @override
  String get mediaCutterAddTrack => 'Dodaj nową ścieżkę';

  @override
  String get mediaCutterChooseAudioTrack => 'Wybierz plik audio';

  @override
  String mediaCutterAddedTrackSelected(String name) {
    return 'Wybrany plik audio: $name';
  }

  @override
  String get mediaCutterOriginalTrackVolume => 'Głośność oryginalnej ścieżki';

  @override
  String get mediaCutterNewTrackVolume => 'Głośność nowej ścieżki';

  @override
  String get mediaCutterLoopNewTrack => 'Odtwarzaj nową ścieżkę w pętli';

  @override
  String get mediaCutterPreviewNewTrack => 'Odsłuchaj podgląd';

  @override
  String get mediaCutterFinalizeTrack => 'Zakończ';

  @override
  String mediaCutterAddedTrackApplied(String name) {
    return 'Dodano nową ścieżkę: $name';
  }

  @override
  String get mediaCutterAddedTrackInvalidAudio =>
      'Wybrany plik nie zawiera prawidłowej ścieżki audio.';

  @override
  String get mediaCutterAddedTrackPreviewPreparing =>
      'Przygotowywanie podglądu…';

  @override
  String get mediaCutterAddedTrackPreviewFailed =>
      'Nie można utworzyć podglądu.';

  @override
  String get mediaCutterMixingAddedTrack => 'Miksowanie nowej ścieżki';

  @override
  String get podcastImportIntoMediaCutter =>
      'Importuj do Przycinania plików multimedialnych';

  @override
  String get preserveMedia => 'Zachowaj zawartość';

  @override
  String get preserveMediaSaving => 'Zapisywanie zawartości…';

  @override
  String get preserveMediaSaved => 'Zawartość zapisano w Dokumentach Sonarpad.';

  @override
  String get preserveMediaError => 'Nie udało się zachować zawartości.';

  @override
  String get mediaProcessingCompleted => 'Przetwarzanie zakończone.';

  @override
  String get saveInSonarpadDocuments => 'Zapisz w Dokumentach Sonarpad';

  @override
  String get mediaCutterProcess => 'Przetwórz';

  @override
  String get sonarTubeGoToChannel => 'Przejdź do kanału';

  @override
  String get sonarTubeViewComments => 'Wyświetl komentarze';

  @override
  String get sonarTubeComments => 'Komentarze';

  @override
  String get sonarTubeNoComments => 'Brak dostępnych komentarzy.';

  @override
  String get sonarTubeLoadMoreComments => 'Wczytaj więcej komentarzy';

  @override
  String get sonarTubeTranscribeVideo => 'Transkrybuj film';

  @override
  String get sonarTubeTranscript => 'Transkrypcja';

  @override
  String get sonarTubeNoTranscript =>
      'Brak dostępnej transkrypcji dla tego filmu.';

  @override
  String get sonarTubeCopyTranscript => 'Kopiuj transkrypcję';

  @override
  String get sonarTubeTranscriptCopied =>
      'Transkrypcja została skopiowana do schowka';

  @override
  String get sonarTubeTranscriptSavedInDocuments =>
      'Transkrypcja została zapisana w Dokumentach.';

  @override
  String get copyToClipboard => 'Kopiuj do schowka';

  @override
  String get textCopiedToClipboard => 'Tekst skopiowany do schowka';

  @override
  String get protectDocumentWithPassword => 'Chroń hasłem';

  @override
  String get removeDocumentPasswordProtection => 'Usuń ochronę hasłem';

  @override
  String get documentPassword => 'Hasło';

  @override
  String get confirmDocumentPassword => 'Potwierdź hasło';

  @override
  String get chooseDocumentPassword =>
      'Wprowadź hasło i potwierdź je. Hasło będzie wymagane przed otwarciem lub udostępnieniem tego dokumentu.';

  @override
  String get enterCurrentDocumentPassword =>
      'Wprowadź bieżące hasło, aby usunąć ochronę.';

  @override
  String get documentPasswordRequired => 'Wprowadź hasło.';

  @override
  String get documentPasswordsDoNotMatch => 'Hasła nie są zgodne.';

  @override
  String get incorrectDocumentPassword => 'Nieprawidłowe hasło.';

  @override
  String get documentPasswordProtectionEnabled =>
      'Ochrona hasłem została włączona.';

  @override
  String get documentPasswordProtectionRemoved =>
      'Ochrona hasłem została usunięta.';

  @override
  String get documentPasswordRequiredTitle => 'Wymagane hasło';

  @override
  String get enterDocumentPasswordToShare =>
      'Ten dokument jest chroniony. Wprowadź hasło, aby kontynuować udostępnianie.';

  @override
  String get enterDocumentPasswordToOpen =>
      'Ten dokument jest chroniony. Wprowadź hasło, aby go otworzyć.';

  @override
  String get documentPasswordProtectedStatus => 'Chroniony hasłem';

  @override
  String get rename => 'Zmień nazwę';

  @override
  String get renameRecording => 'Zmień nazwę nagrania';

  @override
  String get newRecordingName => 'Nowa nazwa nagrania';

  @override
  String get recordingCannotRenameWhileInProgress =>
      'Nie można zmienić nazwy trwającego nagrania.';

  @override
  String get recordingNameAlreadyExists =>
      'Nagranie o tej nazwie już istnieje.';

  @override
  String get renameDocument => 'Zmień nazwę dokumentu';

  @override
  String get newDocumentName => 'Nowa nazwa dokumentu';

  @override
  String get documentNameAlreadyExists => 'Dokument o tej nazwie już istnieje.';

  @override
  String get recordingExitPrompt =>
      'Nagrywanie trwa. Czy chcesz je zatrzymać, czy kontynuować nagrywanie?';

  @override
  String get continueRecording => 'Kontynuuj nagrywanie';

  @override
  String get settingsShowOnlyMultilingualEdgeVoices =>
      'Pokaż tylko głosy wielojęzyczne';

  @override
  String get weatherAirQuality => 'Jakość powietrza';

  @override
  String get weatherAirQualityGood => 'Dobra';

  @override
  String get weatherAirQualityFair => 'Zadowalająca';

  @override
  String get weatherAirQualityModerate => 'Umiarkowana';

  @override
  String get weatherAirQualityPoor => 'Zła';

  @override
  String get weatherAirQualityVeryPoor => 'Bardzo zła';

  @override
  String get weatherAirQualityExtremelyPoor => 'Ekstremalnie zła';

  @override
  String get sonarpadAudiodescriptionsTitle => 'Audiodeskrypcje Sonarpad';

  @override
  String get sonarpadAudiodescriptionsAll =>
      'Wszystkie audiodeskrypcje Sonarpad';

  @override
  String get sonarpadAudiodescriptionsSearchHint =>
      'Szukaj filmu, serialu lub odcinka';

  @override
  String get sortBy => 'Sortuj według';

  @override
  String get sortAlphabetical => 'Alfabetycznie';

  @override
  String get sortChronological => 'Chronologicznie';

  @override
  String get contentUnavailable => 'Treść niedostępna.';

  @override
  String get downloadUnavailable => 'Pobieranie niedostępne.';

  @override
  String get sonarTubeChannelPlaylists => 'Playlisty';

  @override
  String get sonarTubeChannelShorts => 'Shorts';

  @override
  String sonarTubeVideoCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count filmów',
      one: '1 film',
    );
    return '$_temp0';
  }

  @override
  String get sonarTubeViewDescription => 'Wyświetl opis';

  @override
  String get sonarTubeDescription => 'Opis';

  @override
  String get sonarTubeNoDescription => 'Brak opisu dla tego filmu.';

  @override
  String get pyannoteTestTitle => 'Mobilny test pyannote';

  @override
  String get pyannoteTestInstructions =>
      'Ten test używa tego samego modelu ONNX pyannote co Windows. Do pierwszego porównania użyj szybkiego testu pierwszych 2 minut.';

  @override
  String get pyannoteQuickTest => 'Szybki test pyannote: pierwsze 2 minuty';

  @override
  String get pyannoteFullTest => 'Pełny test pyannote: cały plik';

  @override
  String get pyannoteShareArtifacts =>
      'Udostępnij kanoniczny WAV i mobilny wynik JSON';

  @override
  String get pyannoteInitialStatus =>
      'Wybierz plik audio lub wideo. Do pierwszego porównania użyj szybkiego testu.';

  @override
  String get pyannotePreparingQuick =>
      'Przygotowywanie szybkiego testu pierwszych 2 minut...';

  @override
  String get pyannotePreparingFull => 'Przygotowywanie pełnego testu...';

  @override
  String get pyannoteCompletedStatus =>
      'Test mobilny zakończony. Udostępnij WAV i JSON i użyj tego samego WAV w teście Windows.';

  @override
  String get pyannoteFilesUnavailable =>
      'Pliki z ostatniego testu nie są już dostępne.';

  @override
  String get pyannoteFailure => 'Test pyannote nie powiódł się.';

  @override
  String get pyannoteShareText =>
      'Sonarpad: mobilny test zgodności pyannote. Użyj załączonego kanonicznego WAV także w teście Windows.';

  @override
  String get pyannoteShareSubject => 'Test pyannote Sonarpad';

  @override
  String get pyannoteBenchmark10Min => 'Benchmark pyannote: pierwsze 10 minut';

  @override
  String get pyannoteBenchmarkPreparing =>
      'Trwa benchmark pyannote dla pierwszych 10 minut...';

  @override
  String get pyannoteBenchmarkCompleted =>
      'Benchmark zakończony. Szczegółowe wyniki zapisano w dzienniku Sonarpad.';

  @override
  String get pyannoteCandidateValidation5x10m =>
      'Sprawdź krok 2 + margines 0,35 na pięciu 10-minutowych fragmentach';

  @override
  String get pyannoteCandidateValidationPreparing =>
      'Trwa walidacja pyannote na pięciu fragmentach filmu...';

  @override
  String get pyannoteCandidateValidationPassed =>
      'Walidacja zakończona: krok 2 + margines 0,35 spełnił kryteria bezpieczeństwa. Szczegóły są w dzienniku.';

  @override
  String get pyannoteCandidateValidationFailed =>
      'Walidacja zakończona: krok 2 + margines 0,35 nie spełnił wszystkich kryteriów bezpieczeństwa. Szczegóły są w dzienniku.';

  @override
  String get pyannoteXnnpackBenchmark10Min =>
      'Benchmark CPU vs XNNPACK: pierwsze 10 minut';

  @override
  String get pyannoteXnnpackBenchmarkPreparing =>
      'Porównywanie CPU i XNNPACK na pierwszych 10 minutach...';

  @override
  String get pyannoteXnnpackBenchmarkCompleted =>
      'Benchmark CPU vs XNNPACK zakończony. Sprawdź dziennik pod kątem zgodności i szybkości.';

  @override
  String get audioDescriptionCreateAiTitle => 'Utwórz audiodeskrypcję z AI';

  @override
  String get audioDescriptionChooseVideo => 'Wybierz wideo';

  @override
  String get audioDescriptionAiService => 'Usługa AI';

  @override
  String get audioDescriptionUseGeminiKey => 'Użyj klucza API Gemini';

  @override
  String get audioDescriptionUseSonarpadAi => 'Użyj usługi Sonarpad AI';

  @override
  String get audioDescriptionGeminiApiKey => 'Klucz API Gemini';

  @override
  String get audioDescriptionGeminiModel => 'Model Gemini';

  @override
  String get audioDescriptionRefreshModels => 'Odśwież listę modeli';

  @override
  String get audioDescriptionRefreshingModels => 'Odświeżanie modeli...';

  @override
  String get audioDescriptionSonarpadCode => 'Osobisty kod Sonarpad AI';

  @override
  String get audioDescriptionActivateSonarpad =>
      'Aktywuj / sprawdź Sonarpad AI';

  @override
  String get audioDescriptionActivatingSonarpad => 'Aktywowanie Sonarpad AI...';

  @override
  String get audioDescriptionServerManagedModel =>
      'Zarządzany przez usługę Sonarpad AI';

  @override
  String get audioDescriptionLanguage => 'Język audiodeskrypcji';

  @override
  String get audioDescriptionCustomInstructions =>
      'Wskazówki dla Gemini (opcjonalne). Na przykład skup się na ubraniach lub używaj prostszego języka.';

  @override
  String get audioDescriptionDetailLevel => 'Poziom szczegółowości';

  @override
  String get audioDescriptionDetailConcise => 'Krótki';

  @override
  String get audioDescriptionDetailNormal => 'Normalny';

  @override
  String get audioDescriptionDetailDetailed => 'Szczegółowy';

  @override
  String get audioDescriptionDetailIntensive => 'Intensywny';

  @override
  String get audioDescriptionExtendedPauses =>
      'Włącz wydłużone pauzy, gdy opis nie mieści się w ciszy';

  @override
  String get audioDescriptionRecognizeCharacters =>
      'Spróbuj rozpoznawać postacie i używać ich imion';

  @override
  String get audioDescriptionMp3Bitrate => 'Przepływność MP3';

  @override
  String get audioDescriptionSourceVolume => 'Głośność filmu';

  @override
  String get audioDescriptionSourceVolumeHint =>
      'Ustaw podstawową głośność filmu. Podczas audiodeskrypcji jest ona automatycznie dodatkowo ściszana.';

  @override
  String get audioDescriptionAudioNormal => 'Normalny';

  @override
  String get audioDescriptionMixPreview => 'Odsłuchaj próbkę filmu i głosu';

  @override
  String get audioDescriptionMixPreviewPreparing =>
      'Przygotowywanie próbki dźwięku';

  @override
  String get audioDescriptionMixPreviewStop => 'Zatrzymaj próbkę dźwięku';

  @override
  String get audioDescriptionMixPreviewPhrase =>
      'Próba audiodeskrypcji z automatycznym ściszaniem dźwięku.';

  @override
  String get audioDescriptionMixPreviewHint =>
      'Po zmianie głośności uruchamia się krótka próbka z fragmentem filmu, wybranym głosem i automatycznym ściszaniem dźwięku filmu.';

  @override
  String get audioDescriptionSaveProject =>
      'Zapisz także projekt do późniejszej edycji';

  @override
  String get audioDescriptionCreate => 'Utwórz audiodeskrypcję';

  @override
  String get audioDescriptionVoiceTesting => 'Testowanie głosu...';

  @override
  String get audioDescriptionApiKeyRequired => 'Wprowadź klucz API Gemini.';

  @override
  String get audioDescriptionModelsUpdated =>
      'Lista modeli Gemini została zaktualizowana.';

  @override
  String get audioDescriptionModelsError =>
      'Nie można odświeżyć listy modeli Gemini.';

  @override
  String get audioDescriptionSonarpadCodeRequired =>
      'Wprowadź osobisty kod Sonarpad AI.';

  @override
  String get audioDescriptionSonarpadActivated =>
      'Sonarpad AI jest aktywny na tym urządzeniu.';

  @override
  String get audioDescriptionSonarpadActivationError =>
      'Nie można aktywować lub sprawdzić Sonarpad AI.';

  @override
  String get audioDescriptionSonarpadDeviceLimitReached =>
      'Osiągnięto maksymalną liczbę urządzeń powiązanych z tym kodem Sonarpad AI. Usuń jedno z już powiązanych urządzeń lub skontaktuj się z pomocą techniczną.';

  @override
  String get audioDescriptionSonarpadBalance => 'Środki Sonarpad AI';

  @override
  String get audioDescriptionSonarpadBalanceUnavailable =>
      'Środki niedostępne.';

  @override
  String get audioDescriptionSonarpadInsufficientCredit =>
      'Kredyt jest niewystarczający. Doładuj swój klucz API, aby kontynuować audiodeskrypcję swoich treści.';

  @override
  String get audioDescriptionEdgeVoiceReady =>
      'Wybrany głos Edge jest dostępny.';

  @override
  String get audioDescriptionChooseVideoFirst => 'Najpierw wybierz plik wideo.';

  @override
  String get audioDescriptionStagePreparing => 'Przygotowywanie wideo...';

  @override
  String get audioDescriptionStageDialogue =>
      'Wykrywanie dialogów za pomocą pyannote...';

  @override
  String get audioDescriptionStageVideo => 'Przygotowywanie segmentów wideo...';

  @override
  String get audioDescriptionStageGemini =>
      'Generowanie audiodeskrypcji za pomocą AI...';

  @override
  String get audioDescriptionStageTts => 'Tworzenie głosów...';

  @override
  String get audioDescriptionStageMixing =>
      'Tworzenie MP3 z audiodeskrypcją...';

  @override
  String get audioDescriptionCompleted => 'Audiodeskrypcja zakończona.';

  @override
  String get audioDescriptionCancelled =>
      'Tworzenie audiodeskrypcji anulowane.';

  @override
  String get audioDescriptionCancelling => 'Anulowanie...';

  @override
  String get audioDescriptionGenerationFailed =>
      'Nie udało się utworzyć audiodeskrypcji.';

  @override
  String get audioDescriptionGetGeminiKey => 'Uzyskaj klucz API Gemini';

  @override
  String get audioDescriptionKeepCharacterCatalog =>
      'Zapisuj i aktualizuj katalog postaci: przydatne dla serialu';

  @override
  String get audioDescriptionCharacterCatalogChoose =>
      'Wybierz zapisany katalog postaci';

  @override
  String get audioDescriptionCharacterCatalogNew => 'Nowy katalog';

  @override
  String get audioDescriptionCharacterCatalogNameTitle => 'Katalog postaci';

  @override
  String get audioDescriptionCharacterCatalogNamePrompt =>
      'Jak nazwać katalog postaci?';

  @override
  String get audioDescriptionCharacterCatalogNameError =>
      'Wpisz nazwę katalogu postaci.';

  @override
  String get audioDescriptionCharacterCatalogSaved =>
      'Katalog postaci został zaktualizowany.';

  @override
  String get audioDescriptionCharacterCatalogSaveWarning =>
      'Audiodeskrypcja została utworzona, ale nie udało się zapisać katalogu postaci:';

  @override
  String get audioDescriptionRecognizeScreenText =>
      'Rozpoznawaj ważny tekst na ekranie i uwzględniaj go w audiodeskrypcji';

  @override
  String get audioDescriptionHighDemandTitle =>
      'Usługa AI jest bardzo obciążona';

  @override
  String get audioDescriptionHighDemandMessage =>
      'Usługa AI nadal jest niedostępna po kilku próbach. Nadal czekać i ponawiać?';

  @override
  String get audioDescriptionContinueWaiting => 'Czekaj dalej';

  @override
  String get audioDescriptionStopGeneration => 'Zatrzymaj';

  @override
  String get audioDescriptionQuotaTitle => 'Limit Gemini wyczerpany';

  @override
  String get audioDescriptionQuotaMessage =>
      'Bieżący model Gemini wyczerpał limit. Możesz wybrać inny model, dalej czekać albo zatrzymać.';

  @override
  String get audioDescriptionSwitchModel => 'Wybierz inny model';

  @override
  String get audioDescriptionOverlapTitle => 'Ostateczny tryb awaryjny';

  @override
  String get audioDescriptionOverlapMessage =>
      'Żaden wygenerowany opis nie mieści się bezpiecznie w miejscach bez dialogu. Użyć ostatecznego trybu, który może nałożyć narrację na dialog? Nigdy nie włącza się automatycznie.';

  @override
  String get audioDescriptionAllowOverlap => 'Użyj trybu awaryjnego';

  @override
  String get audioDescriptionResumeTitle =>
      'Znaleziono wcześniejszą pracę audiodeskrypcji';

  @override
  String get audioDescriptionResumeMessage =>
      'Sonarpad znalazł zgodny punkt kontrolny. Wznowić od ostatniego ukończonego fragmentu czy zacząć od początku?';

  @override
  String get audioDescriptionResume => 'Wznów';

  @override
  String get audioDescriptionRestart => 'Zacznij od nowa';

  @override
  String get audioDescriptionStageBriefRetry =>
      'Ponowna analiza z krótkimi opisami...';

  @override
  String get audioDescriptionBriefRetryTitle =>
      'Spróbuj ponownie z krótkimi opisami';

  @override
  String get audioDescriptionBriefRetryMessage =>
      'Żaden wygenerowany opis nie mieści się bezpiecznie w miejscach bez dialogu. Zanim dopuścisz narrację na dialogach, ponowić analizę jeden raz z bardzo krótkimi opisami?';

  @override
  String get audioDescriptionRetryBrief => 'Ponów w trybie Krótkim';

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
      'Czy na pewno chcesz anulować tworzenie audiodeskrypcji?';

  @override
  String get audioDescriptionEditProject => 'Edytuj istniejący projekt';

  @override
  String get audioDescriptionFindProject => 'Szukaj w Dokumentach Sonarpad';

  @override
  String get audioDescriptionBrowseProject => 'Przeglądaj…';

  @override
  String get audioDescriptionNoSavedProjects =>
      'Nie znaleziono projektów w Dokumentach Sonarpad.';

  @override
  String get audioDescriptionContinueAi => 'Kontynuuj audiodeskrypcję z AI';

  @override
  String get audioDescriptionNoCheckpoint =>
      'Nie znaleziono przerwanej audiodeskrypcji dla tego wideo. Wybierz wcześniej użyte oryginalne wideo.';

  @override
  String get sonarTubeSaveFormatPrompt => 'Wybierz format zapisu';

  @override
  String get sonarTubeSaveAsMp4 => 'Zapisz jako MP4';

  @override
  String get sonarTubeSaveAsMp3 => 'Zapisz jako MP3';

  @override
  String get developerReportText => 'Treść zgłoszenia';

  @override
  String get audioDescriptionCreateVideoOutput =>
      'Zapisz audiodeskrypcję w wideo';

  @override
  String get audioDescriptionLoadCharacterCatalog => 'Wczytaj katalog postaci';

  @override
  String get audioDescriptionImportCharacterCatalog =>
      'Importuj katalog z pliku';

  @override
  String get audioDescriptionCharacterCatalogLoaded =>
      'Katalog postaci wczytany.';

  @override
  String get audioDescriptionCreateWithAi =>
      'Utwórz audiodeskrypcję za pomocą AI';

  @override
  String get settingsHomeCustomization => 'Dostosuj ekran główny';

  @override
  String get settingsHomeCustomizationHint =>
      'Wybierz widoczne elementy, a bez kategorii także ich kolejność.';

  @override
  String get homeCategories => 'Kategorie';

  @override
  String get homeCategoriesHint =>
      'Grupuj elementy ekranu głównego w kategorie.';

  @override
  String get homeVisibleItems => 'Widoczne elementy';

  @override
  String get homeReorderItems => 'Zmień kolejność elementów';

  @override
  String get homeResetDefaults => 'Przywróć ustawienia domyślne';

  @override
  String get homeResetDefaultsConfirmTitle => 'Przywrócić ekran główny?';

  @override
  String get homeResetDefaultsConfirmMessage =>
      'Wszystkie dostępne funkcje będą ponownie widoczne, kategorie zostaną włączone, a niestandardowa kolejność zostanie usunięta.';

  @override
  String get homeResetDefaultsDone =>
      'Przywrócono domyślne ustawienia ekranu głównego.';

  @override
  String get homeReorderTitle => 'Zmień kolejność ekranu głównego';

  @override
  String get homeMoveItem => 'Przenieś element';

  @override
  String get homeDigitalLibrary => 'Biblioteka cyfrowa';

  @override
  String get homeTv => 'TV';

  @override
  String get homeRaiPlay => 'RaiPlay';

  @override
  String get homeLa7Play => 'LA7 Play';

  @override
  String get homeRaiPlaySound => 'RaiPlay Sound';

  @override
  String get homeOpeningHours => 'Godziny otwarcia';

  @override
  String get homeDirectory => 'Szukaj miejsc i firm';

  @override
  String get treccaniTitle => 'Encyklopedia Treccani';

  @override
  String get treccaniSearchLabel => 'Szukaj w Encyklopedii Treccani';

  @override
  String get treccaniNoResults => 'Nie znaleziono haseł Treccani';

  @override
  String get treccaniWholeEntry => 'Całe hasło';

  @override
  String get joinMediaTitle => 'Połącz pliki multimedialne';

  @override
  String get joinMediaDescription =>
      'Dodaj co najmniej dwa pliki audio lub wideo, wybierz ich kolejność i format wyjściowy, a następnie połącz je w jeden plik.';

  @override
  String get joinMediaAddFiles => 'Dodaj pliki multimedialne';

  @override
  String get joinMediaLoadingFiles => 'Sprawdzanie wybranych plików…';

  @override
  String get joinMediaFilesTitle => 'Pliki do połączenia';

  @override
  String get joinMediaNoFiles => 'Nie dodano jeszcze żadnych plików.';

  @override
  String get joinMediaVideoLabel => 'Wideo';

  @override
  String get joinMediaAudioLabel => 'Audio';

  @override
  String get joinMediaActionsHint =>
      'Dostępne działania: Przenieś w górę, Przenieś w dół, Usuń.';

  @override
  String get joinMediaRemove => 'Usuń';

  @override
  String get joinMediaOutputMp4 =>
      'Format wyjściowy: MP4. Pliki tylko audio otrzymają czarny obraz; do filmów bez dźwięku zostanie dodana cisza.';

  @override
  String get joinMediaOutputMp3 => 'Format wyjściowy: MP3.';

  @override
  String get joinMediaJoin => 'Połącz';

  @override
  String get joinMediaFileSkipped =>
      'Pominięto plik, ponieważ jest niedostępny albo nie zawiera użytecznego audio lub wideo.';

  @override
  String get joinMediaFilesAdded => 'Dodano pliki multimedialne.';

  @override
  String get joinMediaRemoved => 'Element usunięty.';

  @override
  String get joinMediaNeedTwoFiles =>
      'Dodaj co najmniej dwa pliki do połączenia.';

  @override
  String get joinMediaProcessing => 'Łączenie plików multimedialnych';

  @override
  String get joinMediaCancelled => 'Łączenie anulowane.';

  @override
  String get joinMediaFailed =>
      'Nie udało się połączyć plików multimedialnych.';

  @override
  String get joinMediaPreparing => 'Przygotowanie';

  @override
  String get joinMediaNormalizing => 'Przygotowanie pliku';

  @override
  String get joinMediaMerging => 'Łączenie plików';

  @override
  String get joinMediaVerifying => 'Końcowa weryfikacja';

  @override
  String get joinMediaCompleting => 'Finalizowanie';

  @override
  String get joinMediaCompleted =>
      'Łączenie zakończone. Wybierz miejsce zapisania pliku.';

  @override
  String get joinMediaFormat => 'Format łączenia';

  @override
  String get joinMediaChooseFormat => 'Wybierz format łączenia';

  @override
  String get joinMediaAudioFormatHint =>
      'Dla samych plików audio możesz wybrać MP3, M4A, WAV, FLAC, OGG, OPUS, AAC, WMA lub AIFF. Domyślnie: MP3.';

  @override
  String get joinMediaVideoFormatHint =>
      'Dla plików wideo lub mieszanych możesz wybrać MP4, MKV, MOV, AVI, WMV, MPEG/MPG, FLV, 3GP lub TS. Domyślnie: MP4.';

  @override
  String get joinMediaCancelConfirmTitle => 'Anulować łączenie?';

  @override
  String get joinMediaCancelConfirmMessage =>
      'Czy na pewno chcesz anulować? Uruchomiony proces FFmpeg zostanie zatrzymany.';

  @override
  String get joinMediaKeepWorking => 'Kontynuuj';

  @override
  String get joinMediaConfirmCancel => 'Anuluj łączenie';

  @override
  String get joinMediaCancelling => 'Anulowanie…';

  @override
  String get selectDocuments => 'Wybierz dokumenty';

  @override
  String get deleteSelectedDocumentsConfirmation =>
      'Trwale usunąć wybrane dokumenty?';

  @override
  String documentsRemovedCount(int count) {
    return 'Usunięte dokumenty: $count.';
  }

  @override
  String get streamReconnecting => 'Ponowne łączenie…';

  @override
  String get streamPlaybackRetryMessage =>
      'Kanał nie został uruchomiony. Wybierz Spróbuj ponownie, aby odświeżyć adres strumienia.';

  @override
  String get settingsMediaSpeedControl =>
      'Włącz regulację prędkości odtwarzania multimediów';

  @override
  String get settingsMediaSpeedControlHint =>
      'Pokazuje regulację prędkości dla Sonartube, podcastów i innych nagranych treści. Transmisje na żywo są wykluczone.';

  @override
  String get settingsPreferRaiAudioDescription =>
      'Preferuj audiodeskrypcję, gdy jest dostępna';

  @override
  String get settingsPreferRaiAudioDescriptionHint =>
      'Na kanałach Rai automatycznie używa ścieżki z audiodeskrypcją, gdy jest dostępna. Wyłącz tę opcję, aby preferować zwykły włoski dźwięk.';

  @override
  String get mediaPlaybackSpeed => 'Prędkość odtwarzania';

  @override
  String get mediaPlaybackSpeedNormal => 'Normalna';

  @override
  String get mediaPlaybackSpeedUnavailable =>
      'Ta prędkość nie jest obsługiwana dla tej treści. Przywrócono poprzednią prędkość.';

  @override
  String get mediaPlaybackSpeedRecoveryFailed =>
      'Nie udało się przywrócić prędkości. Otwórz treść ponownie, aby spróbować jeszcze raz.';

  @override
  String mediaPlaybackSpeedChanged(String speed) {
    return 'Prędkość odtwarzania: $speed';
  }

  @override
  String get routeServiceInvalidAddress => 'Nieprawidłowy adres';

  @override
  String routeServiceGeocodingNetworkError(int statusCode) {
    return 'Błąd sieci geokodowania: HTTP $statusCode';
  }

  @override
  String routeServiceNetworkError(int statusCode) {
    return 'Błąd sieci trasy: HTTP $statusCode';
  }

  @override
  String get routeServiceServerError => 'Błąd serwera';

  @override
  String get routeServiceCalculationError =>
      'Błąd obliczania trasy po stronie serwera';

  @override
  String get routeServiceUnauthorized =>
      'Klient nieautoryzowany. Zaktualizuj Sonarpad albo sprawdź konfigurację aplikacji.';

  @override
  String get routeServiceStartNotFound => 'Nie znaleziono adresu początkowego';

  @override
  String get routeServiceDestinationNotFound =>
      'Nie znaleziono adresu docelowego';

  @override
  String get radioLanguageRo => 'Rumuński';

  @override
  String get radioCountryOptionRo => 'Rumunia';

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
  String get listTimestampToday => 'dzisiaj';

  @override
  String get listTimestampYesterday => 'wczoraj';

  @override
  String get listTimestampDayBeforeYesterday => 'przedwczoraj';

  @override
  String get listTimestampTomorrow => 'jutro';

  @override
  String get listTimestampDayAfterTomorrow => 'pojutrze';

  @override
  String get articleTitleNotFound => 'Nie znaleziono tytułu';

  @override
  String get articleUnknownTitle => 'Nieznany tytuł';

  @override
  String get articleAuthorPrefix => 'Autor';

  @override
  String get audioDescriptionProjectEditorTitle =>
      'Edytuj projekt audiodeskrypcji';

  @override
  String get audioDescriptionProjectOpen => 'Otwórz projekt audiodeskrypcji';

  @override
  String get audioDescriptionProjectLabel => 'Project';

  @override
  String get audioDescriptionProjectChooseSource => 'Wybierz oryginalne wideo';

  @override
  String get audioDescriptionProjectSource => 'Original video';

  @override
  String get audioDescriptionProjectDescription => 'Opis';

  @override
  String get audioDescriptionProjectDescriptionText => 'Tekst opisu';

  @override
  String get audioDescriptionProjectPreviewDescription => 'Odtwórz opis';

  @override
  String get audioDescriptionProjectApplyText => 'Zastosuj zmianę';

  @override
  String get audioDescriptionProjectDeleteDescription => 'Usuń opis';

  @override
  String get audioDescriptionProjectDeleteConfirmation =>
      'Delete the selected description from the project?';

  @override
  String get audioDescriptionProjectCannotDeleteLast =>
      'The only description in the project cannot be deleted.';

  @override
  String get audioDescriptionProjectApplyVoice => 'Zastosuj głos do projektu';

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
  String get audioDescriptionProjectReexportMp3 => 'Eksportuj MP3 ponownie';

  @override
  String get audioDescriptionProjectExportSrt => 'Eksportuj jako SRT';

  @override
  String get audioDescriptionProjectExportVtt => 'Eksportuj jako VTT';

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
  String get audioDescriptionProjectWorking => 'Przetwarzanie projektu…';

  @override
  String get audioDescriptionProjectExported => 'Projekt wyeksportowany.';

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
  String get audioDescriptionProjectShare => 'Udostępnij';

  @override
  String get audioDescriptionProjectSaveDocuments =>
      'Zapisz w Dokumentach Sonarpad';

  @override
  String get audioDescriptionProjectSavedDocuments =>
      'Files saved in Sonarpad Documents.';

  @override
  String get audioDescriptionProjectCancel => 'Cancel';

  @override
  String get audioDescriptionProjectChooseFromFiles => 'Wybierz wideo z Plików';

  @override
  String get audioDescriptionProjectImportFromPhotos =>
      'Importuj wideo ze Zdjęć';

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
      'Ten artykuł jest dostępny tylko dla subskrybentów.';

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
  String get podcastCategoryAll => 'Wszystkie kategorie';

  @override
  String get podcastCategoryArts => 'Sztuka';

  @override
  String get podcastCategoryBusiness => 'Biznes';

  @override
  String get podcastCategoryComedy => 'Komedia';

  @override
  String get podcastCategoryEducation => 'Edukacja';

  @override
  String get podcastCategoryFiction => 'Fikcja';

  @override
  String get podcastCategoryGovernment => 'Rząd';

  @override
  String get podcastCategoryHealthAndFitness => 'Zdrowie i fitness';

  @override
  String get podcastCategoryHistory => 'Historia';

  @override
  String get podcastCategoryKidsAndFamily => 'Dzieci i rodzina';

  @override
  String get podcastCategoryLeisure => 'Czas wolny';

  @override
  String get podcastCategoryMusic => 'Muzyka';

  @override
  String get podcastCategoryNews => 'Wiadomości';

  @override
  String get podcastCategoryReligionAndSpirituality => 'Religia i duchowość';

  @override
  String get podcastCategoryScience => 'Nauka';

  @override
  String get podcastCategorySocietyAndCulture => 'Społeczeństwo i kultura';

  @override
  String get podcastCategorySports => 'Sport';

  @override
  String get podcastCategoryTechnology => 'Technologia';

  @override
  String get podcastCategoryTrueCrime => 'True crime';

  @override
  String get podcastCategoryTvAndFilm => 'TV i film';

  @override
  String get podcastCategoryBooks => 'Książki';

  @override
  String get podcastCategoryDesign => 'Design';

  @override
  String get podcastCategoryFashionAndBeauty => 'Moda i uroda';

  @override
  String get podcastCategoryFood => 'Jedzenie';

  @override
  String get podcastCategoryPerformingArts => 'Sztuki performatywne';

  @override
  String get podcastCategoryVisualArts => 'Sztuki wizualne';

  @override
  String get podcastCategoryCareers => 'Kariera';

  @override
  String get podcastCategoryEntrepreneurship => 'Przedsiębiorczość';

  @override
  String get podcastCategoryInvesting => 'Inwestowanie';

  @override
  String get podcastCategoryManagement => 'Zarządzanie';

  @override
  String get podcastCategoryMarketing => 'Marketing';

  @override
  String get podcastCategoryNonProfit => 'Non profit';

  @override
  String get podcastCategoryComedyInterviews => 'Wywiady komediowe';

  @override
  String get podcastCategoryImprov => 'Improwizacja';

  @override
  String get podcastCategoryStandUp => 'Stand-up';

  @override
  String get podcastCategoryCourses => 'Kursy';

  @override
  String get podcastCategoryHowTo => 'Poradniki';

  @override
  String get podcastCategoryLanguageLearning => 'Nauka języków';

  @override
  String get podcastCategorySelfImprovement => 'Rozwój osobisty';

  @override
  String get podcastCategoryComedyFiction => 'Fikcja komediowa';

  @override
  String get podcastCategoryDrama => 'Dramat';

  @override
  String get podcastCategoryScienceFiction => 'Fantastyka naukowa';

  @override
  String get podcastCategoryAlternativeHealth => 'Zdrowie alternatywne';

  @override
  String get podcastCategoryFitness => 'Fitness';

  @override
  String get podcastCategoryMedicine => 'Medycyna';

  @override
  String get podcastCategoryMentalHealth => 'Zdrowie psychiczne';

  @override
  String get podcastCategoryNutrition => 'Żywienie';

  @override
  String get podcastCategorySexuality => 'Seksualność';

  @override
  String get podcastCategoryEducationForKids => 'Edukacja dla dzieci';

  @override
  String get podcastCategoryParenting => 'Rodzicielstwo';

  @override
  String get podcastCategoryPetsAndAnimals => 'Zwierzęta domowe';

  @override
  String get podcastCategoryStoriesForKids => 'Historie dla dzieci';

  @override
  String get podcastCategoryAnimationAndManga => 'Animacja i manga';

  @override
  String get podcastCategoryAutomotive => 'Motoryzacja';

  @override
  String get podcastCategoryAviation => 'Lotnictwo';

  @override
  String get podcastCategoryCrafts => 'Rękodzieło';

  @override
  String get podcastCategoryGames => 'Gry';

  @override
  String get podcastCategoryHobbies => 'Hobby';

  @override
  String get podcastCategoryHomeAndGarden => 'Dom i ogród';

  @override
  String get podcastCategoryVideoGames => 'Gry wideo';

  @override
  String get podcastCategoryMusicCommentary => 'Komentarze muzyczne';

  @override
  String get podcastCategoryMusicHistory => 'Historia muzyki';

  @override
  String get podcastCategoryMusicInterviews => 'Wywiady muzyczne';

  @override
  String get podcastCategoryBusinessNews => 'Wiadomości biznesowe';

  @override
  String get podcastCategoryDailyNews => 'Wiadomości dnia';

  @override
  String get podcastCategoryEntertainmentNews => 'Wiadomości rozrywkowe';

  @override
  String get podcastCategoryNewsCommentary => 'Komentarze do wiadomości';

  @override
  String get podcastCategoryPolitics => 'Polityka';

  @override
  String get podcastCategorySportsNews => 'Wiadomości sportowe';

  @override
  String get podcastCategoryTechNews => 'Wiadomości technologiczne';

  @override
  String get podcastCategoryBuddhism => 'Buddyzm';

  @override
  String get podcastCategoryChristianity => 'Chrześcijaństwo';

  @override
  String get podcastCategoryHinduism => 'Hinduizm';

  @override
  String get podcastCategoryIslam => 'Islam';

  @override
  String get podcastCategoryJudaism => 'Judaizm';

  @override
  String get podcastCategoryReligion => 'Religia';

  @override
  String get podcastCategorySpirituality => 'Duchowość';

  @override
  String get podcastCategoryAstronomy => 'Astronomia';

  @override
  String get podcastCategoryChemistry => 'Chemia';

  @override
  String get podcastCategoryEarthSciences => 'Nauki o Ziemi';

  @override
  String get podcastCategoryLifeSciences => 'Nauki o życiu';

  @override
  String get podcastCategoryMathematics => 'Matematyka';

  @override
  String get podcastCategoryNaturalSciences => 'Nauki przyrodnicze';

  @override
  String get podcastCategoryNature => 'Natura';

  @override
  String get podcastCategoryPhysics => 'Fizyka';

  @override
  String get podcastCategorySocialSciences => 'Nauki społeczne';

  @override
  String get podcastCategoryDocumentary => 'Dokument';

  @override
  String get podcastCategoryPersonalJournals => 'Dzienniki osobiste';

  @override
  String get podcastCategoryPhilosophy => 'Filozofia';

  @override
  String get podcastCategoryPlacesAndTravel => 'Miejsca i podróże';

  @override
  String get podcastCategoryRelationships => 'Relacje';

  @override
  String get podcastCategoryBaseball => 'Baseball';

  @override
  String get podcastCategoryBasketball => 'Koszykówka';

  @override
  String get podcastCategoryCricket => 'Krykiet';

  @override
  String get podcastCategoryFantasySports => 'Sport fantasy';

  @override
  String get podcastCategoryFootball => 'Futbol amerykański';

  @override
  String get podcastCategoryGolf => 'Golf';

  @override
  String get podcastCategoryHockey => 'Hokej';

  @override
  String get podcastCategoryRugby => 'Rugby';

  @override
  String get podcastCategoryRunning => 'Bieganie';

  @override
  String get podcastCategorySoccer => 'Piłka nożna';

  @override
  String get podcastCategorySwimming => 'Pływanie';

  @override
  String get podcastCategoryTennis => 'Tenis';

  @override
  String get podcastCategoryVolleyball => 'Siatkówka';

  @override
  String get podcastCategoryWilderness => 'Dzika przyroda';

  @override
  String get podcastCategoryWrestling => 'Zapasy';

  @override
  String get podcastCategoryAfterShows => 'After show';

  @override
  String get podcastCategoryFilmHistory => 'Historia kina';

  @override
  String get podcastCategoryFilmInterviews => 'Wywiady filmowe';

  @override
  String get podcastCategoryFilmReviews => 'Recenzje filmów';

  @override
  String get podcastCategoryTvReviews => 'Recenzje TV';

  @override
  String get weatherConditionClearSky => 'Bezchmurnie';

  @override
  String get weatherConditionMainlyClear => 'Przeważnie bezchmurnie';

  @override
  String get weatherConditionPartlyCloudy => 'Częściowe zachmurzenie';

  @override
  String get weatherConditionOvercast => 'Pochmurno';

  @override
  String get weatherConditionFog => 'Mgła';

  @override
  String get weatherConditionRimeFog => 'Mgła osadzająca szadź';

  @override
  String get weatherConditionLightDrizzle => 'Lekka mżawka';

  @override
  String get weatherConditionModerateDrizzle => 'Umiarkowana mżawka';

  @override
  String get weatherConditionDenseDrizzle => 'Gęsta mżawka';

  @override
  String get weatherConditionLightFreezingDrizzle => 'Lekka marznąca mżawka';

  @override
  String get weatherConditionDenseFreezingDrizzle => 'Gęsta marznąca mżawka';

  @override
  String get weatherConditionLightRain => 'Lekki deszcz';

  @override
  String get weatherConditionModerateRain => 'Umiarkowany deszcz';

  @override
  String get weatherConditionHeavyRain => 'Silny deszcz';

  @override
  String get weatherConditionLightFreezingRain => 'Lekki marznący deszcz';

  @override
  String get weatherConditionHeavyFreezingRain => 'Silny marznący deszcz';

  @override
  String get weatherConditionLightSnowfall => 'Lekki śnieg';

  @override
  String get weatherConditionModerateSnowfall => 'Umiarkowany śnieg';

  @override
  String get weatherConditionHeavySnowfall => 'Silny śnieg';

  @override
  String get weatherConditionSnowGrains => 'Ziarnisty śnieg';

  @override
  String get weatherConditionLightRainShowers =>
      'Lekkie przelotne opady deszczu';

  @override
  String get weatherConditionModerateRainShowers =>
      'Umiarkowane przelotne opady deszczu';

  @override
  String get weatherConditionViolentRainShowers =>
      'Gwałtowne przelotne opady deszczu';

  @override
  String get weatherConditionLightSnowShowers =>
      'Lekkie przelotne opady śniegu';

  @override
  String get weatherConditionHeavySnowShowers => 'Silne przelotne opady śniegu';

  @override
  String get weatherConditionThunderstorm => 'Burza';

  @override
  String get weatherConditionThunderstormLightHail => 'Burza z lekkim gradem';

  @override
  String get weatherConditionThunderstormHeavyHail => 'Burza z silnym gradem';

  @override
  String get documentsImportFromFiles => 'Importuj z Plików';

  @override
  String get sonarTubeOpenUrl => 'Otwórz URL';

  @override
  String get sonarTubeUrlPrompt => 'Wklej adres URL filmu YouTube';

  @override
  String get sonarMusicAll => 'Wszystko';

  @override
  String get sonarMusicSong => 'Utwory';

  @override
  String get sonarMusicVideo => 'Teledyski';

  @override
  String get sonarMusicAlbum => 'Albumy';

  @override
  String get sonarMusicAllAlbums => 'Wszystkie albumy';

  @override
  String get sonarMusicArtist => 'Artyści';

  @override
  String get sonarMusicPlaylist => 'Playlisty';

  @override
  String get sonarMusicFavorites => 'Ulubione';

  @override
  String get sonarMusicRecent => 'Ostatnio słuchane';

  @override
  String get sonarMusicOpen => 'Otwórz URL';

  @override
  String get sonarMusicLoad => 'Więcej';

  @override
  String get sonarMusicArtistOpen => 'Przejdź do artysty';

  @override
  String get sonarMusicAlbumOpen => 'Przejdź do albumu';

  @override
  String get sonarMusicPlayAll => 'Odtwórz wszystko';

  @override
  String get sonarMusicShare => 'Udostępnij';

  @override
  String get sonarMusicAdd => 'Dodaj do ulubionych';

  @override
  String get sonarMusicRemove => 'Usuń z ulubionych';

  @override
  String get sonarMusicEmpty => 'Brak wyników';

  @override
  String get sonarMusicInvalid => 'Nie można otworzyć';

  @override
  String get sonarMusicDescription => 'Opis';

  @override
  String get sonarMusicShuffle => 'Losowo';

  @override
  String get sonarMusicSave => 'Zapisz multimedia';

  @override
  String get sonarMusicSuggest => 'Podpowiedzi';

  @override
  String get sonarMusicSearchHint => 'Utwór, artysta lub album';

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
  String get cloudFilePickerLoading => 'Wczytywanie pliku';

  @override
  String get cloudFilePickerPreparing => 'Przygotowywanie pliku z chmury…';

  @override
  String get cloudFilePickerUnknownSize => 'Wczytywanie…';

  @override
  String get cloudFilePickerCancelling => 'Anulowanie…';

  @override
  String get audioPlaybackNotificationChannelName => 'Odtwarzanie dźwięku';

  @override
  String get documentExportFallbackName => 'Dokument';

  @override
  String get documentExportAudiobookSuffix => 'audiobook';

  @override
  String get convertMediaWavFloat32 => '32-bitowy format zmiennoprzecinkowy';

  @override
  String get cloudFilePickerCopying => 'Kopiowanie pliku do Sonarpad';

  @override
  String get audioDescriptionNonverbalVocals =>
      'Zezwalaj na opisy podczas niewerbalnych odgłosów głosowych';

  @override
  String get importVideoFromGallery => 'Wybierz z galerii';

  @override
  String get sharedVideoOpen => 'Otwórz wideo';

  @override
  String get videoTypeUnavailable => 'Nie można otworzyć tego typu filmu.';

  @override
  String get developerReportEmailOptional =>
      'E-mail (opcjonalnie, do odpowiedzi)';

  @override
  String get developerReportEmailInvalid =>
      'Wpisz prawidłowy adres e-mail lub pozostaw pole puste.';

  @override
  String get convertMediaDestination =>
      'Miejsce zapisu przekonwertowanych plików';

  @override
  String get exportAskEveryTime => 'Pytaj za każdym razem';

  @override
  String get selectAudioTrack => 'Wybierz ścieżkę dźwiękową';

  @override
  String get radioSearchSongWithSonarMusic => 'Wyszukaj utwór w SonarMusic';

  @override
  String get radioRecognizeSong => 'Rozpoznaj utwór';

  @override
  String get radioSongListening => 'Rozpoznawanie utworu…';

  @override
  String get radioSongNoMatch => 'Nie rozpoznano utworu.';

  @override
  String get radioSongFailed =>
      'Nie udało się rozpoznać utworu. Spróbuj ponownie.';

  @override
  String get castToDevice => 'Przesyłaj na urządzenie';

  @override
  String get castAirPlay => 'Wybierz urządzenie AirPlay';

  @override
  String get castFormatRejected => 'To urządzenie nie obsługuje tego formatu.';

  @override
  String get castNoDevices =>
      'Nie znaleziono urządzeń. Sprawdź, czy korzystają z tej samej sieci Wi-Fi, i spróbuj ponownie.';

  @override
  String get castFailure =>
      'Przesyłanie nie powiodło się lub utracono połączenie. Możesz wznowić na tym urządzeniu.';

  @override
  String get castResumeHere => 'Wznów na tym urządzeniu';

  @override
  String get settingsShowCast =>
      'Pokazuj «Przesyłaj na urządzenie» w zgodnych odtwarzaczach';

  @override
  String get castStop => 'Zatrzymaj przesyłanie';

  @override
  String get settingsHideCalendarSaints => 'Ukryj świętych w kalendarzu';

  @override
  String get markdownFormat => 'Markdown (.md)';

  @override
  String get htmlFormat => 'HTML (.html)';

  @override
  String get recordingNotAdvancing =>
      'Nagranie nie odbiera nowych danych. Sprawdź połączenie i w razie potrzeby uruchom nagrywanie ponownie.';

  @override
  String get sonarTubeChannelCourses => 'Kursy';

  @override
  String get sonarTubeChannelPodcasts => 'Podcasty';

  @override
  String get favoriteVideosLatest => 'Najnowsze filmy';

  @override
  String get favoriteVideosTitle => 'Najnowsze filmy z ulubionych';

  @override
  String get favoriteVideosPartial =>
      'Nie udało się wczytać niektórych kanałów. Wyświetlane są filmy z pozostałych kanałów.';

  @override
  String get favoritesSortAlphabetically => 'Sortuj alfabetycznie';

  @override
  String get saveMediaContent => 'Zapisz zawartość';

  @override
  String get saveMp4WithAudiodescription => 'MP4 z audiodeskrypcją';

  @override
  String get audioDescriptionProjectSegment => 'Segment do ponownej analizy';

  @override
  String get audioDescriptionProjectReanalyze =>
      'Przeanalizuj segment ponownie';

  @override
  String get audioDescriptionProjectReanalyzeConfirm =>
      'Ponownie przeanalizować wybrany segment? Nowe teksty zastąpią odpowiadające im opisy z zachowaniem zapisanych czasów. Dodatkowe opisy zostaną dodane tylko w wolnych miejscach. Plik z audiodeskrypcją trzeba będzie ponownie wyeksportować.';

  @override
  String get convertMediaDocumentAudiobookHint =>
      'Aby przekształcić dokument w audiobook, przejdź do Dokumenty → Importuj z Plików. Po zaimportowaniu wybierz Eksportuj dokument → Audiobook MP3 (.mp3).';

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
      'RaiPlay nie zwrócił adresu umożliwiającego odtwarzanie po kilku próbach. Treść może być tymczasowo niedostępna. Spróbuj ponownie później.';

  @override
  String get concertsTicketOneLogin => 'Zaloguj się na konto TicketOne';

  @override
  String get concertsTicketOneRegister => 'Utwórz nowe konto TicketOne';

  @override
  String get savePdfWithoutPassword => 'Zapisz PDF bez hasła';

  @override
  String get pdfUnprotectedCopyDescription =>
      'Zapisz kopię PDF bez hasła, zachowując układ i zawartość. Oryginalny PDF pozostanie bez zmian.';

  @override
  String get onlineDictionaryTitle => 'Słownik online';

  @override
  String get onlineDictionaryWord => 'Słowo:';

  @override
  String get onlineDictionaryLanguage => 'Język słownika:';

  @override
  String get onlineDictionaryDefinitions => 'Definicje';

  @override
  String get onlineDictionarySynonyms => 'Synonimy';

  @override
  String get onlineDictionaryNotFound => 'Słowo nie znalezione.';

  @override
  String get onlineDictionaryLimited =>
      'Wynik zbyt duży. Uściślij wyszukiwanie.';

  @override
  String get onlineDictionaryTranslation => 'Język tłumaczenia słownika:';

  @override
  String get onlineDictionaryNone => 'Brak';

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
  String get podcastRecorderTitle => 'Nagraj podcast';

  @override
  String get podcastRecorderHint =>
      'Nagrywany jest tylko mikrofon. Opcjonalny podkład muzyczny jest dodawany na końcu. Poziomy głośności dotyczą całego nagrania. Używaj słuchawek, aby nie nagrywać głosu czytnika ekranu z głośników. Włącz nagrywanie w tle, aby zmieniać aplikacje lub blokować ekran; w przeciwnym razie nagrywanie zostanie wstrzymane. Stereo zależy od mikrofonu i urządzenia.';

  @override
  String get podcastRecorderMicVolume => 'Głośność mikrofonu';

  @override
  String get podcastRecorderMusicVolume => 'Głośność podkładu muzycznego';

  @override
  String get podcastRecorderListenToMusic =>
      'Słuchaj podkładu muzycznego podczas nagrywania. Użyj słuchawek, aby mikrofon nie nagrywał również podkładu muzycznego.';

  @override
  String get podcastRecorderChooseMusic =>
      'Wybierz podkład muzyczny (opcjonalnie)';

  @override
  String get podcastRecorderRemoveMusic => 'Usuń podkład muzyczny';

  @override
  String get podcastRecorderReady =>
      'Nagranie gotowe. Dostosuj głośność, odsłuchaj i zapisz.';

  @override
  String get podcastRecorderRecovered =>
      'Odzyskano poprzednie nagranie. Możesz je odsłuchać i zapisać.';

  @override
  String get podcastRecorderPermission =>
      'Aby nagrywać, zezwól na dostęp do mikrofonu w ustawieniach urządzenia.';

  @override
  String get podcastRecorderLeave =>
      'Wyjść? Nagrywanie zostanie zakończone, a nagranie zachowane do następnego otwarcia.';

  @override
  String get podcastRecorderDiscard =>
      'Usunąć to nagranie? Kopie zapisane już w Dokumentach pozostaną dostępne.';

  @override
  String get podcastRecorderChooseIntro =>
      'Wybierz sygnał początkowy (opcjonalnie)';

  @override
  String get podcastRecorderChooseOutro =>
      'Wybierz sygnał końcowy (opcjonalnie)';

  @override
  String get podcastRecorderRemoveIntro => 'Usuń sygnał początkowy';

  @override
  String get podcastRecorderRemoveOutro => 'Usuń sygnał końcowy';

  @override
  String get dutch => 'Niderlandzki';

  @override
  String get newsTranslateToInterface => 'Przetłumacz na polski';

  @override
  String get newsTranslationCompleted => 'Tłumaczenie zakończone';

  @override
  String get newsTranslating => 'Trwa tłumaczenie';

  @override
  String get newsShowOriginal => 'Pokaż oryginalny artykuł';

  @override
  String get newsTranslationFailed =>
      'Tłumaczenie nie powiodło się. Spróbuj ponownie; oryginalny artykuł jest nadal dostępny.';

  @override
  String get newsTranslationPartial =>
      'Tłumaczenie częściowe: wystąpił błąd. Wyświetlane są tylko przetłumaczone części. Możesz wrócić do oryginalnego artykułu.';

  @override
  String get translateDocument => 'Przetłumacz dokument';

  @override
  String get translationTargetLanguage => 'Język docelowy';

  @override
  String get startTranslation => 'Rozpocznij tłumaczenie';

  @override
  String get documentTranslatedSuffix => 'przetłumaczony';

  @override
  String get documentTranslationPartial =>
      'Tłumaczenie częściowe: błąd przerwał tłumaczenie. Nowy dokument zawiera przetłumaczone części. Oryginał nie został zmieniony.';

  @override
  String get documentTranslationTextOnly =>
      'Tłumaczenie zostanie zapisane jako nowy dokument tekstowy (.txt), bez oryginalnego układu.';

  @override
  String get translatorTitle => 'Tłumacz';

  @override
  String get translationSourceLanguage => 'Język źródłowy';

  @override
  String get translationDetectLanguage => 'Wykryj automatycznie';

  @override
  String get translationInputText => 'Tekst do przetłumaczenia';

  @override
  String get translationChooseFile => 'Wybierz plik';

  @override
  String get translationResult => 'Wynik tłumaczenia';

  @override
  String get translationTranslatedText => 'Przetłumaczony tekst';

  @override
  String get translationOriginalText => 'Tekst oryginalny';

  @override
  String get translationSave => 'Zapisz tłumaczenie';

  @override
  String get translationLibraryDocuments => 'Dokumenty · Sonarpad';

  @override
  String get sonarTubeChooseTranscriptLanguage => 'Wybierz język transkrypcji';

  @override
  String get sonarTubeAutomaticCaptions => 'Napisy wygenerowane automatycznie';

  @override
  String get mediaCutterSaveScope => 'Co zapisać';

  @override
  String get mediaCutterSaveAll => 'Zapisz cały plik';

  @override
  String mediaCutterSaveOnlyPart(int part) {
    return 'Zapisz tylko część $part';
  }

  @override
  String get mediaCutterExportVideo => 'Eksportuj dźwięk jako wideo';

  @override
  String get mediaCutterAudioOnly => 'Tylko dźwięk';

  @override
  String get mediaCutterBlackVideo => 'Wideo z czarnym obrazem';

  @override
  String get mediaCutterImageVideo => 'Wideo z wybranym obrazem';

  @override
  String get mediaCutterChooseImage => 'Wybierz obraz';

  @override
  String get mediaCutterGoToTime => 'Przejdź do czasu…';

  @override
  String get mediaCutterTimeHint => 'Sekundy, mm:ss lub hh:mm:ss';

  @override
  String get mediaCutterInvalidTime =>
      'Wprowadź prawidłowy czas w zakresie długości pliku.';

  @override
  String get mediaCutterClearMarkers => 'Wyczyść znaczniki';

  @override
  String get mediaCutterMarkersCleared =>
      'Znaczniki wyczyszczone. Zastosowane cięcia pozostają zachowane.';

  @override
  String get mediaCutterInsertMedia => 'Wstaw inny plik…';

  @override
  String get mediaCutterInsertBefore => 'Wstaw przed…';

  @override
  String get mediaCutterAtEnd => 'Na końcu';

  @override
  String get mediaCutterMediaInserted =>
      'Plik wstawiony. Istniejące cięcia i efekty pozostają zachowane.';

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
      'SonarPad nie zdołał zapisać wszystkich danych synchronizacji na tym urządzeniu. Spróbuj ponownie.';

  @override
  String get cloudSyncFailed =>
      'Sync failed. Local data is preserved. Check your connection and retry. If this device was revoked, disconnect it and connect again.';

  @override
  String get cloudSyncBadCode =>
      'Invalid or expired code. Generate a new code on the other device.';

  @override
  String get cloudSyncCollections => 'Ulubione i kolekcje';

  @override
  String get cloudSyncPreferences => 'Preferencje modułów';

  @override
  String get sonarTubeSearchVideos => 'Filmy';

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
  String get clearFavorites => 'Wyczyść ulubione';

  @override
  String get confirmClearFavorites =>
      'Czy na pewno chcesz usunąć wszystkie ulubione z tej sekcji?';

  @override
  String get clearPodcastSubscriptions => 'Usuń wszystkie subskrypcje';

  @override
  String get confirmClearPodcastSubscriptions =>
      'Czy na pewno chcesz usunąć wszystkie subskrypcje podcastów? Pobrane pliki nie zostaną usunięte.';

  @override
  String get podcastRecorderChannels => 'Kanały nagrywania';

  @override
  String get podcastRecorderMono => 'Mono';

  @override
  String get podcastRecorderStereo => 'Stereo';

  @override
  String get podcastRecorderBackground => 'Kontynuuj nagrywanie w tle';

  @override
  String get alphabeticalSortCompleted => 'Sortowanie alfabetyczne zakończone.';

  @override
  String get weatherDailySituation => 'Prognoza na cały dzień';

  @override
  String get podcastBookmarks => 'Zakładki podcastów';

  @override
  String get podcastNoBookmarks => 'Brak zakładek podcastów.';

  @override
  String audioDescriptionRepairText(
    String time,
    String actual,
    String available,
  ) {
    return 'Opis w $time trwa $actual s; dostępny czas to $available s. Czy chcesz skrócić tekst?';
  }

  @override
  String get mediaCutterAudioCutMode => 'Tryb przycinania dźwięku';

  @override
  String get mediaCutterAudioCutAuto =>
      'Automatycznie: bez ponownego kodowania, jeśli możliwe';

  @override
  String get mediaCutterAudioCutPrecise =>
      'Dokładne przycinanie z ponownym kodowaniem';

  @override
  String recordingScheduleMissed(String title) {
    return 'Zaplanowane nagranie „$title” nie zostało ukończone: Sonarpad ponownie otwarto po zakończeniu programu.';
  }

  @override
  String get manageAllBookmarks => 'Zarządzaj wszystkimi zakładkami';

  @override
  String get noSavedBookmarks => 'Brak zapisanych zakładek.';

  @override
  String get deleteAllBookmarks => 'Usuń wszystkie zakładki';

  @override
  String get deleteAllBookmarksConfirmation =>
      'Usunąć wszystkie zakładki? Dokumenty i pliki multimedialne nie zostaną usunięte.';

  @override
  String get splitDocument => 'Podziel dokument';

  @override
  String get splitMethod => 'Metoda podziału';

  @override
  String get splitByParts => 'Podziel na części';

  @override
  String get splitByCharacters => 'Podziel według liczby znaków';

  @override
  String get splitPartCount => 'Liczba części';

  @override
  String get splitCharacterCount => 'Znaki na część';

  @override
  String get splitCustom => 'Własna wartość';

  @override
  String splitRange(int max) {
    return 'Wpisz liczbę od 1 do $max.';
  }

  @override
  String splitSaved(int count) {
    return 'Liczba części zapisanych w Dokumentach: $count.';
  }

  @override
  String get splitMediaFile => 'Podziel plik multimedialny';

  @override
  String get la7ProtectedContentTitle => 'Treść chroniona';

  @override
  String get la7RetryInSafari => 'Spróbuj ponownie w Safari';

  @override
  String get la7OpenProtectedEpisodePrompt =>
      'Czy odtworzyć odcinek we wbudowanej przeglądarce Sonarpad? Jeśli LA7 wyświetli baner dotyczący plików cookie, Sonarpad wybierze kontynuowanie bez akceptacji.';
}
