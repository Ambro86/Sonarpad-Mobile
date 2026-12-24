// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get libraReadingTest => 'Tester la lecture avec Libra TTS';

  @override
  String get libraReadingTestInfo =>
      'Nina lira deux fois le même court bulletin en italien. Vous pouvez arrêter le test à tout moment. Les durées seront enregistrées dans le diagnostic.';

  @override
  String get libraExportEngine =>
      'Libra TTS. Voix de qualité générée entièrement sur votre appareil. La génération peut prendre du temps.';

  @override
  String get libraTtsName => 'Libra TTS';

  @override
  String get libraCpuChoose =>
      'Combien de threads voulez-vous utiliser pour la lecture ?';

  @override
  String libraCpuResult(int threads, String seconds) {
    return '$threads threads, durée moyenne de $seconds secondes';
  }

  @override
  String libraCpuApplied(int threads) {
    return 'Libra TTS utilise désormais $threads threads.';
  }

  @override
  String get libraCpuTest =>
      'Tester la vitesse de Libra TTS avec différents nombres de threads';

  @override
  String get libraCpuTestDone =>
      'Test terminé. Les temps sont dans le journal que vous pouvez partager avec «Envoyer un signalement».';

  @override
  String get libraRemoveModel => 'Supprimer le modèle Libra TTS de l’appareil';

  @override
  String get libraRemoveConfirmation =>
      'Supprimer le modèle de Libra TTS ? Vous pourrez le télécharger à nouveau en utilisant une voix Libra.';

  @override
  String get libraModelRemoved =>
      'Le modèle de Libra TTS a été supprimé de l’appareil.';

  @override
  String get libraModelBusy =>
      'Le modèle de Libra TTS est en cours d’utilisation. Réessayez à la fin de l’opération.';

  @override
  String get libraDownloadPrompt =>
      'Télécharger les voix Libra TTS pour la lecture hors connexion ? Le téléchargement fait 778 Mo. Prévoyez 3 Go d’espace libre pour l’installation.';

  @override
  String get cinemaTrailerRegion =>
      'Cette bande-annonce est indisponible dans votre pays.';

  @override
  String get cinemaNoPlayableFormat =>
      'YouTube ne propose aucun format lisible pour cette bande-annonce.';

  @override
  String get convertMediaVideoQuality => 'Qualité vidéo';

  @override
  String get convertMediaOriginalQuality => 'Qualité originale';

  @override
  String sonarTubeScheduledVideoUnavailable(String schedule) {
    return '$schedule. Cette vidéo est indisponible pour le moment.';
  }

  @override
  String get filterByLetter => 'Filtrer par lettre';

  @override
  String get sonarpadAudiodescriptionsSearchLabel =>
      'Rechercher des audiodescriptions de Sonarpad';

  @override
  String get goToPreviousFile => 'Aller au fichier précédent';

  @override
  String get goToNextFile => 'Aller au fichier suivant';

  @override
  String get playEntireFolder => 'Lire tout le dossier';

  @override
  String get resumeFolderPlayback => 'Reprendre la lecture du dossier';

  @override
  String get documentsSortByDateAdded => 'Trier par date d’ajout';

  @override
  String get documentsSortedByDateAdded =>
      'Documents triés par date d’ajout, du plus récent au plus ancien.';

  @override
  String get hideVideoControls => 'Masquer les commandes vidéo';

  @override
  String get showVideoControls => 'Afficher les commandes vidéo';

  @override
  String get audioDescriptionDialogueOverlap =>
      'Autoriser les audiodescriptions pendant les dialogues et les commentaires';

  @override
  String get placesPhoneQuery => 'Saisissez le numéro de téléphone';

  @override
  String get placesPhoneInvalid =>
      'Saisissez un numéro de téléphone valide avec son indicatif.';

  @override
  String get routeDeparture => 'Départ';

  @override
  String get routeLeaveNow => 'Partir maintenant';

  @override
  String get routeLeaveAt => 'Partir à';

  @override
  String get routeDepartureTimeZone => 'Fuseau horaire du départ';

  @override
  String get placesPeopleSearch => 'Rechercher des personnes';

  @override
  String get placesPhoneSearch => 'Rechercher un numéro de téléphone';

  @override
  String get cloudSyncConfirmDeletions => 'Confirmer les suppressions';

  @override
  String get cloudSyncDeleteOutgoing =>
      'Supprimer ces éléments du cloud et des autres appareils ? Choisissez Non si vous ne l’avez pas demandé.';

  @override
  String get cloudSyncDeleteIncoming =>
      'Supprimer ces éléments de cet appareil selon le cloud ? Choisissez Non si vous ne l’avez pas demandé.';

  @override
  String get cloudSyncDeletionPending =>
      'Suppression inattendue bloquée. Aucune suppression n’est propagée sans une commande explicite.';

  @override
  String get cloudSyncFavoriteArticles => 'Articles favoris';

  @override
  String get routeTransit => 'Transports en commun';

  @override
  String get placesCategory => 'Catégorie';

  @override
  String get placesAddress => 'Adresse';

  @override
  String get placesPhone => 'Téléphone';

  @override
  String get placesWebsite => 'Site web';

  @override
  String get placesRating => 'Note : %stars% sur 5 étoiles';

  @override
  String get placesReviews => ' (%count% avis)';

  @override
  String get placesUnavailable => 'non disponible';

  @override
  String get placesStatus => 'État d’ouverture';

  @override
  String get placesHours => 'Horaires d’ouverture';

  @override
  String get placesHoursMissing => 'Horaires non disponibles';

  @override
  String get placesToday => 'Aujourd’hui';

  @override
  String get placesTomorrow => 'Demain';

  @override
  String get placesRange => 'de %start% à %end%';

  @override
  String get placesNextDay => ' le lendemain';

  @override
  String get placesQuery => 'Saisissez un lieu ou une activité';

  @override
  String get placesLocation => 'Ville / Adresse (facultative)';

  @override
  String get appTitle => 'Sonarpad';

  @override
  String get appLanguage => 'Langue de l\'application';

  @override
  String get settingsTheme => 'Thème de l\'application';

  @override
  String get settingsThemeSystem => 'Système';

  @override
  String get settingsThemeLight => 'Clair';

  @override
  String get settingsThemeDark => 'Sombre';

  @override
  String get settingsWeatherTemperatureUnit => 'Unité de température météo';

  @override
  String get weatherTemperatureCelsius => 'Celsius (°C)';

  @override
  String get weatherTemperatureFahrenheit => 'Fahrenheit (°F)';

  @override
  String get homeSemanticsLabel => 'Sonarpad, écran principal';

  @override
  String get settings => 'Paramètres';

  @override
  String get settingsHint => 'Ouvrir les paramètres';

  @override
  String get info => 'À propos';

  @override
  String get infoHint => 'Ouvrir les informations sur l\'application';

  @override
  String get categoryReading => 'Lecture et documents';

  @override
  String get categoryMedia => 'Médias et divertissement';

  @override
  String get sonarTubeTitle => 'SonarTube';

  @override
  String get sonarTubeSearchLabel =>
      'Rechercher des vidéos, chaînes ou playlists';

  @override
  String get sonarTubeSearchType => 'Type de recherche';

  @override
  String get sonarTubeSearchAll => 'Tout';

  @override
  String get sonarTubeSearchPlaylists => 'Playlists';

  @override
  String get sonarTubeSearchChannels => 'Chaînes';

  @override
  String get calendarReminderHasTime => 'Définir une heure';

  @override
  String get sonarTubeSearchPrompt =>
      'Saisissez une recherche pour trouver des vidéos, chaînes et playlists.';

  @override
  String get sonarTubeNoResults => 'Aucune vidéo trouvée.';

  @override
  String get sonarTubeLoadMore => 'Charger plus de résultats';

  @override
  String get sonarTubeVideo => 'Vidéo';

  @override
  String get sonarTubeChannel => 'Chaîne';

  @override
  String get sonarTubePlaylist => 'Playlist';

  @override
  String get sonarTubeLive => 'En direct';

  @override
  String get sonarTubeResolving => 'Préparation de la vidéo…';

  @override
  String get sonarTubeFavorites => 'Favoris';

  @override
  String get sonarTubeSortVideos => 'Trier les vidéos';

  @override
  String get sonarTubeSortNewest => 'Plus récentes';

  @override
  String get sonarTubeSortOldest => 'Plus anciennes';

  @override
  String get sonarTubeSortPopular => 'Populaires';

  @override
  String get sonarTubeVideoFavorites => 'Vidéos favorites';

  @override
  String get sonarTubeChannelFavorites => 'Chaînes favorites';

  @override
  String get sonarTubeNoVideoFavorites => 'Aucune vidéo ou playlist favorite.';

  @override
  String get sonarTubeNoChannelFavorites => 'Aucune chaîne favorite.';

  @override
  String get sonarTubeAddChannelFavorite => 'Ajouter la chaîne aux favoris';

  @override
  String get sonarTubeRemoveChannelFavorite => 'Retirer la chaîne des favoris';

  @override
  String get sonarTubeRecentVideos => 'Vidéos récentes';

  @override
  String get sonarTubeDeleteRecentVideo => 'Supprimer la vidéo';

  @override
  String get sonarTubeNoRecentVideos => 'Aucune vidéo récente.';

  @override
  String get sonarTubeConfirmClearHistory =>
      'Voulez-vous vraiment effacer tout l’historique des vidéos récentes ?';

  @override
  String get sonarTubeNoFavorites =>
      'Aucune vidéo, chaîne ou playlist favorite.';

  @override
  String get sonarTubeAddFavorite => 'Ajouter aux favoris';

  @override
  String get sonarTubeShareVideo => 'Partager la vidéo';

  @override
  String get sonarTubePreviousTrack => 'Aller à la vidéo précédente';

  @override
  String get sonarTubeNextTrack => 'Aller à la vidéo suivante';

  @override
  String get sonarTubeShareChannel => 'Partager la chaîne';

  @override
  String get sonarTubeSharePlaylist => 'Partager la playlist';

  @override
  String get sonarTubeRemoveFavorite => 'Retirer des favoris';

  @override
  String sonarTubeFavoriteAdded(String name) {
    return '$name ajouté aux favoris.';
  }

  @override
  String sonarTubeFavoriteRemoved(String name) {
    return '$name retiré des favoris.';
  }

  @override
  String get categoryUtilities => 'Recherches et utilitaires';

  @override
  String get voiceDictionaryTitle => 'Dictionnaire vocal';

  @override
  String get voiceDictionaryAdd => 'Ajouter des entrées au dictionnaire';

  @override
  String get voiceDictionaryOriginalWord => 'Mot original';

  @override
  String get voiceDictionaryReplacementWord => 'Mot de remplacement';

  @override
  String get voiceDictionaryMatchCase => 'Respecter la casse';

  @override
  String get voiceDictionaryIgnoreCase => 'Ignorer la casse';

  @override
  String get voiceDictionaryEntries => 'Entrées du dictionnaire';

  @override
  String get voiceDictionaryEmpty => 'Aucune entrée dans le dictionnaire.';

  @override
  String get voiceDictionaryRemove => 'Supprimer l\'entrée sélectionnée';

  @override
  String get voiceDictionaryOriginalRequired => 'Saisissez le mot original.';

  @override
  String get convertMediaTitle => 'Convertir le média';

  @override
  String get convertMediaInput => 'Fichier à convertir';

  @override
  String get convertMediaOutput => 'Dossier d\'enregistrement';

  @override
  String get convertMediaImage => 'Image';

  @override
  String get convertMediaBrowse => 'Parcourir...';

  @override
  String get convertMediaFormat => 'Format';

  @override
  String get convertMediaBitrate => 'Débit (kbps)';

  @override
  String get convertMediaOggQuality => 'Qualité (q)';

  @override
  String get convertMediaFlacCompression => 'Niveau de compression';

  @override
  String get convertMediaWavBitDepth => 'Profondeur de bits WAV';

  @override
  String get convertMediaReady => 'Prêt.';

  @override
  String get convertMediaRunning => 'Conversion en cours...';

  @override
  String get convertMediaDone => 'Conversion terminée.';

  @override
  String get convertMediaButton => 'Convertir';

  @override
  String get convertMediaNoInput => 'Sélectionnez un fichier à convertir.';

  @override
  String get convertMediaNoOutput =>
      'Sélectionnez un dossier d\'enregistrement.';

  @override
  String get convertMediaOutputNotWritable =>
      'Le dossier choisi n’est pas directement accessible. Le fichier sera enregistré dans le dossier interne de Sonarpad ; une fois la conversion terminée, vous pourrez le partager ou l’enregistrer dans l’app Fichiers.';

  @override
  String get convertMediaNoImage => 'Sélectionnez une image pour la vidéo.';

  @override
  String get convertMediaSamePath =>
      'Le fichier converti doit être différent du fichier source.';

  @override
  String get convertMediaInvalidBitrate =>
      'Entrez un débit valide entre 64 et 320 kbps.';

  @override
  String convertMediaFailed(Object error) {
    return 'Échec de la conversion : $error';
  }

  @override
  String get donations => 'Dons';

  @override
  String get donationsHint => 'Soutenir le développement de Sonarpad';

  @override
  String get loading => 'Chargement';

  @override
  String get ttsVoiceLanguage => 'Langue de la voix TTS';

  @override
  String get ttsVoice => 'Voix TTS';

  @override
  String get saveSettings => 'Enregistrer les paramètres';

  @override
  String get settingsSaved => 'Paramètres enregistrés.';

  @override
  String get settingsSavedTitle => 'Paramètres enregistrés';

  @override
  String get sonarpadCodeValidTitle => 'Code valide';

  @override
  String get sonarpadCodeValidMessage =>
      'Le code Sonarpad est correct. Paramètres enregistrés.';

  @override
  String get sonarpadCodeInvalidTitle => 'Code invalide';

  @override
  String get sonarpadCodeInvalidMessage =>
      'Le code Sonarpad n’est pas valide. Vérifiez que vous l’avez copié sans espaces supplémentaires.';

  @override
  String get streamingEditionChanges =>
      'Prise en charge étendue de la lecture audio et vidéo en streaming.';

  @override
  String get audioCatalogChanges =>
      'Écoutez en streaming les livres audio de LibriVox et les contenus audio d’Internet Archive. Identifiez les chansons à la radio avec Shazam.';

  @override
  String get saveCatalogLink => 'Enregistrer le lien dans Documents';

  @override
  String get catalogLinkSaved => 'Lien enregistré dans Documents.';

  @override
  String get podcastEditionChanges =>
      'Créez des audiodescriptions avec l’IA pour vos vidéos, identifiez les personnages avec TMDB et enregistrez des podcasts au micro. Recherchez des podcasts sur Apple Podcasts et Spreaker et écoutez les épisodes en ligne sans les enregistrer sur votre appareil.';

  @override
  String get localMediaEditionDescription =>
      'Avec Sonarpad, vous pouvez lire et modifier des documents, écouter des textes et consulter les actualités. Vous pouvez lire, convertir, couper et assembler vos fichiers audio et vidéo et reprendre la lecture à partir de signets.';

  @override
  String get readingEditionDescription =>
      'Cette version de Sonarpad permet de lire et de modifier des documents, d’écouter des textes par synthèse vocale et de consulter les actualités. La section Médias et les catalogues audio de LibriVox et d’Internet Archive sont exclus.';

  @override
  String get infoDescription =>
      'Sonarpad est une application simple et riche en fonctionnalités. Conçue pour être accessible avec VoiceOver aux personnes aveugles ou malvoyantes, elle permet d’écouter les actualités, de rechercher des podcasts et de s’y abonner, d’importer des articles Wikipédia, d’ajouter des documents à votre bibliothèque, de les enregistrer et de les modifier. Sonarpad est constamment mise à jour, et chaque fonctionnalité est pensée pour faciliter la vie quotidienne.';

  @override
  String get infoAuthor => 'Auteur : Ambrogio Riili';

  @override
  String get donationsIntro =>
      'Sonarpad a d’abord été créé pour répondre à des besoins personnels, puis l’application s’est développée au fil du temps. Son développement demande un travail constant : améliorer les fonctionnalités, corriger les bogues, explorer de nouvelles idées et tester soigneusement chaque fonction.\n\nSi vous trouvez Sonarpad utile et souhaitez soutenir son développement, vous pouvez faire un don.';

  @override
  String get donationsPaypalDesc =>
      'Vous pouvez faire un don avec PayPal en utilisant ce lien :\nhttps://www.paypal.me/ambrogio86\nVeuillez, si possible, ajouter \"Sonarpad\" comme note de paiement.';

  @override
  String get donationsBankDesc =>
      'Vous pouvez également contribuer par virement bancaire sur le compte au nom d\'Ambrogio Riili.\nIBAN : IT77W0306901020100000064149\nSi possible, indiquez un motif de paiement clair, par exemple \"Sonarpad\".';

  @override
  String get donationsThanks =>
      'Toute personne qui soutient le projet sera mentionnée dans l’application et dans le dépôt GitHub, sauf si elle préfère rester anonyme ou utiliser un pseudonyme.\n\nMerci à Jiri Holzinger et Paola Vagata pour leur contribution.\nPour la traduction en tchèque, merci à Radek Žalud et Jiri Holzinger.\nPour la traduction en espagnol, merci à Arturo Fernandez Rivas.\n\nUn grand merci à Leonardo Graziano, Paolo Marcelli, Tiziano Ferraro et à tout le groupe Tecnologia accessibile pour tout leur soutien afin d’améliorer chaque jour ce merveilleux projet.';

  @override
  String get news => 'Actualités';

  @override
  String get newsHint => 'Ouvrir les actualités de Google News RSS';

  @override
  String get podcasts => 'Podcasts';

  @override
  String get podcastsHint =>
      'S\'abonner aux podcasts, lire ou télécharger des épisodes';

  @override
  String get importFromWikipedia => 'Wikipédia';

  @override
  String get wikipediaHint =>
      'Rechercher un article Wikipédia et importer le texte';

  @override
  String get newsCategoryTop => 'À la une';

  @override
  String get settingsHomeGrouping =>
      'Activer le regroupement des icônes d\'accueil en catégories';

  @override
  String get settingsHomeGroupingHint =>
      'Si désactivé, les icônes principales seront affichées sous forme de liste unique sans sous-dossiers';

  @override
  String get newsCategoryMyCity => 'Ma ville';

  @override
  String get newsLocalCityLabel => 'Saisissez votre ville';

  @override
  String get newsLocalCityHint =>
      'Corrigez la ville utilisée pour les actualités locales';

  @override
  String get update => 'Mettre à jour';

  @override
  String get moveUp => 'Déplacer vers le haut';

  @override
  String get moveDown => 'Déplacer vers le bas';

  @override
  String get hide => 'Masquer';

  @override
  String get moveToPosition => 'Déplacer à la position';

  @override
  String positionLabel(int position, String targetName) {
    return 'Position $position: avant $targetName';
  }

  @override
  String get positionLabelLast => 'Dernière position';

  @override
  String get restoreHiddenSources => 'Restaurer les sources masquées';

  @override
  String get addCustomNewsSource => 'Ajouter une source RSS personnalisée';

  @override
  String get newsSourceName => 'Nom de la source ou du site';

  @override
  String get newsSourceUrlOrSearch =>
      'URL du site, flux RSS ou mot de recherche';

  @override
  String get deleteNewsSource => 'Retirer';

  @override
  String get importRssSourcesFromOpml =>
      'Importer des sources RSS depuis un fichier OPML';

  @override
  String get exportRssSourcesToOpml =>
      'Exporter les sources RSS vers un fichier OPML';

  @override
  String rssImportComplete(int count) {
    return 'Sources RSS importées : $count';
  }

  @override
  String rssImportError(Object error) {
    return 'Erreur d’importation RSS : $error';
  }

  @override
  String get rssExportComplete => 'Sources RSS exportées';

  @override
  String rssExportError(Object error) {
    return 'Erreur d’exportation RSS : $error';
  }

  @override
  String get articleTextSemantics => 'Texte de l\'article';

  @override
  String get newsLanguage => 'Langue des actualités';

  @override
  String get loadingNews => 'Chargement des actualités';

  @override
  String error(Object error) {
    return 'Erreur : $error';
  }

  @override
  String get noNewsFound => 'Aucune actualité trouvée';

  @override
  String get loadingArticle => 'Chargement de l\'article';

  @override
  String get noFullArticleFound =>
      'Article complet indisponible. Affichage du résumé du flux.';

  @override
  String get italian => 'Italien';

  @override
  String get english => 'Anglais';

  @override
  String get french => 'Français';

  @override
  String get spanish => 'Espagnol';

  @override
  String get german => 'Allemand';

  @override
  String get newsSource => 'Source d\'actualité';

  @override
  String get article => 'Article';

  @override
  String get articlePreview => 'Aperçu de l\'article';

  @override
  String get readFullArticle => 'Lire l\'article complet';

  @override
  String get extractingReaderArticleText =>
      'Extraction du texte en mode lecteur...';

  @override
  String get extractingVisibleArticleText =>
      'Extraction du texte visible de la page...';

  @override
  String source(String source) {
    return 'Source : $source';
  }

  @override
  String get readyStatus => 'Prêt.';

  @override
  String get preparingEdgeTts =>
      'Préparation de la lecture Edge TTS en blocs...';

  @override
  String get noTextToRead => 'Aucun texte à lire.';

  @override
  String chunkCreated(int index, int total) {
    return 'Bloc $index sur $total créé. Lecture en cours...';
  }

  @override
  String playingChunk(int index, int total, int size) {
    return 'Lecture du bloc $index sur $total ($size octets)...';
  }

  @override
  String readingFinished(int readyChunks, int totalChunks, String libraryPath) {
    return 'Lecture terminée. Blocs créés : $readyChunks/$totalChunks. Bibliothèque : $libraryPath';
  }

  @override
  String get libraryNotSpecified => 'non spécifié';

  @override
  String get readingStopped => 'Lecture arrêtée.';

  @override
  String edgeTtsError(Object error) {
    return 'Erreur Edge TTS : $error';
  }

  @override
  String audioChunksReady(int readyChunks, int totalChunks) {
    return 'Blocs audio prêts : $readyChunks / $totalChunks';
  }

  @override
  String get readingInProgress => 'Lecture en cours...';

  @override
  String get readWithEdgeTts => 'Démarrer la lecture';

  @override
  String get stopReading => 'Arrêter la lecture';

  @override
  String get startReading => 'Démarrer la lecture';

  @override
  String get resumeReading => 'Reprendre la lecture';

  @override
  String get pauseReading => 'Mettre la lecture en pause';

  @override
  String get openOriginalArticle => 'Ouvrir l\'article original';

  @override
  String get searchPodcasts => 'Rechercher des podcasts';

  @override
  String get podcastName => 'Nom du podcast';

  @override
  String get podcastSearchHint =>
      'Exemple : technologie, histoire, le nom du podcast...';

  @override
  String get searchCountry => 'Pays de recherche';

  @override
  String get browsePodcastCountries => 'Parcourir par pays';

  @override
  String get podcastCountries => 'Pays des podcasts';

  @override
  String get podcastCategory => 'Catégorie de podcast';

  @override
  String get browsePodcastCategories => 'Parcourir les catégories';

  @override
  String get selectedPodcastCategory => 'Catégorie sélectionnée';

  @override
  String get selectedRecently => 'choix récent';

  @override
  String get podcastCategories => 'Catégories de podcasts';

  @override
  String get countryItaly => 'Italie';

  @override
  String get countryUnitedStatesEnglish => 'États-Unis / Anglais';

  @override
  String get countryUnitedKingdom => 'Royaume-Uni';

  @override
  String get countrySpain => 'Espagne';

  @override
  String get countryFrance => 'France';

  @override
  String get searchInProgress => 'Recherche en cours...';

  @override
  String get newsReadArticles => 'Articles lus';

  @override
  String get weatherRecentCities => 'Villes récentes';

  @override
  String podcastResultsFound(int count) {
    return '$count podcasts trouvés';
  }

  @override
  String podcastSearchError(Object error) {
    return 'Erreur de recherche de podcast : $error';
  }

  @override
  String subscribedTo(String title) {
    return 'Abonné à $title';
  }

  @override
  String subscriptionError(Object error) {
    return 'Erreur d\'abonnement : $error';
  }

  @override
  String podcastSubscriptionError(Object error) {
    return 'Erreur d\'abonnement au podcast : $error';
  }

  @override
  String get searchResults => 'Résultats de recherche';

  @override
  String get podcastInfo => 'Informations sur le podcast';

  @override
  String get podcastQuickSubscribe => 'Abonnement rapide';

  @override
  String get subscribe => 'S\'abonner';

  @override
  String get openPodcast => 'Ouvrir le podcast';

  @override
  String get viewEpisodes => 'Voir les épisodes';

  @override
  String get podcastAuthor => 'Auteur';

  @override
  String get noPodcastDescription => 'Aucune description disponible.';

  @override
  String get noPodcastResults => 'Aucun podcast trouvé.';

  @override
  String get loadingPodcastInfo => 'Chargement des infos du podcast';

  @override
  String get podcastArtwork => 'Pochette du podcast';

  @override
  String get addFeedUrlManually => 'Ajouter l\'URL du flux RSS manuellement';

  @override
  String get podcastFeedUrl => 'URL du flux RSS du podcast';

  @override
  String get subscribeFromUrl => 'S\'abonner à partir de l\'URL';

  @override
  String get subscribedPodcasts => 'Abonnements aux podcasts';

  @override
  String get noSubscribedPodcasts =>
      'Aucun abonnement aux podcasts. Recherchez un podcast et touchez un résultat pour vous abonner.';

  @override
  String get localAudioFiles => 'Fichiers audio locaux';

  @override
  String get noLocalAudioFiles => 'Aucun fichier audio local trouvé.';

  @override
  String get importAudioFromITunes => 'Importer des fichiers audio locaux';

  @override
  String localAudioFilesFound(int count) {
    return 'Fichiers audio locaux trouvés : $count';
  }

  @override
  String get importPodcastsFromFile =>
      'Importer des podcasts depuis un fichier';

  @override
  String get exportPodcastsToFile =>
      'Exporter les podcasts vers un fichier OPML';

  @override
  String podcastImportComplete(int count) {
    return 'Podcasts importés : $count';
  }

  @override
  String podcastImportError(Object error) {
    return 'Erreur d\'importation des podcasts : $error';
  }

  @override
  String get podcastInvalidOpmlFile =>
      'Fichier non valide. Sélectionnez un fichier OPML ou XML.';

  @override
  String get podcastExportComplete => 'Podcasts exportés';

  @override
  String podcastExportError(Object error) {
    return 'Erreur d\'exportation des podcasts : $error';
  }

  @override
  String get loadingEpisodes => 'Chargement des épisodes';

  @override
  String get noAudioEpisodesFound => 'Aucun épisode audio trouvé dans le flux.';

  @override
  String get episodes => 'Épisodes';

  @override
  String get episodeActions => 'Actions de l\'épisode';

  @override
  String downloaded(String path) {
    return 'Téléchargé : $path';
  }

  @override
  String episodeError(Object error) {
    return 'Erreur de l\'épisode : $error';
  }

  @override
  String get play => 'Lire';

  @override
  String get pause => 'Pause';

  @override
  String get rewind15s => 'Reculer de 15s';

  @override
  String get forward15s => 'Avancer de 15s';

  @override
  String get stop => 'Arrêter';

  @override
  String get back => 'Retour';

  @override
  String get goToHome => 'Aller à l’accueil';

  @override
  String get episodePlayer => 'Lecteur d\'épisode';

  @override
  String nowPlayingTitle(String title) {
    return 'En lecture : $title';
  }

  @override
  String get loadingEpisodeAudio => 'Chargement de l\'audio de l\'épisode';

  @override
  String get playbackPosition => 'Position';

  @override
  String playbackPositionValue(String position, String duration) {
    return '$position sur $duration';
  }

  @override
  String get adjustVolume => 'Régler le volume';

  @override
  String volumeValue(int percentage) {
    return 'Volume : $percentage%';
  }

  @override
  String get download => 'Télécharger';

  @override
  String get searchWikipedia => 'Rechercher sur Wikipédia';

  @override
  String get wikipediaLanguage => 'Langue Wikipédia';

  @override
  String get search => 'Rechercher';

  @override
  String get wikipediaSearch => 'Recherche Wikipédia';

  @override
  String get wikipediaImporting => 'Importation Wikipédia';

  @override
  String get noWikipediaResults => 'Aucun résultat Wikipédia trouvé';

  @override
  String get wikipediaImportMode => 'Mode d\'importation';

  @override
  String get wikipediaImportWholeArticle => 'Article complet';

  @override
  String get documents => 'Documents';

  @override
  String get documentsHint => 'Ouvrir la bibliothèque de documents';

  @override
  String get documentLibrary => 'Bibliothèque de documents';

  @override
  String get addToLibrary => 'Ajouter à la bibliothèque';

  @override
  String get documentImportSelectionMode =>
      'Voulez-vous sélectionner un document ou plusieurs documents ?';

  @override
  String get documentImportSingle => 'Un document';

  @override
  String get documentImportMultiple => 'Plusieurs documents';

  @override
  String get noDocuments => 'Aucun document. Ajoutez un fichier.';

  @override
  String get noDocumentsInLibrary => 'Aucun document dans la bibliothèque.';

  @override
  String get documentAdded => 'Document ajouté';

  @override
  String get documentsAdded => 'Documents ajoutés';

  @override
  String get importDocumentsFromITunes =>
      'Importer des documents depuis iTunes / Apple Devices';

  @override
  String sharedDocumentsImportComplete(int count) {
    return 'Documents importés depuis iTunes / Apple Devices : $count';
  }

  @override
  String libraryLoadError(Object error) {
    return 'Erreur de chargement de la bibliothèque : $error';
  }

  @override
  String fileOpenError(Object error) {
    return 'Erreur d\'ouverture du fichier : $error';
  }

  @override
  String get filePathUnavailable => 'Chemin du fichier indisponible.';

  @override
  String fileInaccessible(String name) {
    return 'Fichier inaccessible : $name';
  }

  @override
  String documentAddError(Object error) {
    return 'Erreur d\'ajout du document : $error';
  }

  @override
  String documentRemoveError(Object error) {
    return 'Erreur de suppression : $error';
  }

  @override
  String get noExportableTextFound => 'Aucun texte exportable trouvé.';

  @override
  String get modifiedDocumentNoExportableText =>
      'Le document modifié ne contient aucun texte exportable.';

  @override
  String get documentRemoved => 'Document supprimé';

  @override
  String get folderRemoved => 'Dossier supprimé';

  @override
  String get removeFolder => 'Supprimer le dossier';

  @override
  String get removeDocument => 'Supprimer le document';

  @override
  String get writeNewDocument => 'Écrire un nouveau document';

  @override
  String get addDocumentToLibraryHint =>
      'Ajouter un document à la bibliothèque. Parcourez les fichiers de l’appareil et ajoutez-les.';

  @override
  String get documentTypeLabel => 'Document';

  @override
  String get documentPosition => 'Position du document';

  @override
  String get documentRemainingLessThanOneMinute => 'moins de 1 minute restante';

  @override
  String documentRemainingMinutes(int minutes) {
    return 'environ $minutes minutes restantes';
  }

  @override
  String documentRemainingHours(int hours) {
    return 'environ $hours heures restantes';
  }

  @override
  String documentRemainingHoursMinutes(int hours, int minutes) {
    return 'environ $hours heures et $minutes minutes restantes';
  }

  @override
  String get folderTypeLabel => 'Dossier';

  @override
  String documentAddedOn(String date) {
    return 'ajouté le $date';
  }

  @override
  String documentTypeDescription(String extension) {
    return 'type $extension';
  }

  @override
  String get openFolderHint => 'Touchez deux fois pour ouvrir le dossier';

  @override
  String get openDocumentHint =>
      'Touchez deux fois pour ouvrir et lire le document';

  @override
  String removeItem(String name) {
    return 'Supprimer $name';
  }

  @override
  String get removePodcast => 'Supprimer le podcast';

  @override
  String get podcastRemoved => 'Podcast supprimé';

  @override
  String get documentPickerError => 'Erreur d\'ouverture du fichier';

  @override
  String get readDocument => 'Lire le document';

  @override
  String get documentReaderTitle => 'Lecteur de document';

  @override
  String get documentReaderEditHint =>
      'Touchez un paragraphe pour le modifier. Balayez vers le haut ou vers le bas pour ajouter un signet.';

  @override
  String get goToDocumentStart => 'Aller au début du document';

  @override
  String get goToDocumentEnd => 'Aller à la fin du document';

  @override
  String get documentParagraphSelectionStartAction =>
      'Démarrer la sélection de paragraphes';

  @override
  String get documentParagraphSelectionTapHint =>
      'Le mode de sélection est actif. Touchez deux fois pour sélectionner ou désélectionner ce paragraphe.';

  @override
  String get documentParagraphSelectionStarted =>
      'Le mode de sélection est actif. Paragraphe sélectionné. Touchez deux fois les autres paragraphes pour les sélectionner.';

  @override
  String documentParagraphSelectedAnnouncement(int count) {
    return 'Paragraphe sélectionné. Total sélectionné : $count.';
  }

  @override
  String documentParagraphDeselectedAnnouncement(int count) {
    return 'Paragraphe désélectionné. Total sélectionné : $count.';
  }

  @override
  String documentParagraphSelectionCount(int count) {
    return 'Sélectionnés : $count';
  }

  @override
  String get documentDeleteSelectedParagraphs =>
      'Supprimer les paragraphes sélectionnés';

  @override
  String documentDeleteSelectedParagraphsConfirmation(int count) {
    return 'Supprimer les paragraphes sélectionnés ? Total : $count.';
  }

  @override
  String documentSelectedParagraphsDeleted(int count) {
    return 'Paragraphes supprimés : $count.';
  }

  @override
  String get documentExitParagraphSelection =>
      'Quitter la sélection de paragraphes';

  @override
  String get documentParagraphSelectionExited => 'Mode de sélection désactivé.';

  @override
  String get documentBookmarkHintSet =>
      'Balayez vers le haut ou vers le bas pour définir un signet.';

  @override
  String get documentEditParagraphActionHint =>
      'Touchez deux fois pour modifier ce paragraphe. ';

  @override
  String get documentBookmarkHintReplace =>
      'Balayez vers le haut ou vers le bas pour supprimer le signet existant ou le remplacer par ce paragraphe.';

  @override
  String get documentSetBookmarkAction => 'Ajouter un nouveau signet';

  @override
  String get documentRemoveBookmarkAction => 'Supprimer le signet';

  @override
  String get documentReplaceBookmarkAction =>
      'Supprimer et ajouter un nouveau signet';

  @override
  String get searchInDocument => 'Rechercher dans le document';

  @override
  String get documentIndex => 'Table des matières';

  @override
  String get documentSearchFieldLabel => 'Texte à rechercher';

  @override
  String get documentSearchFieldHint => 'Mot ou phrase à trouver';

  @override
  String get documentSearchEmptyQuery => 'Saisissez le texte à rechercher.';

  @override
  String get documentSearchResultsTitle => 'Résultats de recherche du document';

  @override
  String noDocumentSearchResults(String query) {
    return 'Aucun résultat trouvé pour $query.';
  }

  @override
  String documentSearchResultParagraph(int number) {
    return 'Paragraphe $number';
  }

  @override
  String get edit => 'Modifier';

  @override
  String get save => 'Enregistrer';

  @override
  String get cancel => 'Annuler';

  @override
  String get settingsReadingEngine => 'Moteur de lecture';

  @override
  String get settingsEdgeTtsQuality => 'Edge TTS (Haute qualité en ligne)';

  @override
  String get settingsSystemVoices => 'Voix système (VoiceOver / Google)';

  @override
  String get settingsNoSystemVoices => 'Aucune voix système disponible.';

  @override
  String get settingsDefaultVoiceHint => 'Voix par défaut';

  @override
  String get settingsDefaultVoice => 'Défaut';

  @override
  String get settingsVoiceSpeed => 'Vitesse: ';

  @override
  String get settingsVoicePitch => 'Ton: ';

  @override
  String get settingsVoiceSpeedLabel => 'Vitesse de lecture';

  @override
  String get settingsVoicePitchLabel => 'Ton';

  @override
  String get settingsTestVoice => 'Tester la voix';

  @override
  String get settingsTestingVoice => 'Lecture...';

  @override
  String get settingsVoiceTestText =>
      'Ceci est un test de la voix sélectionnée.';

  @override
  String settingsVoiceTestError(Object error) {
    return 'Erreur du test vocal : $error';
  }

  @override
  String settingsVoiceSaveError(Object error) {
    return 'Erreur d’enregistrement de la voix TTS : $error';
  }

  @override
  String get settingsUnsavedTitle => 'Modifications non enregistrées';

  @override
  String get settingsUnsavedMessage =>
      'Voulez-vous enregistrer les modifications avant de quitter les paramètres ?';

  @override
  String get settingsExitWithoutSaving => 'Quitter sans enregistrer';

  @override
  String get settingsSystemLanguage => 'Langue système';

  @override
  String get settingsSystemVoice => 'Voix système';

  @override
  String get settingsAutoBookmark => 'Reprise automatique';

  @override
  String get settingsDocumentBookmarkHint =>
      'Reprenez la lecture des documents là où vous vous êtes arrêté.';

  @override
  String get manageDocumentBookmarks => 'Gérer les signets des documents';

  @override
  String get settingsLandscapeVideoHint =>
      'Afficher les vidéos en plein écran en mode paysage.';

  @override
  String get settingsPodcastMediaSpeedHint =>
      'Afficher le réglage de la vitesse de lecture pour les fichiers multimédias.';

  @override
  String get settingsAutoBookmarkHint =>
      'Reprenez les documents, les podcasts et les contenus multimédias là où vous les aviez laissés.';

  @override
  String get settingsDocumentSliderStep => 'Pas du curseur des documents';

  @override
  String get settingsDocumentSliderStepHint =>
      'Règle de combien le curseur de position du document avance ou recule avec un balayage vers le haut ou vers le bas.';

  @override
  String get settingsReadingSleepTimer => 'Minuteur d’arrêt de lecture';

  @override
  String get settingsReadingSleepTimerOff => 'Désactivé';

  @override
  String settingsReadingSleepTimerMinutes(int minutes) {
    return '$minutes minutes';
  }

  @override
  String get settingsReadingSleepTimerHint =>
      'Arrête automatiquement la lecture du document en cours après la durée choisie et enregistre le point d’arrêt. Le compte à rebours redémarre chaque fois que vous lancez la lecture d’un document.';

  @override
  String get documentReadingSleepTimerStopped =>
      'Minuteur d’arrêt : lecture arrêtée et position enregistrée.';

  @override
  String get settingsSeekStep =>
      'Pas de retour / avance rapide pour les médias';

  @override
  String get aiChatIntro =>
      'Je suis l’intelligence artificielle de Sonarpad. Comment puis-je vous aider ?';

  @override
  String get meteoTitle => 'Météo';

  @override
  String get weatherCity => 'Ville';

  @override
  String get weatherCityHint => 'Exemple : Rome';

  @override
  String get weatherCityNotFound => 'Ville introuvable';

  @override
  String get weatherSearchError => 'Erreur lors de la recherche';

  @override
  String get weatherToday => 'Aujourd\'hui';

  @override
  String get weatherCurrentSituation => 'Situation actuelle';

  @override
  String get weatherTomorrow => 'Demain';

  @override
  String get weatherChooseDay => 'Choisir le jour';

  @override
  String get tvRecordingChooseDay => 'Choisir le jour';

  @override
  String get weatherCurrentTemperature => 'Température actuelle';

  @override
  String get weatherMaxTemperature => 'Température maximale';

  @override
  String get weatherMinTemperature => 'Température minimale';

  @override
  String get weatherPrecipitation => 'Précipitations';

  @override
  String get weatherPrecipitationProbability => 'Probabilité de précipitations';

  @override
  String get weatherWind => 'Vent';

  @override
  String get weatherRelativeHumidity => 'Humidité relative';

  @override
  String get settingsSecretCode =>
      'Code Sonarpad pour les fonctionnalités supplémentaires';

  @override
  String get settingsRequestCode => 'Demander le code à l\'auteur';

  @override
  String get settingsPasteCode => 'Coller le code';

  @override
  String get settingsCancel => 'Annuler';

  @override
  String get settingsSend => 'Envoyer';

  @override
  String get settingsFillFieldsCode =>
      'Remplissez tous les champs pour demander le code.';

  @override
  String get settingsName => 'Prénom';

  @override
  String get settingsSurname => 'Nom';

  @override
  String get settingsEmail => 'E-mail';

  @override
  String get settingsOperatingSystem => 'Système d’exploitation';

  @override
  String settingsCodeRequestBody(
    String name,
    String surname,
    String email,
    String os,
  ) {
    return 'Prénom: $name; Nom: $surname; E-mail: $email; Système d’exploitation: $os';
  }

  @override
  String get settingsNameOptional => 'Prénom (facultatif)';

  @override
  String get settingsMessageOptional => 'Message (facultatif)';

  @override
  String get settingsVerifyCodeAndSave => 'Vérification et enregistrement...';

  @override
  String get settingsViewSysLog => 'Voir le journal système';

  @override
  String settingsMailOpenError(Object error) {
    return 'Erreur d’ouverture de l’e-mail : $error';
  }

  @override
  String get ok => 'OK';

  @override
  String get yes => 'Oui';

  @override
  String get no => 'Non';

  @override
  String get invia => 'Envoyer';

  @override
  String get saveArticle => 'Enregistrer l\'article';

  @override
  String get shareArticle => 'Partager l\'article';

  @override
  String get shareArticleAsTxt => 'Partager l’article en TXT';

  @override
  String get articleSavedSuccess => 'Article enregistré dans les Documents';

  @override
  String get annulla => 'Annuler';

  @override
  String get compilaTuttiICampiPerRichiedereIlCodice =>
      'Remplissez tous les champs pour demander le code.';

  @override
  String get selectFolder => 'Sélectionner le dossier';

  @override
  String get shareOriginalFile => 'Partager le fichier original';

  @override
  String get exportDocument => 'Exporter le document';

  @override
  String get exportFolderZip => 'Exporter le dossier au format ZIP';

  @override
  String get exportFormatPrompt =>
      'Dans quel format souhaitez-vous exporter le document ?';

  @override
  String get textFormat => 'Texte (.txt)';

  @override
  String get pdfFormat => 'PDF (.pdf)';

  @override
  String get docxFormat => 'DOCX (.docx)';

  @override
  String get epubFormat => 'EPUB (.epub)';

  @override
  String get exportError => 'Erreur d\'exportation';

  @override
  String get newFolder => 'Nouveau dossier';

  @override
  String get folderNameHint => 'Nom du dossier';

  @override
  String get create => 'Créer';

  @override
  String get createNewFolder => 'Créer un nouveau dossier';

  @override
  String get importExternalSources => 'Importer depuis des sources externes';

  @override
  String get importExternalSourcesTitle => 'Sources externes';

  @override
  String get importFromDropbox => 'Importer des documents depuis Dropbox';

  @override
  String get importFromProjectGutenberg => 'Importer depuis Project Gutenberg';

  @override
  String get projectGutenbergImportUnavailable =>
      'L\'importation depuis Project Gutenberg n\'est pas encore disponible.';

  @override
  String get importFromInternetArchive => 'Importer depuis Internet Archive';

  @override
  String get internetArchiveTitle => 'Internet Archive';

  @override
  String get internetArchiveSearchLabel => 'Rechercher de l\'audio';

  @override
  String get internetArchiveSourceLabel => 'Source';

  @override
  String get internetArchiveOldTimeRadio => 'Old Time Radio';

  @override
  String get internetArchiveSpeeches => 'Discours historiques';

  @override
  String get internetArchiveLiveMusic => 'Live Music Archive';

  @override
  String get internetArchiveNoItemsFound => 'Aucun élément audio trouvé.';

  @override
  String get saveAudioInDocuments => 'Enregistrer l\'audio dans Documents';

  @override
  String get audioSavedInDocuments => 'Audio enregistré dans Documents.';

  @override
  String get noAudioTracksAvailable => 'Aucune piste audio disponible.';

  @override
  String get importFromLibriVox => 'Importer depuis LibriVox';

  @override
  String get gutenbergSearchLabel => 'Rechercher un livre ou un auteur';

  @override
  String get sourceLanguageLabel => 'Langue';

  @override
  String get noGutenbergBooksFound => 'Aucun livre trouvé.';

  @override
  String get loadMore => 'Charger plus';

  @override
  String sourceLanguageValue(String language) {
    return 'Langue : $language';
  }

  @override
  String get gutenbergImportAndRead => 'Importer et lire';

  @override
  String get gutenbergImporting => 'Importation...';

  @override
  String get librivoxSearchLabel => 'Rechercher un livre audio';

  @override
  String get noLibrivoxAudiobooksFound => 'Aucun livre audio trouvé.';

  @override
  String get librivoxAudiobookSaved => 'Livre audio enregistré dans Documents.';

  @override
  String get librivoxSaveAudiobook =>
      'Enregistrer le livre audio dans Documents';

  @override
  String get librivoxSaving => 'Enregistrement...';

  @override
  String get librivoxNoAudioTracks => 'Aucune piste audio disponible.';

  @override
  String get librivoxNotTextExportable =>
      'Les livres audio LibriVox ne peuvent pas être exportés en texte.';

  @override
  String sourceDurationValue(String duration) {
    return 'Durée : $duration';
  }

  @override
  String get importFromPoetryDb => 'Importer depuis PoetryDB';

  @override
  String get poetryDbSearchLabel => 'Rechercher un poème';

  @override
  String get poetryDbSearchBy => 'Rechercher par';

  @override
  String get poetryDbSearchByTitle => 'Titre';

  @override
  String get poetryDbSearchByAuthor => 'Auteur';

  @override
  String get poetryDbNoPoemsFound => 'Aucun poème trouvé.';

  @override
  String poetryDbLineCount(int count) {
    return '$count vers';
  }

  @override
  String get moveDocument => 'Déplacer le document';

  @override
  String get documentMoved => 'Déplacé avec succès';

  @override
  String get outOfFolder => 'Hors du dossier';

  @override
  String get moveToAnotherFolder => 'Déplacer vers un autre dossier...';

  @override
  String get ttsError => 'Erreur de synthèse vocale';

  @override
  String get editParagraph => 'Modifier le paragraphe';

  @override
  String get editParagraphTextField =>
      'Champ de texte pour modifier le paragraphe';

  @override
  String get editParagraphHint => 'Modifier le texte du paragraphe';

  @override
  String get applyAndSave => 'Appliquer et enregistrer';

  @override
  String get textEditedAndSaved =>
      'Texte modifié et enregistré dans le document actuel.';

  @override
  String get saveError => 'Erreur lors de la sauvegarde';

  @override
  String get docSavedInLibrary => 'Document enregistré dans la bibliothèque';

  @override
  String get saveInLibrary => 'Enregistrer dans la bibliothèque';

  @override
  String get documentTextLabel => 'Texte du document';

  @override
  String get modifiedInSonarpad => 'Modifié dans Sonarpad';

  @override
  String get noTextAvailableForDocument =>
      'Aucun texte disponible pour ce document.';

  @override
  String bookmarkSet(int index) {
    return 'Signet défini au paragraphe $index.';
  }

  @override
  String get bookmarkRemoved => 'Signet supprimé.';

  @override
  String get docEmpty => 'Le document est vide';

  @override
  String get docSavedSuccessfully => 'Document enregistré avec succès !';

  @override
  String get writeDocument => 'Écrire un document';

  @override
  String get documentTitleOptional => 'Titre (facultatif)';

  @override
  String get documentTitleHint => 'Exemple : Notes de courses';

  @override
  String get documentTextField => 'Texte du document';

  @override
  String get documentTextHint => 'Commencez à écrire ici...';

  @override
  String get newDocumentDefaultName => 'Nouveau_Document';

  @override
  String get saving => 'Enregistrement...';

  @override
  String get saveDocument => 'Enregistrer le document';

  @override
  String get addRssSource => 'Ajouter une source RSS';

  @override
  String get add => 'Ajouter';

  @override
  String get errorPrefix => 'Erreur';

  @override
  String versionBuild(String version, String buildNumber) {
    return 'Version $version (Build $buildNumber)';
  }

  @override
  String get whatIsNew => 'Nouveautés';

  @override
  String whatIsNewInVersion(String version) {
    return 'Nouveautés de la version $version';
  }

  @override
  String changelogLoadError(Object error) {
    return 'Erreur lors du chargement des nouveautés : $error';
  }

  @override
  String get visitSonarpadSite => 'Visiter le site de Sonarpad';

  @override
  String visitSonarpadSiteWithUrl(String url) {
    return 'Visiter le site de Sonarpad : $url';
  }

  @override
  String get nowPlaying => 'En lecture';

  @override
  String openImportedDocument(String name) {
    return 'Voulez-vous ouvrir « $name » ?';
  }

  @override
  String get fileImported => 'Fichier importé';

  @override
  String importZipError(Object error) {
    return 'Erreur d’importation ZIP : $error';
  }

  @override
  String get dropboxLoginPrompt =>
      'Connectez-vous à Dropbox pour importer vos documents.';

  @override
  String get loginToDropbox => 'Se connecter à Dropbox';

  @override
  String get logoutFromDropbox => 'Se déconnecter';

  @override
  String get dropboxLoginFailed => 'Connexion échouée ou annulée';

  @override
  String dropboxLoadFolderError(Object error) {
    return 'Erreur de chargement du dossier : $error';
  }

  @override
  String dropboxImportError(Object error) {
    return 'Erreur d’importation : $error';
  }

  @override
  String get retry => 'Réessayer';

  @override
  String get goBack => 'Retour';

  @override
  String get noSupportedFilesInFolder =>
      'Aucun fichier pris en charge dans ce dossier.';

  @override
  String get articleNotFound => 'Article introuvable.';

  @override
  String get errorOpening => 'Erreur d\'ouverture';

  @override
  String get recentSearches => 'Recherches récentes';

  @override
  String get recentArticles => 'Articles récents';

  @override
  String get clearHistory => 'Effacer l\'historique';

  @override
  String get confirmClearHistory =>
      'Voulez-vous vraiment effacer toutes les recherches récentes ?';

  @override
  String get clear => 'Effacer';

  @override
  String get noRecentSearches => 'Aucune recherche récente.';

  @override
  String get logCopiedToClipboard => 'Journal copié dans le presse-papiers';

  @override
  String get logCleared => 'Log vidé';

  @override
  String get parafarmacoDetailReadyAnnouncement =>
      'Fiche produit chargée. Balayez vers la droite pour choisir les sections.';

  @override
  String get systemLog => 'Journal système';

  @override
  String get clearSystemLog => 'Vider le journal';

  @override
  String get copySystemLog => 'Copier le journal';

  @override
  String get sendLogToDeveloper => 'Envoyer un signalement';

  @override
  String get developerLogNameOptional => 'Nom (facultatif)';

  @override
  String get developerLogSend => 'Envoyer';

  @override
  String get developerLogSending => 'Envoi du signalement...';

  @override
  String get developerLogSent => 'Signalement envoyé au développeur.';

  @override
  String get developerLogSendFailed =>
      'Impossible d’envoyer le signalement. Réessayez plus tard.';

  @override
  String get donateWithPaypal => 'Faire un don avec PayPal';

  @override
  String get bankTransferTitle => 'Virement bancaire';

  @override
  String get enableVideo => 'Activer la vidéo';

  @override
  String get calendar => 'Calendrier';

  @override
  String get calendarHint =>
      'Afficher le calendrier, les jours fériés, le saint du jour et vos rappels';

  @override
  String get saintOfTheDay => 'Saint du jour';

  @override
  String get quoteOfTheDay => 'Citation du jour';

  @override
  String get reminders => 'Rappels';

  @override
  String get addReminder => 'Ajouter un rappel';

  @override
  String get removeReminder => 'Supprimer le rappel';

  @override
  String get noReminders => 'Aucun rappel';

  @override
  String get writeReminder => 'Écrivez votre rappel ici...';

  @override
  String get saveReminder => 'Enregistrer';

  @override
  String get cancelReminder => 'Annuler';

  @override
  String get backToToday => 'Retour à aujourd\'hui';

  @override
  String get calendarToday => 'Aujourd\'hui';

  @override
  String get calendarTomorrow => 'Demain';

  @override
  String get calendarYesterday => 'Hier';

  @override
  String get share => 'Partager';

  @override
  String get shareCalendarDayOptions => 'Options de partage';

  @override
  String get shareCalendarDayOnly => 'Partager uniquement la journée';

  @override
  String get shareCalendarDayWithReminder => 'Partager la journée et le rappel';

  @override
  String get listenToAll => 'Tout écouter';

  @override
  String reminderSaved(int count) {
    return '$count rappels';
  }

  @override
  String get audiodescriptionTitle => 'Audiodescriptions Rai';

  @override
  String get audiodescriptionRecent => 'Récentes';

  @override
  String get audiodescriptionAll => 'Toutes les audiodescriptions';

  @override
  String get audiodescriptionFilm => 'Films';

  @override
  String get audiodescriptionSearch =>
      'Rechercher des audiodescriptions de Rai';

  @override
  String get audiodescriptionLoading => 'Chargement en cours...';

  @override
  String get audiodescriptionError => 'Erreur de chargement du catalogue';

  @override
  String get audiodescriptionEmpty => 'Aucun élément trouvé';

  @override
  String get radio => 'Radio';

  @override
  String get radioHint =>
      'Rechercher des stations de radio, écouter des flux et gérer les favoris';

  @override
  String get radioTitle => 'Stations de radio du monde entier';

  @override
  String get radioFavoritesButton => 'Stations de radio favorites';

  @override
  String get radioNoFavorites => 'Aucune station de radio favorite.';

  @override
  String get radioSearchText => 'Rechercher une station de radio';

  @override
  String get radioSearchHint => 'Nom de la station ou ville...';

  @override
  String get radioLanguage => 'Langue';

  @override
  String get radioBrowseBy => 'Parcourir par';

  @override
  String get radioBrowseByLanguage => 'Parcourir par langue';

  @override
  String get radioBrowseByCountry => 'Parcourir par pays';

  @override
  String get radioCountry => 'Pays';

  @override
  String get radioGenre => 'Genre';

  @override
  String get radioActiveFilters => 'Filtres actifs';

  @override
  String get radioResetFilters => 'Réinitialiser les filtres';

  @override
  String get radioFiltersReset => 'Filtres réinitialisés.';

  @override
  String get radioCity => 'Ville';

  @override
  String get radioSearch => 'Recherche';

  @override
  String get radioSearching => 'Chargement des radios...';

  @override
  String get radioSearchResults => 'Résultats radio';

  @override
  String get radioNoResults => 'Aucune radio trouvée.';

  @override
  String radioResultsFound(int count) {
    return '$count stations de radio trouvées';
  }

  @override
  String radioSearchError(Object error) {
    return 'Erreur de recherche radio : $error';
  }

  @override
  String radioNowPlaying(String name) {
    return 'Lecture de $name';
  }

  @override
  String radioPlayError(Object error) {
    return 'Erreur de flux radio : $error';
  }

  @override
  String get radioAddFavorite => 'Ajouter aux favoris';

  @override
  String get radioRemoveFavorite => 'Retirer des favoris';

  @override
  String radioFavoriteAdded(String name) {
    return '$name ajoutée aux favoris.';
  }

  @override
  String radioFavoriteRemoved(String name) {
    return '$name retirée des favoris.';
  }

  @override
  String get tvSearchFieldLabel => 'Rechercher des chaînes TV';

  @override
  String get tvSearchFieldHint => 'Nom de la chaîne...';

  @override
  String get tvSearchButton => 'Rechercher';

  @override
  String get tvSearchResults => 'Résultats des chaînes TV';

  @override
  String get tvSearchEmptyQuery =>
      'Saisissez le nom d’une chaîne TV à rechercher.';

  @override
  String tvSearchNoResults(String query) {
    return 'Aucune chaîne TV trouvée pour $query.';
  }

  @override
  String get tvOpenChannelHint => 'Touchez pour lire la chaîne TV';

  @override
  String tvNowOnAir(String title) {
    return 'En ce moment : $title';
  }

  @override
  String get radioAddCommunity => 'Ajouter une radio à la communauté Sonarpad';

  @override
  String get radioAddName => 'Nom de la radio';

  @override
  String get radioAddUrl => 'Adresse du flux';

  @override
  String get radioAddSubmit => 'Vérifier et ajouter';

  @override
  String get radioAddMissingFields =>
      'Veuillez saisir le nom de la radio et l\'adresse du flux.';

  @override
  String get radioCommunityAdded =>
      'Radio ajoutée avec succès à la communauté Sonarpad.';

  @override
  String radioCommunityAddError(Object error) {
    return 'Erreur lors de l\'ajout de la radio : $error';
  }

  @override
  String get radioPlay => 'Lire';

  @override
  String get tvPreviousChannel => 'Chaîne précédente';

  @override
  String get tvNextChannel => 'Chaîne suivante';

  @override
  String get tvPlayLive => 'Lire le direct';

  @override
  String get playAndRecord => 'Lire et enregistrer';

  @override
  String get startRecording => 'Démarrer l\'enregistrement';

  @override
  String get pauseRecording => 'Mettre en pause l’enregistrement';

  @override
  String get resumeRecording => 'Reprendre l’enregistrement';

  @override
  String get stopRecording => 'Arrêter l\'enregistrement';

  @override
  String get recordings => 'Enregistrements';

  @override
  String get recordingInProgressStatus => 'Enregistrement en cours';

  @override
  String get scheduledRecordingInProgressStatus =>
      'Enregistrement programmé en cours';

  @override
  String scheduledRecordingPendingStatus(Object dateTime) {
    return 'Programmée pour le $dateTime';
  }

  @override
  String recordingCannotOpenBeforeScheduledStart(Object dateTime) {
    return 'Cet enregistrement n’a pas encore commencé. Il commencera le $dateTime.';
  }

  @override
  String get recordingCannotOpenWhileInProgress =>
      'Impossible d’ouvrir cet enregistrement car il est toujours en cours.';

  @override
  String get blindLibrarySearchCatalog => 'Rechercher dans le catalogue';

  @override
  String get selectRecordings => 'Sélectionner des enregistrements';

  @override
  String get selectAll => 'Tout sélectionner';

  @override
  String get deselectAll => 'Tout désélectionner';

  @override
  String selectionActionCount(String action, int count) {
    return '$action ($count)';
  }

  @override
  String deleteRecordingsConfirmation(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Supprimer définitivement $count enregistrements ?',
      one: 'Supprimer définitivement un enregistrement ?',
    );
    return '$_temp0';
  }

  @override
  String get recordingDeleted => 'Enregistrement supprimé.';

  @override
  String get recordingsDeleted => 'Enregistrements supprimés.';

  @override
  String get noRecordings => 'Aucun enregistrement.';

  @override
  String get recordingStarted => 'Enregistrement démarré.';

  @override
  String recordingSaved(Object path) {
    return 'Enregistrement sauvegardé : $path';
  }

  @override
  String recordingError(Object error) {
    return 'Erreur d\'enregistrement : $error';
  }

  @override
  String get routeTitle => 'Itinéraires';

  @override
  String get routeFrom => 'De';

  @override
  String get routeTo => 'À';

  @override
  String get routeCountry => 'Pays';

  @override
  String get routeCountryItaly => 'Italie';

  @override
  String get routeCountryFrance => 'France';

  @override
  String get routeCountrySpain => 'Espagne';

  @override
  String get routeCountryCzechRepublic => 'République tchèque';

  @override
  String get routeVehicle => 'Mode de transport';

  @override
  String get routeType => 'Type';

  @override
  String get routeIncludeMunicipalities => 'Inclure les communes traversées';

  @override
  String get routeWalking => 'À pied';

  @override
  String get routeCycling => 'À vélo';

  @override
  String get routeDriving => 'En voiture';

  @override
  String get routeWheelchair => 'En fauteuil roulant';

  @override
  String get routeFastest => 'Le plus rapide';

  @override
  String get routeShortest => 'Le plus court';

  @override
  String get routeCalculate => 'Calculer l\'itinéraire';

  @override
  String get routeCalculating => 'Calcul en cours...';

  @override
  String get routeChooseFrom => 'Choisir le départ';

  @override
  String get routeChooseTo => 'Choisir la destination';

  @override
  String get routeCancel => 'Annuler';

  @override
  String get routeErrorMissingFields =>
      'Veuillez saisir le point de départ et la destination';

  @override
  String get routeErrorFromNotFound =>
      'Aucun résultat trouvé pour l\'adresse de départ';

  @override
  String get routeErrorToNotFound =>
      'Aucun résultat trouvé pour l\'adresse de destination';

  @override
  String get routeResultsTitle => 'Itinéraires disponibles';

  @override
  String get routeDistance => 'Distance';

  @override
  String get routeDuration => 'Durée';

  @override
  String get routeNavigation => 'Détails de la navigation';

  @override
  String get routeStartMunicipality => 'Commune de départ';

  @override
  String get routeEnterMunicipality => 'Vous entrez dans la commune de';

  @override
  String routeError(Object error) {
    return 'Erreur : $error';
  }

  @override
  String get radioLanguageIt => 'Italien';

  @override
  String get radioLanguageEn => 'Anglais';

  @override
  String get radioLanguageDe => 'Allemand';

  @override
  String get radioLanguageCountryCh => 'Suisse';

  @override
  String get radioLanguageEs => 'Espagnol';

  @override
  String get radioLanguagePt => 'Portugais';

  @override
  String get radioLanguageSv => 'Suédois';

  @override
  String get radioLanguageVi => 'Vietnamien';

  @override
  String get radioLanguageCs => 'Tchèque';

  @override
  String get radioLanguagePl => 'Polonais';

  @override
  String get radioLanguageFr => 'Français';

  @override
  String get radioLanguageSr => 'Serbe';

  @override
  String get radioLanguageUk => 'Ukrainien';

  @override
  String get radioLanguageHi => 'Hindi';

  @override
  String get radioLanguageLt => 'Lituanien';

  @override
  String get radioLanguageRu => 'Russe';

  @override
  String get radioLanguageZh => 'Chinois';

  @override
  String get radioCountryOptionIt => 'Italie';

  @override
  String get radioCountryOptionUs => 'États-Unis';

  @override
  String get radioCountryOptionGb => 'Royaume-Uni';

  @override
  String get radioCountryOptionFr => 'France';

  @override
  String get radioCountryOptionEs => 'Espagne';

  @override
  String get radioCountryOptionDe => 'Allemagne';

  @override
  String get radioCountryOptionCh => 'Suisse';

  @override
  String get radioCountryOptionAt => 'Autriche';

  @override
  String get radioCountryOptionBe => 'Belgique';

  @override
  String get radioCountryOptionNl => 'Pays-Bas';

  @override
  String get radioCountryOptionPt => 'Portugal';

  @override
  String get radioCountryOptionBr => 'Brésil';

  @override
  String get radioCountryOptionAr => 'Argentine';

  @override
  String get radioCountryOptionMx => 'Mexique';

  @override
  String get radioCountryOptionCa => 'Canada';

  @override
  String get radioCountryOptionAu => 'Australie';

  @override
  String get radioCountryOptionIe => 'Irlande';

  @override
  String get radioCountryOptionSe => 'Suède';

  @override
  String get radioCountryOptionPl => 'Pologne';

  @override
  String get radioCountryOptionJp => 'Japon';

  @override
  String get radioGenreOptionAll => 'Tous les genres';

  @override
  String get radioGenreOptionNews => 'Actualités';

  @override
  String get radioGenreOptionMusic => 'Musique';

  @override
  String get radioGenreOptionSport => 'Sport';

  @override
  String get radioGenreOptionTalk => 'Débats et analyses';

  @override
  String get radioGenreOptionPop => 'Pop';

  @override
  String get radioGenreOptionRock => 'Rock';

  @override
  String get radioGenreOptionClassical => 'Classique';

  @override
  String get radioGenreOptionJazz => 'Jazz';

  @override
  String get radioGenreOptionDance => 'Dance / électro';

  @override
  String get radioGenreOptionBlues => 'Blues';

  @override
  String get radioGenreOptionCountry => 'Country / folk';

  @override
  String get radioGenreOptionHiphop => 'Hip hop';

  @override
  String get radioGenreOptionElectronic => 'Électronique';

  @override
  String get radioGenreOptionLatin => 'Latine';

  @override
  String get radioGenreOptionReggae => 'Reggae';

  @override
  String get radioGenreOptionMetal => 'Metal';

  @override
  String get radioGenreOptionFolk => 'Folk';

  @override
  String get radioGenreOptionReligion => 'Religion';

  @override
  String get radioGenreOptionLocal => 'Locale';

  @override
  String get radioGenreOptionCulture => 'Culture';

  @override
  String get radioGenreOptionOldies => 'Années 70 / 80 / 90';

  @override
  String get radioGenreOptionKids => 'Enfants';

  @override
  String get radioGenreOptionAmbient => 'Ambient / relax';

  @override
  String get radioCommunityLanguageItalian => 'Italien';

  @override
  String get radioCommunityLanguageEnglish => 'Anglais';

  @override
  String get radioCommunityLanguageSpanish => 'Espagnol';

  @override
  String get radioCommunityLanguageFrench => 'Français';

  @override
  String get radioCommunityLanguageGerman => 'Allemand';

  @override
  String get radioCommunityLanguagePortuguese => 'Portugais';

  @override
  String get radioCommunityLanguageSwedish => 'Suédois';

  @override
  String get radioCommunityLanguageVietnamese => 'Vietnamien';

  @override
  String get radioCommunityLanguageCzech => 'Tchèque';

  @override
  String get radioCommunityLanguagePolish => 'Polonais';

  @override
  String get radioCommunityLanguageSerbian => 'Serbe';

  @override
  String get radioCommunityLanguageUkrainian => 'Ukrainien';

  @override
  String get radioCommunityLanguageLithuanian => 'Lituanien';

  @override
  String get radioCommunityLanguageRussian => 'Russe';

  @override
  String get radioCommunityLanguageChinese => 'Chinois';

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
  String get cinemaTitle => 'Films au cinéma';

  @override
  String get cinemaNoMovies => 'Aucun film trouvé pour le moment.';

  @override
  String get cinemaError => 'Erreur lors du chargement des films.';

  @override
  String cinemaReleased(String date) {
    return 'Sorti le : $date';
  }

  @override
  String get cinemaOverviewLabel => 'Synopsis :';

  @override
  String get cinemaUpcomingReleases => 'Prochaines sorties';

  @override
  String cinemaWillRelease(String date) {
    return 'Sortira le : $date';
  }

  @override
  String get cinemaOpenTrailer => 'Ouvrir la bande-annonce';

  @override
  String get concertsArtist => 'Artiste, équipe ou événement';

  @override
  String get concertsAllCities =>
      'Laisser vide pour toutes les villes du catalogue';

  @override
  String get concertsDates => 'Filtrer par dates';

  @override
  String get concertsFrom => 'Du';

  @override
  String get concertsTo => 'Au';

  @override
  String get concertsDay => 'Jour';

  @override
  String get concertsMonth => 'Mois';

  @override
  String get concertsYear => 'Année';

  @override
  String get concertsQueryRequired =>
      'Pour rechercher tous les événements de ce catalogue, saisissez une ville ou un nom, ou choisissez une catégorie.';

  @override
  String get concertsCategory => 'Catégorie';

  @override
  String get concertsAllEvents => 'Tous les événements';

  @override
  String get concertsTitle => 'Recherche de concerts et événements';

  @override
  String get concertsSearchHint => 'Entrez une ville (ex. Paris, Lyon)';

  @override
  String get concertsSearchLabel => 'Rechercher des concerts par ville';

  @override
  String get concertsSearchTooltip => 'Rechercher';

  @override
  String get concertsInitialText =>
      'Le pays sélectionne le catalogue local Eventim/TicketOne, qui peut inclure des événements à l’étranger. L’achat se poursuit sur le site du vendeur ; un compte peut être nécessaire.';

  @override
  String get concertsEmpty => 'Aucun concert ne correspond à ces filtres.';

  @override
  String get concertsVenue => 'Lieu du concert :';

  @override
  String get concertsBuyTickets => 'Ouvrir le site du vendeur';

  @override
  String get podcastPlayedEpisodes => 'Épisodes écoutés';

  @override
  String get podcastSelectDate => 'Sélectionner une date';

  @override
  String get podcastNoDatesAvailable =>
      'Aucune date disponible pour ces épisodes.';

  @override
  String get podcastChapters => 'Chapitres';

  @override
  String get podcastChaptersUnavailable =>
      'Aucun chapitre disponible pour cet épisode.';

  @override
  String get podcastUnplayed => 'Épisodes non écoutés';

  @override
  String get routeReadAction => 'Lire l\'itinéraire';

  @override
  String get routeSaveAction => 'Enregistrer dans les documents';

  @override
  String get routeOpenAction => 'Ouvrir l’itinéraire';

  @override
  String get routeAppleMapsAction => 'Plans';

  @override
  String get routeGoogleMapsAction => 'Google Maps';

  @override
  String get routeOpenError =>
      'Impossible d’ouvrir l’application de navigation.';

  @override
  String get routeSaveSuccess => 'Itinéraire enregistré dans les documents';

  @override
  String get deleteItem => 'Supprimer';

  @override
  String get audiobookMp3Format => 'Livre audio MP3 (.mp3)';

  @override
  String get audiobookM4bFormat => 'Livre audio M4B (.m4b)';

  @override
  String get exportCompleteTitle => 'Exportation terminée';

  @override
  String get exportCompleteMessage =>
      'Le fichier a été créé correctement. Voulez-vous l’enregistrer dans Sonarpad ou le partager ?';

  @override
  String get saveInSonarpad => 'Enregistrer dans Sonarpad';

  @override
  String get exportSavedInSonarpad =>
      'Fichier enregistré dans les Documents de Sonarpad.';

  @override
  String get audiobookResumeTitle => 'Création du livre audio interrompue';

  @override
  String audiobookResumeMessage(int percent) {
    return '$percent % de l’audio a déjà été généré. Voulez-vous reprendre avec les réglages d’origine ?';
  }

  @override
  String get audiobookRestart => 'Recommencer depuis le début';

  @override
  String get audiobookAnnouncement => 'Annonce au début de chaque partie';

  @override
  String get audiobookAnnouncementNone => 'Aucune annonce';

  @override
  String get audiobookAnnouncementTitle => 'Titre du livre';

  @override
  String get audiobookAnnouncementTitleNumber =>
      'Titre du livre + numéro de partie';

  @override
  String get audiobookAnnouncementFileName => 'Nom du fichier';

  @override
  String get audiobookAnnouncementFileNameNumber =>
      'Nom du fichier + numéro de partie';

  @override
  String audiobookAnnouncePart(String label, int number) {
    return '$label, partie $number';
  }

  @override
  String get audiobookSplit => 'Diviser le livre audio';

  @override
  String audiobookPartCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count parties',
      one: '1 partie',
      zero: 'Aucune division',
    );
    return '$_temp0';
  }

  @override
  String get audiobookPartsReady =>
      'Vous pouvez enregistrer ou partager toutes les parties du livre audio en une seule fois.';

  @override
  String get audiobookExportProgressTitle => 'Création du livre audio';

  @override
  String get audiobookExportPreparing => 'Préparation du livre audio...';

  @override
  String get audiobookExportGeneratingAudio => 'Génération de l’audio';

  @override
  String get audiobookExportConvertingAudio =>
      'Conversion finale du fichier audio...';

  @override
  String get audiobookExportFinalizing => 'Finalisation...';

  @override
  String get routeRecentRoutes => 'Itinéraires récents';

  @override
  String get routeRecentRoutesEmpty => 'Aucun itinéraire récent';

  @override
  String routeNavigationFromTo(Object from, Object to, Object date) {
    return 'Détails de navigation de $from à $to - $date';
  }

  @override
  String get sortPodcastsAlphabetically =>
      'Trier les podcasts alphabétiquement';

  @override
  String get sortRadioFavoritesAlphabetically =>
      'Trier les favoris radio alphabétiquement';

  @override
  String get podcastsSortedAlphabetically =>
      'Podcasts triés par ordre alphabétique.';

  @override
  String get radioFavoritesSortedAlphabetically =>
      'Radios favorites triées par ordre alphabétique.';

  @override
  String get settingsIncludeFootnotesInText =>
      'Inclure les notes de bas de page dans le texte';

  @override
  String get settingsIncludeFootnotesInTextHint =>
      'Pour les EPUB compatibles, affiche le texte de la note juste après le paragraphe qui la cite.';

  @override
  String get documentFootnoteLabel => 'Note de bas de page';

  @override
  String get settingsMultipleDocumentBookmarks =>
      'Autoriser plusieurs signets dans les documents';

  @override
  String get settingsMultipleDocumentBookmarksHint =>
      'Si cette option est désactivée, un seul signet est conservé par document. Si elle est activée, vous pouvez enregistrer plusieurs signets dans le même document.';

  @override
  String get documentGoToBookmarkAction => 'Aller au signet';

  @override
  String get documentChooseBookmarkTitle => 'Choisir un signet';

  @override
  String get documentDeleteBookmarkAction => 'Supprimer le signet';

  @override
  String get documentKeepBookmarkTitle => 'Quel signet voulez-vous conserver ?';

  @override
  String get documentKeepBookmarkMessage =>
      'Les signets multiples sont désactivés. Choisissez le signet à conserver : les autres seront supprimés.';

  @override
  String documentBookmarkChoiceLabel(int order, int paragraph) {
    return 'Signet $order, paragraphe $paragraph';
  }

  @override
  String documentBookmarkChoiceLabelWithPreview(
    int order,
    int paragraph,
    String preview,
  ) {
    return 'Signet $order, paragraphe $paragraph. $preview';
  }

  @override
  String get settingsSonarTubePlayerActions =>
      'Boutons et comportement de SonarTube';

  @override
  String get settingsSonarTubeAutoplay => 'Lecture automatique';

  @override
  String get settingsSonarTubeAutoplayHint =>
      'Lorsqu’une vidéo ou une piste se termine, SonarTube lit automatiquement la suivante, si elle est disponible.';

  @override
  String get settingsVideoLandscapeFullscreen =>
      'Vidéo horizontale en plein écran';

  @override
  String get settingsVideoLandscapeFullscreenHint =>
      'Lorsque vous activez la vidéo, elle s’affiche en plein écran en orientation horizontale. Les radios uniquement audio ne changent pas.';

  @override
  String get settingsPodcastCacheTitle => 'Cache des podcasts';

  @override
  String get settingsPodcastCacheHint =>
      'Vide uniquement les fichiers temporaires des podcasts. Les abonnements, l’historique et les fichiers audio importés restent intacts.';

  @override
  String settingsPodcastCacheSize(String size) {
    return 'Espace utilisé : $size';
  }

  @override
  String get clearPodcastCache => 'Vider le cache des podcasts';

  @override
  String get confirmClearPodcastCacheTitle => 'Vider le cache des podcasts ?';

  @override
  String get confirmClearPodcastCacheMessage =>
      'Les fichiers temporaires des podcasts seront supprimés. Les abonnements et l’historique des épisodes seront conservés.';

  @override
  String podcastCacheCleared(String size) {
    return 'Cache des podcasts vidé : $size libérés.';
  }

  @override
  String get podcastCacheEmpty => 'Le cache des podcasts est déjà vide.';

  @override
  String get pharmacyFeatureTitle =>
      'Médicaments, parapharmacie et compléments';

  @override
  String get pharmacyProductsSectionTitle => 'Parapharmacie et compléments';

  @override
  String get pharmacyProductsLoadingTitle =>
      'Recherche de parapharmacie et de compléments...';

  @override
  String get pharmacyProductsErrorTitle =>
      'Erreur lors de la recherche de parapharmacie et de compléments';

  @override
  String get pharmacyProductsNoResultsTitle =>
      'Aucun produit de parapharmacie ou complément trouvé';

  @override
  String get mediaCutterTitle => 'Découper un média';

  @override
  String get mediaCutterInstruction1 =>
      'Ouvre un fichier audio ou vidéo, lance la lecture, puis place-toi au point où tu veux couper.';

  @override
  String get mediaCutterInstruction2 =>
      'Mettez en pause, appuyez sur Diviser, puis supprimez les parties inutiles dans la section Parties à enregistrer et appuyez sur Enregistrer.';

  @override
  String get mediaCutterOpenFile => 'Ouvrir un fichier média';

  @override
  String mediaCutterSelectedFile(String fileName) {
    return 'Fichier sélectionné : $fileName';
  }

  @override
  String get mediaCutterPosition => 'Position de coupe';

  @override
  String get mediaCutterPositionHint =>
      'Avance ou recule d’une seconde à la fois.';

  @override
  String get mediaCutterHideVideoPreview => 'Masquer la vidéo';

  @override
  String get mediaCutterVideoRotation => 'Rotation vidéo';

  @override
  String get mediaCutterVideoRotationNone => 'Aucune rotation';

  @override
  String get mediaCutterVideoRotationRight => 'Tourner à droite';

  @override
  String get mediaCutterVideoRotationLeft => 'Tourner à gauche';

  @override
  String get mediaCutterVideoRotationUpsideDown => 'Tourner de 180 degrés';

  @override
  String get mediaCutterVideoPreview => 'Aperçu vidéo';

  @override
  String get mediaCutterSplit => 'Diviser';

  @override
  String get mediaCutterPartsTitle => 'Parties à enregistrer';

  @override
  String get mediaCutterPartsHint =>
      'Touchez une partie pour l’écouter. Les parties supprimées disparaissent de la liste, sont ignorées pendant la lecture et ne seront pas enregistrées. Les effets sont appliqués à toute la partie uniquement lorsque le média est enregistré.';

  @override
  String mediaCutterPartLabel(int index) {
    return 'Partie $index';
  }

  @override
  String mediaCutterPartRange(String start, String end) {
    return 'De $start à $end';
  }

  @override
  String get mediaCutterSave => 'Enregistrer';

  @override
  String get mediaCutterReady => 'Prêt.';

  @override
  String get mediaCutterUnsavedExitTitle => 'Fichier non enregistré';

  @override
  String get mediaCutterUnsavedExitMessage =>
      'Le fichier n\'a pas été enregistré. Voulez-vous vraiment quitter ?';

  @override
  String get mediaCutterNoFile => 'Ouvre d’abord un fichier média.';

  @override
  String get mediaCutterInvalidSplitPoint =>
      'Choisis un point à l’intérieur du fichier, pas le début ni la fin.';

  @override
  String get mediaCutterSplitAlreadyExists =>
      'Il y a déjà une division à cet endroit.';

  @override
  String mediaCutterSplitAdded(String position) {
    return 'Division ajoutée à $position.';
  }

  @override
  String get mediaCutterSaving => 'Traitement en cours...';

  @override
  String mediaCutterSaved(String fileName) {
    return 'Fichier enregistré : $fileName';
  }

  @override
  String mediaCutterLoadFailed(Object error) {
    return 'Impossible d’ouvrir le fichier : $error';
  }

  @override
  String mediaCutterSaveFailed(Object error) {
    return 'Échec de l’enregistrement : $error';
  }

  @override
  String get mediaCutterNoPartsToSave =>
      'Conservez au moins une partie avant d’enregistrer.';

  @override
  String get mediaCutterRestoreDeletedPart => 'Restaurer une partie supprimée';

  @override
  String get mediaCutterNoDeletedParts =>
      'Aucune partie supprimée à restaurer.';

  @override
  String get mediaCutterPartDeleteAction => 'Supprimer';

  @override
  String get mediaCutterPartTapHint =>
      'Touchez deux fois pour écouter cette partie. Utilisez les actions Modifier la partie, Supprimer ou Régler les effets.';

  @override
  String mediaCutterPartDeleted(String start, String end) {
    return 'Partie supprimée de $start à $end.';
  }

  @override
  String mediaCutterPartRestored(String start, String end) {
    return 'Partie restaurée de $start à $end.';
  }

  @override
  String get mediaCutterPartEffectsAction => 'Régler les effets';

  @override
  String get mediaCutterPartEditAction => 'Modifier la partie';

  @override
  String get mediaCutterPartEditDescription =>
      'Décalez le début ou la fin de la partie d’une seconde, puis écoutez la partie modifiée.';

  @override
  String mediaCutterPartAdjusted(String start, String end) {
    return 'Partie modifiée de $start à $end.';
  }

  @override
  String get mediaCutterPartEffectsTitle => 'Effets de la partie';

  @override
  String get mediaCutterPartEffectsDescription =>
      'Réglez le volume et l’effet uniquement pour cette partie.';

  @override
  String get mediaCutterPartVolumeLabel => 'Volume de la partie';

  @override
  String mediaCutterPartVolumeValue(int percent) {
    return 'Volume de la partie : $percent %';
  }

  @override
  String get mediaCutterPartEffect => 'Effet audio';

  @override
  String get mediaCutterPartEffectNone => 'Aucun effet';

  @override
  String get mediaCutterPartEffectEcho => 'Écho léger';

  @override
  String get mediaCutterPartEffectEchoRoom => 'Écho pièce';

  @override
  String get mediaCutterPartEffectEchoChamber => 'Écho chambre';

  @override
  String get mediaCutterPartEffectEchoCathedral => 'Écho cathédrale';

  @override
  String get mediaCutterPartEffectLargeRoom => 'Grande pièce';

  @override
  String get mediaCutterPartEffectSmallRoom => 'Petite pièce';

  @override
  String get mediaCutterPartEffectBathroom => 'Salle de bain';

  @override
  String get mediaCutterPartEffectTunnel => 'Tunnel';

  @override
  String get mediaCutterPartEffectRepeatEcho => 'Écho répété';

  @override
  String get mediaCutterPartEffectCorridor => 'Couloir';

  @override
  String get mediaCutterPartEffectDelay => 'Delay';

  @override
  String get mediaCutterPartEffectReverb => 'Réverbération légère';

  @override
  String get mediaCutterPartEffectChorus => 'Chorus';

  @override
  String get mediaCutterPartEffectPitchLow => 'Hauteur basse';

  @override
  String get mediaCutterPartEffectPitchVeryLow => 'Hauteur très basse';

  @override
  String get mediaCutterPartEffectPitchHigh => 'Hauteur haute';

  @override
  String get mediaCutterPartEffectPitchVeryHigh => 'Hauteur très haute';

  @override
  String get mediaCutterPartEffectRobot => 'Voix robot';

  @override
  String get mediaCutterPartEffectSuperRobot => 'Super robot';

  @override
  String get mediaCutterPartEffectHelicopter => 'Hélicoptère';

  @override
  String get mediaCutterPartEffectAlien => 'Vibrato alien';

  @override
  String get mediaCutterPartEffectBrightVoice => 'Voix plus claire';

  @override
  String get mediaCutterPartEffectDarkVoice => 'Voix plus sombre';

  @override
  String get mediaCutterPartEffectGhost => 'Fantôme';

  @override
  String get mediaCutterPartEffectTelephone => 'Téléphone';

  @override
  String get mediaCutterPartEffectOldRadio => 'Vieille radio';

  @override
  String get mediaCutterPartEffectMegaphone => 'Mégaphone';

  @override
  String get mediaCutterPartEffectUnderwater => 'Sous l’eau';

  @override
  String get mediaCutterPartEffectMonster => 'Monstre';

  @override
  String get mediaCutterPartEffectChipmunk => 'Voix aiguë';

  @override
  String get mediaCutterPartEffectDream => 'Rêve';

  @override
  String get mediaCutterPartEffectDistortion => 'Distorsion';

  @override
  String get mediaCutterPartEffectLoFi => 'Lo-fi';

  @override
  String get mediaCutterPartEffectReverseEcho => 'Écho inversé';

  @override
  String get mediaCutterPartEffectFadeIn => 'Fondu entrant';

  @override
  String get mediaCutterPartEffectFadeOut => 'Fondu sortant';

  @override
  String get mediaCutterPartEffectAmountLabel => 'Intensité de l’effet';

  @override
  String mediaCutterPartEffectAmountValue(int percent) {
    return 'Intensité de l’effet : $percent %';
  }

  @override
  String get mediaCutterPartPreviewAction => 'Écouter l’aperçu';

  @override
  String get mediaCutterPartEffectsSavedOnly =>
      'L’aperçu utilise le volume choisi. Les effets audio sont appliqués lors de l’enregistrement.';

  @override
  String mediaCutterPartEffectsApplied(String start, String end) {
    return 'Effets mis à jour pour la partie de $start à $end.';
  }

  @override
  String mediaCutterPartEffectsSummary(int percent, String effect) {
    return 'Volume $percent %, effet $effect';
  }

  @override
  String get mediaCutterGuidedModeTitle => 'Découpe guidée';

  @override
  String get mediaCutterGuidedModeDescription =>
      'Adapté aux débutants. Sélectionnez un point de début et un point de fin, écoutez la découpe, puis appliquez-la.';

  @override
  String get mediaCutterAdvancedModeTitle => 'Découpe avancée';

  @override
  String get mediaCutterAdvancedModeDescription =>
      'Inspiré des programmes de montage multimédia les plus connus. Il permet de diviser un fichier média en plusieurs parties et de supprimer celles que vous ne voulez pas.';

  @override
  String get mediaCutterChangeCutMode => 'Changer le type de découpe';

  @override
  String get mediaCutterGuidedSetStart => 'Début de la découpe';

  @override
  String get mediaCutterGuidedSetEnd => 'Fin de la découpe';

  @override
  String get mediaCutterGuidedApplyCut => 'Appliquer la découpe';

  @override
  String get mediaCutterGuidedListenCut => 'Écouter la découpe';

  @override
  String get mediaCutterGuidedModifyCut => 'Modifier la découpe';

  @override
  String get mediaCutterGuidedMoveStartBackOneSecond =>
      'Reculer le début de la découpe de 1 seconde';

  @override
  String get mediaCutterGuidedMoveStartForwardOneSecond =>
      'Avancer le début de la découpe de 1 seconde';

  @override
  String get mediaCutterGuidedMoveEndBackOneSecond =>
      'Reculer la fin de la découpe de 1 seconde';

  @override
  String get mediaCutterGuidedMoveEndForwardOneSecond =>
      'Avancer la fin de la découpe de 1 seconde';

  @override
  String get mediaCutterCutEditPrecisionLabel =>
      'Précision de modification de coupe';

  @override
  String mediaCutterCutEditPrecisionValue(String value) {
    return 'Précision de modification de coupe : $value';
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
    return 'Reculer le début de la coupe de $value';
  }

  @override
  String mediaCutterMoveStartForwardBy(String value) {
    return 'Avancer le début de la coupe de $value';
  }

  @override
  String mediaCutterMoveEndBackBy(String value) {
    return 'Reculer la fin de la coupe de $value';
  }

  @override
  String mediaCutterMoveEndForwardBy(String value) {
    return 'Avancer la fin de la coupe de $value';
  }

  @override
  String mediaCutterGuidedCutAdjusted(String start, String end) {
    return 'Découpe modifiée de $start à $end.';
  }

  @override
  String get mediaCutterGuidedNoCut => 'Aucune découpe';

  @override
  String get mediaCutterGuidedEffectsAction => 'Régler les effets du fichier';

  @override
  String get mediaCutterGuidedEffectsDescription =>
      'Réglez le volume et les effets pour tout le fichier obtenu.';

  @override
  String get mediaCutterGuidedFileTapHint =>
      'Touchez deux fois pour lire le fichier obtenu. Utilisez Régler les effets du fichier pour appliquer les effets à tout le fichier.';

  @override
  String mediaCutterGuidedStartSet(String start) {
    return 'Début de la découpe défini à $start.';
  }

  @override
  String mediaCutterGuidedEndSet(String start, String end) {
    return 'Fin de la découpe définie à $end. Découpe de $start à $end.';
  }

  @override
  String mediaCutterGuidedCutApplied(String start, String end) {
    return 'Découpe appliquée de $start à $end.';
  }

  @override
  String get mediaCutterGuidedNeedStartEnd =>
      'Définissez d’abord le début et la fin de la découpe.';

  @override
  String mediaCutterGuidedCutSummary(String start, String end) {
    return 'Découpe de $start à $end';
  }

  @override
  String mediaCutterGuidedMultipleCutSummary(int count, String cuts) {
    return '$count découpes : $cuts';
  }

  @override
  String get mediaCutterGuidedPendingCutExitMessage =>
      'Vous avez une découpe guidée non appliquée. Voulez-vous quitter sans la conserver ?';

  @override
  String mediaCutterSplitAddedAnnouncement(int partNumber) {
    return 'Division ajoutée. Partie $partNumber ajoutée.';
  }

  @override
  String get newsAddCommunitySource =>
      'Ajouter une source à la communauté Sonarpad';

  @override
  String get newsBrowseCommunitySources => 'Sources de la communauté';

  @override
  String get newsAddCommunityInstructions =>
      'Saisissez le titre de la source et l’URL du flux RSS ou du site web. Sonarpad utilisera la langue des actualités sélectionnée et, si vous saisissez un site, essaiera de trouver automatiquement le flux.';

  @override
  String get newsCommunitySourceName => 'Titre de la source';

  @override
  String get newsCommunitySourceUrl => 'URL du flux RSS ou du site web';

  @override
  String get newsCommunitySubmit => 'Vérifier et ajouter';

  @override
  String get newsCommunityChecking => 'Vérification du flux ou du site...';

  @override
  String get newsCommunityMissingFields =>
      'Saisissez le titre et l’URL du flux ou du site.';

  @override
  String get newsCommunityAdded =>
      'Source ajoutée correctement à la communauté Sonarpad.';

  @override
  String newsCommunityAddError(Object error) {
    return 'Erreur lors de l’ajout de la source : $error';
  }

  @override
  String newsCommunitySelectedLanguage(Object language) {
    return 'Langue sélectionnée : $language';
  }

  @override
  String get newsCommunitySourcesTitle => 'Sources de la communauté';

  @override
  String get searchDocuments => 'Rechercher des documents';

  @override
  String get searchSonarpadCommunitySources =>
      'Rechercher des sources d’actualités de la communauté Sonarpad';

  @override
  String get newsCommunitySourcesEmpty =>
      'Aucune source de la communauté disponible pour cette langue.';

  @override
  String newsCommunitySourcesError(Object error) {
    return 'Erreur de chargement des sources de la communauté : $error';
  }

  @override
  String newsCommunitySourceAddedToLibrary(Object name) {
    return '$name ajoutée à votre bibliothèque d’actualités.';
  }

  @override
  String newsCommunityAddToLibraryError(Object error) {
    return 'Erreur lors de l’ajout à la bibliothèque : $error';
  }

  @override
  String get newsCommunitySourceTapHint =>
      'Touchez pour l’ajouter à votre bibliothèque d’actualités.';

  @override
  String get developerModeEnabled => 'Mode développeur activé.';

  @override
  String get developerModeDisabled => 'Mode développeur désactivé.';

  @override
  String get developerSectionTitle => 'Développeur';

  @override
  String get developerUseExperimentalFlutterRenderer =>
      'Utiliser le moteur de rendu Flutter expérimental';

  @override
  String get developerUseExperimentalFlutterRendererHint =>
      'Désactive temporairement UIKit pour comparer VoiceOver avec Flutter pur.';

  @override
  String get letterJumpSelectLetter => 'Sélectionner une lettre';

  @override
  String get letterJumpSelected => 'sélectionnée';

  @override
  String get settingsToggleOn => 'Activé';

  @override
  String get settingsToggleOff => 'Désactivé';

  @override
  String get radioDirectoryLoading =>
      'Mise à jour des pays et langues radio...';

  @override
  String get recentRadios => 'Radios récentes';

  @override
  String get radioNextPage => 'Suivants';

  @override
  String radioPageOf(Object current, Object total) {
    return 'Page $current sur $total';
  }

  @override
  String radioPageCurrent(Object current) {
    return 'Page $current';
  }

  @override
  String get radioNoResultsWithQuery =>
      'Aucune radio trouvée. Essayez seulement le nom de la station, sans genre, ou changez langue/pays.';

  @override
  String get radioNoResultsGeneric =>
      'Aucune radio trouvée. Essayez une autre langue, un autre pays ou un autre genre.';

  @override
  String radioSearchRawError(Object error) {
    return 'Erreur de recherche radio : $error';
  }

  @override
  String get radioBrowserConnectionError =>
      'Erreur de connexion à Radio Browser. Réessayez plus tard.';

  @override
  String get documentIndexLoadingMessage =>
      'Chargement de l’indice en cours... Veuillez patienter.';

  @override
  String get documentIndexUnavailableMessage =>
      'Indice non disponible pour cet EPUB.';

  @override
  String mediaCutterVolumeSummary(Object percent) {
    return 'volume $percent %';
  }

  @override
  String mediaCutterDurationSummary(Object duration) {
    return 'durée $duration';
  }

  @override
  String get mediaCutterDurationHourOne => 'heure';

  @override
  String get mediaCutterDurationHourFew => 'heures';

  @override
  String get mediaCutterDurationHourMany => 'heures';

  @override
  String get mediaCutterDurationMinuteOne => 'minute';

  @override
  String get mediaCutterDurationMinuteFew => 'minutes';

  @override
  String get mediaCutterDurationMinuteMany => 'minutes';

  @override
  String get mediaCutterDurationSecondOne => 'seconde';

  @override
  String get mediaCutterDurationSecondFew => 'secondes';

  @override
  String get mediaCutterDurationSecondMany => 'secondes';

  @override
  String get mediaCutterDurationAnd => 'et';

  @override
  String mediaCutterSeekStepButton(Object step) {
    return 'Régler le déplacement du fichier média : $step';
  }

  @override
  String get mediaCutterSeekStepTitle => 'Déplacement du fichier média';

  @override
  String mediaCutterSeekStepSelected(Object step) {
    return 'Déplacement du fichier média réglé sur $step.';
  }

  @override
  String get mediaCutterPartEffectBackwards => 'À l’envers';

  @override
  String get mediaCutterPartEffectTalkingGuitar => 'Guitare parlante';

  @override
  String get mediaCutterPartEffectMosquito => 'Moustique';

  @override
  String get mediaCutterPartEffectOneOfMany => 'Une voix, plusieurs chanteurs';

  @override
  String get mediaCutterPartEffectOrganVocoder => 'Orgue parlant';

  @override
  String get mediaCutterPartEffectWarped => 'Déformé';

  @override
  String get mediaCutterPartEffectSwirling => 'Tourbillon stéréo';

  @override
  String get mediaCutterPartEffectVader => 'Voix sombre cinématographique';

  @override
  String get mediaCutterPartEffectMetallic => 'Métallique';

  @override
  String get mediaCutterPartEffectSongbird => 'Oiseau chanteur';

  @override
  String get mediaCutterPartEffectExterminator => 'Exterminator';

  @override
  String get mediaCutterPartEffectRainAndThunder => 'Pluie et tonnerre';

  @override
  String get mediaCutterPartEffectJungle => 'Jungle';

  @override
  String get mediaCutterPartEffectCrowd => 'Foule';

  @override
  String get mediaCutterPartEffectSlotMachines => 'Machines à sous';

  @override
  String get mediaCutterPartEffectTraffic => 'Circulation';

  @override
  String get mediaCutterPartEffectSpaceship => 'Vaisseau spatial';

  @override
  String get mediaCutterPartEffectCricket => 'Grillon';

  @override
  String get mediaCutterPartEffectSiren => 'Sirène';

  @override
  String get mediaCutterPartEffectSleighBells => 'Grelots';

  @override
  String get mediaCutterPartEffectDj => 'DJ et scratch';

  @override
  String get mediaCutterPartEffectApplause => 'Applaudissements';

  @override
  String get mediaCutterPartEffectBadMelody => 'Mélodie fausse';

  @override
  String get mediaCutterPartEffectBadHarmony => 'Harmonie dissonante';

  @override
  String get mediaCutterPartEffectWarmVoice => 'Voix chaude';

  @override
  String get mediaCutterPartEffectTurtle => 'Tortue';

  @override
  String get mediaCutterPartEffectHaunting => 'Hanté';

  @override
  String get radioPreviousPage => 'Précédents';

  @override
  String get noRecentRadios => 'Aucune radio récente.';

  @override
  String get radioBrowseByCity => 'Parcourir par ville';

  @override
  String get radioCityInputHint => 'Entrez le nom de la ville...';

  @override
  String get openItem => 'Ouvrir';

  @override
  String get clearSearch => 'Effacer la recherche';

  @override
  String get clearText => 'Effacer le texte';

  @override
  String clearedTextAnnouncement(String value) {
    return '$value supprimé.';
  }

  @override
  String get textDeletedAnnouncement => 'Texte supprimé.';

  @override
  String get fileTypeLabel => 'Fichier';

  @override
  String get cinemaTrailerLoading => 'Chargement de la bande-annonce';

  @override
  String get cinemaNoTrailer => 'Aucune bande-annonce disponible pour ce film';

  @override
  String get radioScheduleHours => 'Heures';

  @override
  String get radioScheduleSelectHours => 'Sélectionner les heures';

  @override
  String get radioScheduleMinutes => 'Minutes';

  @override
  String get radioScheduleSelectMinutes => 'Sélectionner les minutes';

  @override
  String radioScheduleLabeledValue(Object label, Object value) {
    return '$label : $value';
  }

  @override
  String get radioScheduleStopCurrentFirst =>
      'Arrêtez l’enregistrement en cours avant d’en programmer un nouveau.';

  @override
  String get radioScheduleStartTime => 'Heure de début';

  @override
  String get radioScheduleEndTime => 'Heure de fin';

  @override
  String get radioScheduleDialogTitle => 'Programmer un enregistrement';

  @override
  String get radioScheduleOpenRequirement =>
      'L’enregistrement programmé continue de fonctionner lorsque vous naviguez dans les autres écrans de Sonarpad. Sonarpad doit rester ouvert ; si l’application est fermée ou suspendue par le système, le démarrage de l’enregistrement n’est pas garanti.';

  @override
  String radioScheduleStartTimeValue(Object time) {
    return 'Heure de début : $time';
  }

  @override
  String radioScheduleEndTimeValue(Object time) {
    return 'Heure de fin : $time';
  }

  @override
  String get radioScheduleOptionalTitle => 'Titre facultatif';

  @override
  String get radioScheduleTitleHint =>
      'Laisser vide pour utiliser le nom de la radio ou de la TV';

  @override
  String get radioScheduleAction => 'Programmer';

  @override
  String radioScheduledRecordingRange(Object start, Object end) {
    return 'Enregistrement programmé : $start - $end.';
  }

  @override
  String get radioScheduledRecordingAlreadyActive =>
      'Enregistrement programmé non démarré : un autre enregistrement est déjà en cours.';

  @override
  String get radioScheduledRecordingStarted =>
      'Enregistrement programmé démarré.';

  @override
  String radioScheduledRecordingError(Object error) {
    return 'Erreur d’enregistrement programmé : $error';
  }

  @override
  String get radioScheduledRecordingSaved =>
      'Enregistrement programmé enregistré.';

  @override
  String radioScheduledRecordingSaveError(Object error) {
    return 'Erreur lors de l’enregistrement de l’enregistrement programmé : $error';
  }

  @override
  String get radioScheduledRecordingCancelled =>
      'Enregistrement programmé annulé.';

  @override
  String radioScheduledRecordingRangeWithTitle(
    Object start,
    Object end,
    Object title,
  ) {
    return 'Enregistrement programmé : $start - $end. Titre : $title.';
  }

  @override
  String get radioScheduleCancelAction => 'Annuler l’enregistrement programmé';

  @override
  String get radioLanguageTr => 'Turc';

  @override
  String get radioCountryOptionTr => 'Turquie';

  @override
  String get radioCommunityLanguageTurkish => 'Turc';

  @override
  String get simplifiedChineseLanguageName => 'Chinois simplifié';

  @override
  String get chinaCountryName => 'Chine';

  @override
  String get technicalErrorGeneric => 'Erreur technique. Réessayez.';

  @override
  String get onlineVideoPreparationFailed => 'Impossible de préparer la vidéo.';

  @override
  String cinemaTrailerTitle(String title) {
    return 'Bande-annonce : $title';
  }

  @override
  String mediaCutterExportPartProgress(int index, int total) {
    return 'Partie $index sur $total';
  }

  @override
  String get mediaCutterExportFinalVerification => 'Vérification finale';

  @override
  String get mediaCutterExportMergeParts => 'Fusion des parties';

  @override
  String get mediaCutterExportFileCheck => 'Vérification du fichier';

  @override
  String get mediaCutterExportPublishing => 'Publication';

  @override
  String get mediaCutterExportCompletion => 'Finalisation';

  @override
  String get mediaCutterAddTrack => 'Ajouter une nouvelle piste';

  @override
  String get mediaCutterChooseAudioTrack => 'Choisir un fichier audio';

  @override
  String mediaCutterAddedTrackSelected(String name) {
    return 'Fichier audio sélectionné : $name';
  }

  @override
  String get mediaCutterOriginalTrackVolume => 'Volume de la piste d’origine';

  @override
  String get mediaCutterNewTrackVolume => 'Volume de la nouvelle piste';

  @override
  String get mediaCutterLoopNewTrack => 'Lire la nouvelle piste en boucle';

  @override
  String get mediaCutterPreviewNewTrack => 'Écouter l’aperçu';

  @override
  String get mediaCutterFinalizeTrack => 'Finaliser';

  @override
  String mediaCutterAddedTrackApplied(String name) {
    return 'Nouvelle piste ajoutée : $name';
  }

  @override
  String get mediaCutterAddedTrackInvalidAudio =>
      'Le fichier sélectionné ne contient pas de piste audio valide.';

  @override
  String get mediaCutterAddedTrackPreviewPreparing =>
      'Préparation de l’aperçu…';

  @override
  String get mediaCutterAddedTrackPreviewFailed =>
      'Impossible de créer l’aperçu.';

  @override
  String get mediaCutterMixingAddedTrack => 'Mixage de la nouvelle piste';

  @override
  String get podcastImportIntoMediaCutter =>
      'Importer dans Découper un fichier multimédia';

  @override
  String get preserveMedia => 'Conserver le contenu';

  @override
  String get preserveMediaSaving => 'Enregistrement du contenu…';

  @override
  String get preserveMediaSaved =>
      'Contenu enregistré dans les Documents de Sonarpad.';

  @override
  String get preserveMediaError => 'Impossible de conserver le contenu.';

  @override
  String get mediaProcessingCompleted => 'Traitement terminé.';

  @override
  String get saveInSonarpadDocuments =>
      'Enregistrer dans les Documents de Sonarpad';

  @override
  String get mediaCutterProcess => 'Traiter';

  @override
  String get sonarTubeGoToChannel => 'Aller à la chaîne';

  @override
  String get sonarTubeViewComments => 'Voir les commentaires';

  @override
  String get sonarTubeComments => 'Commentaires';

  @override
  String get sonarTubeNoComments => 'Aucun commentaire disponible.';

  @override
  String get sonarTubeLoadMoreComments => 'Charger plus de commentaires';

  @override
  String get sonarTubeTranscribeVideo => 'Transcrire la vidéo';

  @override
  String get sonarTubeTranscript => 'Transcription';

  @override
  String get sonarTubeNoTranscript =>
      'Aucune transcription n’est disponible pour cette vidéo.';

  @override
  String get sonarTubeCopyTranscript => 'Copier la transcription';

  @override
  String get sonarTubeTranscriptCopied =>
      'Transcription copiée dans le presse-papiers';

  @override
  String get sonarTubeTranscriptSavedInDocuments =>
      'La transcription a été enregistrée dans Documents.';

  @override
  String get copyToClipboard => 'Copier dans le presse-papiers';

  @override
  String get textCopiedToClipboard => 'Texte copié dans le presse-papiers';

  @override
  String get protectDocumentWithPassword => 'Protéger par mot de passe';

  @override
  String get removeDocumentPasswordProtection =>
      'Supprimer la protection par mot de passe';

  @override
  String get documentPassword => 'Mot de passe';

  @override
  String get confirmDocumentPassword => 'Confirmer le mot de passe';

  @override
  String get chooseDocumentPassword =>
      'Saisissez un mot de passe et confirmez-le. Il sera demandé avant d’ouvrir ou de partager ce document.';

  @override
  String get enterCurrentDocumentPassword =>
      'Saisissez le mot de passe actuel pour supprimer la protection.';

  @override
  String get documentPasswordRequired => 'Saisissez un mot de passe.';

  @override
  String get documentPasswordsDoNotMatch =>
      'Les mots de passe ne correspondent pas.';

  @override
  String get incorrectDocumentPassword => 'Mot de passe incorrect.';

  @override
  String get documentPasswordProtectionEnabled =>
      'Protection par mot de passe activée.';

  @override
  String get documentPasswordProtectionRemoved =>
      'Protection par mot de passe supprimée.';

  @override
  String get documentPasswordRequiredTitle => 'Mot de passe requis';

  @override
  String get enterDocumentPasswordToShare =>
      'Ce document est protégé. Saisissez le mot de passe pour poursuivre le partage.';

  @override
  String get enterDocumentPasswordToOpen =>
      'Ce document est protégé. Saisissez le mot de passe pour l’ouvrir.';

  @override
  String get documentPasswordProtectedStatus => 'Protégé par mot de passe';

  @override
  String get rename => 'Renommer';

  @override
  String get renameRecording => 'Renommer l’enregistrement';

  @override
  String get newRecordingName => 'Nouveau nom de l’enregistrement';

  @override
  String get recordingCannotRenameWhileInProgress =>
      'Impossible de renommer un enregistrement en cours.';

  @override
  String get recordingNameAlreadyExists =>
      'Un enregistrement portant ce nom existe déjà.';

  @override
  String get renameDocument => 'Renommer le document';

  @override
  String get newDocumentName => 'Nouveau nom du document';

  @override
  String get documentNameAlreadyExists =>
      'Un document portant ce nom existe déjà.';

  @override
  String get recordingExitPrompt =>
      'L’enregistrement est en cours. Voulez-vous l’arrêter ou continuer l’enregistrement ?';

  @override
  String get continueRecording => 'Continuer l’enregistrement';

  @override
  String get settingsShowOnlyMultilingualEdgeVoices =>
      'Afficher uniquement les voix multilingues';

  @override
  String get weatherAirQuality => 'Qualité de l’air';

  @override
  String get weatherAirQualityGood => 'Bonne';

  @override
  String get weatherAirQualityFair => 'Correcte';

  @override
  String get weatherAirQualityModerate => 'Modérée';

  @override
  String get weatherAirQualityPoor => 'Mauvaise';

  @override
  String get weatherAirQualityVeryPoor => 'Très mauvaise';

  @override
  String get weatherAirQualityExtremelyPoor => 'Extrêmement mauvaise';

  @override
  String get sonarpadAudiodescriptionsTitle => 'Audiodescriptions Sonarpad';

  @override
  String get sonarpadAudiodescriptionsAll =>
      'Toutes les audiodescriptions Sonarpad';

  @override
  String get sonarpadAudiodescriptionsSearchHint =>
      'Rechercher un film, une série ou un épisode';

  @override
  String get sortBy => 'Trier par';

  @override
  String get sortAlphabetical => 'Alphabétique';

  @override
  String get sortChronological => 'Chronologique';

  @override
  String get contentUnavailable => 'Contenu indisponible.';

  @override
  String get downloadUnavailable => 'Téléchargement indisponible.';

  @override
  String get sonarTubeChannelPlaylists => 'Playlists';

  @override
  String get sonarTubeChannelShorts => 'Shorts';

  @override
  String sonarTubeVideoCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vidéos',
      one: '1 vidéo',
    );
    return '$_temp0';
  }

  @override
  String get sonarTubeViewDescription => 'Voir la description';

  @override
  String get sonarTubeDescription => 'Description';

  @override
  String get sonarTubeNoDescription =>
      'Aucune description n’est disponible pour cette vidéo.';

  @override
  String get pyannoteTestTitle => 'Test pyannote mobile';

  @override
  String get pyannoteTestInstructions =>
      'Ce test utilise le même modèle ONNX pyannote que Windows. Pour la première comparaison, utilisez le test rapide sur les 2 premières minutes.';

  @override
  String get pyannoteQuickTest => 'Test rapide pyannote : 2 premières minutes';

  @override
  String get pyannoteFullTest => 'Test complet pyannote : fichier entier';

  @override
  String get pyannoteShareArtifacts =>
      'Partager le WAV canonique et le résultat JSON mobile';

  @override
  String get pyannoteInitialStatus =>
      'Choisissez un fichier audio ou vidéo. Pour la première comparaison, utilisez le test rapide.';

  @override
  String get pyannotePreparingQuick =>
      'Préparation du test rapide sur les 2 premières minutes...';

  @override
  String get pyannotePreparingFull => 'Préparation du test complet...';

  @override
  String get pyannoteCompletedStatus =>
      'Test mobile terminé. Partagez le WAV et le JSON et utilisez le même WAV pour le test Windows.';

  @override
  String get pyannoteFilesUnavailable =>
      'Les fichiers du dernier test ne sont plus disponibles.';

  @override
  String get pyannoteFailure => 'Le test pyannote a échoué.';

  @override
  String get pyannoteShareText =>
      'Sonarpad : test de parité pyannote mobile. Utilisez également le WAV canonique joint pour le test Windows.';

  @override
  String get pyannoteShareSubject => 'Test pyannote Sonarpad';

  @override
  String get pyannoteBenchmark10Min =>
      'Benchmark pyannote : 10 premières minutes';

  @override
  String get pyannoteBenchmarkPreparing =>
      'Benchmark pyannote en cours sur les 10 premières minutes...';

  @override
  String get pyannoteBenchmarkCompleted =>
      'Benchmark terminé. Les résultats détaillés ont été enregistrés dans le journal de Sonarpad.';

  @override
  String get pyannoteCandidateValidation5x10m =>
      'Valider le pas 2 + marge 0,35 sur cinq extraits de 10 minutes';

  @override
  String get pyannoteCandidateValidationPreparing =>
      'Validation pyannote en cours sur cinq extraits du film...';

  @override
  String get pyannoteCandidateValidationPassed =>
      'Validation terminée : pas 2 + marge 0,35 a satisfait aux critères de sécurité. Consultez le journal pour les détails.';

  @override
  String get pyannoteCandidateValidationFailed =>
      'Validation terminée : pas 2 + marge 0,35 n’a pas satisfait à tous les critères de sécurité. Consultez le journal pour les détails.';

  @override
  String get pyannoteXnnpackBenchmark10Min =>
      'Benchmark CPU vs XNNPACK : 10 premières minutes';

  @override
  String get pyannoteXnnpackBenchmarkPreparing =>
      'Comparaison du CPU et de XNNPACK sur les 10 premières minutes...';

  @override
  String get pyannoteXnnpackBenchmarkCompleted =>
      'Benchmark CPU vs XNNPACK terminé. Consultez le journal pour la parité et la vitesse.';

  @override
  String get audioDescriptionCreateAiTitle =>
      'Créer une audiodescription avec l’IA';

  @override
  String get audioDescriptionChooseVideo => 'Choisir une vidéo';

  @override
  String get audioDescriptionAiService => 'Service IA';

  @override
  String get audioDescriptionUseGeminiKey => 'Utiliser une clé API Gemini';

  @override
  String get audioDescriptionUseSonarpadAi => 'Utiliser le service Sonarpad AI';

  @override
  String get audioDescriptionGeminiApiKey => 'Clé API Gemini';

  @override
  String get audioDescriptionGeminiModel => 'Modèle Gemini';

  @override
  String get audioDescriptionRefreshModels => 'Actualiser la liste des modèles';

  @override
  String get audioDescriptionRefreshingModels => 'Actualisation des modèles...';

  @override
  String get audioDescriptionSonarpadCode => 'Code personnel Sonarpad AI';

  @override
  String get audioDescriptionActivateSonarpad =>
      'Activer / vérifier Sonarpad AI';

  @override
  String get audioDescriptionActivatingSonarpad =>
      'Activation de Sonarpad AI...';

  @override
  String get audioDescriptionServerManagedModel =>
      'Géré par le service Sonarpad AI';

  @override
  String get audioDescriptionLanguage => 'Langue de l’audiodescription';

  @override
  String get audioDescriptionCustomInstructions =>
      'Consignes pour Gemini (facultatif). Par exemple, décris surtout les vêtements ou utilise un langage plus simple.';

  @override
  String get audioDescriptionDetailLevel => 'Niveau de détail';

  @override
  String get audioDescriptionDetailConcise => 'Brève';

  @override
  String get audioDescriptionDetailNormal => 'Normal';

  @override
  String get audioDescriptionDetailDetailed => 'Détaillée';

  @override
  String get audioDescriptionDetailIntensive => 'Intensive';

  @override
  String get audioDescriptionExtendedPauses =>
      'Activer les pauses prolongées lorsqu’une description ne tient pas dans un silence';

  @override
  String get audioDescriptionRecognizeCharacters =>
      'Essayer de reconnaître les personnages et utiliser leurs noms';

  @override
  String get audioDescriptionMp3Bitrate => 'Débit MP3';

  @override
  String get audioDescriptionSourceVolume => 'Volume du film';

  @override
  String get audioDescriptionSourceVolumeHint =>
      'Réglez le volume de base du film. Il est automatiquement réduit davantage pendant l’audiodescription.';

  @override
  String get audioDescriptionAudioNormal => 'Normal';

  @override
  String get audioDescriptionMixPreview =>
      'Écouter l’essai avec le film et la voix';

  @override
  String get audioDescriptionMixPreviewPreparing =>
      'Préparation de l’essai audio';

  @override
  String get audioDescriptionMixPreviewStop => 'Arrêter l’essai audio';

  @override
  String get audioDescriptionMixPreviewPhrase =>
      'Essai d’audiodescription avec atténuation automatique du son.';

  @override
  String get audioDescriptionMixPreviewHint =>
      'Après le réglage du volume, un bref essai démarre avec un extrait du film, la voix choisie et la réduction automatique du son du film.';

  @override
  String get audioDescriptionSaveProject =>
      'Enregistrer aussi le projet pour des modifications ultérieures';

  @override
  String get audioDescriptionCreate => 'Créer l’audiodescription';

  @override
  String get audioDescriptionVoiceTesting => 'Test de la voix...';

  @override
  String get audioDescriptionApiKeyRequired => 'Saisissez une clé API Gemini.';

  @override
  String get audioDescriptionModelsUpdated =>
      'Liste des modèles Gemini mise à jour.';

  @override
  String get audioDescriptionModelsError =>
      'Impossible d’actualiser la liste des modèles Gemini.';

  @override
  String get audioDescriptionSonarpadCodeRequired =>
      'Saisissez votre code personnel Sonarpad AI.';

  @override
  String get audioDescriptionSonarpadActivated =>
      'Sonarpad AI est actif sur cet appareil.';

  @override
  String get audioDescriptionSonarpadActivationError =>
      'Impossible d’activer ou de vérifier Sonarpad AI.';

  @override
  String get audioDescriptionSonarpadDeviceLimitReached =>
      'Le nombre maximal d’appareils associés à ce code Sonarpad AI a été atteint. Supprimez un appareil déjà associé ou contactez l’assistance.';

  @override
  String get audioDescriptionSonarpadBalance => 'Crédit Sonarpad AI';

  @override
  String get audioDescriptionSonarpadBalanceUnavailable =>
      'Crédit indisponible.';

  @override
  String get audioDescriptionSonarpadInsufficientCredit =>
      'Le crédit est insuffisant. Rechargez votre clé API pour continuer à audiodescrire vos contenus.';

  @override
  String get audioDescriptionEdgeVoiceReady =>
      'La voix Edge sélectionnée est disponible.';

  @override
  String get audioDescriptionChooseVideoFirst =>
      'Choisissez d’abord un fichier vidéo.';

  @override
  String get audioDescriptionStagePreparing => 'Préparation de la vidéo...';

  @override
  String get audioDescriptionStageDialogue =>
      'Détection des dialogues avec pyannote...';

  @override
  String get audioDescriptionStageVideo => 'Préparation des segments vidéo...';

  @override
  String get audioDescriptionStageGemini =>
      'Génération des audiodescriptions avec l’IA...';

  @override
  String get audioDescriptionStageTts => 'Création des voix...';

  @override
  String get audioDescriptionStageMixing => 'Création du MP3 audiodescrit...';

  @override
  String get audioDescriptionCompleted => 'Audiodescription terminée.';

  @override
  String get audioDescriptionCancelled =>
      'Création de l’audiodescription annulée.';

  @override
  String get audioDescriptionCancelling => 'Annulation...';

  @override
  String get audioDescriptionGenerationFailed =>
      'Échec de la création de l’audiodescription.';

  @override
  String get audioDescriptionGetGeminiKey => 'Obtenir une clé API Gemini';

  @override
  String get audioDescriptionKeepCharacterCatalog =>
      'Enregistrer et mettre à jour le catalogue des personnages : utile pour une série';

  @override
  String get audioDescriptionCharacterCatalogChoose =>
      'Choisir un catalogue de personnages enregistré';

  @override
  String get audioDescriptionCharacterCatalogNew => 'Nouveau catalogue';

  @override
  String get audioDescriptionCharacterCatalogNameTitle =>
      'Catalogue des personnages';

  @override
  String get audioDescriptionCharacterCatalogNamePrompt =>
      'Comment souhaitez-vous nommer le catalogue des personnages ?';

  @override
  String get audioDescriptionCharacterCatalogNameError =>
      'Saisissez un nom pour le catalogue des personnages.';

  @override
  String get audioDescriptionCharacterCatalogSaved =>
      'Catalogue des personnages mis à jour.';

  @override
  String get audioDescriptionCharacterCatalogSaveWarning =>
      'L’audiodescription a été créée, mais le catalogue des personnages n’a pas pu être enregistré :';

  @override
  String get audioDescriptionRecognizeScreenText =>
      'Reconnaître le texte important à l’écran et l’inclure dans l’audiodescription';

  @override
  String get audioDescriptionHighDemandTitle => 'Service IA très sollicité';

  @override
  String get audioDescriptionHighDemandMessage =>
      'Le service IA est toujours indisponible après plusieurs tentatives. Continuer à attendre et réessayer ?';

  @override
  String get audioDescriptionContinueWaiting => 'Continuer à attendre';

  @override
  String get audioDescriptionStopGeneration => 'Arrêter';

  @override
  String get audioDescriptionQuotaTitle => 'Quota Gemini épuisé';

  @override
  String get audioDescriptionQuotaMessage =>
      'Le modèle Gemini actuel a épuisé son quota. Vous pouvez choisir un autre modèle, continuer à attendre ou arrêter.';

  @override
  String get audioDescriptionSwitchModel => 'Choisir un autre modèle';

  @override
  String get audioDescriptionOverlapTitle => 'Solution de dernier recours';

  @override
  String get audioDescriptionOverlapMessage =>
      'Aucune description générée ne tient en toute sécurité dans les espaces sans dialogue. Voulez-vous utiliser le dernier recours qui peut placer la narration sur les dialogues ? Il n’est jamais activé automatiquement.';

  @override
  String get audioDescriptionAllowOverlap => 'Utiliser le dernier recours';

  @override
  String get audioDescriptionResumeTitle =>
      'Travail d’audiodescription précédent trouvé';

  @override
  String get audioDescriptionResumeMessage =>
      'Sonarpad a trouvé un point de reprise compatible. Reprendre depuis le dernier segment terminé ou recommencer depuis le début ?';

  @override
  String get audioDescriptionResume => 'Reprendre';

  @override
  String get audioDescriptionRestart => 'Recommencer';

  @override
  String get audioDescriptionStageBriefRetry =>
      'Nouvelle analyse avec des descriptions brèves...';

  @override
  String get audioDescriptionBriefRetryTitle =>
      'Réessayer avec des descriptions brèves';

  @override
  String get audioDescriptionBriefRetryMessage =>
      'Aucune description générée ne tient de manière sûre dans les espaces sans dialogue. Avant d’autoriser une narration sur les dialogues, voulez-vous relancer une fois l’analyse avec des descriptions très brèves ?';

  @override
  String get audioDescriptionRetryBrief => 'Réessayer en mode Bref';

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
      'Voulez-vous vraiment annuler la création de l’audiodescription ?';

  @override
  String get audioDescriptionEditProject => 'Modifier un projet existant';

  @override
  String get audioDescriptionFindProject =>
      'Rechercher dans les Documents Sonarpad';

  @override
  String get audioDescriptionBrowseProject => 'Parcourir…';

  @override
  String get audioDescriptionNoSavedProjects =>
      'Aucun projet trouvé dans les Documents Sonarpad.';

  @override
  String get audioDescriptionContinueAi =>
      'Continuer l’audiodescription avec l’IA';

  @override
  String get audioDescriptionNoCheckpoint =>
      'Aucune audiodescription interrompue trouvée pour cette vidéo. Sélectionnez la vidéo originale utilisée précédemment.';

  @override
  String get sonarTubeSaveFormatPrompt =>
      'Choisissez le format d’enregistrement';

  @override
  String get sonarTubeSaveAsMp4 => 'Enregistrer en MP4';

  @override
  String get sonarTubeSaveAsMp3 => 'Enregistrer en MP3';

  @override
  String get developerReportText => 'Description du signalement';

  @override
  String get audioDescriptionCreateVideoOutput =>
      'Enregistrer l’audiodescription dans la vidéo';

  @override
  String get audioDescriptionLoadCharacterCatalog =>
      'Charger le catalogue des personnages';

  @override
  String get audioDescriptionImportCharacterCatalog =>
      'Importer un catalogue depuis un fichier';

  @override
  String get audioDescriptionCharacterCatalogLoaded =>
      'Catalogue des personnages chargé.';

  @override
  String get audioDescriptionCreateWithAi =>
      'Créer une audiodescription avec l’IA';

  @override
  String get settingsHomeCustomization => 'Personnaliser l’écran d’accueil';

  @override
  String get settingsHomeCustomizationHint =>
      'Choisissez les éléments à afficher et, sans catégories, leur ordre.';

  @override
  String get homeCategories => 'Catégories';

  @override
  String get homeCategoriesHint =>
      'Regrouper les éléments de l’écran d’accueil par catégories.';

  @override
  String get homeVisibleItems => 'Éléments visibles';

  @override
  String get homeReorderItems => 'Réorganiser les éléments';

  @override
  String get homeResetDefaults => 'Rétablir les valeurs par défaut';

  @override
  String get homeResetDefaultsConfirmTitle => 'Rétablir l’écran d’accueil ?';

  @override
  String get homeResetDefaultsConfirmMessage =>
      'Toutes les fonctions disponibles seront de nouveau affichées, les catégories seront activées et les ordres personnalisés seront supprimés.';

  @override
  String get homeResetDefaultsDone =>
      'L’écran d’accueil a été rétabli aux valeurs par défaut.';

  @override
  String get homeReorderTitle => 'Réorganiser l’écran d’accueil';

  @override
  String get homeMoveItem => 'Déplacer l’élément';

  @override
  String get homeDigitalLibrary => 'Bibliothèque numérique';

  @override
  String get homeTv => 'TV';

  @override
  String get homeRaiPlay => 'RaiPlay';

  @override
  String get homeLa7Play => 'LA7 Play';

  @override
  String get homeRaiPlaySound => 'RaiPlay Sound';

  @override
  String get homeOpeningHours => 'Horaires d’ouverture';

  @override
  String get homeDirectory => 'Rechercher des lieux et des activités';

  @override
  String get treccaniTitle => 'Encyclopédie Treccani';

  @override
  String get treccaniSearchLabel => 'Rechercher dans l’Encyclopédie Treccani';

  @override
  String get treccaniNoResults => 'Aucune entrée Treccani trouvée';

  @override
  String get treccaniWholeEntry => 'Entrée complète';

  @override
  String get joinMediaTitle => 'Fusionner des fichiers multimédias';

  @override
  String get joinMediaDescription =>
      'Ajoutez au moins deux fichiers audio ou vidéo, choisissez leur ordre et le format de sortie, puis réunissez-les en un seul fichier.';

  @override
  String get joinMediaAddFiles => 'Ajouter des fichiers multimédias';

  @override
  String get joinMediaLoadingFiles => 'Vérification des fichiers sélectionnés…';

  @override
  String get joinMediaFilesTitle => 'Fichiers à fusionner';

  @override
  String get joinMediaNoFiles => 'Aucun fichier ajouté.';

  @override
  String get joinMediaVideoLabel => 'Vidéo';

  @override
  String get joinMediaAudioLabel => 'Audio';

  @override
  String get joinMediaActionsHint =>
      'Actions disponibles : Monter, Descendre, Supprimer.';

  @override
  String get joinMediaRemove => 'Supprimer';

  @override
  String get joinMediaOutputMp4 =>
      'Format de sortie : MP4. Les éléments uniquement audio utilisent un écran noir ; un silence est ajouté aux vidéos sans audio.';

  @override
  String get joinMediaOutputMp3 => 'Format de sortie : MP3.';

  @override
  String get joinMediaJoin => 'Fusionner';

  @override
  String get joinMediaFileSkipped =>
      'Un fichier a été ignoré car il est inaccessible ou ne contient aucun audio ou vidéo utilisable.';

  @override
  String get joinMediaFilesAdded => 'Fichiers multimédias ajoutés.';

  @override
  String get joinMediaRemoved => 'Élément supprimé.';

  @override
  String get joinMediaNeedTwoFiles =>
      'Ajoutez au moins deux fichiers à fusionner.';

  @override
  String get joinMediaProcessing => 'Fusion des fichiers multimédias';

  @override
  String get joinMediaCancelled => 'Fusion annulée.';

  @override
  String get joinMediaFailed =>
      'Impossible de fusionner les fichiers multimédias.';

  @override
  String get joinMediaPreparing => 'Préparation';

  @override
  String get joinMediaNormalizing => 'Préparation du fichier';

  @override
  String get joinMediaMerging => 'Fusion des fichiers';

  @override
  String get joinMediaVerifying => 'Vérification finale';

  @override
  String get joinMediaCompleting => 'Finalisation';

  @override
  String get joinMediaCompleted =>
      'Fusion terminée. Choisissez où enregistrer le fichier.';

  @override
  String get joinMediaFormat => 'Format de fusion';

  @override
  String get joinMediaChooseFormat => 'Choisir le format de fusion';

  @override
  String get joinMediaAudioFormatHint =>
      'Avec uniquement des fichiers audio, vous pouvez choisir MP3, M4A, WAV, FLAC, OGG, OPUS, AAC, WMA ou AIFF. Par défaut : MP3.';

  @override
  String get joinMediaVideoFormatHint =>
      'Avec des fichiers vidéo ou mixtes, vous pouvez choisir MP4, MKV, MOV, AVI, WMV, MPEG/MPG, FLV, 3GP ou TS. Par défaut : MP4.';

  @override
  String get joinMediaCancelConfirmTitle => 'Annuler la fusion ?';

  @override
  String get joinMediaCancelConfirmMessage =>
      'Voulez-vous vraiment annuler ? Le processus FFmpeg en cours sera arrêté.';

  @override
  String get joinMediaKeepWorking => 'Continuer';

  @override
  String get joinMediaConfirmCancel => 'Annuler la fusion';

  @override
  String get joinMediaCancelling => 'Annulation…';

  @override
  String get selectDocuments => 'Sélectionner des documents';

  @override
  String get deleteSelectedDocumentsConfirmation =>
      'Supprimer définitivement les documents sélectionnés ?';

  @override
  String documentsRemovedCount(int count) {
    return 'Documents supprimés : $count.';
  }

  @override
  String get streamReconnecting => 'Tentative de reconnexion…';

  @override
  String get streamPlaybackRetryMessage =>
      'La chaîne n’a pas démarré. Appuyez sur Réessayer pour actualiser le lien.';

  @override
  String get settingsMediaSpeedControl =>
      'Activer le contrôle de la vitesse des fichiers multimédias';

  @override
  String get settingsMediaSpeedControlHint =>
      'Affiche le contrôle de la vitesse pour Sonartube, les podcasts et les autres contenus enregistrés. Les directs sont exclus.';

  @override
  String get settingsPreferRaiAudioDescription =>
      'Préférer l’audiodescription lorsqu’elle est disponible';

  @override
  String get settingsPreferRaiAudioDescriptionHint =>
      'Sur les chaînes Rai, utilise automatiquement la piste avec audiodescription lorsqu’elle est disponible. Désactive cette option pour préférer l’audio italien normal.';

  @override
  String get mediaPlaybackSpeed => 'Vitesse de lecture';

  @override
  String get mediaPlaybackSpeedNormal => 'Normale';

  @override
  String get mediaPlaybackSpeedUnavailable =>
      'Cette vitesse n’est pas prise en charge pour ce contenu. La vitesse précédente a été rétablie.';

  @override
  String get mediaPlaybackSpeedRecoveryFailed =>
      'La vitesse n’a pas pu être rétablie. Rouvrez le contenu pour réessayer.';

  @override
  String mediaPlaybackSpeedChanged(String speed) {
    return 'Vitesse de lecture : $speed';
  }

  @override
  String get routeServiceInvalidAddress => 'Adresse non valide';

  @override
  String routeServiceGeocodingNetworkError(int statusCode) {
    return 'Erreur réseau de géocodage : HTTP $statusCode';
  }

  @override
  String routeServiceNetworkError(int statusCode) {
    return 'Erreur réseau de calcul d\'itinéraire : HTTP $statusCode';
  }

  @override
  String get routeServiceServerError => 'Erreur du serveur';

  @override
  String get routeServiceCalculationError =>
      'Erreur de calcul d\'itinéraire du serveur';

  @override
  String get routeServiceUnauthorized =>
      'Client non autorisé. Mettez à jour Sonarpad ou vérifiez la configuration de l\'application.';

  @override
  String get routeServiceStartNotFound => 'Adresse de départ introuvable';

  @override
  String get routeServiceDestinationNotFound =>
      'Adresse de destination introuvable';

  @override
  String get radioLanguageRo => 'Roumain';

  @override
  String get radioCountryOptionRo => 'Roumanie';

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
  String get listTimestampToday => 'aujourd\'hui';

  @override
  String get listTimestampYesterday => 'hier';

  @override
  String get listTimestampDayBeforeYesterday => 'avant-hier';

  @override
  String get listTimestampTomorrow => 'demain';

  @override
  String get listTimestampDayAfterTomorrow => 'après-demain';

  @override
  String get articleTitleNotFound => 'Titre introuvable';

  @override
  String get articleUnknownTitle => 'Titre inconnu';

  @override
  String get articleAuthorPrefix => 'Par';

  @override
  String get audioDescriptionProjectEditorTitle =>
      'Modifier le projet d’audiodescription';

  @override
  String get audioDescriptionProjectOpen =>
      'Ouvrir le projet d’audiodescription';

  @override
  String get audioDescriptionProjectLabel => 'Project';

  @override
  String get audioDescriptionProjectChooseSource =>
      'Choisir la vidéo originale';

  @override
  String get audioDescriptionProjectSource => 'Original video';

  @override
  String get audioDescriptionProjectDescription => 'Description';

  @override
  String get audioDescriptionProjectDescriptionText =>
      'Texte de la description';

  @override
  String get audioDescriptionProjectPreviewDescription => 'Lire la description';

  @override
  String get audioDescriptionProjectApplyText => 'Appliquer la modification';

  @override
  String get audioDescriptionProjectDeleteDescription =>
      'Supprimer la description';

  @override
  String get audioDescriptionProjectDeleteConfirmation =>
      'Delete the selected description from the project?';

  @override
  String get audioDescriptionProjectCannotDeleteLast =>
      'The only description in the project cannot be deleted.';

  @override
  String get audioDescriptionProjectApplyVoice => 'Appliquer la voix au projet';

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
  String get audioDescriptionProjectReexportMp3 => 'Réexporter le MP3';

  @override
  String get audioDescriptionProjectExportSrt => 'Exporter en SRT';

  @override
  String get audioDescriptionProjectExportVtt => 'Exporter en VTT';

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
  String get audioDescriptionProjectWorking => 'Traitement du projet…';

  @override
  String get audioDescriptionProjectExported => 'Projet exporté.';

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
  String get audioDescriptionProjectShare => 'Partager';

  @override
  String get audioDescriptionProjectSaveDocuments =>
      'Enregistrer dans Documents Sonarpad';

  @override
  String get audioDescriptionProjectSavedDocuments =>
      'Files saved in Sonarpad Documents.';

  @override
  String get audioDescriptionProjectCancel => 'Cancel';

  @override
  String get audioDescriptionProjectChooseFromFiles =>
      'Choisir une vidéo dans Fichiers';

  @override
  String get audioDescriptionProjectImportFromPhotos =>
      'Importer une vidéo depuis Photos';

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
      'Cet article est réservé aux abonnés.';

  @override
  String wikipediaSearchHttpError(int statusCode) {
    return 'Erreur Wikipedia : $statusCode';
  }

  @override
  String wikipediaImportHttpError(int statusCode) {
    return 'Erreur d\'importation Wikipedia : $statusCode';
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
  String get podcastCategoryAll => 'Toutes les catégories';

  @override
  String get podcastCategoryArts => 'Arts';

  @override
  String get podcastCategoryBusiness => 'Affaires';

  @override
  String get podcastCategoryComedy => 'Comédie';

  @override
  String get podcastCategoryEducation => 'Éducation';

  @override
  String get podcastCategoryFiction => 'Fiction';

  @override
  String get podcastCategoryGovernment => 'Gouvernement';

  @override
  String get podcastCategoryHealthAndFitness => 'Santé et fitness';

  @override
  String get podcastCategoryHistory => 'Histoire';

  @override
  String get podcastCategoryKidsAndFamily => 'Enfants et famille';

  @override
  String get podcastCategoryLeisure => 'Loisirs';

  @override
  String get podcastCategoryMusic => 'Musique';

  @override
  String get podcastCategoryNews => 'Actualités';

  @override
  String get podcastCategoryReligionAndSpirituality =>
      'Religion et spiritualité';

  @override
  String get podcastCategoryScience => 'Science';

  @override
  String get podcastCategorySocietyAndCulture => 'Société et culture';

  @override
  String get podcastCategorySports => 'Sports';

  @override
  String get podcastCategoryTechnology => 'Technologie';

  @override
  String get podcastCategoryTrueCrime => 'True crime';

  @override
  String get podcastCategoryTvAndFilm => 'TV et cinéma';

  @override
  String get podcastCategoryBooks => 'Livres';

  @override
  String get podcastCategoryDesign => 'Design';

  @override
  String get podcastCategoryFashionAndBeauty => 'Mode et beauté';

  @override
  String get podcastCategoryFood => 'Cuisine';

  @override
  String get podcastCategoryPerformingArts => 'Arts du spectacle';

  @override
  String get podcastCategoryVisualArts => 'Arts visuels';

  @override
  String get podcastCategoryCareers => 'Carrières';

  @override
  String get podcastCategoryEntrepreneurship => 'Entrepreneuriat';

  @override
  String get podcastCategoryInvesting => 'Investissement';

  @override
  String get podcastCategoryManagement => 'Gestion';

  @override
  String get podcastCategoryMarketing => 'Marketing';

  @override
  String get podcastCategoryNonProfit => 'Sans but lucratif';

  @override
  String get podcastCategoryComedyInterviews => 'Interviews humoristiques';

  @override
  String get podcastCategoryImprov => 'Improvisation';

  @override
  String get podcastCategoryStandUp => 'Stand-up';

  @override
  String get podcastCategoryCourses => 'Cours';

  @override
  String get podcastCategoryHowTo => 'Comment faire';

  @override
  String get podcastCategoryLanguageLearning => 'Apprentissage des langues';

  @override
  String get podcastCategorySelfImprovement => 'Développement personnel';

  @override
  String get podcastCategoryComedyFiction => 'Fiction comique';

  @override
  String get podcastCategoryDrama => 'Drame';

  @override
  String get podcastCategoryScienceFiction => 'Science-fiction';

  @override
  String get podcastCategoryAlternativeHealth => 'Santé alternative';

  @override
  String get podcastCategoryFitness => 'Fitness';

  @override
  String get podcastCategoryMedicine => 'Médecine';

  @override
  String get podcastCategoryMentalHealth => 'Santé mentale';

  @override
  String get podcastCategoryNutrition => 'Nutrition';

  @override
  String get podcastCategorySexuality => 'Sexualité';

  @override
  String get podcastCategoryEducationForKids => 'Éducation pour enfants';

  @override
  String get podcastCategoryParenting => 'Parentalité';

  @override
  String get podcastCategoryPetsAndAnimals => 'Animaux de compagnie';

  @override
  String get podcastCategoryStoriesForKids => 'Histoires pour enfants';

  @override
  String get podcastCategoryAnimationAndManga => 'Animation et manga';

  @override
  String get podcastCategoryAutomotive => 'Automobile';

  @override
  String get podcastCategoryAviation => 'Aviation';

  @override
  String get podcastCategoryCrafts => 'Artisanat';

  @override
  String get podcastCategoryGames => 'Jeux';

  @override
  String get podcastCategoryHobbies => 'Loisirs';

  @override
  String get podcastCategoryHomeAndGarden => 'Maison et jardin';

  @override
  String get podcastCategoryVideoGames => 'Jeux vidéo';

  @override
  String get podcastCategoryMusicCommentary => 'Commentaires musicaux';

  @override
  String get podcastCategoryMusicHistory => 'Histoire de la musique';

  @override
  String get podcastCategoryMusicInterviews => 'Interviews musicales';

  @override
  String get podcastCategoryBusinessNews => 'Actualités business';

  @override
  String get podcastCategoryDailyNews => 'Actualités quotidiennes';

  @override
  String get podcastCategoryEntertainmentNews => 'Actualités divertissement';

  @override
  String get podcastCategoryNewsCommentary => 'Commentaires sur l\'actualité';

  @override
  String get podcastCategoryPolitics => 'Politique';

  @override
  String get podcastCategorySportsNews => 'Actualités sportives';

  @override
  String get podcastCategoryTechNews => 'Actualités tech';

  @override
  String get podcastCategoryBuddhism => 'Bouddhisme';

  @override
  String get podcastCategoryChristianity => 'Christianisme';

  @override
  String get podcastCategoryHinduism => 'Hindouisme';

  @override
  String get podcastCategoryIslam => 'Islam';

  @override
  String get podcastCategoryJudaism => 'Judaïsme';

  @override
  String get podcastCategoryReligion => 'Religion';

  @override
  String get podcastCategorySpirituality => 'Spiritualité';

  @override
  String get podcastCategoryAstronomy => 'Astronomie';

  @override
  String get podcastCategoryChemistry => 'Chimie';

  @override
  String get podcastCategoryEarthSciences => 'Sciences de la Terre';

  @override
  String get podcastCategoryLifeSciences => 'Sciences de la vie';

  @override
  String get podcastCategoryMathematics => 'Mathématiques';

  @override
  String get podcastCategoryNaturalSciences => 'Sciences naturelles';

  @override
  String get podcastCategoryNature => 'Nature';

  @override
  String get podcastCategoryPhysics => 'Physique';

  @override
  String get podcastCategorySocialSciences => 'Sciences sociales';

  @override
  String get podcastCategoryDocumentary => 'Documentaire';

  @override
  String get podcastCategoryPersonalJournals => 'Journaux personnels';

  @override
  String get podcastCategoryPhilosophy => 'Philosophie';

  @override
  String get podcastCategoryPlacesAndTravel => 'Lieux et voyages';

  @override
  String get podcastCategoryRelationships => 'Relations';

  @override
  String get podcastCategoryBaseball => 'Baseball';

  @override
  String get podcastCategoryBasketball => 'Basket-ball';

  @override
  String get podcastCategoryCricket => 'Cricket';

  @override
  String get podcastCategoryFantasySports => 'Sports fantasy';

  @override
  String get podcastCategoryFootball => 'Football américain';

  @override
  String get podcastCategoryGolf => 'Golf';

  @override
  String get podcastCategoryHockey => 'Hockey';

  @override
  String get podcastCategoryRugby => 'Rugby';

  @override
  String get podcastCategoryRunning => 'Course à pied';

  @override
  String get podcastCategorySoccer => 'Football';

  @override
  String get podcastCategorySwimming => 'Natation';

  @override
  String get podcastCategoryTennis => 'Tennis';

  @override
  String get podcastCategoryVolleyball => 'Volleyball';

  @override
  String get podcastCategoryWilderness => 'Nature sauvage';

  @override
  String get podcastCategoryWrestling => 'Lutte';

  @override
  String get podcastCategoryAfterShows => 'After show';

  @override
  String get podcastCategoryFilmHistory => 'Histoire du cinéma';

  @override
  String get podcastCategoryFilmInterviews => 'Interviews de cinéma';

  @override
  String get podcastCategoryFilmReviews => 'Critiques de films';

  @override
  String get podcastCategoryTvReviews => 'Critiques TV';

  @override
  String get weatherConditionClearSky => 'Ciel degage';

  @override
  String get weatherConditionMainlyClear => 'Principalement clair';

  @override
  String get weatherConditionPartlyCloudy => 'Partiellement nuageux';

  @override
  String get weatherConditionOvercast => 'Couvert';

  @override
  String get weatherConditionFog => 'Brouillard';

  @override
  String get weatherConditionRimeFog => 'Brouillard givrant';

  @override
  String get weatherConditionLightDrizzle => 'Bruine legere';

  @override
  String get weatherConditionModerateDrizzle => 'Bruine moderee';

  @override
  String get weatherConditionDenseDrizzle => 'Bruine dense';

  @override
  String get weatherConditionLightFreezingDrizzle =>
      'Bruine verglaçante legere';

  @override
  String get weatherConditionDenseFreezingDrizzle => 'Bruine verglaçante dense';

  @override
  String get weatherConditionLightRain => 'Pluie faible';

  @override
  String get weatherConditionModerateRain => 'Pluie moderee';

  @override
  String get weatherConditionHeavyRain => 'Pluie forte';

  @override
  String get weatherConditionLightFreezingRain => 'Pluie verglaçante legere';

  @override
  String get weatherConditionHeavyFreezingRain => 'Pluie verglaçante forte';

  @override
  String get weatherConditionLightSnowfall => 'Faibles chutes de neige';

  @override
  String get weatherConditionModerateSnowfall => 'Chutes de neige moderees';

  @override
  String get weatherConditionHeavySnowfall => 'Fortes chutes de neige';

  @override
  String get weatherConditionSnowGrains => 'Grains de neige';

  @override
  String get weatherConditionLightRainShowers => 'Averses faibles';

  @override
  String get weatherConditionModerateRainShowers => 'Averses moderees';

  @override
  String get weatherConditionViolentRainShowers => 'Averses violentes';

  @override
  String get weatherConditionLightSnowShowers => 'Faibles averses de neige';

  @override
  String get weatherConditionHeavySnowShowers => 'Fortes averses de neige';

  @override
  String get weatherConditionThunderstorm => 'Orage';

  @override
  String get weatherConditionThunderstormLightHail => 'Orage avec grele legere';

  @override
  String get weatherConditionThunderstormHeavyHail => 'Orage avec forte grele';

  @override
  String get documentsImportFromFiles => 'Importer depuis Fichiers';

  @override
  String get sonarTubeOpenUrl => 'Ouvrir une URL';

  @override
  String get sonarTubeUrlPrompt => 'Collez l’URL d’une vidéo YouTube';

  @override
  String get sonarMusicAll => 'Tout';

  @override
  String get sonarMusicSong => 'Titres';

  @override
  String get sonarMusicVideo => 'Clips';

  @override
  String get sonarMusicAlbum => 'Albums';

  @override
  String get sonarMusicAllAlbums => 'Tous les albums';

  @override
  String get sonarMusicArtist => 'Artistes';

  @override
  String get sonarMusicPlaylist => 'Playlists';

  @override
  String get sonarMusicFavorites => 'Favoris';

  @override
  String get sonarMusicRecent => 'Écoutés récemment';

  @override
  String get sonarMusicOpen => 'Ouvrir URL';

  @override
  String get sonarMusicLoad => 'Charger plus';

  @override
  String get sonarMusicArtistOpen => 'Voir l’artiste';

  @override
  String get sonarMusicAlbumOpen => 'Voir l’album';

  @override
  String get sonarMusicPlayAll => 'Tout lire';

  @override
  String get sonarMusicShare => 'Partager';

  @override
  String get sonarMusicAdd => 'Ajouter aux favoris';

  @override
  String get sonarMusicRemove => 'Retirer des favoris';

  @override
  String get sonarMusicEmpty => 'Aucun résultat';

  @override
  String get sonarMusicInvalid => 'Impossible d’ouvrir';

  @override
  String get sonarMusicDescription => 'Description';

  @override
  String get sonarMusicShuffle => 'Aléatoire';

  @override
  String get sonarMusicSave => 'Enregistrer le média';

  @override
  String get sonarMusicSuggest => 'Suggestions';

  @override
  String get sonarMusicSearchHint => 'Titre, artiste ou album';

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
  String get cloudFilePickerLoading => 'Chargement du fichier';

  @override
  String get cloudFilePickerPreparing => 'Préparation du fichier cloud…';

  @override
  String get cloudFilePickerUnknownSize => 'Chargement en cours…';

  @override
  String get cloudFilePickerCancelling => 'Annulation…';

  @override
  String get audioPlaybackNotificationChannelName => 'Lecture audio';

  @override
  String get documentExportFallbackName => 'Document';

  @override
  String get documentExportAudiobookSuffix => 'livre audio';

  @override
  String get convertMediaWavFloat32 => '32 bits à virgule flottante';

  @override
  String get cloudFilePickerCopying => 'Copie du fichier dans Sonarpad';

  @override
  String get audioDescriptionNonverbalVocals =>
      'Autoriser les descriptions pendant les sons vocaux non verbaux';

  @override
  String get importVideoFromGallery => 'Choisir dans la galerie';

  @override
  String get sharedVideoOpen => 'Ouvrir la vidéo';

  @override
  String get videoTypeUnavailable => 'Impossible d’ouvrir ce type de vidéo.';

  @override
  String get developerReportEmailOptional =>
      'E-mail (facultatif, pour être recontacté)';

  @override
  String get developerReportEmailInvalid =>
      'Saisissez une adresse e-mail valide ou laissez le champ vide.';

  @override
  String get convertMediaDestination => 'Destination des fichiers convertis';

  @override
  String get exportAskEveryTime => 'Demander à chaque fois';

  @override
  String get selectAudioTrack => 'Choisir la piste audio';

  @override
  String get radioSearchSongWithSonarMusic =>
      'Rechercher ce morceau avec SonarMusic';

  @override
  String get radioRecognizeSong => 'Reconnaître le morceau';

  @override
  String get radioSongListening => 'Reconnaissance en cours…';

  @override
  String get radioSongNoMatch => 'Morceau non reconnu.';

  @override
  String get radioSongFailed =>
      'Impossible de reconnaître le morceau. Réessayez.';

  @override
  String get castToDevice => 'Diffuser sur un appareil';

  @override
  String get castAirPlay => 'Choisir un appareil AirPlay';

  @override
  String get castFormatRejected =>
      'Cet appareil ne prend pas en charge ce format.';

  @override
  String get castNoDevices =>
      'Aucun appareil trouvé. Vérifiez que les appareils utilisent le même réseau Wi-Fi et réessayez.';

  @override
  String get castFailure =>
      'Échec de la diffusion ou connexion perdue. Vous pouvez reprendre sur cet appareil.';

  @override
  String get castResumeHere => 'Reprendre sur cet appareil';

  @override
  String get settingsShowCast =>
      'Afficher «Diffuser sur un appareil» dans les lecteurs compatibles';

  @override
  String get castStop => 'Arrêter la diffusion';

  @override
  String get settingsHideCalendarSaints =>
      'Masquer les saints dans le calendrier';

  @override
  String get markdownFormat => 'Markdown (.md)';

  @override
  String get htmlFormat => 'HTML (.html)';

  @override
  String get recordingNotAdvancing =>
      'L’enregistrement ne reçoit plus de données. Vérifiez la connexion et relancez-le si nécessaire.';

  @override
  String get sonarTubeChannelCourses => 'Cours';

  @override
  String get sonarTubeChannelPodcasts => 'Podcasts';

  @override
  String get favoriteVideosLatest => 'Dernières vidéos';

  @override
  String get favoriteVideosTitle => 'Dernières vidéos des favoris';

  @override
  String get favoriteVideosPartial =>
      'Certains canaux n’ont pas pu être chargés. Les vidéos des autres canaux sont affichées.';

  @override
  String get favoritesSortAlphabetically => 'Trier par ordre alphabétique';

  @override
  String get saveMediaContent => 'Enregistrer le contenu';

  @override
  String get saveMp4WithAudiodescription => 'MP4 avec audiodescription';

  @override
  String get audioDescriptionProjectSegment => 'Segment à réanalyser';

  @override
  String get audioDescriptionProjectReanalyze => 'Réanalyser le segment';

  @override
  String get audioDescriptionProjectReanalyzeConfirm =>
      'Réanalyser le segment sélectionné ? Les nouveaux textes remplaceront les descriptions correspondantes en conservant les horaires enregistrés. De nouvelles descriptions seront ajoutées uniquement dans les espaces disponibles. Il faudra exporter à nouveau le fichier audiodécrit.';

  @override
  String get convertMediaDocumentAudiobookHint =>
      'Pour transformer un document en livre audio, allez dans Documents → Importer depuis Fichiers. Après l’importation, choisissez Exporter le document → Livre audio MP3 (.mp3).';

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
      'RaiPlay n’a pas fourni d’adresse lisible après plusieurs tentatives. Le contenu est peut-être temporairement indisponible. Réessayez plus tard.';

  @override
  String get concertsTicketOneLogin => 'Se connecter à votre compte TicketOne';

  @override
  String get concertsTicketOneRegister => 'Créer un compte TicketOne';

  @override
  String get savePdfWithoutPassword => 'Enregistrer le PDF sans mot de passe';

  @override
  String get pdfUnprotectedCopyDescription =>
      'Enregistrez une copie du PDF sans mot de passe en conservant sa mise en page et son contenu. Le PDF original reste inchangé.';

  @override
  String get onlineDictionaryTitle => 'Dictionnaire en ligne';

  @override
  String get onlineDictionaryWord => 'Mot :';

  @override
  String get onlineDictionaryLanguage => 'Langue du dictionnaire :';

  @override
  String get onlineDictionaryDefinitions => 'Définitions';

  @override
  String get onlineDictionarySynonyms => 'Synonymes';

  @override
  String get onlineDictionaryNotFound => 'Mot non trouvé.';

  @override
  String get onlineDictionaryLimited =>
      'Résultat trop long. Affinez la recherche.';

  @override
  String get onlineDictionaryTranslation =>
      'Langue de traduction du dictionnaire :';

  @override
  String get onlineDictionaryNone => 'Aucune';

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
  String get podcastRecorderTitle => 'Enregistrer un podcast';

  @override
  String get podcastRecorderHint =>
      'Enregistrez uniquement le microphone. La musique de fond facultative est ajoutée ensuite. Les volumes s’appliquent à tout l’enregistrement. Utilisez un casque pour ne pas enregistrer le lecteur d’écran diffusé par les haut-parleurs. Activez l’enregistrement en arrière-plan pour changer d’application ou verrouiller l’écran ; sinon, l’enregistrement se met en pause. La stéréo dépend du microphone et de l’appareil.';

  @override
  String get podcastRecorderMicVolume => 'Volume du microphone';

  @override
  String get podcastRecorderMusicVolume => 'Volume de la musique de fond';

  @override
  String get podcastRecorderListenToMusic =>
      'Écouter la musique de fond pendant l’enregistrement. Utilisez un casque ou des écouteurs pour éviter que le micro capte aussi la musique de fond.';

  @override
  String get podcastRecorderChooseMusic =>
      'Choisir une musique de fond (facultatif)';

  @override
  String get podcastRecorderRemoveMusic => 'Retirer la musique de fond';

  @override
  String get podcastRecorderReady =>
      'Enregistrement prêt. Réglez les volumes, écoutez et enregistrez le fichier.';

  @override
  String get podcastRecorderRecovered =>
      'Enregistrement précédent récupéré. Vous pouvez l’écouter et le sauvegarder.';

  @override
  String get podcastRecorderPermission =>
      'Autorisez l’accès au microphone dans les réglages de l’appareil pour enregistrer.';

  @override
  String get podcastRecorderLeave =>
      'Quitter cet écran ? L’enregistrement sera arrêté et conservé pour la prochaine ouverture.';

  @override
  String get podcastRecorderDiscard =>
      'Supprimer cet enregistrement ? Toute copie déjà sauvegardée dans Documents sera conservée.';

  @override
  String get podcastRecorderChooseIntro =>
      'Choisir un générique de début (facultatif)';

  @override
  String get podcastRecorderChooseOutro =>
      'Choisir un générique de fin (facultatif)';

  @override
  String get podcastRecorderRemoveIntro => 'Supprimer le générique de début';

  @override
  String get podcastRecorderRemoveOutro => 'Supprimer le générique de fin';

  @override
  String get dutch => 'Néerlandais';

  @override
  String get newsTranslateToInterface => 'Traduire en français';

  @override
  String get newsTranslationCompleted => 'Traduction terminée';

  @override
  String get newsTranslating => 'Traduction en cours';

  @override
  String get newsShowOriginal => 'Afficher l’article original';

  @override
  String get newsTranslationFailed =>
      'La traduction a échoué. Réessayez : l’article original reste disponible.';

  @override
  String get newsTranslationPartial =>
      'Traduction partielle : une erreur est survenue. Seules les parties déjà traduites sont affichées. Vous pouvez revenir à l’article original.';

  @override
  String get translateDocument => 'Traduire le document';

  @override
  String get translationTargetLanguage => 'Langue de destination';

  @override
  String get startTranslation => 'Démarrer la traduction';

  @override
  String get documentTranslatedSuffix => 'traduit';

  @override
  String get documentTranslationPartial =>
      'Traduction partielle : une erreur a interrompu la traduction. Le nouveau document contient les parties déjà traduites. L’original est inchangé.';

  @override
  String get documentTranslationTextOnly =>
      'La traduction sera enregistrée dans un nouveau document texte (.txt), sans la mise en page originale.';

  @override
  String get translatorTitle => 'Traducteur';

  @override
  String get translationSourceLanguage => 'Langue source';

  @override
  String get translationDetectLanguage => 'Détecter automatiquement';

  @override
  String get translationInputText => 'Texte à traduire';

  @override
  String get translationChooseFile => 'Choisir un fichier';

  @override
  String get translationResult => 'Résultat de la traduction';

  @override
  String get translationTranslatedText => 'Texte traduit';

  @override
  String get translationOriginalText => 'Texte original';

  @override
  String get translationSave => 'Enregistrer la traduction';

  @override
  String get translationLibraryDocuments => 'Documents · Sonarpad';

  @override
  String get sonarTubeChooseTranscriptLanguage =>
      'Choisir la langue de transcription';

  @override
  String get sonarTubeAutomaticCaptions =>
      'Sous-titres générés automatiquement';

  @override
  String get mediaCutterSaveScope => 'Contenu à enregistrer';

  @override
  String get mediaCutterSaveAll => 'Enregistrer tout le fichier';

  @override
  String mediaCutterSaveOnlyPart(int part) {
    return 'Enregistrer uniquement la partie $part';
  }

  @override
  String get mediaCutterExportVideo => 'Exporter l’audio en vidéo';

  @override
  String get mediaCutterAudioOnly => 'Audio uniquement';

  @override
  String get mediaCutterBlackVideo => 'Vidéo avec image noire';

  @override
  String get mediaCutterImageVideo => 'Vidéo avec image choisie';

  @override
  String get mediaCutterChooseImage => 'Choisir une image';

  @override
  String get mediaCutterGoToTime => 'Aller au temps…';

  @override
  String get mediaCutterTimeHint => 'Secondes, mm:ss ou hh:mm:ss';

  @override
  String get mediaCutterInvalidTime =>
      'Saisissez un temps valide dans la durée du fichier.';

  @override
  String get mediaCutterClearMarkers => 'Effacer les marqueurs';

  @override
  String get mediaCutterMarkersCleared =>
      'Marqueurs effacés. Les coupes appliquées sont conservées.';

  @override
  String get mediaCutterInsertMedia => 'Insérer un autre fichier…';

  @override
  String get mediaCutterInsertBefore => 'Insérer avant…';

  @override
  String get mediaCutterAtEnd => 'À la fin';

  @override
  String get mediaCutterMediaInserted =>
      'Fichier inséré. Les coupes et effets existants sont conservés.';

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
      'SonarPad n’a pas pu terminer l’enregistrement des données de synchronisation sur cet appareil. Réessayez.';

  @override
  String get cloudSyncFailed =>
      'Sync failed. Local data is preserved. Check your connection and retry. If this device was revoked, disconnect it and connect again.';

  @override
  String get cloudSyncBadCode =>
      'Invalid or expired code. Generate a new code on the other device.';

  @override
  String get cloudSyncCollections => 'Favoris et collections';

  @override
  String get cloudSyncPreferences => 'Préférences des modules';

  @override
  String get sonarTubeSearchVideos => 'Vidéos';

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
  String get clearFavorites => 'Vider les favoris';

  @override
  String get confirmClearFavorites =>
      'Voulez-vous vraiment supprimer tous les favoris de cette section ?';

  @override
  String get clearPodcastSubscriptions => 'Supprimer tous les abonnements';

  @override
  String get confirmClearPodcastSubscriptions =>
      'Voulez-vous vraiment supprimer tous les abonnements aux podcasts ? Les fichiers téléchargés ne seront pas supprimés.';

  @override
  String get podcastRecorderChannels => 'Canaux d’enregistrement';

  @override
  String get podcastRecorderMono => 'Mono';

  @override
  String get podcastRecorderStereo => 'Stéréo';

  @override
  String get podcastRecorderBackground =>
      'Continuer à enregistrer en arrière-plan';

  @override
  String get alphabeticalSortCompleted => 'Tri alphabétique terminé.';

  @override
  String get weatherDailySituation => 'Prévisions de la journée';

  @override
  String get podcastBookmarks => 'Signets des podcasts';

  @override
  String get podcastNoBookmarks => 'Aucun signet de podcast.';

  @override
  String audioDescriptionRepairText(
    String time,
    String actual,
    String available,
  ) {
    return 'La description à $time dure $actual s ; le temps disponible est de $available s. Voulez-vous raccourcir le texte ?';
  }

  @override
  String get mediaCutterAudioCutMode => 'Mode de découpe audio';

  @override
  String get mediaCutterAudioCutAuto =>
      'Automatique : sans réencodage si possible';

  @override
  String get mediaCutterAudioCutPrecise => 'Découpe précise avec réencodage';

  @override
  String recordingScheduleMissed(String title) {
    return 'L’enregistrement programmé de « $title » n’a pas été terminé : Sonarpad a été rouvert après la fin du programme.';
  }

  @override
  String get manageAllBookmarks => 'Gérer tous les signets';

  @override
  String get noSavedBookmarks => 'Aucun signet enregistré.';

  @override
  String get deleteAllBookmarks => 'Supprimer tous les signets';

  @override
  String get deleteAllBookmarksConfirmation =>
      'Supprimer tous les signets ? Les documents et fichiers multimédias ne seront pas supprimés.';

  @override
  String get splitDocument => 'Diviser le document';

  @override
  String get splitMethod => 'Méthode de division';

  @override
  String get splitByParts => 'Diviser en parties';

  @override
  String get splitByCharacters => 'Diviser par nombre de caractères';

  @override
  String get splitPartCount => 'Nombre de parties';

  @override
  String get splitCharacterCount => 'Caractères par partie';

  @override
  String get splitCustom => 'Personnalisé';

  @override
  String splitRange(int max) {
    return 'Saisissez un nombre entre 1 et $max.';
  }

  @override
  String splitSaved(int count) {
    return 'Parties enregistrées dans Documents : $count.';
  }

  @override
  String get splitMediaFile => 'Diviser le fichier multimédia';

  @override
  String get la7ProtectedContentTitle => 'Contenu protégé';

  @override
  String get la7RetryInSafari => 'Réessayer dans Safari';

  @override
  String get la7OpenProtectedEpisodePrompt =>
      'Voulez-vous lire l’épisode dans le navigateur intégré de Sonarpad ? Si LA7 affiche une bannière de cookies, Sonarpad choisira de continuer sans accepter.';
}
