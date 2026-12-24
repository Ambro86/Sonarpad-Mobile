// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get libraReadingTest => 'Test Libra TTS reading';

  @override
  String get libraReadingTestInfo =>
      'Nina will read the same short news bulletin twice in Italian. You can stop the test at any time. Timings will be saved in diagnostics.';

  @override
  String get libraExportEngine =>
      'Libra TTS. High-quality speech generated entirely on your device. Generation can take time.';

  @override
  String get libraTtsName => 'Libra TTS';

  @override
  String get libraCpuChoose => 'How many threads should Libra use for reading?';

  @override
  String libraCpuResult(int threads, String seconds) {
    return '$threads threads, average time $seconds seconds';
  }

  @override
  String libraCpuApplied(int threads) {
    return 'Libra TTS will now use $threads threads.';
  }

  @override
  String get libraCpuTest =>
      'Test Libra TTS speed with different thread counts';

  @override
  String get libraCpuTestDone =>
      'Test complete. The timings are in the log you can share using “Send report”.';

  @override
  String get libraRemoveModel => 'Remove the Libra TTS model from this device';

  @override
  String get libraRemoveConfirmation =>
      'Delete the Libra TTS model? You can download it again the next time you use a Libra voice.';

  @override
  String get libraModelRemoved => 'Libra TTS model deleted from this device.';

  @override
  String get libraModelBusy =>
      'The Libra TTS model is in use. Try again when the operation is complete.';

  @override
  String get libraDownloadPrompt =>
      'Download the Libra TTS voices for offline reading? The download is 778 MB. Allow 3 GB of free space for installation.';

  @override
  String get cinemaTrailerRegion =>
      'This trailer is unavailable in your country.';

  @override
  String get cinemaNoPlayableFormat =>
      'YouTube does not offer a playable format for this trailer.';

  @override
  String get convertMediaVideoQuality => 'Video quality';

  @override
  String get convertMediaOriginalQuality => 'Original quality';

  @override
  String sonarTubeScheduledVideoUnavailable(String schedule) {
    return '$schedule. This video is currently unavailable.';
  }

  @override
  String get filterByLetter => 'Filter by letter';

  @override
  String get sonarpadAudiodescriptionsSearchLabel =>
      'Search Sonarpad audio descriptions';

  @override
  String get goToPreviousFile => 'Go to previous file';

  @override
  String get goToNextFile => 'Go to next file';

  @override
  String get playEntireFolder => 'Play entire folder';

  @override
  String get resumeFolderPlayback => 'Resume folder playback';

  @override
  String get documentsSortByDateAdded => 'Sort by date added';

  @override
  String get documentsSortedByDateAdded =>
      'Documents sorted by date added, newest first.';

  @override
  String get hideVideoControls => 'Hide video controls';

  @override
  String get showVideoControls => 'Show video controls';

  @override
  String get audioDescriptionDialogueOverlap =>
      'Allow audio descriptions during dialogue and commentary';

  @override
  String get placesPhoneQuery => 'Enter the phone number';

  @override
  String get placesPhoneInvalid =>
      'Enter a valid phone number, including its area or country code.';

  @override
  String get routeDeparture => 'Departure';

  @override
  String get routeLeaveNow => 'Leave now';

  @override
  String get routeLeaveAt => 'Leave at';

  @override
  String get routeDepartureTimeZone => 'Departure time zone';

  @override
  String get placesPeopleSearch => 'Find people';

  @override
  String get placesPhoneSearch => 'Find a phone number';

  @override
  String get cloudSyncConfirmDeletions => 'Confirm deletions';

  @override
  String get cloudSyncDeleteOutgoing =>
      'Delete these items from the cloud and your other devices? Choose No if you did not request these removals.';

  @override
  String get cloudSyncDeleteIncoming =>
      'Delete these items from this device, as requested by the cloud? Choose No if you did not request these removals.';

  @override
  String get cloudSyncDeletionPending =>
      'Unexpected removal blocked. Deletions are not propagated without an explicit removal command.';

  @override
  String get cloudSyncFavoriteArticles => 'Favorite articles';

  @override
  String get routeTransit => 'Public transport';

  @override
  String get placesCategory => 'Category';

  @override
  String get placesAddress => 'Address';

  @override
  String get placesPhone => 'Phone';

  @override
  String get placesWebsite => 'Website';

  @override
  String get placesRating => 'Rating: %stars% out of 5 stars';

  @override
  String get placesReviews => ' (%count% reviews)';

  @override
  String get placesUnavailable => 'not available';

  @override
  String get placesStatus => 'Opening status';

  @override
  String get placesHours => 'Opening hours';

  @override
  String get placesHoursMissing => 'Opening hours not available';

  @override
  String get placesToday => 'Today';

  @override
  String get placesTomorrow => 'Tomorrow';

  @override
  String get placesRange => 'from %start% to %end%';

  @override
  String get placesNextDay => ' the following day';

  @override
  String get placesQuery => 'Enter a place or business';

  @override
  String get placesLocation => 'City / Address (optional)';

  @override
  String get appTitle => 'Sonarpad';

  @override
  String get appLanguage => 'App language';

  @override
  String get settingsTheme => 'App theme';

  @override
  String get settingsThemeSystem => 'System';

  @override
  String get settingsThemeLight => 'Light';

  @override
  String get settingsThemeDark => 'Dark';

  @override
  String get settingsWeatherTemperatureUnit => 'Weather temperature unit';

  @override
  String get weatherTemperatureCelsius => 'Celsius (°C)';

  @override
  String get weatherTemperatureFahrenheit => 'Fahrenheit (°F)';

  @override
  String get homeSemanticsLabel => 'Sonarpad, main screen';

  @override
  String get settings => 'Settings';

  @override
  String get settingsHint => 'Open settings';

  @override
  String get info => 'About';

  @override
  String get infoHint => 'Open app info';

  @override
  String get categoryReading => 'Reading and documents';

  @override
  String get categoryMedia => 'Media and entertainment';

  @override
  String get sonarTubeTitle => 'SonarTube';

  @override
  String get sonarTubeSearchLabel => 'Search videos, channels, or playlists';

  @override
  String get sonarTubeSearchType => 'Search type';

  @override
  String get sonarTubeSearchAll => 'All';

  @override
  String get sonarTubeSearchPlaylists => 'Playlists';

  @override
  String get sonarTubeSearchChannels => 'Channels';

  @override
  String get calendarReminderHasTime => 'Set a time';

  @override
  String get sonarTubeSearchPrompt =>
      'Enter a search to find videos, channels, and playlists.';

  @override
  String get sonarTubeNoResults => 'No videos found.';

  @override
  String get sonarTubeLoadMore => 'Load more results';

  @override
  String get sonarTubeVideo => 'Video';

  @override
  String get sonarTubeChannel => 'Channel';

  @override
  String get sonarTubePlaylist => 'Playlist';

  @override
  String get sonarTubeLive => 'Live';

  @override
  String get sonarTubeResolving => 'Preparing video…';

  @override
  String get sonarTubeFavorites => 'Favorites';

  @override
  String get sonarTubeSortVideos => 'Sort videos';

  @override
  String get sonarTubeSortNewest => 'Newest';

  @override
  String get sonarTubeSortOldest => 'Oldest';

  @override
  String get sonarTubeSortPopular => 'Popular';

  @override
  String get sonarTubeVideoFavorites => 'Favorite videos';

  @override
  String get sonarTubeChannelFavorites => 'Favorite channels';

  @override
  String get sonarTubeNoVideoFavorites => 'No favorite videos or playlists.';

  @override
  String get sonarTubeNoChannelFavorites => 'No favorite channels.';

  @override
  String get sonarTubeAddChannelFavorite => 'Add channel to favorites';

  @override
  String get sonarTubeRemoveChannelFavorite => 'Remove channel from favorites';

  @override
  String get sonarTubeRecentVideos => 'Recent videos';

  @override
  String get sonarTubeDeleteRecentVideo => 'Delete video';

  @override
  String get sonarTubeNoRecentVideos => 'No recent videos.';

  @override
  String get sonarTubeConfirmClearHistory =>
      'Do you really want to clear the recent video history?';

  @override
  String get sonarTubeNoFavorites =>
      'No favorite videos, channels, or playlists.';

  @override
  String get sonarTubeAddFavorite => 'Add to favorites';

  @override
  String get sonarTubeShareVideo => 'Share video';

  @override
  String get sonarTubePreviousTrack => 'Go to previous video';

  @override
  String get sonarTubeNextTrack => 'Go to next video';

  @override
  String get sonarTubeShareChannel => 'Share channel';

  @override
  String get sonarTubeSharePlaylist => 'Share playlist';

  @override
  String get sonarTubeRemoveFavorite => 'Remove from favorites';

  @override
  String sonarTubeFavoriteAdded(String name) {
    return '$name added to favorites.';
  }

  @override
  String sonarTubeFavoriteRemoved(String name) {
    return '$name removed from favorites.';
  }

  @override
  String get categoryUtilities => 'Searches and utilities';

  @override
  String get voiceDictionaryTitle => 'Voice dictionary';

  @override
  String get voiceDictionaryAdd => 'Add entries to dictionary';

  @override
  String get voiceDictionaryOriginalWord => 'Original word';

  @override
  String get voiceDictionaryReplacementWord => 'Replacement word';

  @override
  String get voiceDictionaryMatchCase => 'Match case';

  @override
  String get voiceDictionaryIgnoreCase => 'Ignore case';

  @override
  String get voiceDictionaryEntries => 'Dictionary entries';

  @override
  String get voiceDictionaryEmpty => 'No dictionary entries.';

  @override
  String get voiceDictionaryRemove => 'Remove selected entry';

  @override
  String get voiceDictionaryOriginalRequired => 'Enter the original word.';

  @override
  String get convertMediaTitle => 'Convert media';

  @override
  String get convertMediaInput => 'File to convert';

  @override
  String get convertMediaOutput => 'Save folder';

  @override
  String get convertMediaImage => 'Image';

  @override
  String get convertMediaBrowse => 'Browse...';

  @override
  String get convertMediaFormat => 'Format';

  @override
  String get convertMediaBitrate => 'Bitrate (kbps)';

  @override
  String get convertMediaOggQuality => 'Quality (q)';

  @override
  String get convertMediaFlacCompression => 'Compression level';

  @override
  String get convertMediaWavBitDepth => 'WAV bit depth';

  @override
  String get convertMediaReady => 'Ready.';

  @override
  String get convertMediaRunning => 'Converting...';

  @override
  String get convertMediaDone => 'Conversion completed.';

  @override
  String get convertMediaButton => 'Convert media';

  @override
  String get convertMediaNoInput => 'Select a file to convert.';

  @override
  String get convertMediaNoOutput => 'Select a save folder.';

  @override
  String get convertMediaOutputNotWritable =>
      'The selected folder is not directly accessible. The file will be saved in Sonarpad’s internal folder; when conversion is complete, you can share it or save it in the Files app.';

  @override
  String get convertMediaNoImage => 'Select an image for the video.';

  @override
  String get convertMediaSamePath =>
      'The converted file must be different from the source file.';

  @override
  String get convertMediaInvalidBitrate =>
      'Invalid bitrate. Please enter a value between 64 and 320 kbps.';

  @override
  String convertMediaFailed(Object error) {
    return 'Conversion failed: $error';
  }

  @override
  String get donations => 'Donations';

  @override
  String get donationsHint => 'Support the development of Sonarpad';

  @override
  String get loading => 'Loading';

  @override
  String get ttsVoiceLanguage => 'TTS voice language';

  @override
  String get ttsVoice => 'TTS voice';

  @override
  String get saveSettings => 'Save settings';

  @override
  String get settingsSaved => 'Settings saved.';

  @override
  String get settingsSavedTitle => 'Settings saved';

  @override
  String get sonarpadCodeValidTitle => 'Valid code';

  @override
  String get sonarpadCodeValidMessage =>
      'The Sonarpad code is correct. Settings saved.';

  @override
  String get sonarpadCodeInvalidTitle => 'Invalid code';

  @override
  String get sonarpadCodeInvalidMessage =>
      'The Sonarpad code is not valid. Check that you copied it without extra spaces.';

  @override
  String get streamingEditionChanges =>
      'Expanded support for streaming audio and video.';

  @override
  String get audioCatalogChanges =>
      'Stream LibriVox audiobooks and audio from Internet Archive. Identify songs on the radio with Shazam.';

  @override
  String get saveCatalogLink => 'Save link to Documents';

  @override
  String get catalogLinkSaved => 'Link saved to Documents.';

  @override
  String get podcastEditionChanges =>
      'Create AI audio descriptions for your own videos, use TMDB to identify characters and record podcasts with the microphone. Search Apple Podcasts and Spreaker and stream episodes without saving them to your device.';

  @override
  String get localMediaEditionDescription =>
      'With Sonarpad you can read and edit documents, listen to text and follow the news. Play, convert, trim and merge your own audio and video files and resume playback from bookmarks.';

  @override
  String get readingEditionDescription =>
      'This version of Sonarpad lets you read and edit documents, listen to text using text-to-speech and browse the news. It excludes the Media section and the LibriVox and Internet Archive audio catalogs.';

  @override
  String get infoDescription =>
      'Sonarpad is a simple app with many features. Designed to be accessible with VoiceOver for blind and visually impaired people, it lets you listen to news, search for and subscribe to podcasts, import Wikipedia articles, add documents to your library, save them and edit them. Sonarpad is constantly updated, and every feature is designed to make everyday life easier.';

  @override
  String get infoAuthor => 'Author: Ambrogio Riili';

  @override
  String get donationsIntro =>
      'Sonarpad was initially created to meet personal needs, but over time it has grown into a broader app. Its development requires constant work: improving features, fixing bugs, exploring new ideas, and carefully testing every function.\n\nIf you find Sonarpad useful and want to support its development, you can make a donation.';

  @override
  String get donationsPaypalDesc =>
      'You can donate via PayPal using this link:\nhttps://www.paypal.me/ambrogio86\nPlease, if possible, add “Sonarpad” as the payment note.';

  @override
  String get donationsBankDesc =>
      'You can also donate via bank transfer to the bank account in the name of Ambrogio Riili.\nIBAN: IT77W0306901020100000064149\nPlease, if possible, use a clear payment reason, for example “Sonarpad”.';

  @override
  String get donationsThanks =>
      'Anyone who supports the project will be mentioned in the app and on the GitHub repository, unless they prefer to stay anonymous or use a nickname.\n\nThanks to Jiri Holzinger and Paola Vagata for their contribution.\nFor the Czech translation, thanks to Radek Žalud and Jiri Holzinger.\nFor the Spanish translation, thanks to Arturo Fernandez Rivas.\n\nA huge thank you to Leonardo Graziano, Paolo Marcelli, Tiziano Ferraro and the entire Tecnologia accessibile group for all their support in helping to improve this wonderful project every day.';

  @override
  String get news => 'News';

  @override
  String get newsHint => 'Open news from Google News RSS';

  @override
  String get podcasts => 'Podcasts';

  @override
  String get podcastsHint => 'Subscribe to podcasts, play or download episodes';

  @override
  String get importFromWikipedia => 'Wikipedia';

  @override
  String get wikipediaHint =>
      'Search for a Wikipedia article and import the text';

  @override
  String get newsCategoryTop => 'Top stories';

  @override
  String get settingsHomeGrouping =>
      'Enable grouping of home icons into categories';

  @override
  String get settingsHomeGroupingHint =>
      'If disabled, the main icons will be shown as a single list without subfolders';

  @override
  String get newsCategoryMyCity => 'My City';

  @override
  String get newsLocalCityLabel => 'Enter your city';

  @override
  String get newsLocalCityHint => 'Correct the city used for local news';

  @override
  String get update => 'Update';

  @override
  String get moveUp => 'Move up';

  @override
  String get moveDown => 'Move down';

  @override
  String get hide => 'Delete';

  @override
  String get moveToPosition => 'Move to position';

  @override
  String positionLabel(int position, String targetName) {
    return 'Position $position: before $targetName';
  }

  @override
  String get positionLabelLast => 'Last position';

  @override
  String get restoreHiddenSources => 'Restore deleted sources';

  @override
  String get addCustomNewsSource => 'Add custom RSS source';

  @override
  String get newsSourceName => 'Source or site name';

  @override
  String get newsSourceUrlOrSearch => 'Website URL, RSS feed or search word';

  @override
  String get deleteNewsSource => 'Remove';

  @override
  String get importRssSourcesFromOpml => 'Import RSS sources from OPML';

  @override
  String get exportRssSourcesToOpml => 'Export RSS sources to OPML';

  @override
  String rssImportComplete(int count) {
    return 'Imported RSS sources: $count';
  }

  @override
  String rssImportError(Object error) {
    return 'RSS import error: $error';
  }

  @override
  String get rssExportComplete => 'RSS sources exported';

  @override
  String rssExportError(Object error) {
    return 'RSS export error: $error';
  }

  @override
  String get articleTextSemantics => 'Article text';

  @override
  String get newsLanguage => 'News language';

  @override
  String get loadingNews => 'Loading news';

  @override
  String error(Object error) {
    return 'Error: $error';
  }

  @override
  String get noNewsFound => 'No news found';

  @override
  String get loadingArticle => 'Loading article';

  @override
  String get noFullArticleFound =>
      'Full article not available. Showing feed summary.';

  @override
  String get italian => 'Italian';

  @override
  String get english => 'English';

  @override
  String get french => 'French';

  @override
  String get spanish => 'Spanish';

  @override
  String get german => 'German';

  @override
  String get newsSource => 'News source';

  @override
  String get article => 'Article';

  @override
  String get articlePreview => 'Article preview';

  @override
  String get readFullArticle => 'Read full article';

  @override
  String get extractingReaderArticleText => 'Extracting text in reader mode...';

  @override
  String get extractingVisibleArticleText =>
      'Extracting visible text from page...';

  @override
  String source(String source) {
    return 'Source: $source';
  }

  @override
  String get readyStatus => 'Ready.';

  @override
  String get preparingEdgeTts => 'Preparing Edge TTS reading in blocks...';

  @override
  String get noTextToRead => 'No text to read.';

  @override
  String chunkCreated(int index, int total) {
    return 'Block $index of $total created. Reading in progress...';
  }

  @override
  String playingChunk(int index, int total, int size) {
    return 'Playing block $index of $total ($size bytes)...';
  }

  @override
  String readingFinished(int readyChunks, int totalChunks, String libraryPath) {
    return 'Reading finished. Blocks created: $readyChunks/$totalChunks. Library: $libraryPath';
  }

  @override
  String get libraryNotSpecified => 'not specified';

  @override
  String get readingStopped => 'Reading stopped.';

  @override
  String edgeTtsError(Object error) {
    return 'Edge TTS error: $error';
  }

  @override
  String audioChunksReady(int readyChunks, int totalChunks) {
    return 'Audio blocks ready: $readyChunks / $totalChunks';
  }

  @override
  String get readingInProgress => 'Reading in progress...';

  @override
  String get readWithEdgeTts => 'Start reading';

  @override
  String get stopReading => 'Stop reading';

  @override
  String get startReading => 'Start reading';

  @override
  String get resumeReading => 'Resume reading';

  @override
  String get pauseReading => 'Pause reading';

  @override
  String get openOriginalArticle => 'Open original article';

  @override
  String get searchPodcasts => 'Search podcasts';

  @override
  String get podcastName => 'Podcast name';

  @override
  String get podcastSearchHint =>
      'Example: technology, history, podcast name...';

  @override
  String get searchCountry => 'Search country';

  @override
  String get browsePodcastCountries => 'Browse by country';

  @override
  String get podcastCountries => 'Podcast countries';

  @override
  String get podcastCategory => 'Podcast category';

  @override
  String get browsePodcastCategories => 'Browse categories';

  @override
  String get selectedPodcastCategory => 'Selected category';

  @override
  String get selectedRecently => 'recent choice';

  @override
  String get podcastCategories => 'Podcast categories';

  @override
  String get countryItaly => 'Italy';

  @override
  String get countryUnitedStatesEnglish => 'United States / English';

  @override
  String get countryUnitedKingdom => 'United Kingdom';

  @override
  String get countrySpain => 'Spain';

  @override
  String get countryFrance => 'France';

  @override
  String get searchInProgress => 'Search in progress...';

  @override
  String get newsReadArticles => 'Read articles';

  @override
  String get weatherRecentCities => 'Recent cities';

  @override
  String podcastResultsFound(int count) {
    return 'Found $count podcasts';
  }

  @override
  String podcastSearchError(Object error) {
    return 'Podcast search error: $error';
  }

  @override
  String subscribedTo(String title) {
    return 'Subscribed to $title';
  }

  @override
  String subscriptionError(Object error) {
    return 'Subscription error: $error';
  }

  @override
  String podcastSubscriptionError(Object error) {
    return 'Podcast subscription error: $error';
  }

  @override
  String get searchResults => 'Search results';

  @override
  String get podcastInfo => 'Podcast information';

  @override
  String get podcastQuickSubscribe => 'Quick subscribe';

  @override
  String get subscribe => 'Subscribe';

  @override
  String get openPodcast => 'Open podcast';

  @override
  String get viewEpisodes => 'View episodes';

  @override
  String get podcastAuthor => 'Author';

  @override
  String get noPodcastDescription => 'No description available.';

  @override
  String get noPodcastResults => 'No podcasts found.';

  @override
  String get loadingPodcastInfo => 'Loading podcast info';

  @override
  String get podcastArtwork => 'Podcast artwork';

  @override
  String get addFeedUrlManually => 'Add RSS feed URL manually';

  @override
  String get podcastFeedUrl => 'Podcast RSS feed URL';

  @override
  String get subscribeFromUrl => 'Subscribe from URL';

  @override
  String get subscribedPodcasts => 'Subscribed podcasts';

  @override
  String get noSubscribedPodcasts =>
      'No subscribed podcasts. Search for a podcast and tap a result to subscribe.';

  @override
  String get localAudioFiles => 'Local audio files';

  @override
  String get noLocalAudioFiles => 'No local audio files found.';

  @override
  String get importAudioFromITunes => 'Import local audio files';

  @override
  String localAudioFilesFound(int count) {
    return 'Local audio files found: $count';
  }

  @override
  String get importPodcastsFromFile => 'Import podcasts from file';

  @override
  String get exportPodcastsToFile => 'Export podcasts to OPML file';

  @override
  String podcastImportComplete(int count) {
    return 'Imported podcasts: $count';
  }

  @override
  String podcastImportError(Object error) {
    return 'Podcast import error: $error';
  }

  @override
  String get podcastInvalidOpmlFile =>
      'Invalid file. Select an OPML or XML file.';

  @override
  String get podcastExportComplete => 'Podcasts exported';

  @override
  String podcastExportError(Object error) {
    return 'Podcast export error: $error';
  }

  @override
  String get loadingEpisodes => 'Loading episodes';

  @override
  String get noAudioEpisodesFound => 'No audio episodes found in the feed.';

  @override
  String get episodes => 'Episodes';

  @override
  String get episodeActions => 'Episode actions';

  @override
  String downloaded(String path) {
    return 'Downloaded: $path';
  }

  @override
  String episodeError(Object error) {
    return 'Episode error: $error';
  }

  @override
  String get play => 'Play';

  @override
  String get pause => 'Pause';

  @override
  String get rewind15s => 'Rewind 15s';

  @override
  String get forward15s => 'Forward 15s';

  @override
  String get stop => 'Stop';

  @override
  String get back => 'Back';

  @override
  String get goToHome => 'Go to Home';

  @override
  String get episodePlayer => 'Episode player';

  @override
  String nowPlayingTitle(String title) {
    return 'Now playing: $title';
  }

  @override
  String get loadingEpisodeAudio => 'Loading episode audio';

  @override
  String get playbackPosition => 'Position';

  @override
  String playbackPositionValue(String position, String duration) {
    return '$position of $duration';
  }

  @override
  String get adjustVolume => 'Adjust volume';

  @override
  String volumeValue(int percentage) {
    return 'Volume: $percentage%';
  }

  @override
  String get download => 'Download';

  @override
  String get searchWikipedia => 'Search on Wikipedia';

  @override
  String get wikipediaLanguage => 'Wikipedia language';

  @override
  String get search => 'Search';

  @override
  String get wikipediaSearch => 'Wikipedia search';

  @override
  String get wikipediaImporting => 'Wikipedia import';

  @override
  String get noWikipediaResults => 'No Wikipedia results found';

  @override
  String get wikipediaImportMode => 'Import mode';

  @override
  String get wikipediaImportWholeArticle => 'Whole article';

  @override
  String get documents => 'Documents';

  @override
  String get documentsHint => 'Open document library';

  @override
  String get documentLibrary => 'Document library';

  @override
  String get addToLibrary => 'Add to library';

  @override
  String get documentImportSelectionMode =>
      'Do you want to select one document or multiple documents?';

  @override
  String get documentImportSingle => 'One document';

  @override
  String get documentImportMultiple => 'Multiple documents';

  @override
  String get noDocuments => 'No documents. Add a file.';

  @override
  String get noDocumentsInLibrary => 'No documents in the library.';

  @override
  String get documentAdded => 'Document added';

  @override
  String get documentsAdded => 'Documents added';

  @override
  String get importDocumentsFromITunes =>
      'Import documents from iTunes / Apple Devices';

  @override
  String sharedDocumentsImportComplete(int count) {
    return 'Documents imported from iTunes / Apple Devices: $count';
  }

  @override
  String libraryLoadError(Object error) {
    return 'Library loading error: $error';
  }

  @override
  String fileOpenError(Object error) {
    return 'File opening error: $error';
  }

  @override
  String get filePathUnavailable => 'File path unavailable.';

  @override
  String fileInaccessible(String name) {
    return 'File inaccessible: $name';
  }

  @override
  String documentAddError(Object error) {
    return 'Document add error: $error';
  }

  @override
  String documentRemoveError(Object error) {
    return 'Remove error: $error';
  }

  @override
  String get noExportableTextFound => 'No exportable text found.';

  @override
  String get modifiedDocumentNoExportableText =>
      'The modified document contains no exportable text.';

  @override
  String get documentRemoved => 'Document removed';

  @override
  String get folderRemoved => 'Folder removed';

  @override
  String get removeFolder => 'Remove folder';

  @override
  String get removeDocument => 'Remove document';

  @override
  String get writeNewDocument => 'Write new document';

  @override
  String get addDocumentToLibraryHint =>
      'Add document to library. Browse device files and add them.';

  @override
  String get documentTypeLabel => 'Document';

  @override
  String get documentPosition => 'Document position';

  @override
  String get documentRemainingLessThanOneMinute =>
      'less than 1 minute remaining';

  @override
  String documentRemainingMinutes(int minutes) {
    return 'about $minutes minutes remaining';
  }

  @override
  String documentRemainingHours(int hours) {
    return 'about $hours hours remaining';
  }

  @override
  String documentRemainingHoursMinutes(int hours, int minutes) {
    return 'about $hours hours and $minutes minutes remaining';
  }

  @override
  String get folderTypeLabel => 'Folder';

  @override
  String documentAddedOn(String date) {
    return 'added on $date';
  }

  @override
  String documentTypeDescription(String extension) {
    return 'type $extension';
  }

  @override
  String get openFolderHint => 'Double tap to open the folder';

  @override
  String get openDocumentHint => 'Double tap to open and read the document';

  @override
  String removeItem(String name) {
    return 'Remove $name';
  }

  @override
  String get removePodcast => 'Remove podcast';

  @override
  String get podcastRemoved => 'Podcast removed';

  @override
  String get documentPickerError => 'Error opening file';

  @override
  String get readDocument => 'Read document';

  @override
  String get documentReaderTitle => 'Document reader';

  @override
  String get documentReaderEditHint =>
      'Tap a paragraph to edit it. Swipe up or down to add a bookmark.';

  @override
  String get goToDocumentStart => 'Go to beginning of document';

  @override
  String get goToDocumentEnd => 'Go to end of document';

  @override
  String get documentParagraphSelectionStartAction =>
      'Start paragraph selection';

  @override
  String get documentParagraphSelectionTapHint =>
      'Selection mode is active. Double tap to select or deselect this paragraph.';

  @override
  String get documentParagraphSelectionStarted =>
      'Selection mode is active. Paragraph selected. Double tap other paragraphs to select them.';

  @override
  String documentParagraphSelectedAnnouncement(int count) {
    return 'Paragraph selected. Total selected: $count.';
  }

  @override
  String documentParagraphDeselectedAnnouncement(int count) {
    return 'Paragraph deselected. Total selected: $count.';
  }

  @override
  String documentParagraphSelectionCount(int count) {
    return 'Selected: $count';
  }

  @override
  String get documentDeleteSelectedParagraphs => 'Delete selected paragraphs';

  @override
  String documentDeleteSelectedParagraphsConfirmation(int count) {
    return 'Delete the selected paragraphs? Total: $count.';
  }

  @override
  String documentSelectedParagraphsDeleted(int count) {
    return 'Paragraphs deleted: $count.';
  }

  @override
  String get documentExitParagraphSelection => 'Exit paragraph selection';

  @override
  String get documentParagraphSelectionExited => 'Selection mode turned off.';

  @override
  String get documentBookmarkHintSet => 'Swipe up or down to set a bookmark.';

  @override
  String get documentEditParagraphActionHint =>
      'Double tap to edit this paragraph. ';

  @override
  String get documentBookmarkHintReplace =>
      'Swipe up or down to remove the existing bookmark or replace it with this paragraph.';

  @override
  String get documentSetBookmarkAction => 'Add new bookmark';

  @override
  String get documentRemoveBookmarkAction => 'Remove bookmark';

  @override
  String get documentReplaceBookmarkAction => 'Remove and add a new bookmark';

  @override
  String get searchInDocument => 'Search in document';

  @override
  String get documentIndex => 'Table of contents';

  @override
  String get documentSearchFieldLabel => 'Search text';

  @override
  String get documentSearchFieldHint => 'Word or phrase to find';

  @override
  String get documentSearchEmptyQuery => 'Enter text to search for.';

  @override
  String get documentSearchResultsTitle => 'Document search results';

  @override
  String noDocumentSearchResults(String query) {
    return 'No results found for $query.';
  }

  @override
  String documentSearchResultParagraph(int number) {
    return 'Paragraph $number';
  }

  @override
  String get edit => 'Edit';

  @override
  String get save => 'Save';

  @override
  String get cancel => 'Cancel';

  @override
  String get settingsReadingEngine => 'Reading engine';

  @override
  String get settingsEdgeTtsQuality => 'Edge TTS (high-quality online)';

  @override
  String get settingsSystemVoices => 'System Voices (VoiceOver / Google)';

  @override
  String get settingsNoSystemVoices => 'No system voices available.';

  @override
  String get settingsDefaultVoiceHint => 'Default voice';

  @override
  String get settingsDefaultVoice => 'Default';

  @override
  String get settingsVoiceSpeed => 'Speed: ';

  @override
  String get settingsVoicePitch => 'Pitch: ';

  @override
  String get settingsVoiceSpeedLabel => 'Reading speed';

  @override
  String get settingsVoicePitchLabel => 'Pitch';

  @override
  String get settingsTestVoice => 'Test voice';

  @override
  String get settingsTestingVoice => 'Playing...';

  @override
  String get settingsVoiceTestText => 'This is a test of the selected voice.';

  @override
  String settingsVoiceTestError(Object error) {
    return 'Voice test error: $error';
  }

  @override
  String settingsVoiceSaveError(Object error) {
    return 'TTS voice save error: $error';
  }

  @override
  String get settingsUnsavedTitle => 'Unsaved changes';

  @override
  String get settingsUnsavedMessage =>
      'Do you want to save your changes before leaving settings?';

  @override
  String get settingsExitWithoutSaving => 'Exit without saving';

  @override
  String get settingsSystemLanguage => 'System language';

  @override
  String get settingsSystemVoice => 'System voice';

  @override
  String get settingsAutoBookmark => 'Automatic resume';

  @override
  String get settingsDocumentBookmarkHint =>
      'Resume reading documents where you left off.';

  @override
  String get manageDocumentBookmarks => 'Manage document bookmarks';

  @override
  String get settingsLandscapeVideoHint =>
      'Show videos in full screen in landscape mode.';

  @override
  String get settingsPodcastMediaSpeedHint =>
      'Show playback speed controls for media files.';

  @override
  String get settingsAutoBookmarkHint =>
      'Resume documents, podcasts, and media from where you left off.';

  @override
  String get settingsDocumentSliderStep => 'Document slider step';

  @override
  String get settingsDocumentSliderStepHint =>
      'Controls how far the document position slider moves when swiping up or down.';

  @override
  String get settingsReadingSleepTimer => 'Reading sleep timer';

  @override
  String get settingsReadingSleepTimerOff => 'Off';

  @override
  String settingsReadingSleepTimerMinutes(int minutes) {
    return '$minutes minutes';
  }

  @override
  String get settingsReadingSleepTimerHint =>
      'Automatically stops reading the current document after the selected time and saves the stopping point. The countdown restarts whenever you start reading a document.';

  @override
  String get documentReadingSleepTimerStopped =>
      'Sleep timer: reading stopped and position saved.';

  @override
  String get settingsSeekStep => 'Rewind / fast-forward step for media';

  @override
  String get aiChatIntro => 'I’m Sonarpad AI. How can I help you?';

  @override
  String get meteoTitle => 'Weather';

  @override
  String get weatherCity => 'City';

  @override
  String get weatherCityHint => 'Example: Rome';

  @override
  String get weatherCityNotFound => 'City not found';

  @override
  String get weatherSearchError => 'Error during search';

  @override
  String get weatherToday => 'Today';

  @override
  String get weatherCurrentSituation => 'Current situation';

  @override
  String get weatherTomorrow => 'Tomorrow';

  @override
  String get weatherChooseDay => 'Choose day';

  @override
  String get tvRecordingChooseDay => 'Choose day';

  @override
  String get weatherCurrentTemperature => 'Current temperature';

  @override
  String get weatherMaxTemperature => 'Maximum temperature';

  @override
  String get weatherMinTemperature => 'Minimum temperature';

  @override
  String get weatherPrecipitation => 'Precipitation';

  @override
  String get weatherPrecipitationProbability => 'Precipitation probability';

  @override
  String get weatherWind => 'Wind';

  @override
  String get weatherRelativeHumidity => 'Relative humidity';

  @override
  String get settingsSecretCode => 'Sonarpad code for extra features';

  @override
  String get settingsRequestCode => 'Request code from author';

  @override
  String get settingsPasteCode => 'Paste code';

  @override
  String get settingsCancel => 'Cancel';

  @override
  String get settingsSend => 'Send';

  @override
  String get settingsFillFieldsCode => 'Fill all fields to request the code.';

  @override
  String get settingsName => 'Name';

  @override
  String get settingsSurname => 'Surname';

  @override
  String get settingsEmail => 'Email';

  @override
  String get settingsOperatingSystem => 'Operating system';

  @override
  String settingsCodeRequestBody(
    String name,
    String surname,
    String email,
    String os,
  ) {
    return 'Name: $name; Surname: $surname; Email: $email; Operating system: $os';
  }

  @override
  String get settingsNameOptional => 'Name (optional)';

  @override
  String get settingsMessageOptional => 'Message (optional)';

  @override
  String get settingsVerifyCodeAndSave => 'Verifying code and saving...';

  @override
  String get settingsViewSysLog => 'View system log';

  @override
  String settingsMailOpenError(Object error) {
    return 'Error opening email: $error';
  }

  @override
  String get ok => 'OK';

  @override
  String get yes => 'Yes';

  @override
  String get no => 'No';

  @override
  String get invia => 'Send';

  @override
  String get saveArticle => 'Save article';

  @override
  String get shareArticle => 'Share article';

  @override
  String get shareArticleAsTxt => 'Share article as TXT';

  @override
  String get articleSavedSuccess => 'Article saved to Documents';

  @override
  String get annulla => 'Cancel';

  @override
  String get compilaTuttiICampiPerRichiedereIlCodice =>
      'Fill all fields to request the code.';

  @override
  String get selectFolder => 'Select folder';

  @override
  String get shareOriginalFile => 'Share original file';

  @override
  String get exportDocument => 'Export document';

  @override
  String get exportFolderZip => 'Export folder as ZIP';

  @override
  String get exportFormatPrompt =>
      'In which format do you want to export the document?';

  @override
  String get textFormat => 'Text (.txt)';

  @override
  String get pdfFormat => 'PDF (.pdf)';

  @override
  String get docxFormat => 'DOCX (.docx)';

  @override
  String get epubFormat => 'EPUB (.epub)';

  @override
  String get exportError => 'Export error';

  @override
  String get newFolder => 'New folder';

  @override
  String get folderNameHint => 'Folder name';

  @override
  String get create => 'Create';

  @override
  String get createNewFolder => 'Create new folder';

  @override
  String get importExternalSources => 'Import from external sources';

  @override
  String get importExternalSourcesTitle => 'External sources';

  @override
  String get importFromDropbox => 'Import documents from Dropbox';

  @override
  String get importFromProjectGutenberg => 'Import from Project Gutenberg';

  @override
  String get projectGutenbergImportUnavailable =>
      'Project Gutenberg import is not available yet.';

  @override
  String get importFromInternetArchive => 'Import from Internet Archive';

  @override
  String get internetArchiveTitle => 'Internet Archive';

  @override
  String get internetArchiveSearchLabel => 'Search audio';

  @override
  String get internetArchiveSourceLabel => 'Source';

  @override
  String get internetArchiveOldTimeRadio => 'Old Time Radio';

  @override
  String get internetArchiveSpeeches => 'Historical speeches';

  @override
  String get internetArchiveLiveMusic => 'Live Music Archive';

  @override
  String get internetArchiveNoItemsFound => 'No audio items found.';

  @override
  String get saveAudioInDocuments => 'Save audio in Documents';

  @override
  String get audioSavedInDocuments => 'Audio saved in Documents.';

  @override
  String get noAudioTracksAvailable => 'No audio tracks available.';

  @override
  String get importFromLibriVox => 'Import from LibriVox';

  @override
  String get gutenbergSearchLabel => 'Search book or author';

  @override
  String get sourceLanguageLabel => 'Language';

  @override
  String get noGutenbergBooksFound => 'No books found.';

  @override
  String get loadMore => 'Load more';

  @override
  String sourceLanguageValue(String language) {
    return 'Language: $language';
  }

  @override
  String get gutenbergImportAndRead => 'Import and read';

  @override
  String get gutenbergImporting => 'Importing...';

  @override
  String get librivoxSearchLabel => 'Search audiobook';

  @override
  String get noLibrivoxAudiobooksFound => 'No audiobooks found.';

  @override
  String get librivoxAudiobookSaved => 'Audiobook saved in Documents.';

  @override
  String get librivoxSaveAudiobook => 'Save audiobook in Documents';

  @override
  String get librivoxSaving => 'Saving...';

  @override
  String get librivoxNoAudioTracks => 'No audio tracks available.';

  @override
  String get librivoxNotTextExportable =>
      'LibriVox audiobooks cannot be exported as text.';

  @override
  String sourceDurationValue(String duration) {
    return 'Duration: $duration';
  }

  @override
  String get importFromPoetryDb => 'Import from PoetryDB';

  @override
  String get poetryDbSearchLabel => 'Search poem';

  @override
  String get poetryDbSearchBy => 'Search by';

  @override
  String get poetryDbSearchByTitle => 'Title';

  @override
  String get poetryDbSearchByAuthor => 'Author';

  @override
  String get poetryDbNoPoemsFound => 'No poems found.';

  @override
  String poetryDbLineCount(int count) {
    return '$count lines';
  }

  @override
  String get moveDocument => 'Move document';

  @override
  String get documentMoved => 'Moved successfully';

  @override
  String get outOfFolder => 'Out of folder';

  @override
  String get moveToAnotherFolder => 'Move to another folder...';

  @override
  String get ttsError => 'TTS error';

  @override
  String get editParagraph => 'Edit paragraph';

  @override
  String get editParagraphTextField => 'Text field for editing the paragraph';

  @override
  String get editParagraphHint => 'Edit the paragraph text';

  @override
  String get applyAndSave => 'Apply and save';

  @override
  String get textEditedAndSaved => 'Text edited and saved in current document.';

  @override
  String get saveError => 'Error while saving';

  @override
  String get docSavedInLibrary => 'Document saved in library';

  @override
  String get saveInLibrary => 'Save in library';

  @override
  String get documentTextLabel => 'Document text';

  @override
  String get modifiedInSonarpad => 'Modified in Sonarpad';

  @override
  String get noTextAvailableForDocument =>
      'No text available for this document.';

  @override
  String bookmarkSet(int index) {
    return 'Bookmark set at paragraph $index.';
  }

  @override
  String get bookmarkRemoved => 'Bookmark removed.';

  @override
  String get docEmpty => 'Document is empty';

  @override
  String get docSavedSuccessfully => 'Document saved successfully!';

  @override
  String get writeDocument => 'Write document';

  @override
  String get documentTitleOptional => 'Title (optional)';

  @override
  String get documentTitleHint => 'Example: Shopping notes';

  @override
  String get documentTextField => 'Document text';

  @override
  String get documentTextHint => 'Start writing here...';

  @override
  String get newDocumentDefaultName => 'New_Document';

  @override
  String get saving => 'Saving...';

  @override
  String get saveDocument => 'Save document';

  @override
  String get addRssSource => 'Add RSS source';

  @override
  String get add => 'Add';

  @override
  String get errorPrefix => 'Error';

  @override
  String versionBuild(String version, String buildNumber) {
    return 'Version $version (Build $buildNumber)';
  }

  @override
  String get whatIsNew => 'What’s new';

  @override
  String whatIsNewInVersion(String version) {
    return 'What’s new in version $version';
  }

  @override
  String changelogLoadError(Object error) {
    return 'Error loading what is new: $error';
  }

  @override
  String get visitSonarpadSite => 'Visit the Sonarpad website';

  @override
  String visitSonarpadSiteWithUrl(String url) {
    return 'Visit the Sonarpad website: $url';
  }

  @override
  String get nowPlaying => 'Now playing';

  @override
  String openImportedDocument(String name) {
    return 'Would you like to open “$name”?';
  }

  @override
  String get fileImported => 'File imported';

  @override
  String importZipError(Object error) {
    return 'ZIP import error: $error';
  }

  @override
  String get dropboxLoginPrompt =>
      'Log in to Dropbox to import your documents.';

  @override
  String get loginToDropbox => 'Log in to Dropbox';

  @override
  String get logoutFromDropbox => 'Log out';

  @override
  String get dropboxLoginFailed => 'Login failed or cancelled';

  @override
  String dropboxLoadFolderError(Object error) {
    return 'Folder loading error: $error';
  }

  @override
  String dropboxImportError(Object error) {
    return 'Import error: $error';
  }

  @override
  String get retry => 'Retry';

  @override
  String get goBack => 'Go back';

  @override
  String get noSupportedFilesInFolder => 'No supported files in this folder.';

  @override
  String get articleNotFound => 'Article not found.';

  @override
  String get errorOpening => 'Error opening';

  @override
  String get recentSearches => 'Recent searches';

  @override
  String get recentArticles => 'Recent articles';

  @override
  String get clearHistory => 'Clear history';

  @override
  String get confirmClearHistory =>
      'Do you really want to clear all recent searches?';

  @override
  String get clear => 'Clear';

  @override
  String get noRecentSearches => 'No recent searches.';

  @override
  String get logCopiedToClipboard => 'Log copied to clipboard';

  @override
  String get logCleared => 'Log cleared';

  @override
  String get parafarmacoDetailReadyAnnouncement =>
      'Product sheet loaded. Swipe right to choose the sections.';

  @override
  String get systemLog => 'System log';

  @override
  String get clearSystemLog => 'Clear log';

  @override
  String get copySystemLog => 'Copy log';

  @override
  String get sendLogToDeveloper => 'Send report';

  @override
  String get developerLogNameOptional => 'Name (optional)';

  @override
  String get developerLogSend => 'Send';

  @override
  String get developerLogSending => 'Sending report...';

  @override
  String get developerLogSent => 'Report sent to the developer.';

  @override
  String get developerLogSendFailed =>
      'Could not send the report. Please try again later.';

  @override
  String get donateWithPaypal => 'Donate with PayPal';

  @override
  String get bankTransferTitle => 'Bank transfer';

  @override
  String get enableVideo => 'Enable video';

  @override
  String get calendar => 'Calendar';

  @override
  String get calendarHint =>
      'View calendar, holidays, saint of the day, and your reminders';

  @override
  String get saintOfTheDay => 'Saint of the day';

  @override
  String get quoteOfTheDay => 'Quote of the day';

  @override
  String get reminders => 'Reminders';

  @override
  String get addReminder => 'Add reminder';

  @override
  String get removeReminder => 'Remove reminder';

  @override
  String get noReminders => 'No reminders';

  @override
  String get writeReminder => 'Write your reminder here...';

  @override
  String get saveReminder => 'Save';

  @override
  String get cancelReminder => 'Cancel';

  @override
  String get backToToday => 'Back to today';

  @override
  String get calendarToday => 'Today';

  @override
  String get calendarTomorrow => 'Tomorrow';

  @override
  String get calendarYesterday => 'Yesterday';

  @override
  String get share => 'Share';

  @override
  String get shareCalendarDayOptions => 'Share options';

  @override
  String get shareCalendarDayOnly => 'Share day only';

  @override
  String get shareCalendarDayWithReminder => 'Share day and reminder';

  @override
  String get listenToAll => 'Listen to all';

  @override
  String reminderSaved(int count) {
    return '$count reminders';
  }

  @override
  String get audiodescriptionTitle => 'Audio descriptions';

  @override
  String get audiodescriptionRecent => 'Recent';

  @override
  String get audiodescriptionAll => 'All audio descriptions';

  @override
  String get audiodescriptionFilm => 'Movies';

  @override
  String get audiodescriptionSearch => 'Search Rai audio descriptions';

  @override
  String get audiodescriptionLoading => 'Loading...';

  @override
  String get audiodescriptionError => 'Error loading catalog';

  @override
  String get audiodescriptionEmpty => 'No items found';

  @override
  String get radio => 'Radio';

  @override
  String get radioHint =>
      'Search radio stations, listen to streams and manage favorites';

  @override
  String get radioTitle => 'Radio stations from around the world';

  @override
  String get radioFavoritesButton => 'Favorite radio stations';

  @override
  String get radioNoFavorites => 'No favorite radio stations.';

  @override
  String get radioSearchText => 'Search radio stations';

  @override
  String get radioSearchHint => 'Radio station name or city...';

  @override
  String get radioLanguage => 'Language';

  @override
  String get radioBrowseBy => 'Browse by';

  @override
  String get radioBrowseByLanguage => 'Browse by language';

  @override
  String get radioBrowseByCountry => 'Browse by country';

  @override
  String get radioCountry => 'Country';

  @override
  String get radioGenre => 'Genre';

  @override
  String get radioActiveFilters => 'Active filters';

  @override
  String get radioResetFilters => 'Reset filters';

  @override
  String get radioFiltersReset => 'Filters reset.';

  @override
  String get radioCity => 'City';

  @override
  String get radioSearch => 'Search';

  @override
  String get radioSearching => 'Loading radios...';

  @override
  String get radioSearchResults => 'Radio results';

  @override
  String get radioNoResults => 'No radios found.';

  @override
  String radioResultsFound(int count) {
    return 'Found $count radio stations';
  }

  @override
  String radioSearchError(Object error) {
    return 'Radio search error: $error';
  }

  @override
  String radioNowPlaying(String name) {
    return 'Playing $name';
  }

  @override
  String radioPlayError(Object error) {
    return 'Radio stream error: $error';
  }

  @override
  String get radioAddFavorite => 'Add to favorites';

  @override
  String get radioRemoveFavorite => 'Remove from favorites';

  @override
  String radioFavoriteAdded(String name) {
    return '$name added to favorites.';
  }

  @override
  String radioFavoriteRemoved(String name) {
    return '$name removed from favorites.';
  }

  @override
  String get tvSearchFieldLabel => 'Search TV channels';

  @override
  String get tvSearchFieldHint => 'Channel name...';

  @override
  String get tvSearchButton => 'Search';

  @override
  String get tvSearchResults => 'TV channel results';

  @override
  String get tvSearchEmptyQuery =>
      'Enter the name of a TV channel to search for.';

  @override
  String tvSearchNoResults(String query) {
    return 'No TV channels found for $query.';
  }

  @override
  String get tvOpenChannelHint => 'Tap to play the TV channel';

  @override
  String tvNowOnAir(String title) {
    return 'Now on air: $title';
  }

  @override
  String get radioAddCommunity => 'Add radio to Sonarpad community';

  @override
  String get radioAddName => 'Radio name';

  @override
  String get radioAddUrl => 'Stream address';

  @override
  String get radioAddSubmit => 'Verify and add';

  @override
  String get radioAddMissingFields =>
      'Please enter radio name and stream address.';

  @override
  String get radioCommunityAdded =>
      'Radio successfully added to Sonarpad community.';

  @override
  String radioCommunityAddError(Object error) {
    return 'Error adding radio: $error';
  }

  @override
  String get radioPlay => 'Play';

  @override
  String get tvPreviousChannel => 'Previous channel';

  @override
  String get tvNextChannel => 'Next channel';

  @override
  String get tvPlayLive => 'Play live broadcast';

  @override
  String get playAndRecord => 'Play and record';

  @override
  String get startRecording => 'Start recording';

  @override
  String get pauseRecording => 'Pause recording';

  @override
  String get resumeRecording => 'Resume recording';

  @override
  String get stopRecording => 'Stop recording';

  @override
  String get recordings => 'Recordings';

  @override
  String get recordingInProgressStatus => 'Recording in progress';

  @override
  String get scheduledRecordingInProgressStatus =>
      'Scheduled recording in progress';

  @override
  String scheduledRecordingPendingStatus(Object dateTime) {
    return 'Scheduled for $dateTime';
  }

  @override
  String recordingCannotOpenBeforeScheduledStart(Object dateTime) {
    return 'This recording has not started yet. It will start on $dateTime.';
  }

  @override
  String get recordingCannotOpenWhileInProgress =>
      'This recording cannot be opened because it is still in progress.';

  @override
  String get blindLibrarySearchCatalog => 'Search the catalog';

  @override
  String get selectRecordings => 'Select recordings';

  @override
  String get selectAll => 'Select all';

  @override
  String get deselectAll => 'Deselect all';

  @override
  String selectionActionCount(String action, int count) {
    return '$action ($count)';
  }

  @override
  String deleteRecordingsConfirmation(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Permanently delete $count recordings?',
      one: 'Permanently delete one recording?',
    );
    return '$_temp0';
  }

  @override
  String get recordingDeleted => 'Recording deleted.';

  @override
  String get recordingsDeleted => 'Recordings deleted.';

  @override
  String get noRecordings => 'No recordings.';

  @override
  String get recordingStarted => 'Recording started.';

  @override
  String recordingSaved(Object path) {
    return 'Recording saved: $path';
  }

  @override
  String recordingError(Object error) {
    return 'Recording error: $error';
  }

  @override
  String get routeTitle => 'Routes';

  @override
  String get routeFrom => 'From';

  @override
  String get routeTo => 'To';

  @override
  String get routeCountry => 'Country';

  @override
  String get routeCountryItaly => 'Italy';

  @override
  String get routeCountryFrance => 'France';

  @override
  String get routeCountrySpain => 'Spain';

  @override
  String get routeCountryCzechRepublic => 'Czech Republic';

  @override
  String get routeVehicle => 'Transport mode';

  @override
  String get routeType => 'Type';

  @override
  String get routeIncludeMunicipalities => 'Include towns crossed';

  @override
  String get routeWalking => 'Walking';

  @override
  String get routeCycling => 'Cycling';

  @override
  String get routeDriving => 'Driving';

  @override
  String get routeWheelchair => 'Wheelchair';

  @override
  String get routeFastest => 'Fastest';

  @override
  String get routeShortest => 'Shortest';

  @override
  String get routeCalculate => 'Calculate route';

  @override
  String get routeCalculating => 'Calculating...';

  @override
  String get routeChooseFrom => 'Choose starting point';

  @override
  String get routeChooseTo => 'Choose destination';

  @override
  String get routeCancel => 'Cancel';

  @override
  String get routeErrorMissingFields =>
      'Please enter starting point and destination';

  @override
  String get routeErrorFromNotFound =>
      'No result found for the starting address';

  @override
  String get routeErrorToNotFound =>
      'No result found for the destination address';

  @override
  String get routeResultsTitle => 'Available routes';

  @override
  String get routeDistance => 'Distance';

  @override
  String get routeDuration => 'Duration';

  @override
  String get routeNavigation => 'Navigation details';

  @override
  String get routeStartMunicipality => 'Starting municipality';

  @override
  String get routeEnterMunicipality => 'You enter the municipality of';

  @override
  String routeError(Object error) {
    return 'Error: $error';
  }

  @override
  String get radioLanguageIt => 'Italian';

  @override
  String get radioLanguageEn => 'English';

  @override
  String get radioLanguageDe => 'German';

  @override
  String get radioLanguageCountryCh => 'Switzerland';

  @override
  String get radioLanguageEs => 'Spanish';

  @override
  String get radioLanguagePt => 'Portuguese';

  @override
  String get radioLanguageSv => 'Swedish';

  @override
  String get radioLanguageVi => 'Vietnamese';

  @override
  String get radioLanguageCs => 'Czech';

  @override
  String get radioLanguagePl => 'Polish';

  @override
  String get radioLanguageFr => 'French';

  @override
  String get radioLanguageSr => 'Serbian';

  @override
  String get radioLanguageUk => 'Ukrainian';

  @override
  String get radioLanguageHi => 'Hindi';

  @override
  String get radioLanguageLt => 'Lithuanian';

  @override
  String get radioLanguageRu => 'Russian';

  @override
  String get radioLanguageZh => 'Chinese';

  @override
  String get radioCountryOptionIt => 'Italy';

  @override
  String get radioCountryOptionUs => 'United States';

  @override
  String get radioCountryOptionGb => 'United Kingdom';

  @override
  String get radioCountryOptionFr => 'France';

  @override
  String get radioCountryOptionEs => 'Spain';

  @override
  String get radioCountryOptionDe => 'Germany';

  @override
  String get radioCountryOptionCh => 'Switzerland';

  @override
  String get radioCountryOptionAt => 'Austria';

  @override
  String get radioCountryOptionBe => 'Belgium';

  @override
  String get radioCountryOptionNl => 'Netherlands';

  @override
  String get radioCountryOptionPt => 'Portugal';

  @override
  String get radioCountryOptionBr => 'Brazil';

  @override
  String get radioCountryOptionAr => 'Argentina';

  @override
  String get radioCountryOptionMx => 'Mexico';

  @override
  String get radioCountryOptionCa => 'Canada';

  @override
  String get radioCountryOptionAu => 'Australia';

  @override
  String get radioCountryOptionIe => 'Ireland';

  @override
  String get radioCountryOptionSe => 'Sweden';

  @override
  String get radioCountryOptionPl => 'Poland';

  @override
  String get radioCountryOptionJp => 'Japan';

  @override
  String get radioGenreOptionAll => 'All genres';

  @override
  String get radioGenreOptionNews => 'News';

  @override
  String get radioGenreOptionMusic => 'Music';

  @override
  String get radioGenreOptionSport => 'Sport';

  @override
  String get radioGenreOptionTalk => 'Talk and analysis';

  @override
  String get radioGenreOptionPop => 'Pop';

  @override
  String get radioGenreOptionRock => 'Rock';

  @override
  String get radioGenreOptionClassical => 'Classical';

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
  String get radioGenreOptionElectronic => 'Electronic';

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
  String get radioGenreOptionLocal => 'Local';

  @override
  String get radioGenreOptionCulture => 'Culture';

  @override
  String get radioGenreOptionOldies => '70s / 80s / 90s';

  @override
  String get radioGenreOptionKids => 'Kids';

  @override
  String get radioGenreOptionAmbient => 'Ambient';

  @override
  String get radioCommunityLanguageItalian => 'Italian';

  @override
  String get radioCommunityLanguageEnglish => 'English';

  @override
  String get radioCommunityLanguageSpanish => 'Spanish';

  @override
  String get radioCommunityLanguageFrench => 'French';

  @override
  String get radioCommunityLanguageGerman => 'German';

  @override
  String get radioCommunityLanguagePortuguese => 'Portuguese';

  @override
  String get radioCommunityLanguageSwedish => 'Swedish';

  @override
  String get radioCommunityLanguageVietnamese => 'Vietnamese';

  @override
  String get radioCommunityLanguageCzech => 'Czech';

  @override
  String get radioCommunityLanguagePolish => 'Polish';

  @override
  String get radioCommunityLanguageSerbian => 'Serbian';

  @override
  String get radioCommunityLanguageUkrainian => 'Ukrainian';

  @override
  String get radioCommunityLanguageLithuanian => 'Lithuanian';

  @override
  String get radioCommunityLanguageRussian => 'Russian';

  @override
  String get radioCommunityLanguageChinese => 'Chinese';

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
  String get cinemaTitle => 'Movies in theaters';

  @override
  String get cinemaNoMovies => 'No movies found at the moment.';

  @override
  String get cinemaError => 'Error loading movies.';

  @override
  String cinemaReleased(String date) {
    return 'Released on: $date';
  }

  @override
  String get cinemaOverviewLabel => 'Overview:';

  @override
  String get cinemaUpcomingReleases => 'Upcoming releases';

  @override
  String cinemaWillRelease(String date) {
    return 'Will be released on: $date';
  }

  @override
  String get cinemaOpenTrailer => 'Open trailer';

  @override
  String get concertsArtist => 'Artist, team or event';

  @override
  String get concertsAllCities =>
      'Leave empty for all cities in this catalogue';

  @override
  String get concertsDates => 'Filter by dates';

  @override
  String get concertsFrom => 'From date';

  @override
  String get concertsTo => 'To date';

  @override
  String get concertsDay => 'Day';

  @override
  String get concertsMonth => 'Month';

  @override
  String get concertsYear => 'Year';

  @override
  String get concertsQueryRequired =>
      'To search all events in this catalogue, enter a city or event name, or choose a category.';

  @override
  String get concertsCategory => 'Category';

  @override
  String get concertsAllEvents => 'All events';

  @override
  String get concertsTitle => 'Concert and event search';

  @override
  String get concertsSearchHint => 'Enter a city (e.g. London, New York)';

  @override
  String get concertsSearchLabel => 'Search concerts by city';

  @override
  String get concertsSearchTooltip => 'Search';

  @override
  String get concertsInitialText =>
      'The country selects the local Eventim/TicketOne catalogue, which may include events abroad. Continue on the seller’s website to buy; an account may be required.';

  @override
  String get concertsEmpty => 'No concerts match these filters.';

  @override
  String get concertsVenue => 'Concert venue:';

  @override
  String get concertsBuyTickets => 'Open seller’s website';

  @override
  String get podcastPlayedEpisodes => 'Played episodes';

  @override
  String get podcastSelectDate => 'Select date';

  @override
  String get podcastNoDatesAvailable =>
      'No dates available for these episodes.';

  @override
  String get podcastChapters => 'Chapters';

  @override
  String get podcastChaptersUnavailable =>
      'No chapters available for this episode.';

  @override
  String get podcastUnplayed => 'Unplayed episodes';

  @override
  String get routeReadAction => 'Read route';

  @override
  String get routeSaveAction => 'Save to documents';

  @override
  String get routeOpenAction => 'Open route';

  @override
  String get routeAppleMapsAction => 'Maps';

  @override
  String get routeGoogleMapsAction => 'Google Maps';

  @override
  String get routeOpenError => 'Unable to open the navigation app.';

  @override
  String get routeSaveSuccess => 'Route saved to documents';

  @override
  String get deleteItem => 'Delete';

  @override
  String get audiobookMp3Format => 'Audiobook MP3 (.mp3)';

  @override
  String get audiobookM4bFormat => 'Audiobook M4B (.m4b)';

  @override
  String get exportCompleteTitle => 'Export complete';

  @override
  String get exportCompleteMessage =>
      'The file was created successfully. Do you want to save it in Sonarpad or share it?';

  @override
  String get saveInSonarpad => 'Save in Sonarpad';

  @override
  String get exportSavedInSonarpad => 'File saved in Sonarpad Documents.';

  @override
  String get audiobookResumeTitle => 'Audiobook creation interrupted';

  @override
  String audiobookResumeMessage(int percent) {
    return '$percent% of the audio has already been generated. Resume with the original settings?';
  }

  @override
  String get audiobookRestart => 'Start over';

  @override
  String get audiobookAnnouncement =>
      'Announcement at the beginning of each part';

  @override
  String get audiobookAnnouncementNone => 'No announcement';

  @override
  String get audiobookAnnouncementTitle => 'Book title';

  @override
  String get audiobookAnnouncementTitleNumber => 'Book title + part number';

  @override
  String get audiobookAnnouncementFileName => 'File name';

  @override
  String get audiobookAnnouncementFileNameNumber => 'File name + part number';

  @override
  String audiobookAnnouncePart(String label, int number) {
    return '$label, part $number';
  }

  @override
  String get audiobookSplit => 'Split audiobook';

  @override
  String audiobookPartCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count parts',
      one: '1 part',
      zero: 'No splitting',
    );
    return '$_temp0';
  }

  @override
  String get audiobookPartsReady =>
      'You can save or share all parts of the audiobook together.';

  @override
  String get audiobookExportProgressTitle => 'Creating audiobook';

  @override
  String get audiobookExportPreparing => 'Preparing the audiobook...';

  @override
  String get audiobookExportGeneratingAudio => 'Generating audio';

  @override
  String get audiobookExportConvertingAudio => 'Final audio conversion...';

  @override
  String get audiobookExportFinalizing => 'Finalizing...';

  @override
  String get routeRecentRoutes => 'Recent routes';

  @override
  String get routeRecentRoutesEmpty => 'No recent routes';

  @override
  String routeNavigationFromTo(Object from, Object to, Object date) {
    return 'Navigation details from $from to $to - $date';
  }

  @override
  String get sortPodcastsAlphabetically => 'Sort podcasts alphabetically';

  @override
  String get sortRadioFavoritesAlphabetically =>
      'Sort favorites alphabetically';

  @override
  String get podcastsSortedAlphabetically => 'Podcasts sorted alphabetically.';

  @override
  String get radioFavoritesSortedAlphabetically =>
      'Radio favorites sorted alphabetically.';

  @override
  String get settingsIncludeFootnotesInText => 'Include footnotes in text';

  @override
  String get settingsIncludeFootnotesInTextHint =>
      'For supported EPUB books, show each note immediately after the paragraph that references it.';

  @override
  String get documentFootnoteLabel => 'Footnote';

  @override
  String get settingsMultipleDocumentBookmarks =>
      'Allow multiple bookmarks in documents';

  @override
  String get settingsMultipleDocumentBookmarksHint =>
      'When disabled, each document keeps one bookmark. When enabled, you can save multiple bookmarks in the same document.';

  @override
  String get documentGoToBookmarkAction => 'Go to bookmark';

  @override
  String get documentChooseBookmarkTitle => 'Choose bookmark';

  @override
  String get documentDeleteBookmarkAction => 'Delete bookmark';

  @override
  String get documentKeepBookmarkTitle => 'Which bookmark do you want to keep?';

  @override
  String get documentKeepBookmarkMessage =>
      'Multiple bookmarks are disabled. Choose one bookmark to keep: the others will be deleted.';

  @override
  String documentBookmarkChoiceLabel(int order, int paragraph) {
    return 'Bookmark $order, paragraph $paragraph';
  }

  @override
  String documentBookmarkChoiceLabelWithPreview(
    int order,
    int paragraph,
    String preview,
  ) {
    return 'Bookmark $order, paragraph $paragraph. $preview';
  }

  @override
  String get settingsSonarTubePlayerActions => 'SonarTube buttons and behavior';

  @override
  String get settingsSonarTubeAutoplay => 'Autoplay';

  @override
  String get settingsSonarTubeAutoplayHint =>
      'When a video or track ends, SonarTube automatically plays the next one, if available.';

  @override
  String get settingsVideoLandscapeFullscreen => 'Landscape full-screen video';

  @override
  String get settingsVideoLandscapeFullscreenHint =>
      'When you enable video, it is shown full-screen in landscape orientation. Audio-only radios are unchanged.';

  @override
  String get settingsPodcastCacheTitle => 'Podcast cache';

  @override
  String get settingsPodcastCacheHint =>
      'Clears only temporary podcast files. Subscriptions, history, and imported audio stay intact.';

  @override
  String settingsPodcastCacheSize(String size) {
    return 'Space used: $size';
  }

  @override
  String get clearPodcastCache => 'Clear podcast cache';

  @override
  String get confirmClearPodcastCacheTitle => 'Clear podcast cache?';

  @override
  String get confirmClearPodcastCacheMessage =>
      'Temporary podcast files will be deleted. Subscriptions and episode history will not be removed.';

  @override
  String podcastCacheCleared(String size) {
    return 'Podcast cache cleared: freed $size.';
  }

  @override
  String get podcastCacheEmpty => 'The podcast cache is already empty.';

  @override
  String get pharmacyFeatureTitle =>
      'Medicines, parapharmaceuticals and supplements';

  @override
  String get pharmacyProductsSectionTitle =>
      'Parapharmaceuticals and supplements';

  @override
  String get pharmacyProductsLoadingTitle =>
      'Searching parapharmaceuticals and supplements...';

  @override
  String get pharmacyProductsErrorTitle =>
      'Error searching parapharmaceuticals and supplements';

  @override
  String get pharmacyProductsNoResultsTitle =>
      'No parapharmaceutical or supplement found';

  @override
  String get mediaCutterTitle => 'Cut media file';

  @override
  String get mediaCutterInstruction1 =>
      'Open an audio or video file, play it, and move to the point where you want to cut.';

  @override
  String get mediaCutterInstruction2 =>
      'Pause, press Split, then delete the parts you do not want in the Parts to save section and press Save.';

  @override
  String get mediaCutterOpenFile => 'Open media file';

  @override
  String mediaCutterSelectedFile(String fileName) {
    return 'Selected file: $fileName';
  }

  @override
  String get mediaCutterPosition => 'Cut position';

  @override
  String get mediaCutterPositionHint =>
      'Move forward or backward one second at a time.';

  @override
  String get mediaCutterHideVideoPreview => 'Hide video';

  @override
  String get mediaCutterVideoRotation => 'Video rotation';

  @override
  String get mediaCutterVideoRotationNone => 'No rotation';

  @override
  String get mediaCutterVideoRotationRight => 'Rotate right';

  @override
  String get mediaCutterVideoRotationLeft => 'Rotate left';

  @override
  String get mediaCutterVideoRotationUpsideDown => 'Rotate 180 degrees';

  @override
  String get mediaCutterVideoPreview => 'Video preview';

  @override
  String get mediaCutterSplit => 'Split';

  @override
  String get mediaCutterPartsTitle => 'Parts to save';

  @override
  String get mediaCutterPartsHint =>
      'Tap a part to listen to it. Deleted parts disappear from the list, are skipped during playback, and will not be saved. Effects are applied to the whole part only when the media is saved.';

  @override
  String mediaCutterPartLabel(int index) {
    return 'Part $index';
  }

  @override
  String mediaCutterPartRange(String start, String end) {
    return 'From $start to $end';
  }

  @override
  String get mediaCutterSave => 'Save';

  @override
  String get mediaCutterReady => 'Ready.';

  @override
  String get mediaCutterUnsavedExitTitle => 'Unsaved file';

  @override
  String get mediaCutterUnsavedExitMessage =>
      'The file has not been saved. Are you sure you want to leave?';

  @override
  String get mediaCutterNoFile => 'Open a media file first.';

  @override
  String get mediaCutterInvalidSplitPoint =>
      'Choose a point inside the file, not the beginning or the end.';

  @override
  String get mediaCutterSplitAlreadyExists =>
      'There is already a split at this point.';

  @override
  String mediaCutterSplitAdded(String position) {
    return 'Split added at $position.';
  }

  @override
  String get mediaCutterSaving => 'Processing...';

  @override
  String mediaCutterSaved(String fileName) {
    return 'File saved: $fileName';
  }

  @override
  String mediaCutterLoadFailed(Object error) {
    return 'Could not open the file: $error';
  }

  @override
  String mediaCutterSaveFailed(Object error) {
    return 'Save failed: $error';
  }

  @override
  String get mediaCutterNoPartsToSave =>
      'Keep at least one part before saving.';

  @override
  String get mediaCutterRestoreDeletedPart => 'Restore deleted part';

  @override
  String get mediaCutterNoDeletedParts =>
      'There are no deleted parts to restore.';

  @override
  String get mediaCutterPartDeleteAction => 'Delete';

  @override
  String get mediaCutterPartTapHint =>
      'Double-tap to preview this part. Use the Edit part, Delete, or Adjust effects actions.';

  @override
  String mediaCutterPartDeleted(String start, String end) {
    return 'Part deleted from $start to $end.';
  }

  @override
  String mediaCutterPartRestored(String start, String end) {
    return 'Part restored from $start to $end.';
  }

  @override
  String get mediaCutterPartEffectsAction => 'Adjust effects';

  @override
  String get mediaCutterPartEditAction => 'Edit part';

  @override
  String get mediaCutterPartEditDescription =>
      'Move the start or end of the part by 1 second, then listen to the edited part.';

  @override
  String mediaCutterPartAdjusted(String start, String end) {
    return 'Part edited from $start to $end.';
  }

  @override
  String get mediaCutterPartEffectsTitle => 'Part effects';

  @override
  String get mediaCutterPartEffectsDescription =>
      'Adjust volume and effect only for this part.';

  @override
  String get mediaCutterPartVolumeLabel => 'Part volume';

  @override
  String mediaCutterPartVolumeValue(int percent) {
    return 'Part volume: $percent%';
  }

  @override
  String get mediaCutterPartEffect => 'Audio effect';

  @override
  String get mediaCutterPartEffectNone => 'No effect';

  @override
  String get mediaCutterPartEffectEcho => 'Light echo';

  @override
  String get mediaCutterPartEffectEchoRoom => 'Room echo';

  @override
  String get mediaCutterPartEffectEchoChamber => 'Chamber echo';

  @override
  String get mediaCutterPartEffectEchoCathedral => 'Cathedral echo';

  @override
  String get mediaCutterPartEffectLargeRoom => 'Large room';

  @override
  String get mediaCutterPartEffectSmallRoom => 'Small room';

  @override
  String get mediaCutterPartEffectBathroom => 'Bathroom';

  @override
  String get mediaCutterPartEffectTunnel => 'Tunnel';

  @override
  String get mediaCutterPartEffectRepeatEcho => 'Repeating echo';

  @override
  String get mediaCutterPartEffectCorridor => 'Corridor';

  @override
  String get mediaCutterPartEffectDelay => 'Delay';

  @override
  String get mediaCutterPartEffectReverb => 'Light reverb';

  @override
  String get mediaCutterPartEffectChorus => 'Chorus';

  @override
  String get mediaCutterPartEffectPitchLow => 'Low pitch';

  @override
  String get mediaCutterPartEffectPitchVeryLow => 'Very low pitch';

  @override
  String get mediaCutterPartEffectPitchHigh => 'High pitch';

  @override
  String get mediaCutterPartEffectPitchVeryHigh => 'Very high pitch';

  @override
  String get mediaCutterPartEffectRobot => 'Robot voice';

  @override
  String get mediaCutterPartEffectSuperRobot => 'Super robot';

  @override
  String get mediaCutterPartEffectHelicopter => 'Helicopter';

  @override
  String get mediaCutterPartEffectAlien => 'Alien vibrato';

  @override
  String get mediaCutterPartEffectBrightVoice => 'Clear voice';

  @override
  String get mediaCutterPartEffectDarkVoice => 'Dark voice';

  @override
  String get mediaCutterPartEffectGhost => 'Ghost';

  @override
  String get mediaCutterPartEffectTelephone => 'Telephone';

  @override
  String get mediaCutterPartEffectOldRadio => 'Old radio';

  @override
  String get mediaCutterPartEffectMegaphone => 'Megaphone';

  @override
  String get mediaCutterPartEffectUnderwater => 'Underwater';

  @override
  String get mediaCutterPartEffectMonster => 'Monster';

  @override
  String get mediaCutterPartEffectChipmunk => 'Chipmunk';

  @override
  String get mediaCutterPartEffectDream => 'Dream';

  @override
  String get mediaCutterPartEffectDistortion => 'Distortion';

  @override
  String get mediaCutterPartEffectLoFi => 'Lo-fi';

  @override
  String get mediaCutterPartEffectReverseEcho => 'Reverse echo';

  @override
  String get mediaCutterPartEffectFadeIn => 'Fade in';

  @override
  String get mediaCutterPartEffectFadeOut => 'Fade out';

  @override
  String get mediaCutterPartEffectAmountLabel => 'Effect intensity';

  @override
  String mediaCutterPartEffectAmountValue(int percent) {
    return 'Effect intensity: $percent%';
  }

  @override
  String get mediaCutterPartPreviewAction => 'Preview';

  @override
  String get mediaCutterPartEffectsSavedOnly =>
      'The preview uses the selected volume. Audio effects are applied when saving.';

  @override
  String mediaCutterPartEffectsApplied(String start, String end) {
    return 'Effects updated for the part from $start to $end.';
  }

  @override
  String mediaCutterPartEffectsSummary(int percent, String effect) {
    return 'Volume $percent%, effect $effect';
  }

  @override
  String get mediaCutterGuidedModeTitle => 'Guided cut';

  @override
  String get mediaCutterGuidedModeDescription =>
      'Suitable for beginners. Select a start point and an end point, listen to the cut, then apply it.';

  @override
  String get mediaCutterAdvancedModeTitle => 'Advanced cut';

  @override
  String get mediaCutterAdvancedModeDescription =>
      'Inspired by popular media editing programs. It lets you split a media file into several parts and remove the parts you do not want.';

  @override
  String get mediaCutterChangeCutMode => 'Change cut type';

  @override
  String get mediaCutterGuidedSetStart => 'Cut start';

  @override
  String get mediaCutterGuidedSetEnd => 'Cut end';

  @override
  String get mediaCutterGuidedApplyCut => 'Apply cut';

  @override
  String get mediaCutterGuidedListenCut => 'Listen to cut';

  @override
  String get mediaCutterGuidedModifyCut => 'Edit cut';

  @override
  String get mediaCutterGuidedMoveStartBackOneSecond =>
      'Move cut start back by 1 second';

  @override
  String get mediaCutterGuidedMoveStartForwardOneSecond =>
      'Move cut start forward by 1 second';

  @override
  String get mediaCutterGuidedMoveEndBackOneSecond =>
      'Move cut end back by 1 second';

  @override
  String get mediaCutterGuidedMoveEndForwardOneSecond =>
      'Move cut end forward by 1 second';

  @override
  String get mediaCutterCutEditPrecisionLabel => 'Cut edit precision';

  @override
  String mediaCutterCutEditPrecisionValue(String value) {
    return 'Cut edit precision: $value';
  }

  @override
  String get mediaCutterCutEditStepOneSecond => '1 second';

  @override
  String get mediaCutterCutEditStepHalfSecond => '0.5 seconds';

  @override
  String get mediaCutterCutEditStepQuarterSecond => '0.25 seconds';

  @override
  String get mediaCutterCutEditStepTenthSecond => '0.10 seconds';

  @override
  String mediaCutterMoveStartBackBy(String value) {
    return 'Move cut start back by $value';
  }

  @override
  String mediaCutterMoveStartForwardBy(String value) {
    return 'Move cut start forward by $value';
  }

  @override
  String mediaCutterMoveEndBackBy(String value) {
    return 'Move cut end back by $value';
  }

  @override
  String mediaCutterMoveEndForwardBy(String value) {
    return 'Move cut end forward by $value';
  }

  @override
  String mediaCutterGuidedCutAdjusted(String start, String end) {
    return 'Cut changed from $start to $end.';
  }

  @override
  String get mediaCutterGuidedNoCut => 'No cut';

  @override
  String get mediaCutterGuidedEffectsAction => 'Adjust file effects';

  @override
  String get mediaCutterGuidedEffectsDescription =>
      'Adjust volume and effects for the whole resulting file.';

  @override
  String get mediaCutterGuidedFileTapHint =>
      'Double tap to play the resulting file. Use Adjust file effects to apply effects to the whole file.';

  @override
  String mediaCutterGuidedStartSet(String start) {
    return 'Cut start set to $start.';
  }

  @override
  String mediaCutterGuidedEndSet(String start, String end) {
    return 'Cut end set to $end. Cut from $start to $end.';
  }

  @override
  String mediaCutterGuidedCutApplied(String start, String end) {
    return 'Cut applied from $start to $end.';
  }

  @override
  String get mediaCutterGuidedNeedStartEnd =>
      'Set the cut start and end first.';

  @override
  String mediaCutterGuidedCutSummary(String start, String end) {
    return 'Cut from $start to $end';
  }

  @override
  String mediaCutterGuidedMultipleCutSummary(int count, String cuts) {
    return '$count cuts: $cuts';
  }

  @override
  String get mediaCutterGuidedPendingCutExitMessage =>
      'You have a guided cut that has not been applied. Do you want to leave without keeping it?';

  @override
  String mediaCutterSplitAddedAnnouncement(int partNumber) {
    return 'Split added. Part $partNumber added.';
  }

  @override
  String get newsAddCommunitySource => 'Add news source to Sonarpad community';

  @override
  String get newsBrowseCommunitySources => 'Community news sources';

  @override
  String get newsAddCommunityInstructions =>
      'Enter the source title and an RSS feed URL or website URL. Sonarpad will use the selected news language and, if you enter a website, will try to find the feed automatically.';

  @override
  String get newsCommunitySourceName => 'Source title';

  @override
  String get newsCommunitySourceUrl => 'RSS feed or website URL';

  @override
  String get newsCommunitySubmit => 'Check and add';

  @override
  String get newsCommunityChecking => 'Checking feed or website...';

  @override
  String get newsCommunityMissingFields =>
      'Enter the title and feed or website URL.';

  @override
  String get newsCommunityAdded =>
      'News source added successfully to the Sonarpad community.';

  @override
  String newsCommunityAddError(Object error) {
    return 'Error while adding the news source: $error';
  }

  @override
  String newsCommunitySelectedLanguage(Object language) {
    return 'Selected language: $language';
  }

  @override
  String get newsCommunitySourcesTitle => 'Community news sources';

  @override
  String get searchDocuments => 'Search documents';

  @override
  String get searchSonarpadCommunitySources =>
      'Search Sonarpad community news sources';

  @override
  String get newsCommunitySourcesEmpty =>
      'No community news sources are available for this language.';

  @override
  String newsCommunitySourcesError(Object error) {
    return 'Error loading community news sources: $error';
  }

  @override
  String newsCommunitySourceAddedToLibrary(Object name) {
    return '$name added to your news library.';
  }

  @override
  String newsCommunityAddToLibraryError(Object error) {
    return 'Error while adding to the library: $error';
  }

  @override
  String get newsCommunitySourceTapHint =>
      'Tap to add it to your news library.';

  @override
  String get developerModeEnabled => 'Developer mode enabled.';

  @override
  String get developerModeDisabled => 'Developer mode disabled.';

  @override
  String get developerSectionTitle => 'Developer';

  @override
  String get developerUseExperimentalFlutterRenderer =>
      'Use experimental Flutter renderer';

  @override
  String get developerUseExperimentalFlutterRendererHint =>
      'Temporarily disables UIKit to compare VoiceOver with pure Flutter.';

  @override
  String get letterJumpSelectLetter => 'Select letter';

  @override
  String get letterJumpSelected => 'selected';

  @override
  String get settingsToggleOn => 'On';

  @override
  String get settingsToggleOff => 'Off';

  @override
  String get radioDirectoryLoading =>
      'Updating radio countries and languages...';

  @override
  String get recentRadios => 'Recent radios';

  @override
  String get radioNextPage => 'Next';

  @override
  String radioPageOf(Object current, Object total) {
    return 'Page $current of $total';
  }

  @override
  String radioPageCurrent(Object current) {
    return 'Page $current';
  }

  @override
  String get radioNoResultsWithQuery =>
      'No radios found. Try only the station name, without genre, or change language/country.';

  @override
  String get radioNoResultsGeneric =>
      'No radios found. Try another language, country, or genre.';

  @override
  String radioSearchRawError(Object error) {
    return 'Radio search error: $error';
  }

  @override
  String get radioBrowserConnectionError =>
      'Connection error with Radio Browser. Please try again later.';

  @override
  String get documentIndexLoadingMessage =>
      'Loading table of contents... Please wait.';

  @override
  String get documentIndexUnavailableMessage =>
      'Table of contents not available for this EPUB.';

  @override
  String mediaCutterVolumeSummary(Object percent) {
    return 'volume $percent%';
  }

  @override
  String mediaCutterDurationSummary(Object duration) {
    return 'duration $duration';
  }

  @override
  String get mediaCutterDurationHourOne => 'hour';

  @override
  String get mediaCutterDurationHourFew => 'hours';

  @override
  String get mediaCutterDurationHourMany => 'hours';

  @override
  String get mediaCutterDurationMinuteOne => 'minute';

  @override
  String get mediaCutterDurationMinuteFew => 'minutes';

  @override
  String get mediaCutterDurationMinuteMany => 'minutes';

  @override
  String get mediaCutterDurationSecondOne => 'second';

  @override
  String get mediaCutterDurationSecondFew => 'seconds';

  @override
  String get mediaCutterDurationSecondMany => 'seconds';

  @override
  String get mediaCutterDurationAnd => 'and';

  @override
  String mediaCutterSeekStepButton(Object step) {
    return 'Adjust media file movement: $step';
  }

  @override
  String get mediaCutterSeekStepTitle => 'Media file movement';

  @override
  String mediaCutterSeekStepSelected(Object step) {
    return 'Media file movement set to $step.';
  }

  @override
  String get mediaCutterPartEffectBackwards => 'Backwards';

  @override
  String get mediaCutterPartEffectTalkingGuitar => 'Talking guitar';

  @override
  String get mediaCutterPartEffectMosquito => 'Mosquito';

  @override
  String get mediaCutterPartEffectOneOfMany => 'One voice, many singers';

  @override
  String get mediaCutterPartEffectOrganVocoder => 'Talking organ';

  @override
  String get mediaCutterPartEffectWarped => 'Warped';

  @override
  String get mediaCutterPartEffectSwirling => 'Stereo vortex';

  @override
  String get mediaCutterPartEffectVader => 'Cinematic dark voice';

  @override
  String get mediaCutterPartEffectMetallic => 'Metallic';

  @override
  String get mediaCutterPartEffectSongbird => 'Songbird';

  @override
  String get mediaCutterPartEffectExterminator => 'Exterminator';

  @override
  String get mediaCutterPartEffectRainAndThunder => 'Rain and thunder';

  @override
  String get mediaCutterPartEffectJungle => 'Jungle';

  @override
  String get mediaCutterPartEffectCrowd => 'Crowd';

  @override
  String get mediaCutterPartEffectSlotMachines => 'Slot machines';

  @override
  String get mediaCutterPartEffectTraffic => 'Traffic';

  @override
  String get mediaCutterPartEffectSpaceship => 'Spaceship';

  @override
  String get mediaCutterPartEffectCricket => 'Cricket';

  @override
  String get mediaCutterPartEffectSiren => 'Siren';

  @override
  String get mediaCutterPartEffectSleighBells => 'Sleigh bells';

  @override
  String get mediaCutterPartEffectDj => 'DJ scratch';

  @override
  String get mediaCutterPartEffectApplause => 'Applause';

  @override
  String get mediaCutterPartEffectBadMelody => 'Off-key melody';

  @override
  String get mediaCutterPartEffectBadHarmony => 'Dissonant harmony';

  @override
  String get mediaCutterPartEffectWarmVoice => 'Warm voice';

  @override
  String get mediaCutterPartEffectTurtle => 'Turtle';

  @override
  String get mediaCutterPartEffectHaunting => 'Haunting';

  @override
  String get radioPreviousPage => 'Previous';

  @override
  String get noRecentRadios => 'No recent radios.';

  @override
  String get radioBrowseByCity => 'Browse by city';

  @override
  String get radioCityInputHint => 'Enter city name...';

  @override
  String get openItem => 'Open';

  @override
  String get clearSearch => 'Clear search';

  @override
  String get clearText => 'Clear text';

  @override
  String clearedTextAnnouncement(String value) {
    return '$value deleted.';
  }

  @override
  String get textDeletedAnnouncement => 'Text deleted.';

  @override
  String get fileTypeLabel => 'File';

  @override
  String get cinemaTrailerLoading => 'Loading trailer';

  @override
  String get cinemaNoTrailer => 'No trailer is available for this movie';

  @override
  String get radioScheduleHours => 'Hours';

  @override
  String get radioScheduleSelectHours => 'Select hours';

  @override
  String get radioScheduleMinutes => 'Minutes';

  @override
  String get radioScheduleSelectMinutes => 'Select minutes';

  @override
  String radioScheduleLabeledValue(Object label, Object value) {
    return '$label: $value';
  }

  @override
  String get radioScheduleStopCurrentFirst =>
      'Stop the current recording before scheduling a new one.';

  @override
  String get radioScheduleStartTime => 'Start time';

  @override
  String get radioScheduleEndTime => 'End time';

  @override
  String get radioScheduleDialogTitle => 'Schedule recording';

  @override
  String get radioScheduleOpenRequirement =>
      'Scheduled recording continues to work while you navigate to other Sonarpad screens. Sonarpad must remain open; if the app is closed or suspended by the system, starting the recording is not guaranteed.';

  @override
  String radioScheduleStartTimeValue(Object time) {
    return 'Start time: $time';
  }

  @override
  String radioScheduleEndTimeValue(Object time) {
    return 'End time: $time';
  }

  @override
  String get radioScheduleOptionalTitle => 'Optional title';

  @override
  String get radioScheduleTitleHint =>
      'Leave blank to use the radio or TV name';

  @override
  String get radioScheduleAction => 'Schedule';

  @override
  String radioScheduledRecordingRange(Object start, Object end) {
    return 'Scheduled recording: $start - $end.';
  }

  @override
  String get radioScheduledRecordingAlreadyActive =>
      'Scheduled recording not started: another recording is already in progress.';

  @override
  String get radioScheduledRecordingStarted => 'Scheduled recording started.';

  @override
  String radioScheduledRecordingError(Object error) {
    return 'Scheduled recording error: $error';
  }

  @override
  String get radioScheduledRecordingSaved => 'Scheduled recording saved.';

  @override
  String radioScheduledRecordingSaveError(Object error) {
    return 'Error saving scheduled recording: $error';
  }

  @override
  String get radioScheduledRecordingCancelled =>
      'Scheduled recording cancelled.';

  @override
  String radioScheduledRecordingRangeWithTitle(
    Object start,
    Object end,
    Object title,
  ) {
    return 'Scheduled recording: $start - $end. Title: $title.';
  }

  @override
  String get radioScheduleCancelAction => 'Cancel scheduled recording';

  @override
  String get radioLanguageTr => 'Turkish';

  @override
  String get radioCountryOptionTr => 'Turkey';

  @override
  String get radioCommunityLanguageTurkish => 'Turkish';

  @override
  String get simplifiedChineseLanguageName => 'Simplified Chinese';

  @override
  String get chinaCountryName => 'China';

  @override
  String get technicalErrorGeneric => 'Technical error. Please try again.';

  @override
  String get onlineVideoPreparationFailed => 'Unable to prepare the video.';

  @override
  String cinemaTrailerTitle(String title) {
    return 'Trailer: $title';
  }

  @override
  String mediaCutterExportPartProgress(int index, int total) {
    return 'Part $index of $total';
  }

  @override
  String get mediaCutterExportFinalVerification => 'Final verification';

  @override
  String get mediaCutterExportMergeParts => 'Merging parts';

  @override
  String get mediaCutterExportFileCheck => 'File check';

  @override
  String get mediaCutterExportPublishing => 'Publishing';

  @override
  String get mediaCutterExportCompletion => 'Completion';

  @override
  String get mediaCutterAddTrack => 'Add new track';

  @override
  String get mediaCutterChooseAudioTrack => 'Choose audio file';

  @override
  String mediaCutterAddedTrackSelected(String name) {
    return 'Selected audio file: $name';
  }

  @override
  String get mediaCutterOriginalTrackVolume => 'Original track volume';

  @override
  String get mediaCutterNewTrackVolume => 'New track volume';

  @override
  String get mediaCutterLoopNewTrack => 'Loop the new track';

  @override
  String get mediaCutterPreviewNewTrack => 'Listen to preview';

  @override
  String get mediaCutterFinalizeTrack => 'Finalize';

  @override
  String mediaCutterAddedTrackApplied(String name) {
    return 'New track added: $name';
  }

  @override
  String get mediaCutterAddedTrackInvalidAudio =>
      'The selected file does not contain a valid audio track.';

  @override
  String get mediaCutterAddedTrackPreviewPreparing => 'Preparing preview…';

  @override
  String get mediaCutterAddedTrackPreviewFailed =>
      'Unable to create the preview.';

  @override
  String get mediaCutterMixingAddedTrack => 'Mixing the new track';

  @override
  String get podcastImportIntoMediaCutter => 'Import into Cut media file';

  @override
  String get preserveMedia => 'Preserve content';

  @override
  String get preserveMediaSaving => 'Saving content…';

  @override
  String get preserveMediaSaved => 'Content saved in Sonarpad Documents.';

  @override
  String get preserveMediaError => 'Unable to preserve the content.';

  @override
  String get mediaProcessingCompleted => 'Processing completed.';

  @override
  String get saveInSonarpadDocuments => 'Save in Sonarpad Documents';

  @override
  String get mediaCutterProcess => 'Process';

  @override
  String get sonarTubeGoToChannel => 'Go to channel';

  @override
  String get sonarTubeViewComments => 'View comments';

  @override
  String get sonarTubeComments => 'Comments';

  @override
  String get sonarTubeNoComments => 'No comments available.';

  @override
  String get sonarTubeLoadMoreComments => 'Load more comments';

  @override
  String get sonarTubeTranscribeVideo => 'Transcribe video';

  @override
  String get sonarTubeTranscript => 'Transcript';

  @override
  String get sonarTubeNoTranscript =>
      'No transcript is available for this video.';

  @override
  String get sonarTubeCopyTranscript => 'Copy transcript';

  @override
  String get sonarTubeTranscriptCopied => 'Transcript copied to clipboard';

  @override
  String get sonarTubeTranscriptSavedInDocuments =>
      'The transcript has been saved in Documents.';

  @override
  String get copyToClipboard => 'Copy to clipboard';

  @override
  String get textCopiedToClipboard => 'Text copied to clipboard';

  @override
  String get protectDocumentWithPassword => 'Protect with password';

  @override
  String get removeDocumentPasswordProtection => 'Remove password protection';

  @override
  String get documentPassword => 'Password';

  @override
  String get confirmDocumentPassword => 'Confirm password';

  @override
  String get chooseDocumentPassword =>
      'Enter a password and confirm it. The password will be required before opening or sharing this document.';

  @override
  String get enterCurrentDocumentPassword =>
      'Enter the current password to remove protection.';

  @override
  String get documentPasswordRequired => 'Enter a password.';

  @override
  String get documentPasswordsDoNotMatch => 'The passwords do not match.';

  @override
  String get incorrectDocumentPassword => 'Incorrect password.';

  @override
  String get documentPasswordProtectionEnabled =>
      'Password protection enabled.';

  @override
  String get documentPasswordProtectionRemoved =>
      'Password protection removed.';

  @override
  String get documentPasswordRequiredTitle => 'Password required';

  @override
  String get enterDocumentPasswordToShare =>
      'This document is protected. Enter the password to continue sharing.';

  @override
  String get enterDocumentPasswordToOpen =>
      'This document is protected. Enter the password to open it.';

  @override
  String get documentPasswordProtectedStatus => 'Password protected';

  @override
  String get rename => 'Rename';

  @override
  String get renameRecording => 'Rename recording';

  @override
  String get newRecordingName => 'New recording name';

  @override
  String get recordingCannotRenameWhileInProgress =>
      'A recording in progress cannot be renamed.';

  @override
  String get recordingNameAlreadyExists =>
      'A recording with this name already exists.';

  @override
  String get renameDocument => 'Rename document';

  @override
  String get newDocumentName => 'New document name';

  @override
  String get documentNameAlreadyExists =>
      'A document with this name already exists.';

  @override
  String get recordingExitPrompt =>
      'Recording is in progress. Do you want to stop it or continue recording?';

  @override
  String get continueRecording => 'Continue recording';

  @override
  String get settingsShowOnlyMultilingualEdgeVoices =>
      'Show only multilingual voices';

  @override
  String get weatherAirQuality => 'Air quality';

  @override
  String get weatherAirQualityGood => 'Good';

  @override
  String get weatherAirQualityFair => 'Fair';

  @override
  String get weatherAirQualityModerate => 'Moderate';

  @override
  String get weatherAirQualityPoor => 'Poor';

  @override
  String get weatherAirQualityVeryPoor => 'Very poor';

  @override
  String get weatherAirQualityExtremelyPoor => 'Extremely poor';

  @override
  String get sonarpadAudiodescriptionsTitle => 'Sonarpad Audio Descriptions';

  @override
  String get sonarpadAudiodescriptionsAll => 'All Sonarpad audio descriptions';

  @override
  String get sonarpadAudiodescriptionsSearchHint =>
      'Search for a film, series or episode';

  @override
  String get sortBy => 'Sort by';

  @override
  String get sortAlphabetical => 'Alphabetical';

  @override
  String get sortChronological => 'Chronological';

  @override
  String get contentUnavailable => 'Content unavailable.';

  @override
  String get downloadUnavailable => 'Download unavailable.';

  @override
  String get sonarTubeChannelPlaylists => 'Playlists';

  @override
  String get sonarTubeChannelShorts => 'Shorts';

  @override
  String sonarTubeVideoCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count videos',
      one: '1 video',
    );
    return '$_temp0';
  }

  @override
  String get sonarTubeViewDescription => 'View description';

  @override
  String get sonarTubeDescription => 'Description';

  @override
  String get sonarTubeNoDescription =>
      'No description is available for this video.';

  @override
  String get pyannoteTestTitle => 'Mobile pyannote test';

  @override
  String get pyannoteTestInstructions =>
      'This test uses the same pyannote ONNX model as Windows. For the first comparison, use the quick test on the first 2 minutes.';

  @override
  String get pyannoteQuickTest => 'Quick pyannote test: first 2 minutes';

  @override
  String get pyannoteFullTest => 'Full pyannote test: entire file';

  @override
  String get pyannoteShareArtifacts =>
      'Share canonical WAV and mobile JSON result';

  @override
  String get pyannoteInitialStatus =>
      'Choose an audio or video file. For the first comparison, use the quick test.';

  @override
  String get pyannotePreparingQuick =>
      'Preparing quick test on the first 2 minutes...';

  @override
  String get pyannotePreparingFull => 'Preparing full test...';

  @override
  String get pyannoteCompletedStatus =>
      'Mobile test completed. Share WAV and JSON and use the same WAV in the Windows test.';

  @override
  String get pyannoteFilesUnavailable =>
      'The files from the last test are no longer available.';

  @override
  String get pyannoteFailure => 'Pyannote test failed.';

  @override
  String get pyannoteShareText =>
      'Sonarpad: mobile pyannote parity test. Use the attached canonical WAV in the Windows test too.';

  @override
  String get pyannoteShareSubject => 'Sonarpad pyannote test';

  @override
  String get pyannoteBenchmark10Min => 'Pyannote benchmark: first 10 minutes';

  @override
  String get pyannoteBenchmarkPreparing =>
      'Running pyannote benchmark on the first 10 minutes...';

  @override
  String get pyannoteBenchmarkCompleted =>
      'Benchmark completed. Detailed results were recorded in the Sonarpad log.';

  @override
  String get pyannoteCandidateValidation5x10m =>
      'Validate step 2 + 0.35 padding on five 10-minute clips';

  @override
  String get pyannoteCandidateValidationPreparing =>
      'Running pyannote validation on five clips from the film...';

  @override
  String get pyannoteCandidateValidationPassed =>
      'Validation completed: step 2 + 0.35 padding passed the safety criteria. Check the log for details.';

  @override
  String get pyannoteCandidateValidationFailed =>
      'Validation completed: step 2 + 0.35 padding did not pass all safety criteria. Check the log for details.';

  @override
  String get pyannoteXnnpackBenchmark10Min =>
      'CPU vs XNNPACK benchmark: first 10 minutes';

  @override
  String get pyannoteXnnpackBenchmarkPreparing =>
      'Comparing CPU and XNNPACK on the first 10 minutes...';

  @override
  String get pyannoteXnnpackBenchmarkCompleted =>
      'CPU vs XNNPACK benchmark completed. Check the log for parity and speed.';

  @override
  String get audioDescriptionCreateAiTitle => 'Create AI audio description';

  @override
  String get audioDescriptionChooseVideo => 'Choose video';

  @override
  String get audioDescriptionAiService => 'AI service';

  @override
  String get audioDescriptionUseGeminiKey => 'Use Gemini API key';

  @override
  String get audioDescriptionUseSonarpadAi => 'Use Sonarpad AI service';

  @override
  String get audioDescriptionGeminiApiKey => 'Gemini API key';

  @override
  String get audioDescriptionGeminiModel => 'Gemini model';

  @override
  String get audioDescriptionRefreshModels => 'Refresh model list';

  @override
  String get audioDescriptionRefreshingModels => 'Refreshing models...';

  @override
  String get audioDescriptionSonarpadCode => 'Personal Sonarpad AI code';

  @override
  String get audioDescriptionActivateSonarpad =>
      'Activate / verify Sonarpad AI';

  @override
  String get audioDescriptionActivatingSonarpad => 'Activating Sonarpad AI...';

  @override
  String get audioDescriptionServerManagedModel =>
      'Managed by the Sonarpad AI service';

  @override
  String get audioDescriptionLanguage => 'Audio-description language';

  @override
  String get audioDescriptionCustomInstructions =>
      'Instructions for Gemini (optional). For example, focus on the clothing or use simpler language.';

  @override
  String get audioDescriptionDetailLevel => 'Detail level';

  @override
  String get audioDescriptionDetailConcise => 'Concise';

  @override
  String get audioDescriptionDetailNormal => 'Normal';

  @override
  String get audioDescriptionDetailDetailed => 'Detailed';

  @override
  String get audioDescriptionDetailIntensive => 'Intensive';

  @override
  String get audioDescriptionExtendedPauses =>
      'Enable extended pauses when a description does not fit in a silence';

  @override
  String get audioDescriptionRecognizeCharacters =>
      'Try to recognize characters and use their names';

  @override
  String get audioDescriptionMp3Bitrate => 'MP3 bitrate';

  @override
  String get audioDescriptionSourceVolume => 'Movie volume';

  @override
  String get audioDescriptionSourceVolumeHint =>
      'Adjust the movie’s base volume. It is automatically lowered further during audio description.';

  @override
  String get audioDescriptionAudioNormal => 'Normal';

  @override
  String get audioDescriptionMixPreview => 'Listen to a movie and voice sample';

  @override
  String get audioDescriptionMixPreviewPreparing => 'Preparing audio sample';

  @override
  String get audioDescriptionMixPreviewStop => 'Stop audio sample';

  @override
  String get audioDescriptionMixPreviewPhrase =>
      'Audio description test with ducking.';

  @override
  String get audioDescriptionMixPreviewHint =>
      'After adjusting the volume, a short sample starts with a movie excerpt, the selected voice and automatic lowering of the movie audio.';

  @override
  String get audioDescriptionSaveProject =>
      'Also save the project for future editing';

  @override
  String get audioDescriptionCreate => 'Create audio description';

  @override
  String get audioDescriptionVoiceTesting => 'Testing voice...';

  @override
  String get audioDescriptionApiKeyRequired => 'Enter a Gemini API key.';

  @override
  String get audioDescriptionModelsUpdated => 'Gemini model list updated.';

  @override
  String get audioDescriptionModelsError =>
      'Unable to refresh the Gemini model list.';

  @override
  String get audioDescriptionSonarpadCodeRequired =>
      'Enter your personal Sonarpad AI code.';

  @override
  String get audioDescriptionSonarpadActivated =>
      'Sonarpad AI is active on this device.';

  @override
  String get audioDescriptionSonarpadActivationError =>
      'Unable to activate or verify Sonarpad AI.';

  @override
  String get audioDescriptionSonarpadDeviceLimitReached =>
      'The maximum number of devices associated with this Sonarpad AI code has been reached. Remove an already associated device or contact support.';

  @override
  String get audioDescriptionSonarpadBalance => 'Sonarpad AI credit';

  @override
  String get audioDescriptionSonarpadBalanceUnavailable =>
      'Credit unavailable.';

  @override
  String get audioDescriptionSonarpadInsufficientCredit =>
      'Your credit is insufficient. Top up your API key to continue audio describing your content.';

  @override
  String get audioDescriptionEdgeVoiceReady =>
      'The selected Edge voice is available.';

  @override
  String get audioDescriptionChooseVideoFirst => 'Choose a video file first.';

  @override
  String get audioDescriptionStagePreparing => 'Preparing the video...';

  @override
  String get audioDescriptionStageDialogue =>
      'Detecting dialogue with pyannote...';

  @override
  String get audioDescriptionStageVideo => 'Preparing video segments...';

  @override
  String get audioDescriptionStageGemini =>
      'Generating audio descriptions with AI...';

  @override
  String get audioDescriptionStageTts => 'Creating voices...';

  @override
  String get audioDescriptionStageMixing =>
      'Creating the audio-described MP3...';

  @override
  String get audioDescriptionCompleted => 'Audio description completed.';

  @override
  String get audioDescriptionCancelled =>
      'Audio-description creation cancelled.';

  @override
  String get audioDescriptionCancelling => 'Cancelling...';

  @override
  String get audioDescriptionGenerationFailed =>
      'Audio-description creation failed.';

  @override
  String get audioDescriptionGetGeminiKey => 'Get a Gemini API key';

  @override
  String get audioDescriptionKeepCharacterCatalog =>
      'Save and update the character catalog: useful for a series';

  @override
  String get audioDescriptionCharacterCatalogChoose =>
      'Choose a saved character catalog';

  @override
  String get audioDescriptionCharacterCatalogNew => 'New catalog';

  @override
  String get audioDescriptionCharacterCatalogNameTitle => 'Character catalog';

  @override
  String get audioDescriptionCharacterCatalogNamePrompt =>
      'What do you want to call the character catalog?';

  @override
  String get audioDescriptionCharacterCatalogNameError =>
      'Enter a name for the character catalog.';

  @override
  String get audioDescriptionCharacterCatalogSaved =>
      'Character catalog updated.';

  @override
  String get audioDescriptionCharacterCatalogSaveWarning =>
      'Audio description created, but the character catalog could not be saved:';

  @override
  String get audioDescriptionRecognizeScreenText =>
      'Recognize narratively important on-screen text';

  @override
  String get audioDescriptionHighDemandTitle => 'AI service busy';

  @override
  String get audioDescriptionHighDemandMessage =>
      'The AI service is still unavailable after several attempts. Keep waiting and retrying?';

  @override
  String get audioDescriptionContinueWaiting => 'Continue waiting';

  @override
  String get audioDescriptionStopGeneration => 'Stop';

  @override
  String get audioDescriptionQuotaTitle => 'Gemini quota exhausted';

  @override
  String get audioDescriptionQuotaMessage =>
      'The current Gemini model has exhausted its quota. You can choose another model, keep waiting, or stop.';

  @override
  String get audioDescriptionSwitchModel => 'Choose another model';

  @override
  String get audioDescriptionOverlapTitle => 'Final fallback';

  @override
  String get audioDescriptionOverlapMessage =>
      'No generated description fits safely in dialogue-free spaces. Do you want to use the final fallback that may place narration over dialogue? This is never enabled automatically.';

  @override
  String get audioDescriptionAllowOverlap => 'Use final fallback';

  @override
  String get audioDescriptionResumeTitle =>
      'Previous audio-description work found';

  @override
  String get audioDescriptionResumeMessage =>
      'Sonarpad found a compatible checkpoint. Resume from the last completed chunk or restart from the beginning?';

  @override
  String get audioDescriptionResume => 'Resume';

  @override
  String get audioDescriptionRestart => 'Restart';

  @override
  String get audioDescriptionStageBriefRetry =>
      'Retrying the analysis with brief descriptions...';

  @override
  String get audioDescriptionBriefRetryTitle => 'Retry with brief descriptions';

  @override
  String get audioDescriptionBriefRetryMessage =>
      'No generated description fits safely in the dialogue-free spaces. Before allowing narration over dialogue, retry the analysis once with very brief descriptions?';

  @override
  String get audioDescriptionRetryBrief => 'Retry in Brief mode';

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
      'Are you sure you want to cancel audio description creation?';

  @override
  String get audioDescriptionEditProject => 'Edit existing project';

  @override
  String get audioDescriptionFindProject => 'Search Sonarpad Documents';

  @override
  String get audioDescriptionBrowseProject => 'Browse…';

  @override
  String get audioDescriptionNoSavedProjects =>
      'No projects found in Sonarpad Documents.';

  @override
  String get audioDescriptionContinueAi => 'Continue AI audio description';

  @override
  String get audioDescriptionNoCheckpoint =>
      'No interrupted audio description found for this video. Select the original video used previously.';

  @override
  String get sonarTubeSaveFormatPrompt => 'Choose save format';

  @override
  String get sonarTubeSaveAsMp4 => 'Save as MP4';

  @override
  String get sonarTubeSaveAsMp3 => 'Save as MP3';

  @override
  String get developerReportText => 'Report details';

  @override
  String get audioDescriptionCreateVideoOutput =>
      'Save the audio description in the video';

  @override
  String get audioDescriptionLoadCharacterCatalog => 'Load character catalog';

  @override
  String get audioDescriptionImportCharacterCatalog =>
      'Import catalog from file';

  @override
  String get audioDescriptionCharacterCatalogLoaded =>
      'Character catalog loaded.';

  @override
  String get audioDescriptionCreateWithAi => 'Create audio description with AI';

  @override
  String get settingsHomeCustomization => 'Customize home screen';

  @override
  String get settingsHomeCustomizationHint =>
      'Choose which items to show and, when categories are off, their order.';

  @override
  String get homeCategories => 'Categories';

  @override
  String get homeCategoriesHint => 'Group home screen items into categories.';

  @override
  String get homeVisibleItems => 'Visible items';

  @override
  String get homeReorderItems => 'Reorder items';

  @override
  String get homeResetDefaults => 'Restore defaults';

  @override
  String get homeResetDefaultsConfirmTitle => 'Restore the home screen?';

  @override
  String get homeResetDefaultsConfirmMessage =>
      'All available features will be shown again, categories will be enabled, and custom orders will be cleared.';

  @override
  String get homeResetDefaultsDone => 'Home screen restored to defaults.';

  @override
  String get homeReorderTitle => 'Reorder home screen';

  @override
  String get homeMoveItem => 'Move item';

  @override
  String get homeDigitalLibrary => 'Digital library';

  @override
  String get homeTv => 'TV';

  @override
  String get homeRaiPlay => 'RaiPlay';

  @override
  String get homeLa7Play => 'LA7 Play';

  @override
  String get homeRaiPlaySound => 'RaiPlay Sound';

  @override
  String get homeOpeningHours => 'Opening hours';

  @override
  String get homeDirectory => 'Find places and businesses';

  @override
  String get treccaniTitle => 'Treccani Encyclopedia';

  @override
  String get treccaniSearchLabel => 'Search the Treccani Encyclopedia';

  @override
  String get treccaniNoResults => 'No Treccani entries found';

  @override
  String get treccaniWholeEntry => 'Entire entry';

  @override
  String get joinMediaTitle => 'Join media files';

  @override
  String get joinMediaDescription =>
      'Add two or more audio or video files, choose their order and output format, and join them into one file.';

  @override
  String get joinMediaAddFiles => 'Add media files';

  @override
  String get joinMediaLoadingFiles => 'Checking selected files…';

  @override
  String get joinMediaFilesTitle => 'Files to join';

  @override
  String get joinMediaNoFiles => 'No files added yet.';

  @override
  String get joinMediaVideoLabel => 'Video';

  @override
  String get joinMediaAudioLabel => 'Audio';

  @override
  String get joinMediaActionsHint =>
      'Available actions: Move up, Move down, Remove.';

  @override
  String get joinMediaRemove => 'Remove';

  @override
  String get joinMediaOutputMp4 =>
      'Output format: MP4. Audio-only items use a black video track; silent videos receive a silent audio track.';

  @override
  String get joinMediaOutputMp3 => 'Output format: MP3.';

  @override
  String get joinMediaJoin => 'Join';

  @override
  String get joinMediaFileSkipped =>
      'A file was skipped because it is inaccessible or contains no usable audio or video.';

  @override
  String get joinMediaFilesAdded => 'Media files added.';

  @override
  String get joinMediaRemoved => 'Item removed.';

  @override
  String get joinMediaNeedTwoFiles => 'Add at least two files to join.';

  @override
  String get joinMediaProcessing => 'Joining media';

  @override
  String get joinMediaCancelled => 'Media join cancelled.';

  @override
  String get joinMediaFailed => 'The media files could not be joined.';

  @override
  String get joinMediaPreparing => 'Preparing';

  @override
  String get joinMediaNormalizing => 'Preparing file';

  @override
  String get joinMediaMerging => 'Joining files';

  @override
  String get joinMediaVerifying => 'Final verification';

  @override
  String get joinMediaCompleting => 'Completing';

  @override
  String get joinMediaCompleted =>
      'Media join completed. Choose where to save the file.';

  @override
  String get joinMediaFormat => 'Join format';

  @override
  String get joinMediaChooseFormat => 'Choose join format';

  @override
  String get joinMediaAudioFormatHint =>
      'With audio-only files you can choose MP3, M4A, WAV, FLAC, OGG, OPUS, AAC, WMA, or AIFF. Default: MP3.';

  @override
  String get joinMediaVideoFormatHint =>
      'With video or mixed files you can choose MP4, MKV, MOV, AVI, WMV, MPEG/MPG, FLV, 3GP, or TS. Default: MP4.';

  @override
  String get joinMediaCancelConfirmTitle => 'Cancel the join?';

  @override
  String get joinMediaCancelConfirmMessage =>
      'Are you sure you want to cancel? The running FFmpeg process will be stopped.';

  @override
  String get joinMediaKeepWorking => 'Continue';

  @override
  String get joinMediaConfirmCancel => 'Cancel join';

  @override
  String get joinMediaCancelling => 'Cancelling…';

  @override
  String get selectDocuments => 'Select documents';

  @override
  String get deleteSelectedDocumentsConfirmation =>
      'Permanently delete the selected documents?';

  @override
  String documentsRemovedCount(int count) {
    return 'Documents deleted: $count.';
  }

  @override
  String get streamReconnecting => 'Reconnecting…';

  @override
  String get streamPlaybackRetryMessage =>
      'The channel did not start. Select Retry to refresh the stream address.';

  @override
  String get settingsMediaSpeedControl => 'Enable media playback speed control';

  @override
  String get settingsMediaSpeedControlHint =>
      'Show the speed control for Sonartube, podcasts and other recorded content. Live streams are excluded.';

  @override
  String get settingsPreferRaiAudioDescription =>
      'Prefer audio description when available';

  @override
  String get settingsPreferRaiAudioDescriptionHint =>
      'On Rai channels, automatically use the audio-described track when available. Turn this off to prefer the normal Italian audio.';

  @override
  String get mediaPlaybackSpeed => 'Playback speed';

  @override
  String get mediaPlaybackSpeedNormal => 'Normal';

  @override
  String get mediaPlaybackSpeedUnavailable =>
      'This speed is not supported for this content. The previous speed has been restored.';

  @override
  String get mediaPlaybackSpeedRecoveryFailed =>
      'The playback speed could not be restored. Reopen the content to try again.';

  @override
  String mediaPlaybackSpeedChanged(String speed) {
    return 'Playback speed: $speed';
  }

  @override
  String get routeServiceInvalidAddress => 'Invalid address';

  @override
  String routeServiceGeocodingNetworkError(int statusCode) {
    return 'Geocoding network error: HTTP $statusCode';
  }

  @override
  String routeServiceNetworkError(int statusCode) {
    return 'Route network error: HTTP $statusCode';
  }

  @override
  String get routeServiceServerError => 'Server error';

  @override
  String get routeServiceCalculationError =>
      'Route calculation error from server';

  @override
  String get routeServiceUnauthorized =>
      'Unauthorized client. Update Sonarpad or check the app configuration.';

  @override
  String get routeServiceStartNotFound => 'Starting address not found';

  @override
  String get routeServiceDestinationNotFound => 'Destination address not found';

  @override
  String get radioLanguageRo => 'Romanian';

  @override
  String get radioCountryOptionRo => 'Romania';

  @override
  String get sonarTubeServiceError => 'SonarTube error';

  @override
  String get sonarTubeServiceInvalidResponse => 'Invalid SonarTube response.';

  @override
  String get sonarTubeServiceInnerTubeError => 'InnerTube API error.';

  @override
  String get sonarTubeServiceInvalidInnerTubeResponse =>
      'Invalid InnerTube response.';

  @override
  String get sonarTubeServiceNoStream => 'No playable stream is available.';

  @override
  String get sonarTubeServiceOnlyVideo => 'Only a video can be resolved.';

  @override
  String get sonarTubeServiceNotCollection =>
      'A video is not a SonarTube collection.';

  @override
  String get listTimestampToday => 'today';

  @override
  String get listTimestampYesterday => 'yesterday';

  @override
  String get listTimestampDayBeforeYesterday => 'day before yesterday';

  @override
  String get listTimestampTomorrow => 'tomorrow';

  @override
  String get listTimestampDayAfterTomorrow => 'day after tomorrow';

  @override
  String get articleTitleNotFound => 'Title not found';

  @override
  String get articleUnknownTitle => 'Unknown title';

  @override
  String get articleAuthorPrefix => 'By';

  @override
  String get audioDescriptionProjectEditorTitle =>
      'Edit audio description project';

  @override
  String get audioDescriptionProjectOpen => 'Open audio description project';

  @override
  String get audioDescriptionProjectLabel => 'Project';

  @override
  String get audioDescriptionProjectChooseSource => 'Choose original video';

  @override
  String get audioDescriptionProjectSource => 'Original video';

  @override
  String get audioDescriptionProjectDescription => 'Description';

  @override
  String get audioDescriptionProjectDescriptionText => 'Description text';

  @override
  String get audioDescriptionProjectPreviewDescription => 'Preview description';

  @override
  String get audioDescriptionProjectApplyText => 'Apply text';

  @override
  String get audioDescriptionProjectDeleteDescription => 'Delete description';

  @override
  String get audioDescriptionProjectDeleteConfirmation =>
      'Delete the selected description from the project?';

  @override
  String get audioDescriptionProjectCannotDeleteLast =>
      'The only description in the project cannot be deleted.';

  @override
  String get audioDescriptionProjectApplyVoice => 'Apply voice to project';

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
  String get audioDescriptionProjectReexportMp3 => 'Re-export MP3';

  @override
  String get audioDescriptionProjectExportSrt => 'Export as SRT';

  @override
  String get audioDescriptionProjectExportVtt => 'Export as VTT';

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
  String get audioDescriptionProjectWorking => 'Processing project…';

  @override
  String get audioDescriptionProjectExported => 'Project exported.';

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
  String get audioDescriptionProjectShare => 'Share';

  @override
  String get audioDescriptionProjectSaveDocuments =>
      'Save in Sonarpad Documents';

  @override
  String get audioDescriptionProjectSavedDocuments =>
      'Files saved in Sonarpad Documents.';

  @override
  String get audioDescriptionProjectCancel => 'Cancel';

  @override
  String get audioDescriptionProjectChooseFromFiles =>
      'Choose video from Files';

  @override
  String get audioDescriptionProjectImportFromPhotos =>
      'Import video from Photos';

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
      'This article is reserved for subscribers.';

  @override
  String wikipediaSearchHttpError(int statusCode) {
    return 'Wikipedia error: $statusCode';
  }

  @override
  String wikipediaImportHttpError(int statusCode) {
    return 'Wikipedia import error: $statusCode';
  }

  @override
  String gutenbergSearchHttpError(int statusCode) {
    return 'Gutenberg error $statusCode';
  }

  @override
  String gutenbergDownloadHttpError(int statusCode) {
    return 'Download error $statusCode';
  }

  @override
  String gutenbergEpubDownloadHttpError(int statusCode) {
    return 'EPUB download error $statusCode';
  }

  @override
  String get gutenbergInvalidBookId => 'Invalid Gutenberg ID.';

  @override
  String get gutenbergDownloadTimeout =>
      'The Gutenberg download is taking too long. Try again shortly or choose another format.';

  @override
  String get gutenbergUnreadableArchive =>
      'The Gutenberg ZIP archive contains no readable text file.';

  @override
  String get gutenbergUntitledBook => 'Untitled';

  @override
  String get gutenbergUnknownAuthor => 'Unknown author';

  @override
  String get podcastCategoryAll => 'All categories';

  @override
  String get podcastCategoryArts => 'Arts';

  @override
  String get podcastCategoryBusiness => 'Business';

  @override
  String get podcastCategoryComedy => 'Comedy';

  @override
  String get podcastCategoryEducation => 'Education';

  @override
  String get podcastCategoryFiction => 'Fiction';

  @override
  String get podcastCategoryGovernment => 'Government';

  @override
  String get podcastCategoryHealthAndFitness => 'Health & Fitness';

  @override
  String get podcastCategoryHistory => 'History';

  @override
  String get podcastCategoryKidsAndFamily => 'Kids & Family';

  @override
  String get podcastCategoryLeisure => 'Leisure';

  @override
  String get podcastCategoryMusic => 'Music';

  @override
  String get podcastCategoryNews => 'News';

  @override
  String get podcastCategoryReligionAndSpirituality =>
      'Religion & Spirituality';

  @override
  String get podcastCategoryScience => 'Science';

  @override
  String get podcastCategorySocietyAndCulture => 'Society & Culture';

  @override
  String get podcastCategorySports => 'Sports';

  @override
  String get podcastCategoryTechnology => 'Technology';

  @override
  String get podcastCategoryTrueCrime => 'True Crime';

  @override
  String get podcastCategoryTvAndFilm => 'TV & Film';

  @override
  String get podcastCategoryBooks => 'Books';

  @override
  String get podcastCategoryDesign => 'Design';

  @override
  String get podcastCategoryFashionAndBeauty => 'Fashion & Beauty';

  @override
  String get podcastCategoryFood => 'Food';

  @override
  String get podcastCategoryPerformingArts => 'Performing Arts';

  @override
  String get podcastCategoryVisualArts => 'Visual Arts';

  @override
  String get podcastCategoryCareers => 'Careers';

  @override
  String get podcastCategoryEntrepreneurship => 'Entrepreneurship';

  @override
  String get podcastCategoryInvesting => 'Investing';

  @override
  String get podcastCategoryManagement => 'Management';

  @override
  String get podcastCategoryMarketing => 'Marketing';

  @override
  String get podcastCategoryNonProfit => 'Non-Profit';

  @override
  String get podcastCategoryComedyInterviews => 'Comedy Interviews';

  @override
  String get podcastCategoryImprov => 'Improv';

  @override
  String get podcastCategoryStandUp => 'Stand-Up';

  @override
  String get podcastCategoryCourses => 'Courses';

  @override
  String get podcastCategoryHowTo => 'How To';

  @override
  String get podcastCategoryLanguageLearning => 'Language Learning';

  @override
  String get podcastCategorySelfImprovement => 'Self-Improvement';

  @override
  String get podcastCategoryComedyFiction => 'Comedy Fiction';

  @override
  String get podcastCategoryDrama => 'Drama';

  @override
  String get podcastCategoryScienceFiction => 'Science Fiction';

  @override
  String get podcastCategoryAlternativeHealth => 'Alternative Health';

  @override
  String get podcastCategoryFitness => 'Fitness';

  @override
  String get podcastCategoryMedicine => 'Medicine';

  @override
  String get podcastCategoryMentalHealth => 'Mental Health';

  @override
  String get podcastCategoryNutrition => 'Nutrition';

  @override
  String get podcastCategorySexuality => 'Sexuality';

  @override
  String get podcastCategoryEducationForKids => 'Education for Kids';

  @override
  String get podcastCategoryParenting => 'Parenting';

  @override
  String get podcastCategoryPetsAndAnimals => 'Pets & Animals';

  @override
  String get podcastCategoryStoriesForKids => 'Stories for Kids';

  @override
  String get podcastCategoryAnimationAndManga => 'Animation & Manga';

  @override
  String get podcastCategoryAutomotive => 'Automotive';

  @override
  String get podcastCategoryAviation => 'Aviation';

  @override
  String get podcastCategoryCrafts => 'Crafts';

  @override
  String get podcastCategoryGames => 'Games';

  @override
  String get podcastCategoryHobbies => 'Hobbies';

  @override
  String get podcastCategoryHomeAndGarden => 'Home & Garden';

  @override
  String get podcastCategoryVideoGames => 'Video Games';

  @override
  String get podcastCategoryMusicCommentary => 'Music Commentary';

  @override
  String get podcastCategoryMusicHistory => 'Music History';

  @override
  String get podcastCategoryMusicInterviews => 'Music Interviews';

  @override
  String get podcastCategoryBusinessNews => 'Business News';

  @override
  String get podcastCategoryDailyNews => 'Daily News';

  @override
  String get podcastCategoryEntertainmentNews => 'Entertainment News';

  @override
  String get podcastCategoryNewsCommentary => 'News Commentary';

  @override
  String get podcastCategoryPolitics => 'Politics';

  @override
  String get podcastCategorySportsNews => 'Sports News';

  @override
  String get podcastCategoryTechNews => 'Tech News';

  @override
  String get podcastCategoryBuddhism => 'Buddhism';

  @override
  String get podcastCategoryChristianity => 'Christianity';

  @override
  String get podcastCategoryHinduism => 'Hinduism';

  @override
  String get podcastCategoryIslam => 'Islam';

  @override
  String get podcastCategoryJudaism => 'Judaism';

  @override
  String get podcastCategoryReligion => 'Religion';

  @override
  String get podcastCategorySpirituality => 'Spirituality';

  @override
  String get podcastCategoryAstronomy => 'Astronomy';

  @override
  String get podcastCategoryChemistry => 'Chemistry';

  @override
  String get podcastCategoryEarthSciences => 'Earth Sciences';

  @override
  String get podcastCategoryLifeSciences => 'Life Sciences';

  @override
  String get podcastCategoryMathematics => 'Mathematics';

  @override
  String get podcastCategoryNaturalSciences => 'Natural Sciences';

  @override
  String get podcastCategoryNature => 'Nature';

  @override
  String get podcastCategoryPhysics => 'Physics';

  @override
  String get podcastCategorySocialSciences => 'Social Sciences';

  @override
  String get podcastCategoryDocumentary => 'Documentary';

  @override
  String get podcastCategoryPersonalJournals => 'Personal Journals';

  @override
  String get podcastCategoryPhilosophy => 'Philosophy';

  @override
  String get podcastCategoryPlacesAndTravel => 'Places & Travel';

  @override
  String get podcastCategoryRelationships => 'Relationships';

  @override
  String get podcastCategoryBaseball => 'Baseball';

  @override
  String get podcastCategoryBasketball => 'Basketball';

  @override
  String get podcastCategoryCricket => 'Cricket';

  @override
  String get podcastCategoryFantasySports => 'Fantasy Sports';

  @override
  String get podcastCategoryFootball => 'Football';

  @override
  String get podcastCategoryGolf => 'Golf';

  @override
  String get podcastCategoryHockey => 'Hockey';

  @override
  String get podcastCategoryRugby => 'Rugby';

  @override
  String get podcastCategoryRunning => 'Running';

  @override
  String get podcastCategorySoccer => 'Soccer';

  @override
  String get podcastCategorySwimming => 'Swimming';

  @override
  String get podcastCategoryTennis => 'Tennis';

  @override
  String get podcastCategoryVolleyball => 'Volleyball';

  @override
  String get podcastCategoryWilderness => 'Wilderness';

  @override
  String get podcastCategoryWrestling => 'Wrestling';

  @override
  String get podcastCategoryAfterShows => 'After Shows';

  @override
  String get podcastCategoryFilmHistory => 'Film History';

  @override
  String get podcastCategoryFilmInterviews => 'Film Interviews';

  @override
  String get podcastCategoryFilmReviews => 'Film Reviews';

  @override
  String get podcastCategoryTvReviews => 'TV Reviews';

  @override
  String get weatherConditionClearSky => 'Clear sky';

  @override
  String get weatherConditionMainlyClear => 'Mainly clear';

  @override
  String get weatherConditionPartlyCloudy => 'Partly cloudy';

  @override
  String get weatherConditionOvercast => 'Overcast';

  @override
  String get weatherConditionFog => 'Fog';

  @override
  String get weatherConditionRimeFog => 'Depositing rime fog';

  @override
  String get weatherConditionLightDrizzle => 'Light drizzle';

  @override
  String get weatherConditionModerateDrizzle => 'Moderate drizzle';

  @override
  String get weatherConditionDenseDrizzle => 'Dense drizzle';

  @override
  String get weatherConditionLightFreezingDrizzle => 'Light freezing drizzle';

  @override
  String get weatherConditionDenseFreezingDrizzle => 'Dense freezing drizzle';

  @override
  String get weatherConditionLightRain => 'Slight rain';

  @override
  String get weatherConditionModerateRain => 'Moderate rain';

  @override
  String get weatherConditionHeavyRain => 'Heavy rain';

  @override
  String get weatherConditionLightFreezingRain => 'Light freezing rain';

  @override
  String get weatherConditionHeavyFreezingRain => 'Heavy freezing rain';

  @override
  String get weatherConditionLightSnowfall => 'Slight snow fall';

  @override
  String get weatherConditionModerateSnowfall => 'Moderate snow fall';

  @override
  String get weatherConditionHeavySnowfall => 'Heavy snow fall';

  @override
  String get weatherConditionSnowGrains => 'Snow grains';

  @override
  String get weatherConditionLightRainShowers => 'Slight rain showers';

  @override
  String get weatherConditionModerateRainShowers => 'Moderate rain showers';

  @override
  String get weatherConditionViolentRainShowers => 'Violent rain showers';

  @override
  String get weatherConditionLightSnowShowers => 'Slight snow showers';

  @override
  String get weatherConditionHeavySnowShowers => 'Heavy snow showers';

  @override
  String get weatherConditionThunderstorm => 'Thunderstorm';

  @override
  String get weatherConditionThunderstormLightHail =>
      'Thunderstorm with slight hail';

  @override
  String get weatherConditionThunderstormHeavyHail =>
      'Thunderstorm with heavy hail';

  @override
  String get documentsImportFromFiles => 'Import from Files';

  @override
  String get sonarTubeOpenUrl => 'Open URL';

  @override
  String get sonarTubeUrlPrompt => 'Paste a YouTube video URL';

  @override
  String get sonarMusicAll => 'All';

  @override
  String get sonarMusicSong => 'Songs';

  @override
  String get sonarMusicVideo => 'Music videos';

  @override
  String get sonarMusicAlbum => 'Albums';

  @override
  String get sonarMusicAllAlbums => 'All albums';

  @override
  String get sonarMusicArtist => 'Artists';

  @override
  String get sonarMusicPlaylist => 'Playlists';

  @override
  String get sonarMusicFavorites => 'Favorites';

  @override
  String get sonarMusicRecent => 'Recently played';

  @override
  String get sonarMusicOpen => 'Open URL';

  @override
  String get sonarMusicLoad => 'Load more';

  @override
  String get sonarMusicArtistOpen => 'Go to artist';

  @override
  String get sonarMusicAlbumOpen => 'Go to album';

  @override
  String get sonarMusicPlayAll => 'Play all';

  @override
  String get sonarMusicShare => 'Share';

  @override
  String get sonarMusicAdd => 'Add to favorites';

  @override
  String get sonarMusicRemove => 'Remove favorite';

  @override
  String get sonarMusicEmpty => 'No results';

  @override
  String get sonarMusicInvalid => 'Cannot open this item';

  @override
  String get sonarMusicDescription => 'Description';

  @override
  String get sonarMusicShuffle => 'Shuffle';

  @override
  String get sonarMusicSave => 'Save media';

  @override
  String get sonarMusicSuggest => 'Suggestions';

  @override
  String get sonarMusicSearchHint => 'Song, artist or album';

  @override
  String get catalogUntitled => 'Untitled';

  @override
  String get catalogUnknownAuthor => 'Unknown author';

  @override
  String get librivoxChapterFallback => 'Chapter';

  @override
  String get internetArchiveAudioFallback => 'Audio';

  @override
  String librivoxHttpError(int statusCode) {
    return 'LibriVox error $statusCode';
  }

  @override
  String get librivoxBookNotFound => 'Audiobook not found.';

  @override
  String internetArchiveHttpError(int statusCode) {
    return 'Internet Archive $statusCode';
  }

  @override
  String poetryDbHttpError(int statusCode) {
    return 'PoetryDB error $statusCode';
  }

  @override
  String get cloudFilePickerLoading => 'Loading file';

  @override
  String get cloudFilePickerPreparing => 'Preparing cloud file…';

  @override
  String get cloudFilePickerUnknownSize => 'Loading…';

  @override
  String get cloudFilePickerCancelling => 'Cancelling…';

  @override
  String get audioPlaybackNotificationChannelName => 'Audio playback';

  @override
  String get documentExportFallbackName => 'Document';

  @override
  String get documentExportAudiobookSuffix => 'audiobook';

  @override
  String get convertMediaWavFloat32 => '32-bit float';

  @override
  String get cloudFilePickerCopying => 'Copying the file into Sonarpad';

  @override
  String get audioDescriptionNonverbalVocals =>
      'Allow descriptions during nonverbal vocal sounds';

  @override
  String get importVideoFromGallery => 'Choose from gallery';

  @override
  String get sharedVideoOpen => 'Open video';

  @override
  String get videoTypeUnavailable => 'This type of video cannot be opened.';

  @override
  String get developerReportEmailOptional => 'Email (optional, for a reply)';

  @override
  String get developerReportEmailInvalid =>
      'Enter a valid email address or leave the field empty.';

  @override
  String get convertMediaDestination => 'Converted file destination';

  @override
  String get exportAskEveryTime => 'Ask every time';

  @override
  String get selectAudioTrack => 'Select audio track';

  @override
  String get radioSearchSongWithSonarMusic =>
      'Search for this song with SonarMusic';

  @override
  String get radioRecognizeSong => 'Recognize song';

  @override
  String get radioSongListening => 'Recognizing song…';

  @override
  String get radioSongNoMatch => 'Song not recognized.';

  @override
  String get radioSongFailed => 'Couldn’t recognize the song. Try again.';

  @override
  String get castToDevice => 'Cast to a device';

  @override
  String get castAirPlay => 'Choose an AirPlay device';

  @override
  String get castFormatRejected => 'This device does not support this format.';

  @override
  String get castNoDevices =>
      'No devices found. Check that both devices use the same Wi-Fi network and try again.';

  @override
  String get castFailure =>
      'Casting failed or the connection was lost. You can resume on this device.';

  @override
  String get castResumeHere => 'Resume on this device';

  @override
  String get settingsShowCast =>
      'Show «Cast to a device» in compatible players';

  @override
  String get castStop => 'Stop casting';

  @override
  String get settingsHideCalendarSaints => 'Hide saints in the calendar';

  @override
  String get markdownFormat => 'Markdown (.md)';

  @override
  String get htmlFormat => 'HTML (.html)';

  @override
  String get recordingNotAdvancing =>
      'The recording is not receiving new data. Check your connection and restart it if needed.';

  @override
  String get sonarTubeChannelCourses => 'Courses';

  @override
  String get sonarTubeChannelPodcasts => 'Podcasts';

  @override
  String get favoriteVideosLatest => 'Latest videos';

  @override
  String get favoriteVideosTitle => 'Latest videos from favorites';

  @override
  String get favoriteVideosPartial =>
      'Some channels could not be loaded. Videos from the other channels are shown.';

  @override
  String get favoritesSortAlphabetically => 'Sort alphabetically';

  @override
  String get saveMediaContent => 'Save content';

  @override
  String get saveMp4WithAudiodescription => 'MP4 with audio description';

  @override
  String get audioDescriptionProjectSegment => 'Segment to reanalyze';

  @override
  String get audioDescriptionProjectReanalyze => 'Reanalyze segment';

  @override
  String get audioDescriptionProjectReanalyzeConfirm =>
      'Reanalyze the selected segment? Updated texts will replace matching descriptions while preserving saved timings. New descriptions will only be added in available gaps. The audio-described file will need to be exported again.';

  @override
  String get convertMediaDocumentAudiobookHint =>
      'To turn a document into an audiobook, go to Documents → Import from Files. After importing it, choose Export document → MP3 audiobook (.mp3).';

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
      'RaiPlay did not return a playable address after several attempts. The content may be temporarily unavailable. Please try again later.';

  @override
  String get concertsTicketOneLogin => 'Sign in with your TicketOne account';

  @override
  String get concertsTicketOneRegister => 'Create a new TicketOne account';

  @override
  String get savePdfWithoutPassword => 'Save PDF without password';

  @override
  String get pdfUnprotectedCopyDescription =>
      'Save a copy of the PDF without a password, preserving its layout and contents. The original PDF remains unchanged.';

  @override
  String get onlineDictionaryTitle => 'Online Dictionary';

  @override
  String get onlineDictionaryWord => 'Word:';

  @override
  String get onlineDictionaryLanguage => 'Dictionary language:';

  @override
  String get onlineDictionaryDefinitions => 'Definitions';

  @override
  String get onlineDictionarySynonyms => 'Synonyms';

  @override
  String get onlineDictionaryNotFound => 'Word not found.';

  @override
  String get onlineDictionaryLimited => 'Result too large. Refine the search.';

  @override
  String get onlineDictionaryTranslation => 'Dictionary Translation Language:';

  @override
  String get onlineDictionaryNone => 'None';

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
  String get podcastRecorderTitle => 'Record podcast';

  @override
  String get podcastRecorderHint =>
      'Record the microphone only. Optional background music is added afterwards. Volume levels apply to the entire recording. Use headphones to avoid recording screen reader speech from the speakers. Enable background recording to switch apps or lock the screen; otherwise recording pauses. Stereo depends on the microphone and device.';

  @override
  String get podcastRecorderMicVolume => 'Microphone volume';

  @override
  String get podcastRecorderMusicVolume => 'Background music volume';

  @override
  String get podcastRecorderListenToMusic =>
      'Listen to the background music while recording. Use headphones to keep the microphone from picking up the background music.';

  @override
  String get podcastRecorderChooseMusic => 'Choose background music (optional)';

  @override
  String get podcastRecorderRemoveMusic => 'Remove background music';

  @override
  String get podcastRecorderReady =>
      'Recording ready. Adjust volumes, listen and save.';

  @override
  String get podcastRecorderRecovered =>
      'Previous recording recovered. You can listen and save it.';

  @override
  String get podcastRecorderPermission =>
      'Allow microphone access in your device settings to record.';

  @override
  String get podcastRecorderLeave =>
      'Leave this screen? Recording will stop and be kept for your next visit.';

  @override
  String get podcastRecorderDiscard =>
      'Delete this recording? Any copy already saved in Documents will remain available.';

  @override
  String get podcastRecorderChooseIntro => 'Choose intro (optional)';

  @override
  String get podcastRecorderChooseOutro => 'Choose outro (optional)';

  @override
  String get podcastRecorderRemoveIntro => 'Remove intro';

  @override
  String get podcastRecorderRemoveOutro => 'Remove outro';

  @override
  String get dutch => 'Dutch';

  @override
  String get newsTranslateToInterface => 'Translate into English';

  @override
  String get newsTranslationCompleted => 'Translation completed';

  @override
  String get newsTranslating => 'Translating';

  @override
  String get newsShowOriginal => 'Show original article';

  @override
  String get newsTranslationFailed =>
      'Translation failed. Please retry; the original article is still available.';

  @override
  String get newsTranslationPartial =>
      'Partial translation: an error occurred. Only the parts already translated are shown. You can return to the original article.';

  @override
  String get translateDocument => 'Translate document';

  @override
  String get translationTargetLanguage => 'Target language';

  @override
  String get startTranslation => 'Start translation';

  @override
  String get documentTranslatedSuffix => 'translated';

  @override
  String get documentTranslationPartial =>
      'Partial translation: an error interrupted translation. The new document contains the parts already translated. The original is unchanged.';

  @override
  String get documentTranslationTextOnly =>
      'The translation will be saved as a new text document (.txt), without the original layout.';

  @override
  String get translatorTitle => 'Translator';

  @override
  String get translationSourceLanguage => 'Source language';

  @override
  String get translationDetectLanguage => 'Detect automatically';

  @override
  String get translationInputText => 'Text to translate';

  @override
  String get translationChooseFile => 'Choose file';

  @override
  String get translationResult => 'Translation result';

  @override
  String get translationTranslatedText => 'Translated text';

  @override
  String get translationOriginalText => 'Original text';

  @override
  String get translationSave => 'Save translation';

  @override
  String get translationLibraryDocuments => 'Documents · Sonarpad';

  @override
  String get sonarTubeChooseTranscriptLanguage =>
      'Choose transcription language';

  @override
  String get sonarTubeAutomaticCaptions => 'Automatically generated subtitles';

  @override
  String get mediaCutterSaveScope => 'What to save';

  @override
  String get mediaCutterSaveAll => 'Save the entire file';

  @override
  String mediaCutterSaveOnlyPart(int part) {
    return 'Save only part $part';
  }

  @override
  String get mediaCutterExportVideo => 'Export audio as video';

  @override
  String get mediaCutterAudioOnly => 'Audio only';

  @override
  String get mediaCutterBlackVideo => 'Video with black image';

  @override
  String get mediaCutterImageVideo => 'Video with selected image';

  @override
  String get mediaCutterChooseImage => 'Choose image';

  @override
  String get mediaCutterGoToTime => 'Go to time…';

  @override
  String get mediaCutterTimeHint => 'Seconds, mm:ss or hh:mm:ss';

  @override
  String get mediaCutterInvalidTime =>
      'Enter a valid time within the file duration.';

  @override
  String get mediaCutterClearMarkers => 'Clear markers';

  @override
  String get mediaCutterMarkersCleared =>
      'Markers cleared. Applied cuts are preserved.';

  @override
  String get mediaCutterInsertMedia => 'Insert another file…';

  @override
  String get mediaCutterInsertBefore => 'Insert before…';

  @override
  String get mediaCutterAtEnd => 'At the end';

  @override
  String get mediaCutterMediaInserted =>
      'File inserted. Existing cuts and effects are preserved.';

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
      'SonarPad couldn’t finish saving the sync data on this device. Please try again.';

  @override
  String get cloudSyncFailed =>
      'Sync failed. Local data is preserved. Check your connection and retry. If this device was revoked, disconnect it and connect again.';

  @override
  String get cloudSyncBadCode =>
      'Invalid or expired code. Generate a new code on the other device.';

  @override
  String get cloudSyncCollections => 'Favorites and collections';

  @override
  String get cloudSyncPreferences => 'Module preferences';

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
  String get clearFavorites => 'Clear favorites';

  @override
  String get confirmClearFavorites =>
      'Are you sure you want to remove all favorites in this section?';

  @override
  String get clearPodcastSubscriptions => 'Remove all subscriptions';

  @override
  String get confirmClearPodcastSubscriptions =>
      'Are you sure you want to remove all podcast subscriptions? Downloaded files will not be deleted.';

  @override
  String get podcastRecorderChannels => 'Recording channels';

  @override
  String get podcastRecorderMono => 'Mono';

  @override
  String get podcastRecorderStereo => 'Stereo';

  @override
  String get podcastRecorderBackground => 'Keep recording in the background';

  @override
  String get alphabeticalSortCompleted => 'Alphabetical sorting completed.';

  @override
  String get weatherDailySituation => 'Daily forecast';

  @override
  String get podcastBookmarks => 'Podcast bookmarks';

  @override
  String get podcastNoBookmarks => 'No podcast bookmarks.';

  @override
  String audioDescriptionRepairText(
    String time,
    String actual,
    String available,
  ) {
    return 'The description at $time lasts $actual s; the available space is $available s. Would you like to shorten the text?';
  }

  @override
  String get mediaCutterAudioCutMode => 'Audio cutting mode';

  @override
  String get mediaCutterAudioCutAuto =>
      'Automatic: no re-encoding when possible';

  @override
  String get mediaCutterAudioCutPrecise => 'Precise cutting with re-encoding';

  @override
  String recordingScheduleMissed(String title) {
    return 'The scheduled recording of “$title” was not completed: Sonarpad was reopened after the programme ended.';
  }

  @override
  String get manageAllBookmarks => 'Manage all bookmarks';

  @override
  String get noSavedBookmarks => 'No saved bookmarks.';

  @override
  String get deleteAllBookmarks => 'Delete all bookmarks';

  @override
  String get deleteAllBookmarksConfirmation =>
      'Delete all bookmarks? Documents and media files will not be deleted.';

  @override
  String get splitDocument => 'Split document';

  @override
  String get splitMethod => 'Split method';

  @override
  String get splitByParts => 'Split into parts';

  @override
  String get splitByCharacters => 'Split by character count';

  @override
  String get splitPartCount => 'Number of parts';

  @override
  String get splitCharacterCount => 'Characters per part';

  @override
  String get splitCustom => 'Custom';

  @override
  String splitRange(int max) {
    return 'Enter a number between 1 and $max.';
  }

  @override
  String splitSaved(int count) {
    return 'Parts saved in Documents: $count.';
  }

  @override
  String get splitMediaFile => 'Split media file';

  @override
  String get la7ProtectedContentTitle => 'Protected content';

  @override
  String get la7RetryInSafari => 'Retry in Safari';

  @override
  String get la7OpenProtectedEpisodePrompt =>
      'Would you like to play the episode in Sonarpad’s built-in browser? If LA7 displays a cookie banner, Sonarpad will choose to continue without accepting.';
}
