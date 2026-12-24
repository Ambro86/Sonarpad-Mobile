import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_cs.dart';
import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_it.dart';
import 'app_localizations_nl.dart';
import 'app_localizations_pl.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ro.dart';
import 'app_localizations_tr.dart';
import 'app_localizations_uk.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('it'),
    Locale('cs'),
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('nl'),
    Locale('pl'),
    Locale('pt'),
    Locale('pt', 'BR'),
    Locale('ro'),
    Locale('tr'),
    Locale('uk'),
    Locale('zh'),
    Locale('zh', 'CN'),
  ];

  /// No description provided for @libraReadingTest.
  ///
  /// In it, this message translates to:
  /// **'Prova lettura Libra TTS'**
  String get libraReadingTest;

  /// No description provided for @libraReadingTestInfo.
  ///
  /// In it, this message translates to:
  /// **'Nina leggerà due volte lo stesso breve notiziario in italiano. Puoi interrompere la prova con Stop. I tempi saranno salvati nella diagnostica.'**
  String get libraReadingTestInfo;

  /// No description provided for @libraExportEngine.
  ///
  /// In it, this message translates to:
  /// **'Libra TTS. Voce di qualità, generata interamente sul dispositivo. La generazione può richiedere del tempo.'**
  String get libraExportEngine;

  /// No description provided for @libraTtsName.
  ///
  /// In it, this message translates to:
  /// **'Libra TTS'**
  String get libraTtsName;

  /// No description provided for @libraCpuChoose.
  ///
  /// In it, this message translates to:
  /// **'Quanti thread vuoi usare per la lettura?'**
  String get libraCpuChoose;

  /// No description provided for @libraCpuResult.
  ///
  /// In it, this message translates to:
  /// **'{threads} thread, tempo medio {seconds} secondi'**
  String libraCpuResult(int threads, String seconds);

  /// No description provided for @libraCpuApplied.
  ///
  /// In it, this message translates to:
  /// **'Da ora Libra TTS usa {threads} thread.'**
  String libraCpuApplied(int threads);

  /// No description provided for @libraCpuTest.
  ///
  /// In it, this message translates to:
  /// **'Prova la velocità di Libra TTS con diversi thread'**
  String get libraCpuTest;

  /// No description provided for @libraCpuTestDone.
  ///
  /// In it, this message translates to:
  /// **'Prova completata. I tempi sono nel log che puoi condividere con «Invia segnalazione».'**
  String get libraCpuTestDone;

  /// No description provided for @libraRemoveModel.
  ///
  /// In it, this message translates to:
  /// **'Rimuovi il modello Libra TTS dal dispositivo'**
  String get libraRemoveModel;

  /// No description provided for @libraRemoveConfirmation.
  ///
  /// In it, this message translates to:
  /// **'Vuoi eliminare il modello di Libra TTS? Potrai scaricarlo di nuovo quando userai una voce Libra.'**
  String get libraRemoveConfirmation;

  /// No description provided for @libraModelRemoved.
  ///
  /// In it, this message translates to:
  /// **'Modello di Libra TTS eliminato dal dispositivo.'**
  String get libraModelRemoved;

  /// No description provided for @libraModelBusy.
  ///
  /// In it, this message translates to:
  /// **'Il modello di Libra TTS è in uso. Riprova al termine dell’operazione.'**
  String get libraModelBusy;

  /// No description provided for @libraDownloadPrompt.
  ///
  /// In it, this message translates to:
  /// **'Vuoi scaricare le voci di Libra TTS per leggere anche senza connessione? Il download è di 778 MB. Per l’installazione servono 3 GB liberi.'**
  String get libraDownloadPrompt;

  /// No description provided for @cinemaTrailerRegion.
  ///
  /// In it, this message translates to:
  /// **'Questo trailer non è disponibile nel tuo Paese.'**
  String get cinemaTrailerRegion;

  /// No description provided for @cinemaNoPlayableFormat.
  ///
  /// In it, this message translates to:
  /// **'YouTube non offre un formato riproducibile per questo trailer.'**
  String get cinemaNoPlayableFormat;

  /// No description provided for @convertMediaVideoQuality.
  ///
  /// In it, this message translates to:
  /// **'Qualità video'**
  String get convertMediaVideoQuality;

  /// No description provided for @convertMediaOriginalQuality.
  ///
  /// In it, this message translates to:
  /// **'Qualità originale'**
  String get convertMediaOriginalQuality;

  /// Availability notice after the localized premiere schedule supplied by YouTube.
  ///
  /// In it, this message translates to:
  /// **'{schedule}. Il video attualmente non è disponibile.'**
  String sonarTubeScheduledVideoUnavailable(String schedule);

  /// No description provided for @filterByLetter.
  ///
  /// In it, this message translates to:
  /// **'Filtra per lettera'**
  String get filterByLetter;

  /// No description provided for @sonarpadAudiodescriptionsSearchLabel.
  ///
  /// In it, this message translates to:
  /// **'Cerca audiodescrizioni di Sonarpad'**
  String get sonarpadAudiodescriptionsSearchLabel;

  /// No description provided for @goToPreviousFile.
  ///
  /// In it, this message translates to:
  /// **'Vai al file precedente'**
  String get goToPreviousFile;

  /// No description provided for @goToNextFile.
  ///
  /// In it, this message translates to:
  /// **'Vai al file successivo'**
  String get goToNextFile;

  /// No description provided for @playEntireFolder.
  ///
  /// In it, this message translates to:
  /// **'Riproduci intera cartella'**
  String get playEntireFolder;

  /// No description provided for @resumeFolderPlayback.
  ///
  /// In it, this message translates to:
  /// **'Continua la riproduzione della cartella'**
  String get resumeFolderPlayback;

  /// No description provided for @documentsSortByDateAdded.
  ///
  /// In it, this message translates to:
  /// **'Ordina per data di aggiunta'**
  String get documentsSortByDateAdded;

  /// No description provided for @documentsSortedByDateAdded.
  ///
  /// In it, this message translates to:
  /// **'Documenti ordinati per data di aggiunta, dal più recente.'**
  String get documentsSortedByDateAdded;

  /// No description provided for @hideVideoControls.
  ///
  /// In it, this message translates to:
  /// **'Nascondi controlli video'**
  String get hideVideoControls;

  /// No description provided for @showVideoControls.
  ///
  /// In it, this message translates to:
  /// **'Mostra controlli video'**
  String get showVideoControls;

  /// No description provided for @audioDescriptionDialogueOverlap.
  ///
  /// In it, this message translates to:
  /// **'Consenti audiodescrizioni durante i dialoghi e la telecronaca'**
  String get audioDescriptionDialogueOverlap;

  /// No description provided for @placesPhoneQuery.
  ///
  /// In it, this message translates to:
  /// **'Inserisci il numero di telefono'**
  String get placesPhoneQuery;

  /// No description provided for @placesPhoneInvalid.
  ///
  /// In it, this message translates to:
  /// **'Inserisci un numero di telefono valido, completo di prefisso.'**
  String get placesPhoneInvalid;

  /// No description provided for @routeDeparture.
  ///
  /// In it, this message translates to:
  /// **'Partenza'**
  String get routeDeparture;

  /// No description provided for @routeLeaveNow.
  ///
  /// In it, this message translates to:
  /// **'Partenza ora'**
  String get routeLeaveNow;

  /// No description provided for @routeLeaveAt.
  ///
  /// In it, this message translates to:
  /// **'Parti alle'**
  String get routeLeaveAt;

  /// No description provided for @routeDepartureTimeZone.
  ///
  /// In it, this message translates to:
  /// **'Fuso orario della partenza'**
  String get routeDepartureTimeZone;

  /// No description provided for @placesPeopleSearch.
  ///
  /// In it, this message translates to:
  /// **'Ricerca nominativi'**
  String get placesPeopleSearch;

  /// No description provided for @placesPhoneSearch.
  ///
  /// In it, this message translates to:
  /// **'Cerca un numero di telefono'**
  String get placesPhoneSearch;

  /// No description provided for @cloudSyncConfirmDeletions.
  ///
  /// In it, this message translates to:
  /// **'Conferma eliminazioni'**
  String get cloudSyncConfirmDeletions;

  /// No description provided for @cloudSyncDeleteOutgoing.
  ///
  /// In it, this message translates to:
  /// **'Eliminare questi elementi dal cloud e dagli altri dispositivi? Scegli No se non hai richiesto queste rimozioni.'**
  String get cloudSyncDeleteOutgoing;

  /// No description provided for @cloudSyncDeleteIncoming.
  ///
  /// In it, this message translates to:
  /// **'Eliminare questi elementi da questo dispositivo, come richiesto dal cloud? Scegli No se non hai richiesto queste rimozioni.'**
  String get cloudSyncDeleteIncoming;

  /// No description provided for @cloudSyncDeletionPending.
  ///
  /// In it, this message translates to:
  /// **'Rimozione inattesa bloccata. Nessuna eliminazione viene propagata senza un comando esplicito.'**
  String get cloudSyncDeletionPending;

  /// No description provided for @cloudSyncFavoriteArticles.
  ///
  /// In it, this message translates to:
  /// **'Articoli preferiti'**
  String get cloudSyncFavoriteArticles;

  /// No description provided for @routeTransit.
  ///
  /// In it, this message translates to:
  /// **'Mezzi pubblici'**
  String get routeTransit;

  /// No description provided for @placesCategory.
  ///
  /// In it, this message translates to:
  /// **'Categoria'**
  String get placesCategory;

  /// No description provided for @placesAddress.
  ///
  /// In it, this message translates to:
  /// **'Indirizzo'**
  String get placesAddress;

  /// No description provided for @placesPhone.
  ///
  /// In it, this message translates to:
  /// **'Telefono'**
  String get placesPhone;

  /// No description provided for @placesWebsite.
  ///
  /// In it, this message translates to:
  /// **'Sito web'**
  String get placesWebsite;

  /// No description provided for @placesRating.
  ///
  /// In it, this message translates to:
  /// **'Valutazione: %stars% su 5 stelle'**
  String get placesRating;

  /// No description provided for @placesReviews.
  ///
  /// In it, this message translates to:
  /// **' (%count% recensioni)'**
  String get placesReviews;

  /// No description provided for @placesUnavailable.
  ///
  /// In it, this message translates to:
  /// **'non disponibile'**
  String get placesUnavailable;

  /// No description provided for @placesStatus.
  ///
  /// In it, this message translates to:
  /// **'Stato apertura'**
  String get placesStatus;

  /// No description provided for @placesHours.
  ///
  /// In it, this message translates to:
  /// **'Orari di apertura'**
  String get placesHours;

  /// No description provided for @placesHoursMissing.
  ///
  /// In it, this message translates to:
  /// **'Orari non disponibili'**
  String get placesHoursMissing;

  /// No description provided for @placesToday.
  ///
  /// In it, this message translates to:
  /// **'Oggi'**
  String get placesToday;

  /// No description provided for @placesTomorrow.
  ///
  /// In it, this message translates to:
  /// **'Domani'**
  String get placesTomorrow;

  /// No description provided for @placesRange.
  ///
  /// In it, this message translates to:
  /// **'dalle %start% alle %end%'**
  String get placesRange;

  /// No description provided for @placesNextDay.
  ///
  /// In it, this message translates to:
  /// **' del giorno successivo'**
  String get placesNextDay;

  /// No description provided for @placesQuery.
  ///
  /// In it, this message translates to:
  /// **'Inserisci luogo o attività'**
  String get placesQuery;

  /// No description provided for @placesLocation.
  ///
  /// In it, this message translates to:
  /// **'Città / Indirizzo (facoltativo)'**
  String get placesLocation;

  /// Localized text for appTitle.
  ///
  /// In it, this message translates to:
  /// **'Sonarpad'**
  String get appTitle;

  /// Localized text for appLanguage.
  ///
  /// In it, this message translates to:
  /// **'Lingua dell\'app'**
  String get appLanguage;

  /// Localized text for settingsTheme.
  ///
  /// In it, this message translates to:
  /// **'Tema app'**
  String get settingsTheme;

  /// Localized text for settingsThemeSystem.
  ///
  /// In it, this message translates to:
  /// **'Sistema'**
  String get settingsThemeSystem;

  /// Localized text for settingsThemeLight.
  ///
  /// In it, this message translates to:
  /// **'Chiaro'**
  String get settingsThemeLight;

  /// Localized text for settingsThemeDark.
  ///
  /// In it, this message translates to:
  /// **'Scuro'**
  String get settingsThemeDark;

  /// Localized text for settingsWeatherTemperatureUnit.
  ///
  /// In it, this message translates to:
  /// **'Unità temperatura meteo'**
  String get settingsWeatherTemperatureUnit;

  /// Localized text for weatherTemperatureCelsius.
  ///
  /// In it, this message translates to:
  /// **'Celsius (°C)'**
  String get weatherTemperatureCelsius;

  /// Localized text for weatherTemperatureFahrenheit.
  ///
  /// In it, this message translates to:
  /// **'Fahrenheit (°F)'**
  String get weatherTemperatureFahrenheit;

  /// Localized text for homeSemanticsLabel.
  ///
  /// In it, this message translates to:
  /// **'Sonarpad, schermata principale'**
  String get homeSemanticsLabel;

  /// Localized text for settings.
  ///
  /// In it, this message translates to:
  /// **'Impostazioni'**
  String get settings;

  /// Localized text for settingsHint.
  ///
  /// In it, this message translates to:
  /// **'Apre le impostazioni'**
  String get settingsHint;

  /// Localized text for info.
  ///
  /// In it, this message translates to:
  /// **'Informazioni'**
  String get info;

  /// Localized text for infoHint.
  ///
  /// In it, this message translates to:
  /// **'Apre le informazioni sull\'app'**
  String get infoHint;

  /// Localized text for categoryReading.
  ///
  /// In it, this message translates to:
  /// **'Lettura e documenti'**
  String get categoryReading;

  /// Localized text for categoryMedia.
  ///
  /// In it, this message translates to:
  /// **'Media e intrattenimento'**
  String get categoryMedia;

  /// No description provided for @sonarTubeTitle.
  ///
  /// In it, this message translates to:
  /// **'SonarTube'**
  String get sonarTubeTitle;

  /// No description provided for @sonarTubeSearchLabel.
  ///
  /// In it, this message translates to:
  /// **'Cerca video, canali o playlist'**
  String get sonarTubeSearchLabel;

  /// No description provided for @sonarTubeSearchType.
  ///
  /// In it, this message translates to:
  /// **'Tipo di ricerca'**
  String get sonarTubeSearchType;

  /// No description provided for @sonarTubeSearchAll.
  ///
  /// In it, this message translates to:
  /// **'Tutto'**
  String get sonarTubeSearchAll;

  /// No description provided for @sonarTubeSearchPlaylists.
  ///
  /// In it, this message translates to:
  /// **'Playlist'**
  String get sonarTubeSearchPlaylists;

  /// No description provided for @sonarTubeSearchChannels.
  ///
  /// In it, this message translates to:
  /// **'Canali'**
  String get sonarTubeSearchChannels;

  /// No description provided for @calendarReminderHasTime.
  ///
  /// In it, this message translates to:
  /// **'Imposta un orario'**
  String get calendarReminderHasTime;

  /// No description provided for @sonarTubeSearchPrompt.
  ///
  /// In it, this message translates to:
  /// **'Inserisci una ricerca per trovare video, canali e playlist.'**
  String get sonarTubeSearchPrompt;

  /// No description provided for @sonarTubeNoResults.
  ///
  /// In it, this message translates to:
  /// **'Nessun video trovato.'**
  String get sonarTubeNoResults;

  /// No description provided for @sonarTubeLoadMore.
  ///
  /// In it, this message translates to:
  /// **'Carica altri risultati'**
  String get sonarTubeLoadMore;

  /// No description provided for @sonarTubeVideo.
  ///
  /// In it, this message translates to:
  /// **'Video'**
  String get sonarTubeVideo;

  /// No description provided for @sonarTubeChannel.
  ///
  /// In it, this message translates to:
  /// **'Canale'**
  String get sonarTubeChannel;

  /// No description provided for @sonarTubePlaylist.
  ///
  /// In it, this message translates to:
  /// **'Playlist'**
  String get sonarTubePlaylist;

  /// No description provided for @sonarTubeLive.
  ///
  /// In it, this message translates to:
  /// **'In diretta'**
  String get sonarTubeLive;

  /// No description provided for @sonarTubeResolving.
  ///
  /// In it, this message translates to:
  /// **'Preparazione del video…'**
  String get sonarTubeResolving;

  /// No description provided for @sonarTubeFavorites.
  ///
  /// In it, this message translates to:
  /// **'Preferiti'**
  String get sonarTubeFavorites;

  /// No description provided for @sonarTubeSortVideos.
  ///
  /// In it, this message translates to:
  /// **'Ordina video'**
  String get sonarTubeSortVideos;

  /// No description provided for @sonarTubeSortNewest.
  ///
  /// In it, this message translates to:
  /// **'Più recenti'**
  String get sonarTubeSortNewest;

  /// No description provided for @sonarTubeSortOldest.
  ///
  /// In it, this message translates to:
  /// **'Meno recenti'**
  String get sonarTubeSortOldest;

  /// No description provided for @sonarTubeSortPopular.
  ///
  /// In it, this message translates to:
  /// **'Popolari'**
  String get sonarTubeSortPopular;

  /// No description provided for @sonarTubeVideoFavorites.
  ///
  /// In it, this message translates to:
  /// **'Video preferiti'**
  String get sonarTubeVideoFavorites;

  /// No description provided for @sonarTubeChannelFavorites.
  ///
  /// In it, this message translates to:
  /// **'Canali preferiti'**
  String get sonarTubeChannelFavorites;

  /// No description provided for @sonarTubeNoVideoFavorites.
  ///
  /// In it, this message translates to:
  /// **'Nessun video o playlist preferito.'**
  String get sonarTubeNoVideoFavorites;

  /// No description provided for @sonarTubeNoChannelFavorites.
  ///
  /// In it, this message translates to:
  /// **'Nessun canale preferito.'**
  String get sonarTubeNoChannelFavorites;

  /// No description provided for @sonarTubeAddChannelFavorite.
  ///
  /// In it, this message translates to:
  /// **'Aggiungi canale ai preferiti'**
  String get sonarTubeAddChannelFavorite;

  /// No description provided for @sonarTubeRemoveChannelFavorite.
  ///
  /// In it, this message translates to:
  /// **'Rimuovi canale dai preferiti'**
  String get sonarTubeRemoveChannelFavorite;

  /// No description provided for @sonarTubeRecentVideos.
  ///
  /// In it, this message translates to:
  /// **'Video recenti'**
  String get sonarTubeRecentVideos;

  /// No description provided for @sonarTubeDeleteRecentVideo.
  ///
  /// In it, this message translates to:
  /// **'Elimina video'**
  String get sonarTubeDeleteRecentVideo;

  /// No description provided for @sonarTubeNoRecentVideos.
  ///
  /// In it, this message translates to:
  /// **'Nessun video recente.'**
  String get sonarTubeNoRecentVideos;

  /// No description provided for @sonarTubeConfirmClearHistory.
  ///
  /// In it, this message translates to:
  /// **'Vuoi davvero svuotare la cronologia dei video recenti?'**
  String get sonarTubeConfirmClearHistory;

  /// No description provided for @sonarTubeNoFavorites.
  ///
  /// In it, this message translates to:
  /// **'Nessun video, canale o playlist preferito.'**
  String get sonarTubeNoFavorites;

  /// No description provided for @sonarTubeAddFavorite.
  ///
  /// In it, this message translates to:
  /// **'Aggiungi ai preferiti'**
  String get sonarTubeAddFavorite;

  /// No description provided for @sonarTubeShareVideo.
  ///
  /// In it, this message translates to:
  /// **'Condividi video'**
  String get sonarTubeShareVideo;

  /// No description provided for @sonarTubePreviousTrack.
  ///
  /// In it, this message translates to:
  /// **'Vai al video precedente'**
  String get sonarTubePreviousTrack;

  /// No description provided for @sonarTubeNextTrack.
  ///
  /// In it, this message translates to:
  /// **'Vai al video successivo'**
  String get sonarTubeNextTrack;

  /// No description provided for @sonarTubeShareChannel.
  ///
  /// In it, this message translates to:
  /// **'Condividi canale'**
  String get sonarTubeShareChannel;

  /// No description provided for @sonarTubeSharePlaylist.
  ///
  /// In it, this message translates to:
  /// **'Condividi playlist'**
  String get sonarTubeSharePlaylist;

  /// No description provided for @sonarTubeRemoveFavorite.
  ///
  /// In it, this message translates to:
  /// **'Rimuovi dai preferiti'**
  String get sonarTubeRemoveFavorite;

  /// No description provided for @sonarTubeFavoriteAdded.
  ///
  /// In it, this message translates to:
  /// **'{name} aggiunto ai preferiti.'**
  String sonarTubeFavoriteAdded(String name);

  /// No description provided for @sonarTubeFavoriteRemoved.
  ///
  /// In it, this message translates to:
  /// **'{name} rimosso dai preferiti.'**
  String sonarTubeFavoriteRemoved(String name);

  /// Localized text for categoryUtilities.
  ///
  /// In it, this message translates to:
  /// **'Ricerche e utilità'**
  String get categoryUtilities;

  /// Localized text for voiceDictionaryTitle.
  ///
  /// In it, this message translates to:
  /// **'Dizionario vocale'**
  String get voiceDictionaryTitle;

  /// Localized text for voiceDictionaryAdd.
  ///
  /// In it, this message translates to:
  /// **'Aggiungi voci al dizionario'**
  String get voiceDictionaryAdd;

  /// Localized text for voiceDictionaryOriginalWord.
  ///
  /// In it, this message translates to:
  /// **'Parola originale'**
  String get voiceDictionaryOriginalWord;

  /// Localized text for voiceDictionaryReplacementWord.
  ///
  /// In it, this message translates to:
  /// **'Parola sostitutiva'**
  String get voiceDictionaryReplacementWord;

  /// Localized text for voiceDictionaryMatchCase.
  ///
  /// In it, this message translates to:
  /// **'Distingui maiuscole e minuscole'**
  String get voiceDictionaryMatchCase;

  /// Localized text for voiceDictionaryIgnoreCase.
  ///
  /// In it, this message translates to:
  /// **'Ignora maiuscole e minuscole'**
  String get voiceDictionaryIgnoreCase;

  /// Localized text for voiceDictionaryEntries.
  ///
  /// In it, this message translates to:
  /// **'Voci del dizionario'**
  String get voiceDictionaryEntries;

  /// Localized text for voiceDictionaryEmpty.
  ///
  /// In it, this message translates to:
  /// **'Nessuna voce nel dizionario.'**
  String get voiceDictionaryEmpty;

  /// Localized text for voiceDictionaryRemove.
  ///
  /// In it, this message translates to:
  /// **'Rimuovi voce selezionata'**
  String get voiceDictionaryRemove;

  /// Localized text for voiceDictionaryOriginalRequired.
  ///
  /// In it, this message translates to:
  /// **'Inserisci la parola originale.'**
  String get voiceDictionaryOriginalRequired;

  /// Localized text for convertMediaTitle.
  ///
  /// In it, this message translates to:
  /// **'Converti media'**
  String get convertMediaTitle;

  /// Localized text for convertMediaInput.
  ///
  /// In it, this message translates to:
  /// **'File da convertire'**
  String get convertMediaInput;

  /// Localized text for convertMediaOutput.
  ///
  /// In it, this message translates to:
  /// **'Cartella di salvataggio'**
  String get convertMediaOutput;

  /// Localized text for convertMediaImage.
  ///
  /// In it, this message translates to:
  /// **'Immagine'**
  String get convertMediaImage;

  /// Localized text for convertMediaBrowse.
  ///
  /// In it, this message translates to:
  /// **'Sfoglia...'**
  String get convertMediaBrowse;

  /// Localized text for convertMediaFormat.
  ///
  /// In it, this message translates to:
  /// **'Formato'**
  String get convertMediaFormat;

  /// Localized text for convertMediaBitrate.
  ///
  /// In it, this message translates to:
  /// **'Bitrate (kbps)'**
  String get convertMediaBitrate;

  /// Localized text for convertMediaOggQuality.
  ///
  /// In it, this message translates to:
  /// **'Qualità (q)'**
  String get convertMediaOggQuality;

  /// Localized text for convertMediaFlacCompression.
  ///
  /// In it, this message translates to:
  /// **'Livello di compressione'**
  String get convertMediaFlacCompression;

  /// Localized text for convertMediaWavBitDepth.
  ///
  /// In it, this message translates to:
  /// **'Profondità bit WAV'**
  String get convertMediaWavBitDepth;

  /// Localized text for convertMediaReady.
  ///
  /// In it, this message translates to:
  /// **'Pronto.'**
  String get convertMediaReady;

  /// Localized text for convertMediaRunning.
  ///
  /// In it, this message translates to:
  /// **'Conversione in corso...'**
  String get convertMediaRunning;

  /// Localized text for convertMediaDone.
  ///
  /// In it, this message translates to:
  /// **'Conversione completata.'**
  String get convertMediaDone;

  /// Localized text for convertMediaButton.
  ///
  /// In it, this message translates to:
  /// **'Converti'**
  String get convertMediaButton;

  /// Localized text for convertMediaNoInput.
  ///
  /// In it, this message translates to:
  /// **'Seleziona un file da convertire.'**
  String get convertMediaNoInput;

  /// Localized text for convertMediaNoOutput.
  ///
  /// In it, this message translates to:
  /// **'Scegli una cartella di salvataggio.'**
  String get convertMediaNoOutput;

  /// Localized text for convertMediaOutputNotWritable.
  ///
  /// In it, this message translates to:
  /// **'La cartella scelta non è accessibile direttamente. Il file verrà salvato nella cartella interna di Sonarpad; al termine potrai condividerlo o salvarlo nell’app File.'**
  String get convertMediaOutputNotWritable;

  /// Localized text for convertMediaNoImage.
  ///
  /// In it, this message translates to:
  /// **'Seleziona un\'immagine per il video.'**
  String get convertMediaNoImage;

  /// Localized text for convertMediaSamePath.
  ///
  /// In it, this message translates to:
  /// **'Il file convertito deve essere diverso dal file sorgente.'**
  String get convertMediaSamePath;

  /// Localized text for convertMediaInvalidBitrate.
  ///
  /// In it, this message translates to:
  /// **'Bitrate non valido. Inserisci un valore tra 64 e 320 kbps.'**
  String get convertMediaInvalidBitrate;

  /// Localized text for convertMediaFailed.
  ///
  /// In it, this message translates to:
  /// **'Conversione non riuscita: {error}'**
  String convertMediaFailed(Object error);

  /// Localized text for donations.
  ///
  /// In it, this message translates to:
  /// **'Donazioni'**
  String get donations;

  /// Localized text for donationsHint.
  ///
  /// In it, this message translates to:
  /// **'Sostieni lo sviluppo di Sonarpad'**
  String get donationsHint;

  /// Localized text for loading.
  ///
  /// In it, this message translates to:
  /// **'Caricamento'**
  String get loading;

  /// Localized text for ttsVoiceLanguage.
  ///
  /// In it, this message translates to:
  /// **'Lingua della voce TTS'**
  String get ttsVoiceLanguage;

  /// Localized text for ttsVoice.
  ///
  /// In it, this message translates to:
  /// **'Voce TTS'**
  String get ttsVoice;

  /// Localized text for saveSettings.
  ///
  /// In it, this message translates to:
  /// **'Salva impostazioni'**
  String get saveSettings;

  /// Localized text for settingsSaved.
  ///
  /// In it, this message translates to:
  /// **'Impostazioni salvate.'**
  String get settingsSaved;

  /// Localized text for settingsSavedTitle.
  ///
  /// In it, this message translates to:
  /// **'Impostazioni salvate'**
  String get settingsSavedTitle;

  /// Localized text for sonarpadCodeValidTitle.
  ///
  /// In it, this message translates to:
  /// **'Codice valido'**
  String get sonarpadCodeValidTitle;

  /// Localized text for sonarpadCodeValidMessage.
  ///
  /// In it, this message translates to:
  /// **'Il codice Sonarpad è corretto. Impostazioni salvate.'**
  String get sonarpadCodeValidMessage;

  /// Localized text for sonarpadCodeInvalidTitle.
  ///
  /// In it, this message translates to:
  /// **'Codice non valido'**
  String get sonarpadCodeInvalidTitle;

  /// Localized text for sonarpadCodeInvalidMessage.
  ///
  /// In it, this message translates to:
  /// **'Il codice Sonarpad inserito non è valido. Verifica di averlo copiato senza spazi aggiuntivi.'**
  String get sonarpadCodeInvalidMessage;

  /// No description provided for @streamingEditionChanges.
  ///
  /// In it, this message translates to:
  /// **'Ampliato il supporto per la riproduzione di audio e video in streaming.'**
  String get streamingEditionChanges;

  /// No description provided for @audioCatalogChanges.
  ///
  /// In it, this message translates to:
  /// **'Ascolta in streaming gli audiolibri di LibriVox e gli audio di Internet Archive. Nelle radio puoi riconoscere i brani con Shazam.'**
  String get audioCatalogChanges;

  /// No description provided for @saveCatalogLink.
  ///
  /// In it, this message translates to:
  /// **'Salva il collegamento nei Documenti'**
  String get saveCatalogLink;

  /// No description provided for @catalogLinkSaved.
  ///
  /// In it, this message translates to:
  /// **'Collegamento salvato nei Documenti.'**
  String get catalogLinkSaved;

  /// No description provided for @podcastEditionChanges.
  ///
  /// In it, this message translates to:
  /// **'Puoi creare audiodescrizioni con l’IA per i tuoi video, usare TMDB per identificare i personaggi e registrare podcast con il microfono. Puoi cercare podcast su Apple Podcasts e Spreaker e ascoltare gli episodi in streaming, senza salvarli sul dispositivo.'**
  String get podcastEditionChanges;

  /// No description provided for @localMediaEditionDescription.
  ///
  /// In it, this message translates to:
  /// **'Con Sonarpad puoi leggere e modificare documenti, ascoltare testi e consultare le notizie. Puoi riprodurre, convertire, tagliare e unire i tuoi file audio e video e riprendere la riproduzione dai segnalibri.'**
  String get localMediaEditionDescription;

  /// No description provided for @readingEditionDescription.
  ///
  /// In it, this message translates to:
  /// **'Questa versione di Sonarpad permette di leggere e modificare documenti, ascoltare testi con la sintesi vocale e consultare le notizie. La sezione Media e i cataloghi audio di LibriVox e Internet Archive sono esclusi.'**
  String get readingEditionDescription;

  /// Localized text for infoDescription.
  ///
  /// In it, this message translates to:
  /// **'Sonarpad è un’app semplice, ma ricca di funzioni. È pensata per essere accessibile con VoiceOver alle persone non vedenti e ipovedenti: permette di ascoltare le notizie, cercare podcast e iscriversi, importare articoli da Wikipedia, aggiungere documenti alla libreria, salvarli e modificarli. Sonarpad è in continuo aggiornamento e ogni funzione è progettata per rendere più semplice la vita quotidiana.'**
  String get infoDescription;

  /// Localized text for infoAuthor.
  ///
  /// In it, this message translates to:
  /// **'Autore: Ambrogio Riili'**
  String get infoAuthor;

  /// Localized text for donationsIntro.
  ///
  /// In it, this message translates to:
  /// **'Sonarpad è nato inizialmente per rispondere a esigenze personali, ma nel tempo è diventato un’app più completa. Il suo sviluppo richiede un lavoro costante: migliorare le funzionalità, correggere bug, cercare nuove idee e testare con attenzione ogni funzione.\n\nSe Sonarpad ti è utile e vuoi sostenerne lo sviluppo, puoi effettuare una donazione.'**
  String get donationsIntro;

  /// Localized text for donationsPaypalDesc.
  ///
  /// In it, this message translates to:
  /// **'Puoi donare tramite PayPal al seguente link:\nhttps://www.paypal.me/ambrogio86\nSe possibile, indica come causale “Sonarpad”.'**
  String get donationsPaypalDesc;

  /// Localized text for donationsBankDesc.
  ///
  /// In it, this message translates to:
  /// **'È possibile contribuire anche tramite bonifico bancario sul conto intestato a Ambrogio Riili.\nIBAN: IT77W0306901020100000064149\nSe possibile, indica una causale chiara, ad esempio “Sonarpad”.'**
  String get donationsBankDesc;

  /// Localized text for donationsThanks.
  ///
  /// In it, this message translates to:
  /// **'Chiunque decida di sostenere il progetto verrà ringraziato nell’app e nel repository GitHub, nella sezione sostenitori, salvo richiesta di anonimato o utilizzo di un nickname.\n\nRingrazio Jiri Holzinger e Paola Vagata per il loro contributo.\nPer la traduzione in ceco ringrazio Radek Žalud e Jiri Holzinger.\nPer la traduzione in spagnolo ringrazio Arturo Fernandez Rivas.\n\nUn grande ringraziamento a Leonardo Graziano, Paolo Marcelli, Tiziano Ferraro e a tutto il gruppo Tecnologia accessibile per tutto il loro supporto nel migliorare ogni giorno questo meraviglioso progetto.'**
  String get donationsThanks;

  /// Localized text for news.
  ///
  /// In it, this message translates to:
  /// **'Notizie'**
  String get news;

  /// Localized text for newsHint.
  ///
  /// In it, this message translates to:
  /// **'Apre le notizie da Google News RSS'**
  String get newsHint;

  /// Localized text for podcasts.
  ///
  /// In it, this message translates to:
  /// **'Podcast'**
  String get podcasts;

  /// Localized text for podcastsHint.
  ///
  /// In it, this message translates to:
  /// **'Iscriviti ai podcast, riproduci o scarica episodi'**
  String get podcastsHint;

  /// Localized text for importFromWikipedia.
  ///
  /// In it, this message translates to:
  /// **'Wikipedia'**
  String get importFromWikipedia;

  /// Localized text for wikipediaHint.
  ///
  /// In it, this message translates to:
  /// **'Cerca un articolo Wikipedia e importa il testo'**
  String get wikipediaHint;

  /// Localized text for newsCategoryTop.
  ///
  /// In it, this message translates to:
  /// **'Principali'**
  String get newsCategoryTop;

  /// Localized text for settingsHomeGrouping.
  ///
  /// In it, this message translates to:
  /// **'Attiva il raggruppamento delle icone in categorie'**
  String get settingsHomeGrouping;

  /// Localized text for settingsHomeGroupingHint.
  ///
  /// In it, this message translates to:
  /// **'Se disattivato, le icone principali saranno mostrate come elenco singolo senza sottocartelle'**
  String get settingsHomeGroupingHint;

  /// Localized text for newsCategoryMyCity.
  ///
  /// In it, this message translates to:
  /// **'La mia città'**
  String get newsCategoryMyCity;

  /// Localized text for newsLocalCityLabel.
  ///
  /// In it, this message translates to:
  /// **'Inserisci la tua città'**
  String get newsLocalCityLabel;

  /// Localized text for newsLocalCityHint.
  ///
  /// In it, this message translates to:
  /// **'Correggi la città usata per le notizie locali'**
  String get newsLocalCityHint;

  /// Localized text for update.
  ///
  /// In it, this message translates to:
  /// **'Aggiorna'**
  String get update;

  /// Localized text for moveUp.
  ///
  /// In it, this message translates to:
  /// **'Sposta in alto'**
  String get moveUp;

  /// Localized text for moveDown.
  ///
  /// In it, this message translates to:
  /// **'Sposta in basso'**
  String get moveDown;

  /// Localized text for hide.
  ///
  /// In it, this message translates to:
  /// **'Elimina'**
  String get hide;

  /// Localized text for moveToPosition.
  ///
  /// In it, this message translates to:
  /// **'Sposta alla posizione'**
  String get moveToPosition;

  /// Localized text for positionLabel.
  ///
  /// In it, this message translates to:
  /// **'Posizione {position}: prima di {targetName}'**
  String positionLabel(int position, String targetName);

  /// Localized text for positionLabelLast.
  ///
  /// In it, this message translates to:
  /// **'Ultima posizione'**
  String get positionLabelLast;

  /// Localized text for restoreHiddenSources.
  ///
  /// In it, this message translates to:
  /// **'Ripristina testate eliminate'**
  String get restoreHiddenSources;

  /// Localized text for addCustomNewsSource.
  ///
  /// In it, this message translates to:
  /// **'Aggiungi sorgente RSS personalizzata'**
  String get addCustomNewsSource;

  /// Localized text for newsSourceName.
  ///
  /// In it, this message translates to:
  /// **'Nome testata/sito'**
  String get newsSourceName;

  /// Localized text for newsSourceUrlOrSearch.
  ///
  /// In it, this message translates to:
  /// **'URL sito, feed RSS o parola di ricerca'**
  String get newsSourceUrlOrSearch;

  /// Localized text for deleteNewsSource.
  ///
  /// In it, this message translates to:
  /// **'Rimuovi'**
  String get deleteNewsSource;

  /// Localized text for importRssSourcesFromOpml.
  ///
  /// In it, this message translates to:
  /// **'Importa sorgenti RSS da OPML'**
  String get importRssSourcesFromOpml;

  /// Localized text for exportRssSourcesToOpml.
  ///
  /// In it, this message translates to:
  /// **'Esporta sorgenti RSS in OPML'**
  String get exportRssSourcesToOpml;

  /// Localized text for rssImportComplete.
  ///
  /// In it, this message translates to:
  /// **'Sorgenti RSS importate: {count}'**
  String rssImportComplete(int count);

  /// Localized text for rssImportError.
  ///
  /// In it, this message translates to:
  /// **'Errore importazione RSS: {error}'**
  String rssImportError(Object error);

  /// Localized text for rssExportComplete.
  ///
  /// In it, this message translates to:
  /// **'Sorgenti RSS esportate'**
  String get rssExportComplete;

  /// Localized text for rssExportError.
  ///
  /// In it, this message translates to:
  /// **'Errore esportazione RSS: {error}'**
  String rssExportError(Object error);

  /// Localized text for articleTextSemantics.
  ///
  /// In it, this message translates to:
  /// **'Testo articolo'**
  String get articleTextSemantics;

  /// Localized text for newsLanguage.
  ///
  /// In it, this message translates to:
  /// **'Lingua notizie'**
  String get newsLanguage;

  /// Localized text for loadingNews.
  ///
  /// In it, this message translates to:
  /// **'Caricamento notizie'**
  String get loadingNews;

  /// Localized text for error.
  ///
  /// In it, this message translates to:
  /// **'Errore: {error}'**
  String error(Object error);

  /// Localized text for noNewsFound.
  ///
  /// In it, this message translates to:
  /// **'Nessuna notizia trovata'**
  String get noNewsFound;

  /// Localized text for loadingArticle.
  ///
  /// In it, this message translates to:
  /// **'Caricamento articolo'**
  String get loadingArticle;

  /// Localized text for noFullArticleFound.
  ///
  /// In it, this message translates to:
  /// **'Articolo integrale non disponibile. Mostro il riassunto del feed.'**
  String get noFullArticleFound;

  /// Localized text for italian.
  ///
  /// In it, this message translates to:
  /// **'Italiano'**
  String get italian;

  /// Localized text for english.
  ///
  /// In it, this message translates to:
  /// **'Inglese'**
  String get english;

  /// Localized text for french.
  ///
  /// In it, this message translates to:
  /// **'Francese'**
  String get french;

  /// Localized text for spanish.
  ///
  /// In it, this message translates to:
  /// **'Spagnolo'**
  String get spanish;

  /// Localized text for german.
  ///
  /// In it, this message translates to:
  /// **'Tedesco'**
  String get german;

  /// Localized text for newsSource.
  ///
  /// In it, this message translates to:
  /// **'Fonte notizie'**
  String get newsSource;

  /// Localized text for article.
  ///
  /// In it, this message translates to:
  /// **'Articolo'**
  String get article;

  /// Localized text for articlePreview.
  ///
  /// In it, this message translates to:
  /// **'Anteprima articolo'**
  String get articlePreview;

  /// Localized text for readFullArticle.
  ///
  /// In it, this message translates to:
  /// **'Leggi articolo completo'**
  String get readFullArticle;

  /// Localized text for extractingReaderArticleText.
  ///
  /// In it, this message translates to:
  /// **'Estraggo il testo in modalità lettura...'**
  String get extractingReaderArticleText;

  /// Localized text for extractingVisibleArticleText.
  ///
  /// In it, this message translates to:
  /// **'Estraggo il testo visibile dalla pagina...'**
  String get extractingVisibleArticleText;

  /// Localized text for source.
  ///
  /// In it, this message translates to:
  /// **'Fonte: {source}'**
  String source(String source);

  /// Localized text for readyStatus.
  ///
  /// In it, this message translates to:
  /// **'Pronto.'**
  String get readyStatus;

  /// Localized text for preparingEdgeTts.
  ///
  /// In it, this message translates to:
  /// **'Preparo lettura Edge TTS a blocchi...'**
  String get preparingEdgeTts;

  /// Localized text for noTextToRead.
  ///
  /// In it, this message translates to:
  /// **'Nessun testo da leggere.'**
  String get noTextToRead;

  /// Localized text for chunkCreated.
  ///
  /// In it, this message translates to:
  /// **'Blocco {index} di {total} creato. Lettura in corso...'**
  String chunkCreated(int index, int total);

  /// Localized text for playingChunk.
  ///
  /// In it, this message translates to:
  /// **'Riproduco blocco {index} di {total} ({size} byte)...'**
  String playingChunk(int index, int total, int size);

  /// Localized text for readingFinished.
  ///
  /// In it, this message translates to:
  /// **'Lettura terminata. Blocchi creati: {readyChunks}/{totalChunks}. Libreria: {libraryPath}'**
  String readingFinished(int readyChunks, int totalChunks, String libraryPath);

  /// Localized text for libraryNotSpecified.
  ///
  /// In it, this message translates to:
  /// **'non indicata'**
  String get libraryNotSpecified;

  /// Localized text for readingStopped.
  ///
  /// In it, this message translates to:
  /// **'Lettura interrotta.'**
  String get readingStopped;

  /// Localized text for edgeTtsError.
  ///
  /// In it, this message translates to:
  /// **'Errore Edge TTS: {error}'**
  String edgeTtsError(Object error);

  /// Localized text for audioChunksReady.
  ///
  /// In it, this message translates to:
  /// **'Blocchi audio pronti: {readyChunks} / {totalChunks}'**
  String audioChunksReady(int readyChunks, int totalChunks);

  /// Localized text for readingInProgress.
  ///
  /// In it, this message translates to:
  /// **'Lettura in corso...'**
  String get readingInProgress;

  /// Localized text for readWithEdgeTts.
  ///
  /// In it, this message translates to:
  /// **'Avvia lettura'**
  String get readWithEdgeTts;

  /// Localized text for stopReading.
  ///
  /// In it, this message translates to:
  /// **'Interrompi lettura'**
  String get stopReading;

  /// Localized text for startReading.
  ///
  /// In it, this message translates to:
  /// **'Avvia lettura'**
  String get startReading;

  /// Localized text for resumeReading.
  ///
  /// In it, this message translates to:
  /// **'Riprendi lettura'**
  String get resumeReading;

  /// Localized text for pauseReading.
  ///
  /// In it, this message translates to:
  /// **'Pausa lettura'**
  String get pauseReading;

  /// Localized text for openOriginalArticle.
  ///
  /// In it, this message translates to:
  /// **'Apri articolo originale'**
  String get openOriginalArticle;

  /// Localized text for searchPodcasts.
  ///
  /// In it, this message translates to:
  /// **'Cerca podcast'**
  String get searchPodcasts;

  /// Localized text for podcastName.
  ///
  /// In it, this message translates to:
  /// **'Nome podcast'**
  String get podcastName;

  /// Localized text for podcastSearchHint.
  ///
  /// In it, this message translates to:
  /// **'Esempio: tecnologia, storia, il nome del podcast...'**
  String get podcastSearchHint;

  /// Localized text for searchCountry.
  ///
  /// In it, this message translates to:
  /// **'Paese di ricerca'**
  String get searchCountry;

  /// Localized text for browsePodcastCountries.
  ///
  /// In it, this message translates to:
  /// **'Sfoglia per nazione'**
  String get browsePodcastCountries;

  /// Localized text for podcastCountries.
  ///
  /// In it, this message translates to:
  /// **'Nazioni podcast'**
  String get podcastCountries;

  /// Localized text for podcastCategory.
  ///
  /// In it, this message translates to:
  /// **'Categoria podcast'**
  String get podcastCategory;

  /// Localized text for browsePodcastCategories.
  ///
  /// In it, this message translates to:
  /// **'Sfoglia categorie'**
  String get browsePodcastCategories;

  /// Localized text for selectedPodcastCategory.
  ///
  /// In it, this message translates to:
  /// **'Categoria selezionata'**
  String get selectedPodcastCategory;

  /// Label appended to the most recently selected podcast country or category.
  ///
  /// In it, this message translates to:
  /// **'scelta recente'**
  String get selectedRecently;

  /// Localized text for podcastCategories.
  ///
  /// In it, this message translates to:
  /// **'Categorie podcast'**
  String get podcastCategories;

  /// Localized text for countryItaly.
  ///
  /// In it, this message translates to:
  /// **'Italia'**
  String get countryItaly;

  /// Localized text for countryUnitedStatesEnglish.
  ///
  /// In it, this message translates to:
  /// **'Stati Uniti / inglese'**
  String get countryUnitedStatesEnglish;

  /// Localized text for countryUnitedKingdom.
  ///
  /// In it, this message translates to:
  /// **'Regno Unito'**
  String get countryUnitedKingdom;

  /// Localized text for countrySpain.
  ///
  /// In it, this message translates to:
  /// **'Spagna'**
  String get countrySpain;

  /// Localized text for countryFrance.
  ///
  /// In it, this message translates to:
  /// **'Francia'**
  String get countryFrance;

  /// Localized text for searchInProgress.
  ///
  /// In it, this message translates to:
  /// **'Ricerca in corso...'**
  String get searchInProgress;

  /// No description provided for @newsReadArticles.
  ///
  /// In it, this message translates to:
  /// **'Articoli letti'**
  String get newsReadArticles;

  /// No description provided for @weatherRecentCities.
  ///
  /// In it, this message translates to:
  /// **'Città recenti'**
  String get weatherRecentCities;

  /// Localized text for podcastResultsFound.
  ///
  /// In it, this message translates to:
  /// **'Trovati {count} podcast'**
  String podcastResultsFound(int count);

  /// Localized text for podcastSearchError.
  ///
  /// In it, this message translates to:
  /// **'Errore ricerca podcast: {error}'**
  String podcastSearchError(Object error);

  /// Localized text for subscribedTo.
  ///
  /// In it, this message translates to:
  /// **'Iscritto a {title}'**
  String subscribedTo(String title);

  /// Localized text for subscriptionError.
  ///
  /// In it, this message translates to:
  /// **'Errore iscrizione: {error}'**
  String subscriptionError(Object error);

  /// Localized text for podcastSubscriptionError.
  ///
  /// In it, this message translates to:
  /// **'Errore iscrizione podcast: {error}'**
  String podcastSubscriptionError(Object error);

  /// Localized text for searchResults.
  ///
  /// In it, this message translates to:
  /// **'Risultati ricerca'**
  String get searchResults;

  /// Localized text for podcastInfo.
  ///
  /// In it, this message translates to:
  /// **'Informazioni sul podcast'**
  String get podcastInfo;

  /// No description provided for @podcastQuickSubscribe.
  ///
  /// In it, this message translates to:
  /// **'Iscrizione rapida'**
  String get podcastQuickSubscribe;

  /// Localized text for subscribe.
  ///
  /// In it, this message translates to:
  /// **'Iscriviti'**
  String get subscribe;

  /// Localized text for openPodcast.
  ///
  /// In it, this message translates to:
  /// **'Apri podcast'**
  String get openPodcast;

  /// Localized text for viewEpisodes.
  ///
  /// In it, this message translates to:
  /// **'Vedi episodi'**
  String get viewEpisodes;

  /// Localized text for podcastAuthor.
  ///
  /// In it, this message translates to:
  /// **'Autore'**
  String get podcastAuthor;

  /// Localized text for noPodcastDescription.
  ///
  /// In it, this message translates to:
  /// **'Nessuna descrizione disponibile.'**
  String get noPodcastDescription;

  /// Localized text for noPodcastResults.
  ///
  /// In it, this message translates to:
  /// **'Nessun podcast trovato.'**
  String get noPodcastResults;

  /// Localized text for loadingPodcastInfo.
  ///
  /// In it, this message translates to:
  /// **'Caricamento info podcast'**
  String get loadingPodcastInfo;

  /// Localized text for podcastArtwork.
  ///
  /// In it, this message translates to:
  /// **'Copertina podcast'**
  String get podcastArtwork;

  /// Localized text for addFeedUrlManually.
  ///
  /// In it, this message translates to:
  /// **'Aggiungi manualmente URL feed RSS'**
  String get addFeedUrlManually;

  /// Localized text for podcastFeedUrl.
  ///
  /// In it, this message translates to:
  /// **'URL feed podcast RSS'**
  String get podcastFeedUrl;

  /// Localized text for subscribeFromUrl.
  ///
  /// In it, this message translates to:
  /// **'Iscriviti da URL'**
  String get subscribeFromUrl;

  /// Localized text for subscribedPodcasts.
  ///
  /// In it, this message translates to:
  /// **'Podcast sottoscritti'**
  String get subscribedPodcasts;

  /// Localized text for noSubscribedPodcasts.
  ///
  /// In it, this message translates to:
  /// **'Nessun podcast sottoscritto. Cerca un podcast e tocca un risultato per iscriverti.'**
  String get noSubscribedPodcasts;

  /// Localized text for localAudioFiles.
  ///
  /// In it, this message translates to:
  /// **'File audio locali'**
  String get localAudioFiles;

  /// Localized text for noLocalAudioFiles.
  ///
  /// In it, this message translates to:
  /// **'Nessun file audio locale trovato.'**
  String get noLocalAudioFiles;

  /// Localized text for importAudioFromITunes.
  ///
  /// In it, this message translates to:
  /// **'Importa file audio locali'**
  String get importAudioFromITunes;

  /// Localized text for localAudioFilesFound.
  ///
  /// In it, this message translates to:
  /// **'File audio locali trovati: {count}'**
  String localAudioFilesFound(int count);

  /// Localized text for importPodcastsFromFile.
  ///
  /// In it, this message translates to:
  /// **'Importa podcast da file'**
  String get importPodcastsFromFile;

  /// Localized text for exportPodcastsToFile.
  ///
  /// In it, this message translates to:
  /// **'Esporta podcast in file OPML'**
  String get exportPodcastsToFile;

  /// Localized text for podcastImportComplete.
  ///
  /// In it, this message translates to:
  /// **'Podcast importati: {count}'**
  String podcastImportComplete(int count);

  /// Localized text for podcastImportError.
  ///
  /// In it, this message translates to:
  /// **'Errore importazione podcast: {error}'**
  String podcastImportError(Object error);

  /// Shown when the selected podcast import file is not an OPML or XML file.
  ///
  /// In it, this message translates to:
  /// **'File non valido. Seleziona un file OPML o XML.'**
  String get podcastInvalidOpmlFile;

  /// Localized text for podcastExportComplete.
  ///
  /// In it, this message translates to:
  /// **'Podcast esportati'**
  String get podcastExportComplete;

  /// Localized text for podcastExportError.
  ///
  /// In it, this message translates to:
  /// **'Errore esportazione podcast: {error}'**
  String podcastExportError(Object error);

  /// Localized text for loadingEpisodes.
  ///
  /// In it, this message translates to:
  /// **'Caricamento episodi'**
  String get loadingEpisodes;

  /// Localized text for noAudioEpisodesFound.
  ///
  /// In it, this message translates to:
  /// **'Nessun episodio audio trovato nel feed.'**
  String get noAudioEpisodesFound;

  /// Localized text for episodes.
  ///
  /// In it, this message translates to:
  /// **'Episodi'**
  String get episodes;

  /// Localized text for episodeActions.
  ///
  /// In it, this message translates to:
  /// **'Azioni episodio'**
  String get episodeActions;

  /// Localized text for downloaded.
  ///
  /// In it, this message translates to:
  /// **'Scaricato: {path}'**
  String downloaded(String path);

  /// Localized text for episodeError.
  ///
  /// In it, this message translates to:
  /// **'Errore episodio: {error}'**
  String episodeError(Object error);

  /// Localized text for play.
  ///
  /// In it, this message translates to:
  /// **'Riproduci'**
  String get play;

  /// Localized text for pause.
  ///
  /// In it, this message translates to:
  /// **'Pausa'**
  String get pause;

  /// Localized text for rewind15s.
  ///
  /// In it, this message translates to:
  /// **'Indietro 15s'**
  String get rewind15s;

  /// Localized text for forward15s.
  ///
  /// In it, this message translates to:
  /// **'Avanti 15s'**
  String get forward15s;

  /// Localized text for stop.
  ///
  /// In it, this message translates to:
  /// **'Stop'**
  String get stop;

  /// Localized text for back.
  ///
  /// In it, this message translates to:
  /// **'Indietro'**
  String get back;

  /// Go directly to the Sonarpad Home screen from a Back control.
  ///
  /// In it, this message translates to:
  /// **'Vai alla Home'**
  String get goToHome;

  /// Localized text for episodePlayer.
  ///
  /// In it, this message translates to:
  /// **'Lettore episodio'**
  String get episodePlayer;

  /// Localized text for nowPlayingTitle.
  ///
  /// In it, this message translates to:
  /// **'In riproduzione: {title}'**
  String nowPlayingTitle(String title);

  /// Localized text for loadingEpisodeAudio.
  ///
  /// In it, this message translates to:
  /// **'Caricamento audio episodio'**
  String get loadingEpisodeAudio;

  /// Localized text for playbackPosition.
  ///
  /// In it, this message translates to:
  /// **'Posizione'**
  String get playbackPosition;

  /// Localized text for playbackPositionValue.
  ///
  /// In it, this message translates to:
  /// **'{position} di {duration}'**
  String playbackPositionValue(String position, String duration);

  /// Accessibility label for the media volume slider.
  ///
  /// In it, this message translates to:
  /// **'Regola il volume'**
  String get adjustVolume;

  /// Visible media volume percentage.
  ///
  /// In it, this message translates to:
  /// **'Volume: {percentage}%'**
  String volumeValue(int percentage);

  /// Localized text for download.
  ///
  /// In it, this message translates to:
  /// **'Scarica'**
  String get download;

  /// Localized text for searchWikipedia.
  ///
  /// In it, this message translates to:
  /// **'Cerca su Wikipedia'**
  String get searchWikipedia;

  /// Localized text for wikipediaLanguage.
  ///
  /// In it, this message translates to:
  /// **'Lingua Wikipedia'**
  String get wikipediaLanguage;

  /// Localized text for search.
  ///
  /// In it, this message translates to:
  /// **'Cerca'**
  String get search;

  /// Localized text for wikipediaSearch.
  ///
  /// In it, this message translates to:
  /// **'Ricerca Wikipedia'**
  String get wikipediaSearch;

  /// Localized text for wikipediaImporting.
  ///
  /// In it, this message translates to:
  /// **'Importazione Wikipedia'**
  String get wikipediaImporting;

  /// Localized text for noWikipediaResults.
  ///
  /// In it, this message translates to:
  /// **'Nessun risultato Wikipedia trovato'**
  String get noWikipediaResults;

  /// Localized text for wikipediaImportMode.
  ///
  /// In it, this message translates to:
  /// **'Modalità di importazione'**
  String get wikipediaImportMode;

  /// Localized text for wikipediaImportWholeArticle.
  ///
  /// In it, this message translates to:
  /// **'Tutto l\'articolo'**
  String get wikipediaImportWholeArticle;

  /// Localized text for documents.
  ///
  /// In it, this message translates to:
  /// **'Documenti'**
  String get documents;

  /// Localized text for documentsHint.
  ///
  /// In it, this message translates to:
  /// **'Apre la libreria documenti'**
  String get documentsHint;

  /// Localized text for documentLibrary.
  ///
  /// In it, this message translates to:
  /// **'Libreria documenti'**
  String get documentLibrary;

  /// Localized text for addToLibrary.
  ///
  /// In it, this message translates to:
  /// **'Aggiungi alla libreria'**
  String get addToLibrary;

  /// Localized text for documentImportSelectionMode.
  ///
  /// In it, this message translates to:
  /// **'Vuoi selezionare un solo documento o più documenti?'**
  String get documentImportSelectionMode;

  /// Localized text for documentImportSingle.
  ///
  /// In it, this message translates to:
  /// **'Un documento'**
  String get documentImportSingle;

  /// Localized text for documentImportMultiple.
  ///
  /// In it, this message translates to:
  /// **'Più documenti'**
  String get documentImportMultiple;

  /// Localized text for noDocuments.
  ///
  /// In it, this message translates to:
  /// **'Nessun documento. Aggiungi un file.'**
  String get noDocuments;

  /// Localized text for noDocumentsInLibrary.
  ///
  /// In it, this message translates to:
  /// **'Nessun documento presente nella libreria.'**
  String get noDocumentsInLibrary;

  /// Localized text for documentAdded.
  ///
  /// In it, this message translates to:
  /// **'Documento aggiunto'**
  String get documentAdded;

  /// Localized text for documentsAdded.
  ///
  /// In it, this message translates to:
  /// **'Documenti aggiunti'**
  String get documentsAdded;

  /// Localized text for importDocumentsFromITunes.
  ///
  /// In it, this message translates to:
  /// **'Importa documenti da iTunes / Apple Devices'**
  String get importDocumentsFromITunes;

  /// Localized text for sharedDocumentsImportComplete.
  ///
  /// In it, this message translates to:
  /// **'Documenti importati da iTunes / Apple Devices: {count}'**
  String sharedDocumentsImportComplete(int count);

  /// Localized text for libraryLoadError.
  ///
  /// In it, this message translates to:
  /// **'Errore caricamento libreria: {error}'**
  String libraryLoadError(Object error);

  /// Localized text for fileOpenError.
  ///
  /// In it, this message translates to:
  /// **'Errore apertura file: {error}'**
  String fileOpenError(Object error);

  /// Localized text for filePathUnavailable.
  ///
  /// In it, this message translates to:
  /// **'Percorso file non disponibile.'**
  String get filePathUnavailable;

  /// Localized text for fileInaccessible.
  ///
  /// In it, this message translates to:
  /// **'File inaccessibile: {name}'**
  String fileInaccessible(String name);

  /// Localized text for documentAddError.
  ///
  /// In it, this message translates to:
  /// **'Errore aggiunta documento: {error}'**
  String documentAddError(Object error);

  /// Localized text for documentRemoveError.
  ///
  /// In it, this message translates to:
  /// **'Errore rimozione: {error}'**
  String documentRemoveError(Object error);

  /// Localized text for noExportableTextFound.
  ///
  /// In it, this message translates to:
  /// **'Nessun testo esportabile trovato.'**
  String get noExportableTextFound;

  /// Localized text for modifiedDocumentNoExportableText.
  ///
  /// In it, this message translates to:
  /// **'Il documento modificato non contiene testo esportabile.'**
  String get modifiedDocumentNoExportableText;

  /// Localized text for documentRemoved.
  ///
  /// In it, this message translates to:
  /// **'Documento rimosso'**
  String get documentRemoved;

  /// Localized text for folderRemoved.
  ///
  /// In it, this message translates to:
  /// **'Cartella rimossa'**
  String get folderRemoved;

  /// Localized text for removeFolder.
  ///
  /// In it, this message translates to:
  /// **'Rimuovi cartella'**
  String get removeFolder;

  /// Localized text for removeDocument.
  ///
  /// In it, this message translates to:
  /// **'Rimuovi documento'**
  String get removeDocument;

  /// Localized text for writeNewDocument.
  ///
  /// In it, this message translates to:
  /// **'Scrivi nuovo documento'**
  String get writeNewDocument;

  /// Localized text for addDocumentToLibraryHint.
  ///
  /// In it, this message translates to:
  /// **'Aggiungi documento alla libreria. Sfoglia i file del dispositivo e aggiungili.'**
  String get addDocumentToLibraryHint;

  /// Localized text for documentTypeLabel.
  ///
  /// In it, this message translates to:
  /// **'Documento'**
  String get documentTypeLabel;

  /// Localized text for documentPosition.
  ///
  /// In it, this message translates to:
  /// **'Posizione documento'**
  String get documentPosition;

  /// Localized text for documentRemainingLessThanOneMinute.
  ///
  /// In it, this message translates to:
  /// **'meno di 1 minuto rimanente'**
  String get documentRemainingLessThanOneMinute;

  /// Localized text for documentRemainingMinutes.
  ///
  /// In it, this message translates to:
  /// **'circa {minutes} minuti rimanenti'**
  String documentRemainingMinutes(int minutes);

  /// Localized text for documentRemainingHours.
  ///
  /// In it, this message translates to:
  /// **'circa {hours} ore rimanenti'**
  String documentRemainingHours(int hours);

  /// Localized text for documentRemainingHoursMinutes.
  ///
  /// In it, this message translates to:
  /// **'circa {hours} ore e {minutes} minuti rimanenti'**
  String documentRemainingHoursMinutes(int hours, int minutes);

  /// Localized text for folderTypeLabel.
  ///
  /// In it, this message translates to:
  /// **'Cartella'**
  String get folderTypeLabel;

  /// Localized text for documentAddedOn.
  ///
  /// In it, this message translates to:
  /// **'aggiunto il {date}'**
  String documentAddedOn(String date);

  /// Localized text for documentTypeDescription.
  ///
  /// In it, this message translates to:
  /// **'tipo {extension}'**
  String documentTypeDescription(String extension);

  /// Localized text for openFolderHint.
  ///
  /// In it, this message translates to:
  /// **'Tocca due volte per aprire la cartella'**
  String get openFolderHint;

  /// Localized text for openDocumentHint.
  ///
  /// In it, this message translates to:
  /// **'Tocca due volte per aprire e leggere il documento'**
  String get openDocumentHint;

  /// Localized text for removeItem.
  ///
  /// In it, this message translates to:
  /// **'Rimuovi {name}'**
  String removeItem(String name);

  /// Localized text for removePodcast.
  ///
  /// In it, this message translates to:
  /// **'Rimuovi podcast'**
  String get removePodcast;

  /// Localized text for podcastRemoved.
  ///
  /// In it, this message translates to:
  /// **'Podcast rimosso'**
  String get podcastRemoved;

  /// Localized text for documentPickerError.
  ///
  /// In it, this message translates to:
  /// **'Errore apertura file'**
  String get documentPickerError;

  /// Localized text for readDocument.
  ///
  /// In it, this message translates to:
  /// **'Leggi documento'**
  String get readDocument;

  /// Localized text for documentReaderTitle.
  ///
  /// In it, this message translates to:
  /// **'Lettore documento'**
  String get documentReaderTitle;

  /// Localized text for documentReaderEditHint.
  ///
  /// In it, this message translates to:
  /// **'Tocca un paragrafo per modificarlo. Scorri verso l’alto o verso il basso per aggiungere un segnalibro.'**
  String get documentReaderEditHint;

  /// No description provided for @goToDocumentStart.
  ///
  /// In it, this message translates to:
  /// **'Vai a inizio documento'**
  String get goToDocumentStart;

  /// No description provided for @goToDocumentEnd.
  ///
  /// In it, this message translates to:
  /// **'Vai a fine documento'**
  String get goToDocumentEnd;

  /// Localized text for documentParagraphSelectionStartAction.
  ///
  /// In it, this message translates to:
  /// **'Avvia selezione paragrafi'**
  String get documentParagraphSelectionStartAction;

  /// Localized text for documentParagraphSelectionTapHint.
  ///
  /// In it, this message translates to:
  /// **'Modalità selezione attiva. Tocca due volte per selezionare o deselezionare questo paragrafo.'**
  String get documentParagraphSelectionTapHint;

  /// Localized text for documentParagraphSelectionStarted.
  ///
  /// In it, this message translates to:
  /// **'Modalità selezione attiva. Paragrafo selezionato. Tocca due volte sugli altri paragrafi per selezionarli.'**
  String get documentParagraphSelectionStarted;

  /// Localized text for documentParagraphSelectedAnnouncement.
  ///
  /// In it, this message translates to:
  /// **'Paragrafo selezionato. Totale selezionati: {count}.'**
  String documentParagraphSelectedAnnouncement(int count);

  /// Localized text for documentParagraphDeselectedAnnouncement.
  ///
  /// In it, this message translates to:
  /// **'Paragrafo deselezionato. Totale selezionati: {count}.'**
  String documentParagraphDeselectedAnnouncement(int count);

  /// Localized text for documentParagraphSelectionCount.
  ///
  /// In it, this message translates to:
  /// **'Selezionati: {count}'**
  String documentParagraphSelectionCount(int count);

  /// Localized text for documentDeleteSelectedParagraphs.
  ///
  /// In it, this message translates to:
  /// **'Elimina paragrafi selezionati'**
  String get documentDeleteSelectedParagraphs;

  /// Localized text for documentDeleteSelectedParagraphsConfirmation.
  ///
  /// In it, this message translates to:
  /// **'Eliminare i paragrafi selezionati? Totale: {count}.'**
  String documentDeleteSelectedParagraphsConfirmation(int count);

  /// Localized text for documentSelectedParagraphsDeleted.
  ///
  /// In it, this message translates to:
  /// **'Paragrafi eliminati: {count}.'**
  String documentSelectedParagraphsDeleted(int count);

  /// Localized text for documentExitParagraphSelection.
  ///
  /// In it, this message translates to:
  /// **'Esci dalla selezione paragrafi'**
  String get documentExitParagraphSelection;

  /// Localized text for documentParagraphSelectionExited.
  ///
  /// In it, this message translates to:
  /// **'Modalità selezione disattivata.'**
  String get documentParagraphSelectionExited;

  /// Localized text for documentBookmarkHintSet.
  ///
  /// In it, this message translates to:
  /// **'Scorri verso l’alto o verso il basso per impostare un segnalibro.'**
  String get documentBookmarkHintSet;

  /// Localized text for documentEditParagraphActionHint.
  ///
  /// In it, this message translates to:
  /// **'Tocca due volte per modificare questo paragrafo. '**
  String get documentEditParagraphActionHint;

  /// Localized text for documentBookmarkHintReplace.
  ///
  /// In it, this message translates to:
  /// **'Scorri verso l’alto o verso il basso per rimuovere il segnalibro esistente o sostituirlo con questo paragrafo.'**
  String get documentBookmarkHintReplace;

  /// Localized text for documentSetBookmarkAction.
  ///
  /// In it, this message translates to:
  /// **'Aggiungi nuovo segnalibro'**
  String get documentSetBookmarkAction;

  /// Localized text for documentRemoveBookmarkAction.
  ///
  /// In it, this message translates to:
  /// **'Rimuovi segnalibro'**
  String get documentRemoveBookmarkAction;

  /// Localized text for documentReplaceBookmarkAction.
  ///
  /// In it, this message translates to:
  /// **'Rimuovi e aggiungi un nuovo segnalibro'**
  String get documentReplaceBookmarkAction;

  /// Localized text for searchInDocument.
  ///
  /// In it, this message translates to:
  /// **'Cerca nel documento'**
  String get searchInDocument;

  /// Localized text for documentIndex.
  ///
  /// In it, this message translates to:
  /// **'Indice'**
  String get documentIndex;

  /// Localized text for documentSearchFieldLabel.
  ///
  /// In it, this message translates to:
  /// **'Testo da cercare'**
  String get documentSearchFieldLabel;

  /// Localized text for documentSearchFieldHint.
  ///
  /// In it, this message translates to:
  /// **'Parola o frase da trovare'**
  String get documentSearchFieldHint;

  /// Localized text for documentSearchEmptyQuery.
  ///
  /// In it, this message translates to:
  /// **'Inserisci il testo da cercare.'**
  String get documentSearchEmptyQuery;

  /// Localized text for documentSearchResultsTitle.
  ///
  /// In it, this message translates to:
  /// **'Risultati ricerca nel documento'**
  String get documentSearchResultsTitle;

  /// Localized text for noDocumentSearchResults.
  ///
  /// In it, this message translates to:
  /// **'Nessun risultato trovato per {query}.'**
  String noDocumentSearchResults(String query);

  /// Localized text for documentSearchResultParagraph.
  ///
  /// In it, this message translates to:
  /// **'Paragrafo {number}'**
  String documentSearchResultParagraph(int number);

  /// Localized text for edit.
  ///
  /// In it, this message translates to:
  /// **'Modifica'**
  String get edit;

  /// Localized text for save.
  ///
  /// In it, this message translates to:
  /// **'Salva'**
  String get save;

  /// Localized text for cancel.
  ///
  /// In it, this message translates to:
  /// **'Annulla'**
  String get cancel;

  /// Localized text for settingsReadingEngine.
  ///
  /// In it, this message translates to:
  /// **'Motore di lettura'**
  String get settingsReadingEngine;

  /// Localized text for settingsEdgeTtsQuality.
  ///
  /// In it, this message translates to:
  /// **'Edge TTS (Alta qualità online)'**
  String get settingsEdgeTtsQuality;

  /// Localized text for settingsSystemVoices.
  ///
  /// In it, this message translates to:
  /// **'Voci di sistema (VoiceOver / Google)'**
  String get settingsSystemVoices;

  /// Localized text for settingsNoSystemVoices.
  ///
  /// In it, this message translates to:
  /// **'Nessuna voce di sistema disponibile.'**
  String get settingsNoSystemVoices;

  /// Localized text for settingsDefaultVoiceHint.
  ///
  /// In it, this message translates to:
  /// **'Voce predefinita'**
  String get settingsDefaultVoiceHint;

  /// Localized text for settingsDefaultVoice.
  ///
  /// In it, this message translates to:
  /// **'Predefinita'**
  String get settingsDefaultVoice;

  /// Localized text for settingsVoiceSpeed.
  ///
  /// In it, this message translates to:
  /// **'Velocità lettura: '**
  String get settingsVoiceSpeed;

  /// Localized text for settingsVoicePitch.
  ///
  /// In it, this message translates to:
  /// **'Tono: '**
  String get settingsVoicePitch;

  /// Localized text for settingsVoiceSpeedLabel.
  ///
  /// In it, this message translates to:
  /// **'Velocità lettura'**
  String get settingsVoiceSpeedLabel;

  /// Localized text for settingsVoicePitchLabel.
  ///
  /// In it, this message translates to:
  /// **'Tono'**
  String get settingsVoicePitchLabel;

  /// Localized text for settingsTestVoice.
  ///
  /// In it, this message translates to:
  /// **'Testa voce'**
  String get settingsTestVoice;

  /// Localized text for settingsTestingVoice.
  ///
  /// In it, this message translates to:
  /// **'Riproduzione in corso...'**
  String get settingsTestingVoice;

  /// Localized text for settingsVoiceTestText.
  ///
  /// In it, this message translates to:
  /// **'Questo è un test della voce selezionata.'**
  String get settingsVoiceTestText;

  /// Localized text for settingsVoiceTestError.
  ///
  /// In it, this message translates to:
  /// **'Errore test voce: {error}'**
  String settingsVoiceTestError(Object error);

  /// Localized text for settingsVoiceSaveError.
  ///
  /// In it, this message translates to:
  /// **'Errore salvataggio voce TTS: {error}'**
  String settingsVoiceSaveError(Object error);

  /// Localized text for settingsUnsavedTitle.
  ///
  /// In it, this message translates to:
  /// **'Modifiche non salvate'**
  String get settingsUnsavedTitle;

  /// Localized text for settingsUnsavedMessage.
  ///
  /// In it, this message translates to:
  /// **'Vuoi salvare le modifiche prima di uscire dalle impostazioni?'**
  String get settingsUnsavedMessage;

  /// Localized text for settingsExitWithoutSaving.
  ///
  /// In it, this message translates to:
  /// **'Esci senza salvare'**
  String get settingsExitWithoutSaving;

  /// Localized text for settingsSystemLanguage.
  ///
  /// In it, this message translates to:
  /// **'Lingua di sistema'**
  String get settingsSystemLanguage;

  /// Localized text for settingsSystemVoice.
  ///
  /// In it, this message translates to:
  /// **'Voce di sistema'**
  String get settingsSystemVoice;

  /// Localized text for settingsAutoBookmark.
  ///
  /// In it, this message translates to:
  /// **'Segnalibro automatico'**
  String get settingsAutoBookmark;

  /// No description provided for @settingsDocumentBookmarkHint.
  ///
  /// In it, this message translates to:
  /// **'Riprendi la lettura dei documenti dal punto interrotto.'**
  String get settingsDocumentBookmarkHint;

  /// No description provided for @manageDocumentBookmarks.
  ///
  /// In it, this message translates to:
  /// **'Gestisci i segnalibri dei documenti'**
  String get manageDocumentBookmarks;

  /// No description provided for @settingsLandscapeVideoHint.
  ///
  /// In it, this message translates to:
  /// **'Mostra i video a schermo intero in orizzontale.'**
  String get settingsLandscapeVideoHint;

  /// No description provided for @settingsPodcastMediaSpeedHint.
  ///
  /// In it, this message translates to:
  /// **'Mostra il controllo della velocità per file multimediali.'**
  String get settingsPodcastMediaSpeedHint;

  /// Localized text for settingsAutoBookmarkHint.
  ///
  /// In it, this message translates to:
  /// **'Riprendi documenti, podcast, RaiPlay e audiodescrizioni dal punto interrotto.'**
  String get settingsAutoBookmarkHint;

  /// Localized text for settingsDocumentSliderStep.
  ///
  /// In it, this message translates to:
  /// **'Intervallo slider documenti'**
  String get settingsDocumentSliderStep;

  /// Localized text for settingsDocumentSliderStepHint.
  ///
  /// In it, this message translates to:
  /// **'Regola di quanto avanza o arretra il cursore della posizione documento con il flick verso l’alto o verso il basso.'**
  String get settingsDocumentSliderStepHint;

  /// Localized text for settingsReadingSleepTimer.
  ///
  /// In it, this message translates to:
  /// **'Timer spegnimento lettura'**
  String get settingsReadingSleepTimer;

  /// Localized text for settingsReadingSleepTimerOff.
  ///
  /// In it, this message translates to:
  /// **'Disattivo'**
  String get settingsReadingSleepTimerOff;

  /// Localized text for settingsReadingSleepTimerMinutes.
  ///
  /// In it, this message translates to:
  /// **'{minutes} minuti'**
  String settingsReadingSleepTimerMinutes(int minutes);

  /// Localized text for settingsReadingSleepTimerHint.
  ///
  /// In it, this message translates to:
  /// **'Ferma automaticamente la lettura del documento dopo il tempo scelto e salva il punto di arresto. Il conteggio riparte ogni volta che avvii la lettura di un documento.'**
  String get settingsReadingSleepTimerHint;

  /// Localized text for documentReadingSleepTimerStopped.
  ///
  /// In it, this message translates to:
  /// **'Timer di spegnimento: lettura interrotta e punto salvato.'**
  String get documentReadingSleepTimerStopped;

  /// Localized text for settingsSeekStep.
  ///
  /// In it, this message translates to:
  /// **'Intervallo indietro / avanti nei media'**
  String get settingsSeekStep;

  /// Localized text for aiChatIntro.
  ///
  /// In it, this message translates to:
  /// **'Sono l’intelligenza artificiale di Sonarpad. Come posso aiutarti?'**
  String get aiChatIntro;

  /// Localized text for meteoTitle.
  ///
  /// In it, this message translates to:
  /// **'Meteo'**
  String get meteoTitle;

  /// Localized text for weatherCity.
  ///
  /// In it, this message translates to:
  /// **'Città'**
  String get weatherCity;

  /// Localized text for weatherCityHint.
  ///
  /// In it, this message translates to:
  /// **'Esempio: Roma'**
  String get weatherCityHint;

  /// Localized text for weatherCityNotFound.
  ///
  /// In it, this message translates to:
  /// **'Città non trovata'**
  String get weatherCityNotFound;

  /// Localized text for weatherSearchError.
  ///
  /// In it, this message translates to:
  /// **'Errore durante la ricerca'**
  String get weatherSearchError;

  /// Localized text for weatherToday.
  ///
  /// In it, this message translates to:
  /// **'Oggi'**
  String get weatherToday;

  /// Localized text for weatherCurrentSituation.
  ///
  /// In it, this message translates to:
  /// **'Situazione attuale'**
  String get weatherCurrentSituation;

  /// Localized text for weatherTomorrow.
  ///
  /// In it, this message translates to:
  /// **'Domani'**
  String get weatherTomorrow;

  /// Localized text for weatherChooseDay.
  ///
  /// In it, this message translates to:
  /// **'Scegli il giorno'**
  String get weatherChooseDay;

  /// Localized text for tvRecordingChooseDay.
  ///
  /// In it, this message translates to:
  /// **'Scegli il giorno'**
  String get tvRecordingChooseDay;

  /// Localized text for weatherCurrentTemperature.
  ///
  /// In it, this message translates to:
  /// **'Temperatura attuale'**
  String get weatherCurrentTemperature;

  /// Localized text for weatherMaxTemperature.
  ///
  /// In it, this message translates to:
  /// **'Temperatura massima'**
  String get weatherMaxTemperature;

  /// Localized text for weatherMinTemperature.
  ///
  /// In it, this message translates to:
  /// **'Temperatura minima'**
  String get weatherMinTemperature;

  /// Localized text for weatherPrecipitation.
  ///
  /// In it, this message translates to:
  /// **'Precipitazioni'**
  String get weatherPrecipitation;

  /// Localized text for weatherPrecipitationProbability.
  ///
  /// In it, this message translates to:
  /// **'Probabilità di precipitazioni'**
  String get weatherPrecipitationProbability;

  /// Localized text for weatherWind.
  ///
  /// In it, this message translates to:
  /// **'Vento'**
  String get weatherWind;

  /// Localized text for weatherRelativeHumidity.
  ///
  /// In it, this message translates to:
  /// **'Umidità relativa'**
  String get weatherRelativeHumidity;

  /// Localized text for settingsSecretCode.
  ///
  /// In it, this message translates to:
  /// **'Codice Sonarpad per funzioni aggiuntive'**
  String get settingsSecretCode;

  /// Localized text for settingsRequestCode.
  ///
  /// In it, this message translates to:
  /// **'Richiedi codice all\'autore'**
  String get settingsRequestCode;

  /// Localized text for settingsPasteCode.
  ///
  /// In it, this message translates to:
  /// **'Incolla codice'**
  String get settingsPasteCode;

  /// Localized text for settingsCancel.
  ///
  /// In it, this message translates to:
  /// **'Annulla'**
  String get settingsCancel;

  /// Localized text for settingsSend.
  ///
  /// In it, this message translates to:
  /// **'Invia'**
  String get settingsSend;

  /// Localized text for settingsFillFieldsCode.
  ///
  /// In it, this message translates to:
  /// **'Compila tutti i campi per richiedere il codice.'**
  String get settingsFillFieldsCode;

  /// Localized text for settingsName.
  ///
  /// In it, this message translates to:
  /// **'Nome'**
  String get settingsName;

  /// Localized text for settingsSurname.
  ///
  /// In it, this message translates to:
  /// **'Cognome'**
  String get settingsSurname;

  /// Localized text for settingsEmail.
  ///
  /// In it, this message translates to:
  /// **'Email'**
  String get settingsEmail;

  /// Localized text for settingsOperatingSystem.
  ///
  /// In it, this message translates to:
  /// **'Sistema operativo'**
  String get settingsOperatingSystem;

  /// Localized text for settingsCodeRequestBody.
  ///
  /// In it, this message translates to:
  /// **'Nome: {name}; Cognome: {surname}; Email: {email}; Sistema operativo: {os}'**
  String settingsCodeRequestBody(
    String name,
    String surname,
    String email,
    String os,
  );

  /// Localized text for settingsNameOptional.
  ///
  /// In it, this message translates to:
  /// **'Nome (opzionale)'**
  String get settingsNameOptional;

  /// Localized text for settingsMessageOptional.
  ///
  /// In it, this message translates to:
  /// **'Messaggio (opzionale)'**
  String get settingsMessageOptional;

  /// Localized text for settingsVerifyCodeAndSave.
  ///
  /// In it, this message translates to:
  /// **'Verifica codice e salvataggio...'**
  String get settingsVerifyCodeAndSave;

  /// Localized text for settingsViewSysLog.
  ///
  /// In it, this message translates to:
  /// **'Visualizza log di sistema'**
  String get settingsViewSysLog;

  /// Localized text for settingsMailOpenError.
  ///
  /// In it, this message translates to:
  /// **'Errore apertura mail: {error}'**
  String settingsMailOpenError(Object error);

  /// Localized text for ok.
  ///
  /// In it, this message translates to:
  /// **'OK'**
  String get ok;

  /// No description provided for @yes.
  ///
  /// In it, this message translates to:
  /// **'Si'**
  String get yes;

  /// No description provided for @no.
  ///
  /// In it, this message translates to:
  /// **'No'**
  String get no;

  /// Localized text for invia.
  ///
  /// In it, this message translates to:
  /// **'Invia'**
  String get invia;

  /// Localized text for saveArticle.
  ///
  /// In it, this message translates to:
  /// **'Salva l\'articolo'**
  String get saveArticle;

  /// Localized text for shareArticle.
  ///
  /// In it, this message translates to:
  /// **'Condividi l\'articolo'**
  String get shareArticle;

  /// Localized text for shareArticleAsTxt.
  ///
  /// In it, this message translates to:
  /// **'Condividi articolo come TXT'**
  String get shareArticleAsTxt;

  /// Localized text for articleSavedSuccess.
  ///
  /// In it, this message translates to:
  /// **'Articolo salvato nei Documenti'**
  String get articleSavedSuccess;

  /// Localized text for annulla.
  ///
  /// In it, this message translates to:
  /// **'Annulla'**
  String get annulla;

  /// Localized text for compilaTuttiICampiPerRichiedereIlCodice.
  ///
  /// In it, this message translates to:
  /// **'Compila tutti i campi per richiedere il codice.'**
  String get compilaTuttiICampiPerRichiedereIlCodice;

  /// Localized text for selectFolder.
  ///
  /// In it, this message translates to:
  /// **'Seleziona cartella'**
  String get selectFolder;

  /// No description provided for @shareOriginalFile.
  ///
  /// In it, this message translates to:
  /// **'Condividi file originale'**
  String get shareOriginalFile;

  /// Localized text for exportDocument.
  ///
  /// In it, this message translates to:
  /// **'Esporta documento'**
  String get exportDocument;

  /// No description provided for @exportFolderZip.
  ///
  /// In it, this message translates to:
  /// **'Esporta cartella come ZIP'**
  String get exportFolderZip;

  /// Localized text for exportFormatPrompt.
  ///
  /// In it, this message translates to:
  /// **'In quale formato desideri esportare il documento?'**
  String get exportFormatPrompt;

  /// Localized text for textFormat.
  ///
  /// In it, this message translates to:
  /// **'Testo (.txt)'**
  String get textFormat;

  /// Localized text for pdfFormat.
  ///
  /// In it, this message translates to:
  /// **'PDF (.pdf)'**
  String get pdfFormat;

  /// No description provided for @docxFormat.
  ///
  /// In it, this message translates to:
  /// **'DOCX (.docx)'**
  String get docxFormat;

  /// No description provided for @epubFormat.
  ///
  /// In it, this message translates to:
  /// **'EPUB (.epub)'**
  String get epubFormat;

  /// Localized text for exportError.
  ///
  /// In it, this message translates to:
  /// **'Errore esportazione'**
  String get exportError;

  /// Localized text for newFolder.
  ///
  /// In it, this message translates to:
  /// **'Nuova cartella'**
  String get newFolder;

  /// Localized text for folderNameHint.
  ///
  /// In it, this message translates to:
  /// **'Nome cartella'**
  String get folderNameHint;

  /// Localized text for create.
  ///
  /// In it, this message translates to:
  /// **'Crea'**
  String get create;

  /// Localized text for createNewFolder.
  ///
  /// In it, this message translates to:
  /// **'Crea nuova cartella'**
  String get createNewFolder;

  /// Localized text for importExternalSources.
  ///
  /// In it, this message translates to:
  /// **'Importa da fonti esterne'**
  String get importExternalSources;

  /// Localized text for importExternalSourcesTitle.
  ///
  /// In it, this message translates to:
  /// **'Fonti esterne'**
  String get importExternalSourcesTitle;

  /// Localized text for importFromDropbox.
  ///
  /// In it, this message translates to:
  /// **'Importa documenti da Dropbox'**
  String get importFromDropbox;

  /// Localized text for importFromProjectGutenberg.
  ///
  /// In it, this message translates to:
  /// **'Importa da Project Gutenberg'**
  String get importFromProjectGutenberg;

  /// Localized text for projectGutenbergImportUnavailable.
  ///
  /// In it, this message translates to:
  /// **'L\'importazione da Project Gutenberg non è ancora disponibile.'**
  String get projectGutenbergImportUnavailable;

  /// Localized text for importFromInternetArchive.
  ///
  /// In it, this message translates to:
  /// **'Importa da Internet Archive'**
  String get importFromInternetArchive;

  /// Localized text for internetArchiveTitle.
  ///
  /// In it, this message translates to:
  /// **'Internet Archive'**
  String get internetArchiveTitle;

  /// Localized text for internetArchiveSearchLabel.
  ///
  /// In it, this message translates to:
  /// **'Cerca audio'**
  String get internetArchiveSearchLabel;

  /// Localized text for internetArchiveSourceLabel.
  ///
  /// In it, this message translates to:
  /// **'Fonte'**
  String get internetArchiveSourceLabel;

  /// Localized text for internetArchiveOldTimeRadio.
  ///
  /// In it, this message translates to:
  /// **'Old Time Radio'**
  String get internetArchiveOldTimeRadio;

  /// Localized text for internetArchiveSpeeches.
  ///
  /// In it, this message translates to:
  /// **'Discorsi storici'**
  String get internetArchiveSpeeches;

  /// Localized text for internetArchiveLiveMusic.
  ///
  /// In it, this message translates to:
  /// **'Live Music Archive'**
  String get internetArchiveLiveMusic;

  /// Localized text for internetArchiveNoItemsFound.
  ///
  /// In it, this message translates to:
  /// **'Nessun elemento audio trovato.'**
  String get internetArchiveNoItemsFound;

  /// Localized text for saveAudioInDocuments.
  ///
  /// In it, this message translates to:
  /// **'Salva audio nei Documenti'**
  String get saveAudioInDocuments;

  /// Localized text for audioSavedInDocuments.
  ///
  /// In it, this message translates to:
  /// **'Audio salvato nei Documenti.'**
  String get audioSavedInDocuments;

  /// Localized text for noAudioTracksAvailable.
  ///
  /// In it, this message translates to:
  /// **'Nessuna traccia audio disponibile.'**
  String get noAudioTracksAvailable;

  /// Localized text for importFromLibriVox.
  ///
  /// In it, this message translates to:
  /// **'Importa da LibriVox'**
  String get importFromLibriVox;

  /// Localized text for gutenbergSearchLabel.
  ///
  /// In it, this message translates to:
  /// **'Cerca libro o autore'**
  String get gutenbergSearchLabel;

  /// Localized text for sourceLanguageLabel.
  ///
  /// In it, this message translates to:
  /// **'Lingua'**
  String get sourceLanguageLabel;

  /// Localized text for noGutenbergBooksFound.
  ///
  /// In it, this message translates to:
  /// **'Nessun libro trovato.'**
  String get noGutenbergBooksFound;

  /// Localized text for loadMore.
  ///
  /// In it, this message translates to:
  /// **'Carica altri'**
  String get loadMore;

  /// Localized text for sourceLanguageValue.
  ///
  /// In it, this message translates to:
  /// **'Lingua: {language}'**
  String sourceLanguageValue(String language);

  /// Localized text for gutenbergImportAndRead.
  ///
  /// In it, this message translates to:
  /// **'Importa e leggi'**
  String get gutenbergImportAndRead;

  /// Localized text for gutenbergImporting.
  ///
  /// In it, this message translates to:
  /// **'Importazione...'**
  String get gutenbergImporting;

  /// Localized text for librivoxSearchLabel.
  ///
  /// In it, this message translates to:
  /// **'Cerca audiolibro'**
  String get librivoxSearchLabel;

  /// Localized text for noLibrivoxAudiobooksFound.
  ///
  /// In it, this message translates to:
  /// **'Nessun audiolibro trovato.'**
  String get noLibrivoxAudiobooksFound;

  /// Localized text for librivoxAudiobookSaved.
  ///
  /// In it, this message translates to:
  /// **'Audiolibro salvato nei Documenti.'**
  String get librivoxAudiobookSaved;

  /// Localized text for librivoxSaveAudiobook.
  ///
  /// In it, this message translates to:
  /// **'Salva audiolibro nei Documenti'**
  String get librivoxSaveAudiobook;

  /// Localized text for librivoxSaving.
  ///
  /// In it, this message translates to:
  /// **'Salvataggio...'**
  String get librivoxSaving;

  /// Localized text for librivoxNoAudioTracks.
  ///
  /// In it, this message translates to:
  /// **'Nessuna traccia audio disponibile.'**
  String get librivoxNoAudioTracks;

  /// Localized text for librivoxNotTextExportable.
  ///
  /// In it, this message translates to:
  /// **'Gli audiolibri LibriVox non sono esportabili come testo.'**
  String get librivoxNotTextExportable;

  /// Localized text for sourceDurationValue.
  ///
  /// In it, this message translates to:
  /// **'Durata: {duration}'**
  String sourceDurationValue(String duration);

  /// Localized text for importFromPoetryDb.
  ///
  /// In it, this message translates to:
  /// **'Importa da PoetryDB'**
  String get importFromPoetryDb;

  /// Localized text for poetryDbSearchLabel.
  ///
  /// In it, this message translates to:
  /// **'Cerca poesia'**
  String get poetryDbSearchLabel;

  /// Localized text for poetryDbSearchBy.
  ///
  /// In it, this message translates to:
  /// **'Cerca per'**
  String get poetryDbSearchBy;

  /// Localized text for poetryDbSearchByTitle.
  ///
  /// In it, this message translates to:
  /// **'Titolo'**
  String get poetryDbSearchByTitle;

  /// Localized text for poetryDbSearchByAuthor.
  ///
  /// In it, this message translates to:
  /// **'Autore'**
  String get poetryDbSearchByAuthor;

  /// Localized text for poetryDbNoPoemsFound.
  ///
  /// In it, this message translates to:
  /// **'Nessuna poesia trovata.'**
  String get poetryDbNoPoemsFound;

  /// Localized text for poetryDbLineCount.
  ///
  /// In it, this message translates to:
  /// **'{count} versi'**
  String poetryDbLineCount(int count);

  /// Localized text for moveDocument.
  ///
  /// In it, this message translates to:
  /// **'Sposta documento'**
  String get moveDocument;

  /// Localized text for documentMoved.
  ///
  /// In it, this message translates to:
  /// **'Spostato correttamente'**
  String get documentMoved;

  /// Localized text for outOfFolder.
  ///
  /// In it, this message translates to:
  /// **'Fuori dalla cartella'**
  String get outOfFolder;

  /// Localized text for moveToAnotherFolder.
  ///
  /// In it, this message translates to:
  /// **'Sposta in un\'altra cartella...'**
  String get moveToAnotherFolder;

  /// Localized text for ttsError.
  ///
  /// In it, this message translates to:
  /// **'Errore sintesi vocale'**
  String get ttsError;

  /// Localized text for editParagraph.
  ///
  /// In it, this message translates to:
  /// **'Modifica paragrafo'**
  String get editParagraph;

  /// Localized text for editParagraphTextField.
  ///
  /// In it, this message translates to:
  /// **'Campo di testo per la modifica del paragrafo'**
  String get editParagraphTextField;

  /// Localized text for editParagraphHint.
  ///
  /// In it, this message translates to:
  /// **'Modifica il testo del paragrafo'**
  String get editParagraphHint;

  /// Localized text for applyAndSave.
  ///
  /// In it, this message translates to:
  /// **'Applica e salva'**
  String get applyAndSave;

  /// Localized text for textEditedAndSaved.
  ///
  /// In it, this message translates to:
  /// **'Testo modificato e salvato nel documento corrente.'**
  String get textEditedAndSaved;

  /// Localized text for saveError.
  ///
  /// In it, this message translates to:
  /// **'Errore durante il salvataggio'**
  String get saveError;

  /// Localized text for docSavedInLibrary.
  ///
  /// In it, this message translates to:
  /// **'Documento salvato nella libreria'**
  String get docSavedInLibrary;

  /// Localized text for saveInLibrary.
  ///
  /// In it, this message translates to:
  /// **'Salva nella libreria'**
  String get saveInLibrary;

  /// Localized text for documentTextLabel.
  ///
  /// In it, this message translates to:
  /// **'Testo documento'**
  String get documentTextLabel;

  /// Localized text for modifiedInSonarpad.
  ///
  /// In it, this message translates to:
  /// **'Modificato in Sonarpad'**
  String get modifiedInSonarpad;

  /// Localized text for noTextAvailableForDocument.
  ///
  /// In it, this message translates to:
  /// **'Nessun testo disponibile per questo documento.'**
  String get noTextAvailableForDocument;

  /// Localized text for bookmarkSet.
  ///
  /// In it, this message translates to:
  /// **'Segnalibro impostato al paragrafo {index}.'**
  String bookmarkSet(int index);

  /// Localized text for bookmarkRemoved.
  ///
  /// In it, this message translates to:
  /// **'Segnalibro rimosso.'**
  String get bookmarkRemoved;

  /// Localized text for docEmpty.
  ///
  /// In it, this message translates to:
  /// **'Il documento è vuoto'**
  String get docEmpty;

  /// Localized text for docSavedSuccessfully.
  ///
  /// In it, this message translates to:
  /// **'Documento salvato correttamente.'**
  String get docSavedSuccessfully;

  /// Localized text for writeDocument.
  ///
  /// In it, this message translates to:
  /// **'Scrivi documento'**
  String get writeDocument;

  /// Localized text for documentTitleOptional.
  ///
  /// In it, this message translates to:
  /// **'Titolo (opzionale)'**
  String get documentTitleOptional;

  /// Localized text for documentTitleHint.
  ///
  /// In it, this message translates to:
  /// **'Esempio: lista della spesa'**
  String get documentTitleHint;

  /// Localized text for documentTextField.
  ///
  /// In it, this message translates to:
  /// **'Testo del documento'**
  String get documentTextField;

  /// Localized text for documentTextHint.
  ///
  /// In it, this message translates to:
  /// **'Inizia a scrivere qui...'**
  String get documentTextHint;

  /// Localized text for newDocumentDefaultName.
  ///
  /// In it, this message translates to:
  /// **'Nuovo_Documento'**
  String get newDocumentDefaultName;

  /// Localized text for saving.
  ///
  /// In it, this message translates to:
  /// **'Salvataggio...'**
  String get saving;

  /// Localized text for saveDocument.
  ///
  /// In it, this message translates to:
  /// **'Salva documento'**
  String get saveDocument;

  /// Localized text for addRssSource.
  ///
  /// In it, this message translates to:
  /// **'Aggiungi sorgente RSS'**
  String get addRssSource;

  /// Localized text for add.
  ///
  /// In it, this message translates to:
  /// **'Aggiungi'**
  String get add;

  /// Localized text for errorPrefix.
  ///
  /// In it, this message translates to:
  /// **'Errore'**
  String get errorPrefix;

  /// Localized text for versionBuild.
  ///
  /// In it, this message translates to:
  /// **'Versione {version} (Build {buildNumber})'**
  String versionBuild(String version, String buildNumber);

  /// Localized text for whatIsNew.
  ///
  /// In it, this message translates to:
  /// **'Novità'**
  String get whatIsNew;

  /// Localized text for whatIsNewInVersion.
  ///
  /// In it, this message translates to:
  /// **'Novità della versione {version}'**
  String whatIsNewInVersion(String version);

  /// Localized text for changelogLoadError.
  ///
  /// In it, this message translates to:
  /// **'Errore caricamento novità: {error}'**
  String changelogLoadError(Object error);

  /// Localized text for visitSonarpadSite.
  ///
  /// In it, this message translates to:
  /// **'Visita il sito di Sonarpad'**
  String get visitSonarpadSite;

  /// Localized text for visitSonarpadSiteWithUrl.
  ///
  /// In it, this message translates to:
  /// **'Visita il sito di Sonarpad: {url}'**
  String visitSonarpadSiteWithUrl(String url);

  /// Localized text for nowPlaying.
  ///
  /// In it, this message translates to:
  /// **'In riproduzione'**
  String get nowPlaying;

  /// No description provided for @openImportedDocument.
  ///
  /// In it, this message translates to:
  /// **'Vuoi aprire «{name}»?'**
  String openImportedDocument(String name);

  /// Localized text for fileImported.
  ///
  /// In it, this message translates to:
  /// **'File importato'**
  String get fileImported;

  /// Localized text for importZipError.
  ///
  /// In it, this message translates to:
  /// **'Errore importazione zip: {error}'**
  String importZipError(Object error);

  /// Localized text for dropboxLoginPrompt.
  ///
  /// In it, this message translates to:
  /// **'Accedi a Dropbox per importare i tuoi documenti.'**
  String get dropboxLoginPrompt;

  /// Localized text for loginToDropbox.
  ///
  /// In it, this message translates to:
  /// **'Accedi a Dropbox'**
  String get loginToDropbox;

  /// Localized text for logoutFromDropbox.
  ///
  /// In it, this message translates to:
  /// **'Disconnetti'**
  String get logoutFromDropbox;

  /// Localized text for dropboxLoginFailed.
  ///
  /// In it, this message translates to:
  /// **'Accesso fallito o annullato'**
  String get dropboxLoginFailed;

  /// Localized text for dropboxLoadFolderError.
  ///
  /// In it, this message translates to:
  /// **'Errore caricamento cartella: {error}'**
  String dropboxLoadFolderError(Object error);

  /// Localized text for dropboxImportError.
  ///
  /// In it, this message translates to:
  /// **'Errore importazione: {error}'**
  String dropboxImportError(Object error);

  /// Localized text for retry.
  ///
  /// In it, this message translates to:
  /// **'Riprova'**
  String get retry;

  /// Localized text for goBack.
  ///
  /// In it, this message translates to:
  /// **'.. Torna indietro'**
  String get goBack;

  /// Localized text for noSupportedFilesInFolder.
  ///
  /// In it, this message translates to:
  /// **'Nessun file supportato in questa cartella.'**
  String get noSupportedFilesInFolder;

  /// Localized text for articleNotFound.
  ///
  /// In it, this message translates to:
  /// **'Articolo non trovato.'**
  String get articleNotFound;

  /// Localized text for errorOpening.
  ///
  /// In it, this message translates to:
  /// **'Errore durante l\'apertura'**
  String get errorOpening;

  /// No description provided for @recentSearches.
  ///
  /// In it, this message translates to:
  /// **'Ricerche recenti'**
  String get recentSearches;

  /// Localized text for recentArticles.
  ///
  /// In it, this message translates to:
  /// **'Articoli recenti'**
  String get recentArticles;

  /// Localized text for clearHistory.
  ///
  /// In it, this message translates to:
  /// **'Cancella cronologia'**
  String get clearHistory;

  /// Localized text for confirmClearHistory.
  ///
  /// In it, this message translates to:
  /// **'Vuoi davvero cancellare tutte le ricerche recenti?'**
  String get confirmClearHistory;

  /// Localized text for clear.
  ///
  /// In it, this message translates to:
  /// **'Cancella'**
  String get clear;

  /// Localized text for noRecentSearches.
  ///
  /// In it, this message translates to:
  /// **'Nessuna ricerca recente.'**
  String get noRecentSearches;

  /// Localized text for logCopiedToClipboard.
  ///
  /// In it, this message translates to:
  /// **'Log copiato negli appunti'**
  String get logCopiedToClipboard;

  /// Localized text for logCleared.
  ///
  /// In it, this message translates to:
  /// **'Log svuotato'**
  String get logCleared;

  /// Announcement spoken after a para-pharmaceutical product detail page has loaded.
  ///
  /// In it, this message translates to:
  /// **'Scheda prodotto caricata. Scorri verso destra per scegliere le sezioni.'**
  String get parafarmacoDetailReadyAnnouncement;

  /// Localized text for systemLog.
  ///
  /// In it, this message translates to:
  /// **'Log di sistema'**
  String get systemLog;

  /// Localized text for clearSystemLog.
  ///
  /// In it, this message translates to:
  /// **'Svuota log'**
  String get clearSystemLog;

  /// Localized text for copySystemLog.
  ///
  /// In it, this message translates to:
  /// **'Copia log'**
  String get copySystemLog;

  /// No description provided for @sendLogToDeveloper.
  ///
  /// In it, this message translates to:
  /// **'Invia segnalazione'**
  String get sendLogToDeveloper;

  /// No description provided for @developerLogNameOptional.
  ///
  /// In it, this message translates to:
  /// **'Nome (facoltativo)'**
  String get developerLogNameOptional;

  /// No description provided for @developerLogSend.
  ///
  /// In it, this message translates to:
  /// **'Invia'**
  String get developerLogSend;

  /// No description provided for @developerLogSending.
  ///
  /// In it, this message translates to:
  /// **'Invio della segnalazione...'**
  String get developerLogSending;

  /// No description provided for @developerLogSent.
  ///
  /// In it, this message translates to:
  /// **'Segnalazione inviata allo sviluppatore.'**
  String get developerLogSent;

  /// No description provided for @developerLogSendFailed.
  ///
  /// In it, this message translates to:
  /// **'Impossibile inviare la segnalazione. Riprova più tardi.'**
  String get developerLogSendFailed;

  /// Localized text for donateWithPaypal.
  ///
  /// In it, this message translates to:
  /// **'Dona con PayPal'**
  String get donateWithPaypal;

  /// Localized text for bankTransferTitle.
  ///
  /// In it, this message translates to:
  /// **'Bonifico bancario'**
  String get bankTransferTitle;

  /// Localized text for enableVideo.
  ///
  /// In it, this message translates to:
  /// **'Attiva video'**
  String get enableVideo;

  /// Localized text for calendar.
  ///
  /// In it, this message translates to:
  /// **'Calendario'**
  String get calendar;

  /// Localized text for calendarHint.
  ///
  /// In it, this message translates to:
  /// **'Apri il calendario con santi, festività e promemoria'**
  String get calendarHint;

  /// Localized text for saintOfTheDay.
  ///
  /// In it, this message translates to:
  /// **'Santo del giorno'**
  String get saintOfTheDay;

  /// Localized text for quoteOfTheDay.
  ///
  /// In it, this message translates to:
  /// **'Citazione del giorno'**
  String get quoteOfTheDay;

  /// Localized text for reminders.
  ///
  /// In it, this message translates to:
  /// **'Promemoria'**
  String get reminders;

  /// Localized text for addReminder.
  ///
  /// In it, this message translates to:
  /// **'Aggiungi promemoria'**
  String get addReminder;

  /// Localized text for removeReminder.
  ///
  /// In it, this message translates to:
  /// **'Rimuovi promemoria'**
  String get removeReminder;

  /// Localized text for noReminders.
  ///
  /// In it, this message translates to:
  /// **'Nessun promemoria'**
  String get noReminders;

  /// Localized text for writeReminder.
  ///
  /// In it, this message translates to:
  /// **'Scrivi qui il tuo promemoria...'**
  String get writeReminder;

  /// Localized text for saveReminder.
  ///
  /// In it, this message translates to:
  /// **'Salva'**
  String get saveReminder;

  /// Localized text for cancelReminder.
  ///
  /// In it, this message translates to:
  /// **'Annulla'**
  String get cancelReminder;

  /// Localized text for backToToday.
  ///
  /// In it, this message translates to:
  /// **'Torna a oggi'**
  String get backToToday;

  /// Localized text for calendarToday.
  ///
  /// In it, this message translates to:
  /// **'Oggi'**
  String get calendarToday;

  /// Localized text for calendarTomorrow.
  ///
  /// In it, this message translates to:
  /// **'Domani'**
  String get calendarTomorrow;

  /// Localized text for calendarYesterday.
  ///
  /// In it, this message translates to:
  /// **'Ieri'**
  String get calendarYesterday;

  /// Localized text for share.
  ///
  /// In it, this message translates to:
  /// **'Condividi'**
  String get share;

  /// Localized text for shareCalendarDayOptions.
  ///
  /// In it, this message translates to:
  /// **'Opzioni di condivisione'**
  String get shareCalendarDayOptions;

  /// Localized text for shareCalendarDayOnly.
  ///
  /// In it, this message translates to:
  /// **'Condividi solo il giorno'**
  String get shareCalendarDayOnly;

  /// Localized text for shareCalendarDayWithReminder.
  ///
  /// In it, this message translates to:
  /// **'Condividi giorno e promemoria'**
  String get shareCalendarDayWithReminder;

  /// Localized text for listenToAll.
  ///
  /// In it, this message translates to:
  /// **'Ascolta tutto'**
  String get listenToAll;

  /// Localized text for reminderSaved.
  ///
  /// In it, this message translates to:
  /// **'{count} promemoria'**
  String reminderSaved(int count);

  /// Localized text for audiodescriptionTitle.
  ///
  /// In it, this message translates to:
  /// **'Audiodescrizioni Rai'**
  String get audiodescriptionTitle;

  /// Localized text for audiodescriptionRecent.
  ///
  /// In it, this message translates to:
  /// **'Recenti'**
  String get audiodescriptionRecent;

  /// Localized text for audiodescriptionAll.
  ///
  /// In it, this message translates to:
  /// **'Tutte le audiodescrizioni'**
  String get audiodescriptionAll;

  /// Localized text for audiodescriptionFilm.
  ///
  /// In it, this message translates to:
  /// **'Film'**
  String get audiodescriptionFilm;

  /// Localized text for audiodescriptionSearch.
  ///
  /// In it, this message translates to:
  /// **'Cerca audiodescrizioni Rai'**
  String get audiodescriptionSearch;

  /// Localized text for audiodescriptionLoading.
  ///
  /// In it, this message translates to:
  /// **'Caricamento in corso...'**
  String get audiodescriptionLoading;

  /// Localized text for audiodescriptionError.
  ///
  /// In it, this message translates to:
  /// **'Errore nel caricamento del catalogo'**
  String get audiodescriptionError;

  /// Localized text for audiodescriptionEmpty.
  ///
  /// In it, this message translates to:
  /// **'Nessun elemento trovato'**
  String get audiodescriptionEmpty;

  /// Localized text for radio.
  ///
  /// In it, this message translates to:
  /// **'Radio'**
  String get radio;

  /// Localized text for radioHint.
  ///
  /// In it, this message translates to:
  /// **'Cerca stazioni radio, ascolta streaming e gestisci le preferite'**
  String get radioHint;

  /// Localized text for radioTitle.
  ///
  /// In it, this message translates to:
  /// **'Radio da tutto il mondo'**
  String get radioTitle;

  /// Localized text for radioFavoritesButton.
  ///
  /// In it, this message translates to:
  /// **'Radio preferite'**
  String get radioFavoritesButton;

  /// Localized text for radioNoFavorites.
  ///
  /// In it, this message translates to:
  /// **'Nessuna radio preferita.'**
  String get radioNoFavorites;

  /// Localized text for radioSearchText.
  ///
  /// In it, this message translates to:
  /// **'Cerca radio'**
  String get radioSearchText;

  /// Localized text for radioSearchHint.
  ///
  /// In it, this message translates to:
  /// **'Nome della stazione o città...'**
  String get radioSearchHint;

  /// Localized text for radioLanguage.
  ///
  /// In it, this message translates to:
  /// **'Lingua'**
  String get radioLanguage;

  /// No description provided for @radioBrowseBy.
  ///
  /// In it, this message translates to:
  /// **'Sfoglia per'**
  String get radioBrowseBy;

  /// No description provided for @radioBrowseByLanguage.
  ///
  /// In it, this message translates to:
  /// **'Sfoglia per lingua'**
  String get radioBrowseByLanguage;

  /// No description provided for @radioBrowseByCountry.
  ///
  /// In it, this message translates to:
  /// **'Sfoglia per nazione'**
  String get radioBrowseByCountry;

  /// No description provided for @radioCountry.
  ///
  /// In it, this message translates to:
  /// **'Nazione'**
  String get radioCountry;

  /// Localized text for radioGenre.
  ///
  /// In it, this message translates to:
  /// **'Genere'**
  String get radioGenre;

  /// No description provided for @radioActiveFilters.
  ///
  /// In it, this message translates to:
  /// **'Filtri attivi'**
  String get radioActiveFilters;

  /// No description provided for @radioResetFilters.
  ///
  /// In it, this message translates to:
  /// **'Reimposta filtri'**
  String get radioResetFilters;

  /// No description provided for @radioFiltersReset.
  ///
  /// In it, this message translates to:
  /// **'Filtri reimpostati.'**
  String get radioFiltersReset;

  /// No description provided for @radioCity.
  ///
  /// In it, this message translates to:
  /// **'Città'**
  String get radioCity;

  /// Localized text for radioSearch.
  ///
  /// In it, this message translates to:
  /// **'Ricerca'**
  String get radioSearch;

  /// Localized text for radioSearching.
  ///
  /// In it, this message translates to:
  /// **'Caricamento radio...'**
  String get radioSearching;

  /// Localized text for radioSearchResults.
  ///
  /// In it, this message translates to:
  /// **'Risultati radio'**
  String get radioSearchResults;

  /// Localized text for radioNoResults.
  ///
  /// In it, this message translates to:
  /// **'Nessuna radio trovata.'**
  String get radioNoResults;

  /// Localized text for radioResultsFound.
  ///
  /// In it, this message translates to:
  /// **'Trovate {count} radio'**
  String radioResultsFound(int count);

  /// Localized text for radioSearchError.
  ///
  /// In it, this message translates to:
  /// **'Errore ricerca radio: {error}'**
  String radioSearchError(Object error);

  /// Localized text for radioNowPlaying.
  ///
  /// In it, this message translates to:
  /// **'Riproduco {name}'**
  String radioNowPlaying(String name);

  /// Localized text for radioPlayError.
  ///
  /// In it, this message translates to:
  /// **'Errore streaming radio: {error}'**
  String radioPlayError(Object error);

  /// Localized text for radioAddFavorite.
  ///
  /// In it, this message translates to:
  /// **'Aggiungi ai preferiti'**
  String get radioAddFavorite;

  /// Localized text for radioRemoveFavorite.
  ///
  /// In it, this message translates to:
  /// **'Rimuovi dai preferiti'**
  String get radioRemoveFavorite;

  /// Localized text for radioFavoriteAdded.
  ///
  /// In it, this message translates to:
  /// **'{name} aggiunta ai preferiti.'**
  String radioFavoriteAdded(String name);

  /// Localized text for radioFavoriteRemoved.
  ///
  /// In it, this message translates to:
  /// **'{name} rimossa dai preferiti.'**
  String radioFavoriteRemoved(String name);

  /// Localized text for tvSearchFieldLabel.
  ///
  /// In it, this message translates to:
  /// **'Cerca canali TV'**
  String get tvSearchFieldLabel;

  /// Localized text for tvSearchFieldHint.
  ///
  /// In it, this message translates to:
  /// **'Nome del canale...'**
  String get tvSearchFieldHint;

  /// Localized text for tvSearchButton.
  ///
  /// In it, this message translates to:
  /// **'Cerca'**
  String get tvSearchButton;

  /// Localized text for tvSearchResults.
  ///
  /// In it, this message translates to:
  /// **'Risultati canali TV'**
  String get tvSearchResults;

  /// Localized text for tvSearchEmptyQuery.
  ///
  /// In it, this message translates to:
  /// **'Inserisci il nome di un canale TV da cercare.'**
  String get tvSearchEmptyQuery;

  /// Localized text for tvSearchNoResults.
  ///
  /// In it, this message translates to:
  /// **'Nessun canale TV trovato per {query}.'**
  String tvSearchNoResults(String query);

  /// Localized text for tvOpenChannelHint.
  ///
  /// In it, this message translates to:
  /// **'Tocca per riprodurre il canale TV'**
  String get tvOpenChannelHint;

  /// Localized text for tvNowOnAir.
  ///
  /// In it, this message translates to:
  /// **'Ora in onda: {title}'**
  String tvNowOnAir(String title);

  /// Localized text for radioAddCommunity.
  ///
  /// In it, this message translates to:
  /// **'Aggiungi radio alla comunità Sonarpad'**
  String get radioAddCommunity;

  /// Localized text for radioAddName.
  ///
  /// In it, this message translates to:
  /// **'Nome radio'**
  String get radioAddName;

  /// Localized text for radioAddUrl.
  ///
  /// In it, this message translates to:
  /// **'Indirizzo streaming'**
  String get radioAddUrl;

  /// Localized text for radioAddSubmit.
  ///
  /// In it, this message translates to:
  /// **'Verifica e aggiungi'**
  String get radioAddSubmit;

  /// Localized text for radioAddMissingFields.
  ///
  /// In it, this message translates to:
  /// **'Inserisci nome radio e indirizzo streaming.'**
  String get radioAddMissingFields;

  /// Localized text for radioCommunityAdded.
  ///
  /// In it, this message translates to:
  /// **'Radio aggiunta correttamente alla comunità Sonarpad.'**
  String get radioCommunityAdded;

  /// Localized text for radioCommunityAddError.
  ///
  /// In it, this message translates to:
  /// **'Errore durante l\'aggiunta della radio: {error}'**
  String radioCommunityAddError(Object error);

  /// Localized text for radioPlay.
  ///
  /// In it, this message translates to:
  /// **'Riproduci'**
  String get radioPlay;

  /// No description provided for @tvPreviousChannel.
  ///
  /// In it, this message translates to:
  /// **'Canale precedente'**
  String get tvPreviousChannel;

  /// No description provided for @tvNextChannel.
  ///
  /// In it, this message translates to:
  /// **'Canale successivo'**
  String get tvNextChannel;

  /// Secondary action that plays a TV channel live without opening its guide.
  ///
  /// In it, this message translates to:
  /// **'Riproduci diretta'**
  String get tvPlayLive;

  /// Secondary action that opens a radio or TV channel and immediately starts recording.
  ///
  /// In it, this message translates to:
  /// **'Riproduci e registra'**
  String get playAndRecord;

  /// No description provided for @startRecording.
  ///
  /// In it, this message translates to:
  /// **'Avvia registrazione'**
  String get startRecording;

  /// No description provided for @pauseRecording.
  ///
  /// In it, this message translates to:
  /// **'Pausa registrazione'**
  String get pauseRecording;

  /// No description provided for @resumeRecording.
  ///
  /// In it, this message translates to:
  /// **'Riprendi registrazione'**
  String get resumeRecording;

  /// No description provided for @stopRecording.
  ///
  /// In it, this message translates to:
  /// **'Ferma registrazione'**
  String get stopRecording;

  /// No description provided for @recordings.
  ///
  /// In it, this message translates to:
  /// **'Registrazioni'**
  String get recordings;

  /// No description provided for @recordingInProgressStatus.
  ///
  /// In it, this message translates to:
  /// **'Registrazione in corso'**
  String get recordingInProgressStatus;

  /// No description provided for @scheduledRecordingInProgressStatus.
  ///
  /// In it, this message translates to:
  /// **'Registrazione programmata in corso'**
  String get scheduledRecordingInProgressStatus;

  /// Status shown for a scheduled recording that has not started yet.
  ///
  /// In it, this message translates to:
  /// **'Programmata per {dateTime}'**
  String scheduledRecordingPendingStatus(Object dateTime);

  /// Message shown when opening a scheduled recording before it starts.
  ///
  /// In it, this message translates to:
  /// **'La registrazione non è ancora iniziata. Inizierà il {dateTime}.'**
  String recordingCannotOpenBeforeScheduledStart(Object dateTime);

  /// No description provided for @recordingCannotOpenWhileInProgress.
  ///
  /// In it, this message translates to:
  /// **'Non è possibile aprire questa registrazione perché la registrazione è ancora in corso.'**
  String get recordingCannotOpenWhileInProgress;

  /// No description provided for @blindLibrarySearchCatalog.
  ///
  /// In it, this message translates to:
  /// **'Cerca nel catalogo'**
  String get blindLibrarySearchCatalog;

  /// No description provided for @selectRecordings.
  ///
  /// In it, this message translates to:
  /// **'Seleziona registrazioni'**
  String get selectRecordings;

  /// No description provided for @selectAll.
  ///
  /// In it, this message translates to:
  /// **'Seleziona tutto'**
  String get selectAll;

  /// No description provided for @deselectAll.
  ///
  /// In it, this message translates to:
  /// **'Deseleziona tutto'**
  String get deselectAll;

  /// Localized action label followed by the number of selected items.
  ///
  /// In it, this message translates to:
  /// **'{action} ({count})'**
  String selectionActionCount(String action, int count);

  /// No description provided for @deleteRecordingsConfirmation.
  ///
  /// In it, this message translates to:
  /// **'{count, plural, =1{Vuoi eliminare definitivamente una registrazione?} other{Vuoi eliminare definitivamente {count} registrazioni?}}'**
  String deleteRecordingsConfirmation(int count);

  /// No description provided for @recordingDeleted.
  ///
  /// In it, this message translates to:
  /// **'Registrazione eliminata.'**
  String get recordingDeleted;

  /// No description provided for @recordingsDeleted.
  ///
  /// In it, this message translates to:
  /// **'Registrazioni eliminate.'**
  String get recordingsDeleted;

  /// No description provided for @noRecordings.
  ///
  /// In it, this message translates to:
  /// **'Nessuna registrazione.'**
  String get noRecordings;

  /// No description provided for @recordingStarted.
  ///
  /// In it, this message translates to:
  /// **'Registrazione avviata.'**
  String get recordingStarted;

  /// No description provided for @recordingSaved.
  ///
  /// In it, this message translates to:
  /// **'Registrazione salvata: {path}'**
  String recordingSaved(Object path);

  /// No description provided for @recordingError.
  ///
  /// In it, this message translates to:
  /// **'Errore registrazione: {error}'**
  String recordingError(Object error);

  /// Localized text for routeTitle.
  ///
  /// In it, this message translates to:
  /// **'Percorsi'**
  String get routeTitle;

  /// Localized text for routeFrom.
  ///
  /// In it, this message translates to:
  /// **'Partenza'**
  String get routeFrom;

  /// Localized text for routeTo.
  ///
  /// In it, this message translates to:
  /// **'Destinazione'**
  String get routeTo;

  /// Localized text for routeCountry.
  ///
  /// In it, this message translates to:
  /// **'Paese'**
  String get routeCountry;

  /// Localized text for routeCountryItaly.
  ///
  /// In it, this message translates to:
  /// **'Italia'**
  String get routeCountryItaly;

  /// Localized text for routeCountryFrance.
  ///
  /// In it, this message translates to:
  /// **'Francia'**
  String get routeCountryFrance;

  /// Localized text for routeCountrySpain.
  ///
  /// In it, this message translates to:
  /// **'Spagna'**
  String get routeCountrySpain;

  /// Localized text for routeCountryCzechRepublic.
  ///
  /// In it, this message translates to:
  /// **'Repubblica Ceca'**
  String get routeCountryCzechRepublic;

  /// Localized text for routeVehicle.
  ///
  /// In it, this message translates to:
  /// **'Mezzo di trasporto'**
  String get routeVehicle;

  /// Localized text for routeType.
  ///
  /// In it, this message translates to:
  /// **'Tipo'**
  String get routeType;

  /// Localized text for routeIncludeMunicipalities.
  ///
  /// In it, this message translates to:
  /// **'Includi comuni attraversati'**
  String get routeIncludeMunicipalities;

  /// Localized text for routeWalking.
  ///
  /// In it, this message translates to:
  /// **'A piedi'**
  String get routeWalking;

  /// Localized text for routeCycling.
  ///
  /// In it, this message translates to:
  /// **'In bicicletta'**
  String get routeCycling;

  /// Localized text for routeDriving.
  ///
  /// In it, this message translates to:
  /// **'In auto'**
  String get routeDriving;

  /// Localized text for routeWheelchair.
  ///
  /// In it, this message translates to:
  /// **'In sedia a rotelle'**
  String get routeWheelchair;

  /// Localized text for routeFastest.
  ///
  /// In it, this message translates to:
  /// **'Più veloce'**
  String get routeFastest;

  /// Localized text for routeShortest.
  ///
  /// In it, this message translates to:
  /// **'Più corto'**
  String get routeShortest;

  /// Localized text for routeCalculate.
  ///
  /// In it, this message translates to:
  /// **'Calcola percorso'**
  String get routeCalculate;

  /// Localized text for routeCalculating.
  ///
  /// In it, this message translates to:
  /// **'Calcolo in corso...'**
  String get routeCalculating;

  /// Localized text for routeChooseFrom.
  ///
  /// In it, this message translates to:
  /// **'Scegli il punto di partenza'**
  String get routeChooseFrom;

  /// Localized text for routeChooseTo.
  ///
  /// In it, this message translates to:
  /// **'Scegli la destinazione'**
  String get routeChooseTo;

  /// Localized text for routeCancel.
  ///
  /// In it, this message translates to:
  /// **'Annulla'**
  String get routeCancel;

  /// Localized text for routeErrorMissingFields.
  ///
  /// In it, this message translates to:
  /// **'Inserisci punto di partenza e destinazione'**
  String get routeErrorMissingFields;

  /// Localized text for routeErrorFromNotFound.
  ///
  /// In it, this message translates to:
  /// **'Nessun risultato trovato per l\'indirizzo di partenza'**
  String get routeErrorFromNotFound;

  /// Localized text for routeErrorToNotFound.
  ///
  /// In it, this message translates to:
  /// **'Nessun risultato trovato per l\'indirizzo di arrivo'**
  String get routeErrorToNotFound;

  /// Localized text for routeResultsTitle.
  ///
  /// In it, this message translates to:
  /// **'Percorsi disponibili'**
  String get routeResultsTitle;

  /// Localized text for routeDistance.
  ///
  /// In it, this message translates to:
  /// **'Distanza'**
  String get routeDistance;

  /// Localized text for routeDuration.
  ///
  /// In it, this message translates to:
  /// **'Durata'**
  String get routeDuration;

  /// Localized text for routeNavigation.
  ///
  /// In it, this message translates to:
  /// **'Dettagli navigazione'**
  String get routeNavigation;

  /// Localized text for routeStartMunicipality.
  ///
  /// In it, this message translates to:
  /// **'Comune di partenza'**
  String get routeStartMunicipality;

  /// Localized text for routeEnterMunicipality.
  ///
  /// In it, this message translates to:
  /// **'Entri nel comune di'**
  String get routeEnterMunicipality;

  /// Localized text for routeError.
  ///
  /// In it, this message translates to:
  /// **'Errore: {error}'**
  String routeError(Object error);

  /// Localized text for radioLanguageIt.
  ///
  /// In it, this message translates to:
  /// **'Italiano'**
  String get radioLanguageIt;

  /// Localized text for radioLanguageEn.
  ///
  /// In it, this message translates to:
  /// **'Inglese'**
  String get radioLanguageEn;

  /// Localized text for radioLanguageDe.
  ///
  /// In it, this message translates to:
  /// **'Tedesco'**
  String get radioLanguageDe;

  /// Localized text for radioLanguageCountryCh.
  ///
  /// In it, this message translates to:
  /// **'Svizzera'**
  String get radioLanguageCountryCh;

  /// Localized text for radioLanguageEs.
  ///
  /// In it, this message translates to:
  /// **'Spagnolo'**
  String get radioLanguageEs;

  /// Localized text for radioLanguagePt.
  ///
  /// In it, this message translates to:
  /// **'Portoghese'**
  String get radioLanguagePt;

  /// Localized text for radioLanguageSv.
  ///
  /// In it, this message translates to:
  /// **'Svedese'**
  String get radioLanguageSv;

  /// Localized text for radioLanguageVi.
  ///
  /// In it, this message translates to:
  /// **'Vietnamita'**
  String get radioLanguageVi;

  /// Localized text for radioLanguageCs.
  ///
  /// In it, this message translates to:
  /// **'Ceco'**
  String get radioLanguageCs;

  /// Localized text for radioLanguagePl.
  ///
  /// In it, this message translates to:
  /// **'Polacco'**
  String get radioLanguagePl;

  /// Localized text for radioLanguageFr.
  ///
  /// In it, this message translates to:
  /// **'Francese'**
  String get radioLanguageFr;

  /// Localized text for radioLanguageSr.
  ///
  /// In it, this message translates to:
  /// **'Serbo'**
  String get radioLanguageSr;

  /// Localized text for radioLanguageUk.
  ///
  /// In it, this message translates to:
  /// **'Ucraino'**
  String get radioLanguageUk;

  /// Localized text for radioLanguageHi.
  ///
  /// In it, this message translates to:
  /// **'Hindi'**
  String get radioLanguageHi;

  /// Localized text for radioLanguageLt.
  ///
  /// In it, this message translates to:
  /// **'Lituano'**
  String get radioLanguageLt;

  /// Localized text for radioLanguageRu.
  ///
  /// In it, this message translates to:
  /// **'Russo'**
  String get radioLanguageRu;

  /// Localized text for radioLanguageZh.
  ///
  /// In it, this message translates to:
  /// **'Cinese'**
  String get radioLanguageZh;

  /// No description provided for @radioCountryOptionIt.
  ///
  /// In it, this message translates to:
  /// **'Italia'**
  String get radioCountryOptionIt;

  /// No description provided for @radioCountryOptionUs.
  ///
  /// In it, this message translates to:
  /// **'Stati Uniti'**
  String get radioCountryOptionUs;

  /// No description provided for @radioCountryOptionGb.
  ///
  /// In it, this message translates to:
  /// **'Regno Unito'**
  String get radioCountryOptionGb;

  /// No description provided for @radioCountryOptionFr.
  ///
  /// In it, this message translates to:
  /// **'Francia'**
  String get radioCountryOptionFr;

  /// No description provided for @radioCountryOptionEs.
  ///
  /// In it, this message translates to:
  /// **'Spagna'**
  String get radioCountryOptionEs;

  /// No description provided for @radioCountryOptionDe.
  ///
  /// In it, this message translates to:
  /// **'Germania'**
  String get radioCountryOptionDe;

  /// No description provided for @radioCountryOptionCh.
  ///
  /// In it, this message translates to:
  /// **'Svizzera'**
  String get radioCountryOptionCh;

  /// No description provided for @radioCountryOptionAt.
  ///
  /// In it, this message translates to:
  /// **'Austria'**
  String get radioCountryOptionAt;

  /// No description provided for @radioCountryOptionBe.
  ///
  /// In it, this message translates to:
  /// **'Belgio'**
  String get radioCountryOptionBe;

  /// No description provided for @radioCountryOptionNl.
  ///
  /// In it, this message translates to:
  /// **'Paesi Bassi'**
  String get radioCountryOptionNl;

  /// No description provided for @radioCountryOptionPt.
  ///
  /// In it, this message translates to:
  /// **'Portogallo'**
  String get radioCountryOptionPt;

  /// No description provided for @radioCountryOptionBr.
  ///
  /// In it, this message translates to:
  /// **'Brasile'**
  String get radioCountryOptionBr;

  /// No description provided for @radioCountryOptionAr.
  ///
  /// In it, this message translates to:
  /// **'Argentina'**
  String get radioCountryOptionAr;

  /// No description provided for @radioCountryOptionMx.
  ///
  /// In it, this message translates to:
  /// **'Messico'**
  String get radioCountryOptionMx;

  /// No description provided for @radioCountryOptionCa.
  ///
  /// In it, this message translates to:
  /// **'Canada'**
  String get radioCountryOptionCa;

  /// No description provided for @radioCountryOptionAu.
  ///
  /// In it, this message translates to:
  /// **'Australia'**
  String get radioCountryOptionAu;

  /// No description provided for @radioCountryOptionIe.
  ///
  /// In it, this message translates to:
  /// **'Irlanda'**
  String get radioCountryOptionIe;

  /// No description provided for @radioCountryOptionSe.
  ///
  /// In it, this message translates to:
  /// **'Svezia'**
  String get radioCountryOptionSe;

  /// No description provided for @radioCountryOptionPl.
  ///
  /// In it, this message translates to:
  /// **'Polonia'**
  String get radioCountryOptionPl;

  /// No description provided for @radioCountryOptionJp.
  ///
  /// In it, this message translates to:
  /// **'Giappone'**
  String get radioCountryOptionJp;

  /// Localized text for radioGenreOptionAll.
  ///
  /// In it, this message translates to:
  /// **'Tutti i generi'**
  String get radioGenreOptionAll;

  /// Localized text for radioGenreOptionNews.
  ///
  /// In it, this message translates to:
  /// **'Notizie'**
  String get radioGenreOptionNews;

  /// Localized text for radioGenreOptionMusic.
  ///
  /// In it, this message translates to:
  /// **'Musica'**
  String get radioGenreOptionMusic;

  /// Localized text for radioGenreOptionSport.
  ///
  /// In it, this message translates to:
  /// **'Sport'**
  String get radioGenreOptionSport;

  /// Localized text for radioGenreOptionTalk.
  ///
  /// In it, this message translates to:
  /// **'Talk e approfondimenti'**
  String get radioGenreOptionTalk;

  /// Localized text for radioGenreOptionPop.
  ///
  /// In it, this message translates to:
  /// **'Pop'**
  String get radioGenreOptionPop;

  /// Localized text for radioGenreOptionRock.
  ///
  /// In it, this message translates to:
  /// **'Rock'**
  String get radioGenreOptionRock;

  /// Localized text for radioGenreOptionClassical.
  ///
  /// In it, this message translates to:
  /// **'Classica'**
  String get radioGenreOptionClassical;

  /// Localized text for radioGenreOptionJazz.
  ///
  /// In it, this message translates to:
  /// **'Jazz'**
  String get radioGenreOptionJazz;

  /// Localized text for radioGenreOptionDance.
  ///
  /// In it, this message translates to:
  /// **'Dance'**
  String get radioGenreOptionDance;

  /// Localized text for radioGenreOptionBlues.
  ///
  /// In it, this message translates to:
  /// **'Blues'**
  String get radioGenreOptionBlues;

  /// Localized text for radioGenreOptionCountry.
  ///
  /// In it, this message translates to:
  /// **'Country'**
  String get radioGenreOptionCountry;

  /// Localized text for radioGenreOptionHiphop.
  ///
  /// In it, this message translates to:
  /// **'Hip hop'**
  String get radioGenreOptionHiphop;

  /// Localized text for radioGenreOptionElectronic.
  ///
  /// In it, this message translates to:
  /// **'Elettronica'**
  String get radioGenreOptionElectronic;

  /// Localized text for radioGenreOptionLatin.
  ///
  /// In it, this message translates to:
  /// **'Latina'**
  String get radioGenreOptionLatin;

  /// Localized text for radioGenreOptionReggae.
  ///
  /// In it, this message translates to:
  /// **'Reggae'**
  String get radioGenreOptionReggae;

  /// Localized text for radioGenreOptionMetal.
  ///
  /// In it, this message translates to:
  /// **'Metal'**
  String get radioGenreOptionMetal;

  /// Localized text for radioGenreOptionFolk.
  ///
  /// In it, this message translates to:
  /// **'Folk'**
  String get radioGenreOptionFolk;

  /// Localized text for radioGenreOptionReligion.
  ///
  /// In it, this message translates to:
  /// **'Religione'**
  String get radioGenreOptionReligion;

  /// Localized text for radioGenreOptionLocal.
  ///
  /// In it, this message translates to:
  /// **'Locale'**
  String get radioGenreOptionLocal;

  /// Localized text for radioGenreOptionCulture.
  ///
  /// In it, this message translates to:
  /// **'Cultura'**
  String get radioGenreOptionCulture;

  /// Localized text for radioGenreOptionOldies.
  ///
  /// In it, this message translates to:
  /// **'Anni 70 / 80 / 90'**
  String get radioGenreOptionOldies;

  /// Localized text for radioGenreOptionKids.
  ///
  /// In it, this message translates to:
  /// **'Bambini'**
  String get radioGenreOptionKids;

  /// Localized text for radioGenreOptionAmbient.
  ///
  /// In it, this message translates to:
  /// **'Ambient'**
  String get radioGenreOptionAmbient;

  /// Localized text for radioCommunityLanguageItalian.
  ///
  /// In it, this message translates to:
  /// **'Italiano'**
  String get radioCommunityLanguageItalian;

  /// Localized text for radioCommunityLanguageEnglish.
  ///
  /// In it, this message translates to:
  /// **'Inglese'**
  String get radioCommunityLanguageEnglish;

  /// Localized text for radioCommunityLanguageSpanish.
  ///
  /// In it, this message translates to:
  /// **'Spagnolo'**
  String get radioCommunityLanguageSpanish;

  /// Localized text for radioCommunityLanguageFrench.
  ///
  /// In it, this message translates to:
  /// **'Francese'**
  String get radioCommunityLanguageFrench;

  /// Localized text for radioCommunityLanguageGerman.
  ///
  /// In it, this message translates to:
  /// **'Tedesco'**
  String get radioCommunityLanguageGerman;

  /// Localized text for radioCommunityLanguagePortuguese.
  ///
  /// In it, this message translates to:
  /// **'Portoghese'**
  String get radioCommunityLanguagePortuguese;

  /// Localized text for radioCommunityLanguageSwedish.
  ///
  /// In it, this message translates to:
  /// **'Svedese'**
  String get radioCommunityLanguageSwedish;

  /// Localized text for radioCommunityLanguageVietnamese.
  ///
  /// In it, this message translates to:
  /// **'Vietnamita'**
  String get radioCommunityLanguageVietnamese;

  /// Localized text for radioCommunityLanguageCzech.
  ///
  /// In it, this message translates to:
  /// **'Ceco'**
  String get radioCommunityLanguageCzech;

  /// Localized text for radioCommunityLanguagePolish.
  ///
  /// In it, this message translates to:
  /// **'Polacco'**
  String get radioCommunityLanguagePolish;

  /// Localized text for radioCommunityLanguageSerbian.
  ///
  /// In it, this message translates to:
  /// **'Serbo'**
  String get radioCommunityLanguageSerbian;

  /// Localized text for radioCommunityLanguageUkrainian.
  ///
  /// In it, this message translates to:
  /// **'Ucraino'**
  String get radioCommunityLanguageUkrainian;

  /// Localized text for radioCommunityLanguageLithuanian.
  ///
  /// In it, this message translates to:
  /// **'Lituano'**
  String get radioCommunityLanguageLithuanian;

  /// Localized text for radioCommunityLanguageRussian.
  ///
  /// In it, this message translates to:
  /// **'Russo'**
  String get radioCommunityLanguageRussian;

  /// Localized text for radioCommunityLanguageChinese.
  ///
  /// In it, this message translates to:
  /// **'Cinese'**
  String get radioCommunityLanguageChinese;

  /// Localized text for radioCommunityLanguageHindi.
  ///
  /// In it, this message translates to:
  /// **'Hindi'**
  String get radioCommunityLanguageHindi;

  /// Formatted route distance in meters.
  ///
  /// In it, this message translates to:
  /// **'{meters} m'**
  String routeDistanceMeters(int meters);

  /// Formatted route distance in kilometers.
  ///
  /// In it, this message translates to:
  /// **'{kilometers} km'**
  String routeDistanceKilometers(String kilometers);

  /// Formatted route duration in minutes.
  ///
  /// In it, this message translates to:
  /// **'{minutes} min'**
  String routeDurationMinutes(int minutes);

  /// Formatted route duration in hours and minutes.
  ///
  /// In it, this message translates to:
  /// **'{hours}h {minutes}m'**
  String routeDurationHoursMinutes(int hours, int minutes);

  /// Titolo della schermata dei film al cinema
  ///
  /// In it, this message translates to:
  /// **'Film al cinema'**
  String get cinemaTitle;

  /// Testo quando non ci sono film
  ///
  /// In it, this message translates to:
  /// **'Nessun film trovato al momento.'**
  String get cinemaNoMovies;

  /// Errore caricamento film
  ///
  /// In it, this message translates to:
  /// **'Errore durante il caricamento dei film.'**
  String get cinemaError;

  /// Data di uscita
  ///
  /// In it, this message translates to:
  /// **'Uscito il: {date}'**
  String cinemaReleased(String date);

  /// Label trama
  ///
  /// In it, this message translates to:
  /// **'Trama:'**
  String get cinemaOverviewLabel;

  /// No description provided for @cinemaUpcomingReleases.
  ///
  /// In it, this message translates to:
  /// **'Prossime uscite'**
  String get cinemaUpcomingReleases;

  /// Data di uscita futura
  ///
  /// In it, this message translates to:
  /// **'Uscirà il: {date}'**
  String cinemaWillRelease(String date);

  /// Label per aprire il trailer
  ///
  /// In it, this message translates to:
  /// **'Apri trailer'**
  String get cinemaOpenTrailer;

  /// No description provided for @concertsArtist.
  ///
  /// In it, this message translates to:
  /// **'Artista, squadra o evento'**
  String get concertsArtist;

  /// No description provided for @concertsAllCities.
  ///
  /// In it, this message translates to:
  /// **'Lascia vuoto per tutte le città del catalogo'**
  String get concertsAllCities;

  /// No description provided for @concertsDates.
  ///
  /// In it, this message translates to:
  /// **'Filtra per date'**
  String get concertsDates;

  /// No description provided for @concertsFrom.
  ///
  /// In it, this message translates to:
  /// **'Dal giorno'**
  String get concertsFrom;

  /// No description provided for @concertsTo.
  ///
  /// In it, this message translates to:
  /// **'Al giorno'**
  String get concertsTo;

  /// No description provided for @concertsDay.
  ///
  /// In it, this message translates to:
  /// **'Giorno'**
  String get concertsDay;

  /// No description provided for @concertsMonth.
  ///
  /// In it, this message translates to:
  /// **'Mese'**
  String get concertsMonth;

  /// No description provided for @concertsYear.
  ///
  /// In it, this message translates to:
  /// **'Anno'**
  String get concertsYear;

  /// No description provided for @concertsQueryRequired.
  ///
  /// In it, this message translates to:
  /// **'Per cercare tutti gli eventi di questo catalogo, inserisci una città o il nome di un evento. In alternativa, scegli una categoria.'**
  String get concertsQueryRequired;

  /// No description provided for @concertsCategory.
  ///
  /// In it, this message translates to:
  /// **'Categoria'**
  String get concertsCategory;

  /// No description provided for @concertsAllEvents.
  ///
  /// In it, this message translates to:
  /// **'Tutti gli eventi'**
  String get concertsAllEvents;

  /// No description provided for @concertsTitle.
  ///
  /// In it, this message translates to:
  /// **'Ricerca concerti ed eventi'**
  String get concertsTitle;

  /// No description provided for @concertsSearchHint.
  ///
  /// In it, this message translates to:
  /// **'Inserisci una città (es. Milano, Roma)'**
  String get concertsSearchHint;

  /// No description provided for @concertsSearchLabel.
  ///
  /// In it, this message translates to:
  /// **'Cerca concerti per città'**
  String get concertsSearchLabel;

  /// No description provided for @concertsSearchTooltip.
  ///
  /// In it, this message translates to:
  /// **'Cerca'**
  String get concertsSearchTooltip;

  /// No description provided for @concertsInitialText.
  ///
  /// In it, this message translates to:
  /// **'La nazione seleziona il catalogo locale Eventim/TicketOne, che può includere eventi esteri. Per acquistare prosegui sul sito del venditore; può essere richiesto un account.'**
  String get concertsInitialText;

  /// No description provided for @concertsEmpty.
  ///
  /// In it, this message translates to:
  /// **'Nessun concerto per questi filtri.'**
  String get concertsEmpty;

  /// No description provided for @concertsVenue.
  ///
  /// In it, this message translates to:
  /// **'Luogo del concerto:'**
  String get concertsVenue;

  /// No description provided for @concertsBuyTickets.
  ///
  /// In it, this message translates to:
  /// **'Apri sul sito del venditore'**
  String get concertsBuyTickets;

  /// No description provided for @podcastPlayedEpisodes.
  ///
  /// In it, this message translates to:
  /// **'Episodi ascoltati'**
  String get podcastPlayedEpisodes;

  /// Button that opens the podcast date selector.
  ///
  /// In it, this message translates to:
  /// **'Seleziona data'**
  String get podcastSelectDate;

  /// Shown when a podcast feed has no publication dates to choose from.
  ///
  /// In it, this message translates to:
  /// **'Nessuna data disponibile per questi episodi.'**
  String get podcastNoDatesAvailable;

  /// Button and screen title for the podcast chapter list.
  ///
  /// In it, this message translates to:
  /// **'Capitoli'**
  String get podcastChapters;

  /// Shown when no podcast chapters are available for an episode.
  ///
  /// In it, this message translates to:
  /// **'Capitoli non disponibili per questo episodio.'**
  String get podcastChaptersUnavailable;

  /// No description provided for @podcastUnplayed.
  ///
  /// In it, this message translates to:
  /// **'Episodi non ascoltati'**
  String get podcastUnplayed;

  /// Localized text for routeReadAction.
  ///
  /// In it, this message translates to:
  /// **'Leggi percorso'**
  String get routeReadAction;

  /// Localized text for routeSaveAction.
  ///
  /// In it, this message translates to:
  /// **'Salva nei documenti'**
  String get routeSaveAction;

  /// No description provided for @routeOpenAction.
  ///
  /// In it, this message translates to:
  /// **'Apri percorso'**
  String get routeOpenAction;

  /// No description provided for @routeAppleMapsAction.
  ///
  /// In it, this message translates to:
  /// **'Mappe'**
  String get routeAppleMapsAction;

  /// No description provided for @routeGoogleMapsAction.
  ///
  /// In it, this message translates to:
  /// **'Google Maps'**
  String get routeGoogleMapsAction;

  /// No description provided for @routeOpenError.
  ///
  /// In it, this message translates to:
  /// **'Impossibile aprire il navigatore.'**
  String get routeOpenError;

  /// Localized text for routeSaveSuccess.
  ///
  /// In it, this message translates to:
  /// **'Percorso salvato nei documenti'**
  String get routeSaveSuccess;

  /// Localized text for deleteItem.
  ///
  /// In it, this message translates to:
  /// **'Elimina'**
  String get deleteItem;

  /// Export format label for audiobook MP3.
  ///
  /// In it, this message translates to:
  /// **'Audiolibro MP3 (.mp3)'**
  String get audiobookMp3Format;

  /// Export format label for audiobook M4B.
  ///
  /// In it, this message translates to:
  /// **'Audiolibro M4B (.m4b)'**
  String get audiobookM4bFormat;

  /// Localized text for exportCompleteTitle.
  ///
  /// In it, this message translates to:
  /// **'Esportazione completata'**
  String get exportCompleteTitle;

  /// Localized text for exportCompleteMessage.
  ///
  /// In it, this message translates to:
  /// **'Il file è stato creato correttamente. Vuoi salvarlo in Sonarpad o condividerlo?'**
  String get exportCompleteMessage;

  /// Localized text for saveInSonarpad.
  ///
  /// In it, this message translates to:
  /// **'Salva in Sonarpad'**
  String get saveInSonarpad;

  /// Localized text for exportSavedInSonarpad.
  ///
  /// In it, this message translates to:
  /// **'File salvato nei Documenti di Sonarpad.'**
  String get exportSavedInSonarpad;

  /// No description provided for @audiobookResumeTitle.
  ///
  /// In it, this message translates to:
  /// **'Creazione audiolibro interrotta'**
  String get audiobookResumeTitle;

  /// No description provided for @audiobookResumeMessage.
  ///
  /// In it, this message translates to:
  /// **'È già stato generato il {percent}% dell’audio. Vuoi riprendere con le impostazioni originali?'**
  String audiobookResumeMessage(int percent);

  /// No description provided for @audiobookRestart.
  ///
  /// In it, this message translates to:
  /// **'Ricomincia dall’inizio'**
  String get audiobookRestart;

  /// No description provided for @audiobookAnnouncement.
  ///
  /// In it, this message translates to:
  /// **'Annuncio all\'inizio di ogni parte'**
  String get audiobookAnnouncement;

  /// No description provided for @audiobookAnnouncementNone.
  ///
  /// In it, this message translates to:
  /// **'Nessun annuncio'**
  String get audiobookAnnouncementNone;

  /// No description provided for @audiobookAnnouncementTitle.
  ///
  /// In it, this message translates to:
  /// **'Titolo del libro'**
  String get audiobookAnnouncementTitle;

  /// No description provided for @audiobookAnnouncementTitleNumber.
  ///
  /// In it, this message translates to:
  /// **'Titolo del libro + numero della parte'**
  String get audiobookAnnouncementTitleNumber;

  /// No description provided for @audiobookAnnouncementFileName.
  ///
  /// In it, this message translates to:
  /// **'Nome del file'**
  String get audiobookAnnouncementFileName;

  /// No description provided for @audiobookAnnouncementFileNameNumber.
  ///
  /// In it, this message translates to:
  /// **'Nome del file + numero della parte'**
  String get audiobookAnnouncementFileNameNumber;

  /// No description provided for @audiobookAnnouncePart.
  ///
  /// In it, this message translates to:
  /// **'{label}, parte {number}'**
  String audiobookAnnouncePart(String label, int number);

  /// No description provided for @audiobookSplit.
  ///
  /// In it, this message translates to:
  /// **'Dividi audiolibro'**
  String get audiobookSplit;

  /// No description provided for @audiobookPartCount.
  ///
  /// In it, this message translates to:
  /// **'{count, plural, =0{Nessuna divisione} =1{1 parte} other{{count} parti}}'**
  String audiobookPartCount(int count);

  /// No description provided for @audiobookPartsReady.
  ///
  /// In it, this message translates to:
  /// **'Puoi salvare o condividere tutte le parti dell’audiolibro insieme.'**
  String get audiobookPartsReady;

  /// Title shown while exporting an audiobook.
  ///
  /// In it, this message translates to:
  /// **'Creazione audiolibro'**
  String get audiobookExportProgressTitle;

  /// Progress text shown while preparing audiobook export.
  ///
  /// In it, this message translates to:
  /// **'Preparazione dell’audiolibro...'**
  String get audiobookExportPreparing;

  /// Progress text shown while generating audiobook chunks.
  ///
  /// In it, this message translates to:
  /// **'Generazione audio'**
  String get audiobookExportGeneratingAudio;

  /// Progress text shown while converting/merging audiobook audio.
  ///
  /// In it, this message translates to:
  /// **'Conversione finale del file audio...'**
  String get audiobookExportConvertingAudio;

  /// Progress text shown while finalizing audiobook export.
  ///
  /// In it, this message translates to:
  /// **'Finalizzazione...'**
  String get audiobookExportFinalizing;

  /// No description provided for @routeRecentRoutes.
  ///
  /// In it, this message translates to:
  /// **'Percorsi recenti'**
  String get routeRecentRoutes;

  /// No description provided for @routeRecentRoutesEmpty.
  ///
  /// In it, this message translates to:
  /// **'Nessun percorso recente'**
  String get routeRecentRoutesEmpty;

  /// No description provided for @routeNavigationFromTo.
  ///
  /// In it, this message translates to:
  /// **'Dettagli navigazione da {from} a {to} - {date}'**
  String routeNavigationFromTo(Object from, Object to, Object date);

  /// Button that sorts the subscribed podcasts alphabetically.
  ///
  /// In it, this message translates to:
  /// **'Ordina podcast alfabeticamente'**
  String get sortPodcastsAlphabetically;

  /// Button that sorts radio favorites alphabetically.
  ///
  /// In it, this message translates to:
  /// **'Ordina preferite alfabeticamente'**
  String get sortRadioFavoritesAlphabetically;

  /// Status message shown after podcasts have been sorted alphabetically.
  ///
  /// In it, this message translates to:
  /// **'Podcast ordinati alfabeticamente.'**
  String get podcastsSortedAlphabetically;

  /// Status message shown after radio favorites have been sorted alphabetically.
  ///
  /// In it, this message translates to:
  /// **'Radio preferite ordinate alfabeticamente.'**
  String get radioFavoritesSortedAlphabetically;

  /// Localized text for settingsIncludeFootnotesInText.
  ///
  /// In it, this message translates to:
  /// **'Includi le note a piè di pagina nel testo'**
  String get settingsIncludeFootnotesInText;

  /// Localized text for settingsIncludeFootnotesInTextHint.
  ///
  /// In it, this message translates to:
  /// **'Per gli EPUB supportati, mostra il testo della nota subito dopo il paragrafo che la richiama.'**
  String get settingsIncludeFootnotesInTextHint;

  /// Localized text for documentFootnoteLabel.
  ///
  /// In it, this message translates to:
  /// **'Nota a piè di pagina'**
  String get documentFootnoteLabel;

  /// Title for the setting that enables multiple bookmarks in documents.
  ///
  /// In it, this message translates to:
  /// **'Permetti segnalibri multipli nei documenti'**
  String get settingsMultipleDocumentBookmarks;

  /// Description for the setting that enables multiple bookmarks in documents.
  ///
  /// In it, this message translates to:
  /// **'Se disattivato, resta un solo segnalibro per documento. Se attivato, puoi salvare più segnalibri nello stesso documento.'**
  String get settingsMultipleDocumentBookmarksHint;

  /// Accessibility action and menu entry to open document bookmarks.
  ///
  /// In it, this message translates to:
  /// **'Vai al segnalibro'**
  String get documentGoToBookmarkAction;

  /// Dialog title for choosing a document bookmark.
  ///
  /// In it, this message translates to:
  /// **'Scegli segnalibro'**
  String get documentChooseBookmarkTitle;

  /// Action label to delete a document bookmark.
  ///
  /// In it, this message translates to:
  /// **'Elimina segnalibro'**
  String get documentDeleteBookmarkAction;

  /// Dialog title asking which bookmark to keep when multiple bookmarks are disabled.
  ///
  /// In it, this message translates to:
  /// **'Quale segnalibro vuoi mantenere?'**
  String get documentKeepBookmarkTitle;

  /// Dialog message asking which bookmark to keep when multiple bookmarks are disabled.
  ///
  /// In it, this message translates to:
  /// **'I segnalibri multipli sono disattivati. Scegli un segnalibro da mantenere: gli altri verranno eliminati.'**
  String get documentKeepBookmarkMessage;

  /// Label for a bookmark in the bookmark chooser.
  ///
  /// In it, this message translates to:
  /// **'Segnalibro {order}, paragrafo {paragraph}'**
  String documentBookmarkChoiceLabel(int order, int paragraph);

  /// Label for a bookmark in the bookmark chooser, including a short text preview.
  ///
  /// In it, this message translates to:
  /// **'Segnalibro {order}, paragrafo {paragraph}. {preview}'**
  String documentBookmarkChoiceLabelWithPreview(
    int order,
    int paragraph,
    String preview,
  );

  /// Button that opens the SonarTube player button selector.
  ///
  /// In it, this message translates to:
  /// **'Pulsanti e comportamento di SonarTube'**
  String get settingsSonarTubePlayerActions;

  /// Toggle for automatically playing the next SonarTube item.
  ///
  /// In it, this message translates to:
  /// **'Riproduzione automatica'**
  String get settingsSonarTubeAutoplay;

  /// Description of SonarTube autoplay behavior.
  ///
  /// In it, this message translates to:
  /// **'Quando un video o brano termina, SonarTube passa automaticamente al successivo, se disponibile.'**
  String get settingsSonarTubeAutoplayHint;

  /// Title for the setting that shows video full-screen in landscape orientation.
  ///
  /// In it, this message translates to:
  /// **'Video orizzontale a schermo intero'**
  String get settingsVideoLandscapeFullscreen;

  /// Description for the setting that shows video full-screen in landscape orientation.
  ///
  /// In it, this message translates to:
  /// **'Quando attivi il video, viene mostrato a schermo intero in orizzontale. Le radio solo audio non cambiano.'**
  String get settingsVideoLandscapeFullscreenHint;

  /// Localized text for settingsPodcastCacheTitle.
  ///
  /// In it, this message translates to:
  /// **'Cache podcast'**
  String get settingsPodcastCacheTitle;

  /// Localized text for settingsPodcastCacheHint.
  ///
  /// In it, this message translates to:
  /// **'Rimuove solo i file temporanei dei podcast. Abbonamenti, cronologia e audio importati restano intatti.'**
  String get settingsPodcastCacheHint;

  /// Localized text for settingsPodcastCacheSize.
  ///
  /// In it, this message translates to:
  /// **'Spazio usato: {size}'**
  String settingsPodcastCacheSize(String size);

  /// Localized text for clearPodcastCache.
  ///
  /// In it, this message translates to:
  /// **'Svuota cache podcast'**
  String get clearPodcastCache;

  /// Localized text for confirmClearPodcastCacheTitle.
  ///
  /// In it, this message translates to:
  /// **'Svuotare la cache podcast?'**
  String get confirmClearPodcastCacheTitle;

  /// Localized text for confirmClearPodcastCacheMessage.
  ///
  /// In it, this message translates to:
  /// **'I file temporanei dei podcast verranno eliminati. Gli abbonamenti e la cronologia degli episodi resteranno invariati.'**
  String get confirmClearPodcastCacheMessage;

  /// Localized text for podcastCacheCleared.
  ///
  /// In it, this message translates to:
  /// **'Cache podcast svuotata: liberati {size}.'**
  String podcastCacheCleared(String size);

  /// Localized text for podcastCacheEmpty.
  ///
  /// In it, this message translates to:
  /// **'La cache podcast è già vuota.'**
  String get podcastCacheEmpty;

  /// Title for the medicines, parapharmaceuticals and supplements feature.
  ///
  /// In it, this message translates to:
  /// **'Farmaci, parafarmaci e integratori'**
  String get pharmacyFeatureTitle;

  /// Title for the parapharmaceuticals and supplements results section.
  ///
  /// In it, this message translates to:
  /// **'Parafarmaci e integratori'**
  String get pharmacyProductsSectionTitle;

  /// Loading title for parapharmaceuticals and supplements search.
  ///
  /// In it, this message translates to:
  /// **'Ricerca parafarmaci e integratori in corso...'**
  String get pharmacyProductsLoadingTitle;

  /// Error title for parapharmaceuticals and supplements search.
  ///
  /// In it, this message translates to:
  /// **'Errore nella ricerca parafarmaci e integratori'**
  String get pharmacyProductsErrorTitle;

  /// Empty state title for parapharmaceuticals and supplements search.
  ///
  /// In it, this message translates to:
  /// **'Nessun parafarmaco o integratore trovato'**
  String get pharmacyProductsNoResultsTitle;

  /// No description provided for @mediaCutterTitle.
  ///
  /// In it, this message translates to:
  /// **'Taglia file media'**
  String get mediaCutterTitle;

  /// No description provided for @mediaCutterInstruction1.
  ///
  /// In it, this message translates to:
  /// **'Carica un file audio o video, poi riproducilo e vai al punto in cui vuoi fare il taglio.'**
  String get mediaCutterInstruction1;

  /// No description provided for @mediaCutterInstruction2.
  ///
  /// In it, this message translates to:
  /// **'Metti in pausa, premi Dividi, poi nella sezione Parti da salvare elimina le parti che non vuoi e premi Salva.'**
  String get mediaCutterInstruction2;

  /// No description provided for @mediaCutterOpenFile.
  ///
  /// In it, this message translates to:
  /// **'Apri file media'**
  String get mediaCutterOpenFile;

  /// No description provided for @mediaCutterSelectedFile.
  ///
  /// In it, this message translates to:
  /// **'File selezionato: {fileName}'**
  String mediaCutterSelectedFile(String fileName);

  /// No description provided for @mediaCutterPosition.
  ///
  /// In it, this message translates to:
  /// **'Posizione di taglio'**
  String get mediaCutterPosition;

  /// No description provided for @mediaCutterPositionHint.
  ///
  /// In it, this message translates to:
  /// **'Scorri avanti o indietro di un secondo alla volta.'**
  String get mediaCutterPositionHint;

  /// Media cutter video preview label.
  ///
  /// In it, this message translates to:
  /// **'Nascondi video'**
  String get mediaCutterHideVideoPreview;

  /// No description provided for @mediaCutterVideoRotation.
  ///
  /// In it, this message translates to:
  /// **'Rotazione video'**
  String get mediaCutterVideoRotation;

  /// No description provided for @mediaCutterVideoRotationNone.
  ///
  /// In it, this message translates to:
  /// **'Nessuna rotazione'**
  String get mediaCutterVideoRotationNone;

  /// No description provided for @mediaCutterVideoRotationRight.
  ///
  /// In it, this message translates to:
  /// **'Ruota a destra'**
  String get mediaCutterVideoRotationRight;

  /// No description provided for @mediaCutterVideoRotationLeft.
  ///
  /// In it, this message translates to:
  /// **'Ruota a sinistra'**
  String get mediaCutterVideoRotationLeft;

  /// No description provided for @mediaCutterVideoRotationUpsideDown.
  ///
  /// In it, this message translates to:
  /// **'Ruota di 180 gradi'**
  String get mediaCutterVideoRotationUpsideDown;

  /// Media cutter video preview label.
  ///
  /// In it, this message translates to:
  /// **'Anteprima video'**
  String get mediaCutterVideoPreview;

  /// No description provided for @mediaCutterSplit.
  ///
  /// In it, this message translates to:
  /// **'Dividi'**
  String get mediaCutterSplit;

  /// No description provided for @mediaCutterPartsTitle.
  ///
  /// In it, this message translates to:
  /// **'Parti da salvare'**
  String get mediaCutterPartsTitle;

  /// No description provided for @mediaCutterPartsHint.
  ///
  /// In it, this message translates to:
  /// **'Tocca una parte per ascoltarla. Le parti eliminate scompaiono dall’elenco, vengono saltate durante la riproduzione e non saranno salvate. Gli effetti vengono applicati all\'intera parte soltanto una volta salvato il media.'**
  String get mediaCutterPartsHint;

  /// No description provided for @mediaCutterPartLabel.
  ///
  /// In it, this message translates to:
  /// **'Parte {index}'**
  String mediaCutterPartLabel(int index);

  /// No description provided for @mediaCutterPartRange.
  ///
  /// In it, this message translates to:
  /// **'Da {start} a {end}'**
  String mediaCutterPartRange(String start, String end);

  /// No description provided for @mediaCutterSave.
  ///
  /// In it, this message translates to:
  /// **'Salva'**
  String get mediaCutterSave;

  /// No description provided for @mediaCutterReady.
  ///
  /// In it, this message translates to:
  /// **'Pronto.'**
  String get mediaCutterReady;

  /// No description provided for @mediaCutterUnsavedExitTitle.
  ///
  /// In it, this message translates to:
  /// **'File non salvato'**
  String get mediaCutterUnsavedExitTitle;

  /// No description provided for @mediaCutterUnsavedExitMessage.
  ///
  /// In it, this message translates to:
  /// **'Il file non e stato salvato. Sei sicuro di voler uscire?'**
  String get mediaCutterUnsavedExitMessage;

  /// No description provided for @mediaCutterNoFile.
  ///
  /// In it, this message translates to:
  /// **'Apri prima un file media.'**
  String get mediaCutterNoFile;

  /// No description provided for @mediaCutterInvalidSplitPoint.
  ///
  /// In it, this message translates to:
  /// **'Scegli un punto interno al file, non l’inizio o la fine.'**
  String get mediaCutterInvalidSplitPoint;

  /// No description provided for @mediaCutterSplitAlreadyExists.
  ///
  /// In it, this message translates to:
  /// **'In questo punto c’è già una divisione.'**
  String get mediaCutterSplitAlreadyExists;

  /// No description provided for @mediaCutterSplitAdded.
  ///
  /// In it, this message translates to:
  /// **'Divisione aggiunta a {position}.'**
  String mediaCutterSplitAdded(String position);

  /// No description provided for @mediaCutterSaving.
  ///
  /// In it, this message translates to:
  /// **'Elaborazione in corso...'**
  String get mediaCutterSaving;

  /// No description provided for @mediaCutterSaved.
  ///
  /// In it, this message translates to:
  /// **'File salvato: {fileName}'**
  String mediaCutterSaved(String fileName);

  /// No description provided for @mediaCutterLoadFailed.
  ///
  /// In it, this message translates to:
  /// **'Impossibile aprire il file: {error}'**
  String mediaCutterLoadFailed(Object error);

  /// No description provided for @mediaCutterSaveFailed.
  ///
  /// In it, this message translates to:
  /// **'Salvataggio non riuscito: {error}'**
  String mediaCutterSaveFailed(Object error);

  /// No description provided for @mediaCutterNoPartsToSave.
  ///
  /// In it, this message translates to:
  /// **'Lascia almeno una parte da salvare.'**
  String get mediaCutterNoPartsToSave;

  /// No description provided for @mediaCutterRestoreDeletedPart.
  ///
  /// In it, this message translates to:
  /// **'Ripristina parte eliminata'**
  String get mediaCutterRestoreDeletedPart;

  /// No description provided for @mediaCutterNoDeletedParts.
  ///
  /// In it, this message translates to:
  /// **'Non ci sono parti eliminate da ripristinare.'**
  String get mediaCutterNoDeletedParts;

  /// No description provided for @mediaCutterPartDeleteAction.
  ///
  /// In it, this message translates to:
  /// **'Elimina'**
  String get mediaCutterPartDeleteAction;

  /// No description provided for @mediaCutterPartTapHint.
  ///
  /// In it, this message translates to:
  /// **'Tocca due volte per ascoltare questa parte. Usa le azioni Modifica parte, Elimina o Regola effetti.'**
  String get mediaCutterPartTapHint;

  /// Status shown after a media part is deleted
  ///
  /// In it, this message translates to:
  /// **'Parte eliminata da {start} a {end}.'**
  String mediaCutterPartDeleted(String start, String end);

  /// Status shown after a deleted media part is restored
  ///
  /// In it, this message translates to:
  /// **'Parte ripristinata da {start} a {end}.'**
  String mediaCutterPartRestored(String start, String end);

  /// No description provided for @mediaCutterPartEffectsAction.
  ///
  /// In it, this message translates to:
  /// **'Regola effetti'**
  String get mediaCutterPartEffectsAction;

  /// No description provided for @mediaCutterPartEditAction.
  ///
  /// In it, this message translates to:
  /// **'Modifica parte'**
  String get mediaCutterPartEditAction;

  /// No description provided for @mediaCutterPartEditDescription.
  ///
  /// In it, this message translates to:
  /// **'Sposta di 1 secondo l’inizio o la fine della parte, poi ascolta la parte modificata.'**
  String get mediaCutterPartEditDescription;

  /// No description provided for @mediaCutterPartAdjusted.
  ///
  /// In it, this message translates to:
  /// **'Parte modificata da {start} a {end}.'**
  String mediaCutterPartAdjusted(String start, String end);

  /// No description provided for @mediaCutterPartEffectsTitle.
  ///
  /// In it, this message translates to:
  /// **'Effetti della parte'**
  String get mediaCutterPartEffectsTitle;

  /// No description provided for @mediaCutterPartEffectsDescription.
  ///
  /// In it, this message translates to:
  /// **'Regola volume ed effetto solo per questa parte.'**
  String get mediaCutterPartEffectsDescription;

  /// No description provided for @mediaCutterPartVolumeLabel.
  ///
  /// In it, this message translates to:
  /// **'Volume parte'**
  String get mediaCutterPartVolumeLabel;

  /// No description provided for @mediaCutterPartVolumeValue.
  ///
  /// In it, this message translates to:
  /// **'Volume parte: {percent}%'**
  String mediaCutterPartVolumeValue(int percent);

  /// No description provided for @mediaCutterPartEffect.
  ///
  /// In it, this message translates to:
  /// **'Effetto audio'**
  String get mediaCutterPartEffect;

  /// No description provided for @mediaCutterPartEffectNone.
  ///
  /// In it, this message translates to:
  /// **'Nessun effetto'**
  String get mediaCutterPartEffectNone;

  /// No description provided for @mediaCutterPartEffectEcho.
  ///
  /// In it, this message translates to:
  /// **'Eco leggero'**
  String get mediaCutterPartEffectEcho;

  /// No description provided for @mediaCutterPartEffectEchoRoom.
  ///
  /// In it, this message translates to:
  /// **'Eco stanza'**
  String get mediaCutterPartEffectEchoRoom;

  /// No description provided for @mediaCutterPartEffectEchoChamber.
  ///
  /// In it, this message translates to:
  /// **'Eco camera'**
  String get mediaCutterPartEffectEchoChamber;

  /// No description provided for @mediaCutterPartEffectEchoCathedral.
  ///
  /// In it, this message translates to:
  /// **'Eco cattedrale'**
  String get mediaCutterPartEffectEchoCathedral;

  /// No description provided for @mediaCutterPartEffectLargeRoom.
  ///
  /// In it, this message translates to:
  /// **'Stanza grande'**
  String get mediaCutterPartEffectLargeRoom;

  /// No description provided for @mediaCutterPartEffectSmallRoom.
  ///
  /// In it, this message translates to:
  /// **'Stanza piccola'**
  String get mediaCutterPartEffectSmallRoom;

  /// No description provided for @mediaCutterPartEffectBathroom.
  ///
  /// In it, this message translates to:
  /// **'Effetto bagno'**
  String get mediaCutterPartEffectBathroom;

  /// No description provided for @mediaCutterPartEffectTunnel.
  ///
  /// In it, this message translates to:
  /// **'Tunnel'**
  String get mediaCutterPartEffectTunnel;

  /// No description provided for @mediaCutterPartEffectRepeatEcho.
  ///
  /// In it, this message translates to:
  /// **'Eco ripetizione parole'**
  String get mediaCutterPartEffectRepeatEcho;

  /// No description provided for @mediaCutterPartEffectCorridor.
  ///
  /// In it, this message translates to:
  /// **'Corridoio'**
  String get mediaCutterPartEffectCorridor;

  /// No description provided for @mediaCutterPartEffectDelay.
  ///
  /// In it, this message translates to:
  /// **'Delay'**
  String get mediaCutterPartEffectDelay;

  /// No description provided for @mediaCutterPartEffectReverb.
  ///
  /// In it, this message translates to:
  /// **'Riverbero leggero'**
  String get mediaCutterPartEffectReverb;

  /// No description provided for @mediaCutterPartEffectChorus.
  ///
  /// In it, this message translates to:
  /// **'Chorus'**
  String get mediaCutterPartEffectChorus;

  /// No description provided for @mediaCutterPartEffectPitchLow.
  ///
  /// In it, this message translates to:
  /// **'Pitch basso'**
  String get mediaCutterPartEffectPitchLow;

  /// No description provided for @mediaCutterPartEffectPitchVeryLow.
  ///
  /// In it, this message translates to:
  /// **'Pitch molto basso'**
  String get mediaCutterPartEffectPitchVeryLow;

  /// No description provided for @mediaCutterPartEffectPitchHigh.
  ///
  /// In it, this message translates to:
  /// **'Pitch alto'**
  String get mediaCutterPartEffectPitchHigh;

  /// No description provided for @mediaCutterPartEffectPitchVeryHigh.
  ///
  /// In it, this message translates to:
  /// **'Pitch molto alto'**
  String get mediaCutterPartEffectPitchVeryHigh;

  /// No description provided for @mediaCutterPartEffectRobot.
  ///
  /// In it, this message translates to:
  /// **'Voce robot'**
  String get mediaCutterPartEffectRobot;

  /// No description provided for @mediaCutterPartEffectSuperRobot.
  ///
  /// In it, this message translates to:
  /// **'Super robot'**
  String get mediaCutterPartEffectSuperRobot;

  /// No description provided for @mediaCutterPartEffectHelicopter.
  ///
  /// In it, this message translates to:
  /// **'Elicottero'**
  String get mediaCutterPartEffectHelicopter;

  /// No description provided for @mediaCutterPartEffectAlien.
  ///
  /// In it, this message translates to:
  /// **'Vibrato alieno'**
  String get mediaCutterPartEffectAlien;

  /// No description provided for @mediaCutterPartEffectBrightVoice.
  ///
  /// In it, this message translates to:
  /// **'Voce più chiara'**
  String get mediaCutterPartEffectBrightVoice;

  /// No description provided for @mediaCutterPartEffectDarkVoice.
  ///
  /// In it, this message translates to:
  /// **'Voce più scura'**
  String get mediaCutterPartEffectDarkVoice;

  /// No description provided for @mediaCutterPartEffectGhost.
  ///
  /// In it, this message translates to:
  /// **'Fantasma'**
  String get mediaCutterPartEffectGhost;

  /// No description provided for @mediaCutterPartEffectTelephone.
  ///
  /// In it, this message translates to:
  /// **'Telefono'**
  String get mediaCutterPartEffectTelephone;

  /// No description provided for @mediaCutterPartEffectOldRadio.
  ///
  /// In it, this message translates to:
  /// **'Radio vecchia'**
  String get mediaCutterPartEffectOldRadio;

  /// No description provided for @mediaCutterPartEffectMegaphone.
  ///
  /// In it, this message translates to:
  /// **'Megafono'**
  String get mediaCutterPartEffectMegaphone;

  /// No description provided for @mediaCutterPartEffectUnderwater.
  ///
  /// In it, this message translates to:
  /// **'Sott’acqua'**
  String get mediaCutterPartEffectUnderwater;

  /// No description provided for @mediaCutterPartEffectMonster.
  ///
  /// In it, this message translates to:
  /// **'Mostro'**
  String get mediaCutterPartEffectMonster;

  /// No description provided for @mediaCutterPartEffectChipmunk.
  ///
  /// In it, this message translates to:
  /// **'Scoiattolo'**
  String get mediaCutterPartEffectChipmunk;

  /// No description provided for @mediaCutterPartEffectDream.
  ///
  /// In it, this message translates to:
  /// **'Sogno'**
  String get mediaCutterPartEffectDream;

  /// No description provided for @mediaCutterPartEffectDistortion.
  ///
  /// In it, this message translates to:
  /// **'Distorsione'**
  String get mediaCutterPartEffectDistortion;

  /// No description provided for @mediaCutterPartEffectLoFi.
  ///
  /// In it, this message translates to:
  /// **'Lo-fi'**
  String get mediaCutterPartEffectLoFi;

  /// No description provided for @mediaCutterPartEffectReverseEcho.
  ///
  /// In it, this message translates to:
  /// **'Reverse echo'**
  String get mediaCutterPartEffectReverseEcho;

  /// No description provided for @mediaCutterPartEffectFadeIn.
  ///
  /// In it, this message translates to:
  /// **'Fade in'**
  String get mediaCutterPartEffectFadeIn;

  /// No description provided for @mediaCutterPartEffectFadeOut.
  ///
  /// In it, this message translates to:
  /// **'Fade out'**
  String get mediaCutterPartEffectFadeOut;

  /// No description provided for @mediaCutterPartEffectAmountLabel.
  ///
  /// In it, this message translates to:
  /// **'Intensità effetto'**
  String get mediaCutterPartEffectAmountLabel;

  /// No description provided for @mediaCutterPartEffectAmountValue.
  ///
  /// In it, this message translates to:
  /// **'Intensità effetto: {percent}%'**
  String mediaCutterPartEffectAmountValue(int percent);

  /// No description provided for @mediaCutterPartPreviewAction.
  ///
  /// In it, this message translates to:
  /// **'Ascolta anteprima'**
  String get mediaCutterPartPreviewAction;

  /// No description provided for @mediaCutterPartEffectsSavedOnly.
  ///
  /// In it, this message translates to:
  /// **'L’anteprima usa il volume scelto. Gli effetti audio vengono applicati durante il salvataggio.'**
  String get mediaCutterPartEffectsSavedOnly;

  /// No description provided for @mediaCutterPartEffectsApplied.
  ///
  /// In it, this message translates to:
  /// **'Effetti aggiornati per la parte da {start} a {end}.'**
  String mediaCutterPartEffectsApplied(String start, String end);

  /// No description provided for @mediaCutterPartEffectsSummary.
  ///
  /// In it, this message translates to:
  /// **'Volume {percent}%, effetto {effect}'**
  String mediaCutterPartEffectsSummary(int percent, String effect);

  /// No description provided for @mediaCutterGuidedModeTitle.
  ///
  /// In it, this message translates to:
  /// **'Taglio guidato'**
  String get mediaCutterGuidedModeTitle;

  /// No description provided for @mediaCutterGuidedModeDescription.
  ///
  /// In it, this message translates to:
  /// **'Adatto per chi comincia. È sufficiente selezionare un punto iniziale e un punto finale, ascoltare il taglio e poi applicarlo.'**
  String get mediaCutterGuidedModeDescription;

  /// No description provided for @mediaCutterAdvancedModeTitle.
  ///
  /// In it, this message translates to:
  /// **'Taglio avanzato'**
  String get mediaCutterAdvancedModeTitle;

  /// No description provided for @mediaCutterAdvancedModeDescription.
  ///
  /// In it, this message translates to:
  /// **'Ispirato ai programmi di manipolazione media più famosi, permette di dividere un file media in diverse parti ed eliminare le parti non volute.'**
  String get mediaCutterAdvancedModeDescription;

  /// No description provided for @mediaCutterChangeCutMode.
  ///
  /// In it, this message translates to:
  /// **'Cambia tipo di taglio'**
  String get mediaCutterChangeCutMode;

  /// No description provided for @mediaCutterGuidedSetStart.
  ///
  /// In it, this message translates to:
  /// **'Inizio taglio'**
  String get mediaCutterGuidedSetStart;

  /// No description provided for @mediaCutterGuidedSetEnd.
  ///
  /// In it, this message translates to:
  /// **'Fine taglio'**
  String get mediaCutterGuidedSetEnd;

  /// No description provided for @mediaCutterGuidedApplyCut.
  ///
  /// In it, this message translates to:
  /// **'Applica taglio'**
  String get mediaCutterGuidedApplyCut;

  /// No description provided for @mediaCutterGuidedListenCut.
  ///
  /// In it, this message translates to:
  /// **'Ascolta taglio'**
  String get mediaCutterGuidedListenCut;

  /// No description provided for @mediaCutterGuidedModifyCut.
  ///
  /// In it, this message translates to:
  /// **'Modifica taglio'**
  String get mediaCutterGuidedModifyCut;

  /// No description provided for @mediaCutterGuidedMoveStartBackOneSecond.
  ///
  /// In it, this message translates to:
  /// **'Sposta inizio taglio indietro di 1 secondo'**
  String get mediaCutterGuidedMoveStartBackOneSecond;

  /// No description provided for @mediaCutterGuidedMoveStartForwardOneSecond.
  ///
  /// In it, this message translates to:
  /// **'Sposta inizio taglio avanti di 1 secondo'**
  String get mediaCutterGuidedMoveStartForwardOneSecond;

  /// No description provided for @mediaCutterGuidedMoveEndBackOneSecond.
  ///
  /// In it, this message translates to:
  /// **'Sposta fine taglio indietro di 1 secondo'**
  String get mediaCutterGuidedMoveEndBackOneSecond;

  /// No description provided for @mediaCutterGuidedMoveEndForwardOneSecond.
  ///
  /// In it, this message translates to:
  /// **'Sposta fine taglio avanti di 1 secondo'**
  String get mediaCutterGuidedMoveEndForwardOneSecond;

  /// No description provided for @mediaCutterCutEditPrecisionLabel.
  ///
  /// In it, this message translates to:
  /// **'Precisione modifica taglio'**
  String get mediaCutterCutEditPrecisionLabel;

  /// No description provided for @mediaCutterCutEditPrecisionValue.
  ///
  /// In it, this message translates to:
  /// **'Precisione modifica taglio: {value}'**
  String mediaCutterCutEditPrecisionValue(String value);

  /// No description provided for @mediaCutterCutEditStepOneSecond.
  ///
  /// In it, this message translates to:
  /// **'1 secondo'**
  String get mediaCutterCutEditStepOneSecond;

  /// No description provided for @mediaCutterCutEditStepHalfSecond.
  ///
  /// In it, this message translates to:
  /// **'0,5 secondi'**
  String get mediaCutterCutEditStepHalfSecond;

  /// No description provided for @mediaCutterCutEditStepQuarterSecond.
  ///
  /// In it, this message translates to:
  /// **'0,25 secondi'**
  String get mediaCutterCutEditStepQuarterSecond;

  /// No description provided for @mediaCutterCutEditStepTenthSecond.
  ///
  /// In it, this message translates to:
  /// **'0,10 secondi'**
  String get mediaCutterCutEditStepTenthSecond;

  /// No description provided for @mediaCutterMoveStartBackBy.
  ///
  /// In it, this message translates to:
  /// **'Sposta inizio taglio indietro di {value}'**
  String mediaCutterMoveStartBackBy(String value);

  /// No description provided for @mediaCutterMoveStartForwardBy.
  ///
  /// In it, this message translates to:
  /// **'Sposta inizio taglio avanti di {value}'**
  String mediaCutterMoveStartForwardBy(String value);

  /// No description provided for @mediaCutterMoveEndBackBy.
  ///
  /// In it, this message translates to:
  /// **'Sposta fine taglio indietro di {value}'**
  String mediaCutterMoveEndBackBy(String value);

  /// No description provided for @mediaCutterMoveEndForwardBy.
  ///
  /// In it, this message translates to:
  /// **'Sposta fine taglio avanti di {value}'**
  String mediaCutterMoveEndForwardBy(String value);

  /// No description provided for @mediaCutterGuidedCutAdjusted.
  ///
  /// In it, this message translates to:
  /// **'Taglio modificato da {start} a {end}.'**
  String mediaCutterGuidedCutAdjusted(String start, String end);

  /// No description provided for @mediaCutterGuidedNoCut.
  ///
  /// In it, this message translates to:
  /// **'Nessun taglio'**
  String get mediaCutterGuidedNoCut;

  /// No description provided for @mediaCutterGuidedEffectsAction.
  ///
  /// In it, this message translates to:
  /// **'Regola effetti del file'**
  String get mediaCutterGuidedEffectsAction;

  /// No description provided for @mediaCutterGuidedEffectsDescription.
  ///
  /// In it, this message translates to:
  /// **'Regola volume ed effetti per tutto il file risultante.'**
  String get mediaCutterGuidedEffectsDescription;

  /// No description provided for @mediaCutterGuidedFileTapHint.
  ///
  /// In it, this message translates to:
  /// **'Tocca due volte per riprodurre il file risultante. Usa l’azione Regola effetti del file per applicare effetti a tutto il file.'**
  String get mediaCutterGuidedFileTapHint;

  /// No description provided for @mediaCutterGuidedStartSet.
  ///
  /// In it, this message translates to:
  /// **'Inizio taglio impostato a {start}.'**
  String mediaCutterGuidedStartSet(String start);

  /// No description provided for @mediaCutterGuidedEndSet.
  ///
  /// In it, this message translates to:
  /// **'Fine taglio impostata a {end}. Taglio da {start} a {end}.'**
  String mediaCutterGuidedEndSet(String start, String end);

  /// No description provided for @mediaCutterGuidedCutApplied.
  ///
  /// In it, this message translates to:
  /// **'Taglio applicato da {start} a {end}.'**
  String mediaCutterGuidedCutApplied(String start, String end);

  /// No description provided for @mediaCutterGuidedNeedStartEnd.
  ///
  /// In it, this message translates to:
  /// **'Imposta prima inizio e fine taglio.'**
  String get mediaCutterGuidedNeedStartEnd;

  /// No description provided for @mediaCutterGuidedCutSummary.
  ///
  /// In it, this message translates to:
  /// **'Taglio da {start} a {end}'**
  String mediaCutterGuidedCutSummary(String start, String end);

  /// No description provided for @mediaCutterGuidedMultipleCutSummary.
  ///
  /// In it, this message translates to:
  /// **'{count} tagli: {cuts}'**
  String mediaCutterGuidedMultipleCutSummary(int count, String cuts);

  /// No description provided for @mediaCutterGuidedPendingCutExitMessage.
  ///
  /// In it, this message translates to:
  /// **'Hai un taglio guidato non applicato. Vuoi uscire senza conservarlo?'**
  String get mediaCutterGuidedPendingCutExitMessage;

  /// No description provided for @mediaCutterSplitAddedAnnouncement.
  ///
  /// In it, this message translates to:
  /// **'Divisione aggiunta. Parte {partNumber} aggiunta.'**
  String mediaCutterSplitAddedAnnouncement(int partNumber);

  /// Localized text for newsAddCommunitySource.
  ///
  /// In it, this message translates to:
  /// **'Aggiungi testata alla comunità di Sonarpad'**
  String get newsAddCommunitySource;

  /// Localized text for newsBrowseCommunitySources.
  ///
  /// In it, this message translates to:
  /// **'Testate della comunità'**
  String get newsBrowseCommunitySources;

  /// Localized text for newsAddCommunityInstructions.
  ///
  /// In it, this message translates to:
  /// **'Inserisci il titolo della testata e l’URL del feed RSS oppure del sito web. Sonarpad userà la lingua notizie selezionata e, se inserisci un sito, proverà a trovare automaticamente il feed.'**
  String get newsAddCommunityInstructions;

  /// Localized text for newsCommunitySourceName.
  ///
  /// In it, this message translates to:
  /// **'Titolo testata'**
  String get newsCommunitySourceName;

  /// Localized text for newsCommunitySourceUrl.
  ///
  /// In it, this message translates to:
  /// **'URL feed RSS o sito web'**
  String get newsCommunitySourceUrl;

  /// Localized text for newsCommunitySubmit.
  ///
  /// In it, this message translates to:
  /// **'Verifica e aggiungi'**
  String get newsCommunitySubmit;

  /// Localized text for newsCommunityChecking.
  ///
  /// In it, this message translates to:
  /// **'Controllo feed o sito...'**
  String get newsCommunityChecking;

  /// Localized text for newsCommunityMissingFields.
  ///
  /// In it, this message translates to:
  /// **'Inserisci titolo e URL del feed o del sito.'**
  String get newsCommunityMissingFields;

  /// Localized text for newsCommunityAdded.
  ///
  /// In it, this message translates to:
  /// **'Testata aggiunta correttamente alla comunità Sonarpad.'**
  String get newsCommunityAdded;

  /// Localized text for newsCommunityAddError.
  ///
  /// In it, this message translates to:
  /// **'Errore durante l’aggiunta della testata: {error}'**
  String newsCommunityAddError(Object error);

  /// Localized text for newsCommunitySelectedLanguage.
  ///
  /// In it, this message translates to:
  /// **'Lingua selezionata: {language}'**
  String newsCommunitySelectedLanguage(Object language);

  /// Localized text for newsCommunitySourcesTitle.
  ///
  /// In it, this message translates to:
  /// **'Testate della comunità'**
  String get newsCommunitySourcesTitle;

  /// No description provided for @searchDocuments.
  ///
  /// In it, this message translates to:
  /// **'Cerca documenti'**
  String get searchDocuments;

  /// No description provided for @searchSonarpadCommunitySources.
  ///
  /// In it, this message translates to:
  /// **'Cerca testate della comunità di Sonarpad'**
  String get searchSonarpadCommunitySources;

  /// Localized text for newsCommunitySourcesEmpty.
  ///
  /// In it, this message translates to:
  /// **'Nessuna testata della comunità disponibile per questa lingua.'**
  String get newsCommunitySourcesEmpty;

  /// Localized text for newsCommunitySourcesError.
  ///
  /// In it, this message translates to:
  /// **'Errore caricamento testate della comunità: {error}'**
  String newsCommunitySourcesError(Object error);

  /// Localized text for newsCommunitySourceAddedToLibrary.
  ///
  /// In it, this message translates to:
  /// **'{name} aggiunta alla tua libreria notizie.'**
  String newsCommunitySourceAddedToLibrary(Object name);

  /// Localized text for newsCommunityAddToLibraryError.
  ///
  /// In it, this message translates to:
  /// **'Errore durante l’aggiunta alla libreria: {error}'**
  String newsCommunityAddToLibraryError(Object error);

  /// Localized text for newsCommunitySourceTapHint.
  ///
  /// In it, this message translates to:
  /// **'Tocca per aggiungerla alla tua libreria notizie.'**
  String get newsCommunitySourceTapHint;

  /// Localized text for developerModeEnabled.
  ///
  /// In it, this message translates to:
  /// **'Modalità sviluppatore attiva.'**
  String get developerModeEnabled;

  /// Localized text for developerModeDisabled.
  ///
  /// In it, this message translates to:
  /// **'Modalità sviluppatore disattivata.'**
  String get developerModeDisabled;

  /// Localized text for developerSectionTitle.
  ///
  /// In it, this message translates to:
  /// **'Sviluppatore'**
  String get developerSectionTitle;

  /// Localized text for developerUseExperimentalFlutterRenderer.
  ///
  /// In it, this message translates to:
  /// **'Usa renderer Flutter sperimentale'**
  String get developerUseExperimentalFlutterRenderer;

  /// Localized text for developerUseExperimentalFlutterRendererHint.
  ///
  /// In it, this message translates to:
  /// **'Disattiva temporaneamente UIKit per confrontare VoiceOver con Flutter puro.'**
  String get developerUseExperimentalFlutterRendererHint;

  /// Localized text for letterJumpSelectLetter.
  ///
  /// In it, this message translates to:
  /// **'Seleziona lettera'**
  String get letterJumpSelectLetter;

  /// Localized text for letterJumpSelected.
  ///
  /// In it, this message translates to:
  /// **'selezionata'**
  String get letterJumpSelected;

  /// Localized text for settingsToggleOn.
  ///
  /// In it, this message translates to:
  /// **'Attivo'**
  String get settingsToggleOn;

  /// Localized text for settingsToggleOff.
  ///
  /// In it, this message translates to:
  /// **'Disattivo'**
  String get settingsToggleOff;

  /// Localized text for radioDirectoryLoading.
  ///
  /// In it, this message translates to:
  /// **'Aggiornamento di paesi e lingue radio...'**
  String get radioDirectoryLoading;

  /// Localized text for recentRadios.
  ///
  /// In it, this message translates to:
  /// **'Radio recenti'**
  String get recentRadios;

  /// Localized text for radioNextPage.
  ///
  /// In it, this message translates to:
  /// **'Successivi'**
  String get radioNextPage;

  /// Localized text for radioPageOf.
  ///
  /// In it, this message translates to:
  /// **'Pagina {current} di {total}'**
  String radioPageOf(Object current, Object total);

  /// Localized text for radioPageCurrent.
  ///
  /// In it, this message translates to:
  /// **'Pagina {current}'**
  String radioPageCurrent(Object current);

  /// Localized text for radioNoResultsWithQuery.
  ///
  /// In it, this message translates to:
  /// **'Nessuna radio trovata. Prova solo con il nome della stazione, senza genere, oppure cambia lingua o nazione.'**
  String get radioNoResultsWithQuery;

  /// Localized text for radioNoResultsGeneric.
  ///
  /// In it, this message translates to:
  /// **'Nessuna radio trovata. Prova con un’altra lingua, nazione o genere.'**
  String get radioNoResultsGeneric;

  /// Localized text for radioSearchRawError.
  ///
  /// In it, this message translates to:
  /// **'Errore ricerca radio: {error}'**
  String radioSearchRawError(Object error);

  /// Localized text for radioBrowserConnectionError.
  ///
  /// In it, this message translates to:
  /// **'Errore di connessione a Radio Browser. Riprova più tardi.'**
  String get radioBrowserConnectionError;

  /// Localized text for documentIndexLoadingMessage.
  ///
  /// In it, this message translates to:
  /// **'Caricamento indice in corso... Attendere.'**
  String get documentIndexLoadingMessage;

  /// Localized text for documentIndexUnavailableMessage.
  ///
  /// In it, this message translates to:
  /// **'Indice non disponibile per questo EPUB.'**
  String get documentIndexUnavailableMessage;

  /// Localized text for mediaCutterVolumeSummary.
  ///
  /// In it, this message translates to:
  /// **'volume {percent}%'**
  String mediaCutterVolumeSummary(Object percent);

  /// Localized text for mediaCutterDurationSummary.
  ///
  /// In it, this message translates to:
  /// **'durata {duration}'**
  String mediaCutterDurationSummary(Object duration);

  /// Localized text for mediaCutterDurationHourOne.
  ///
  /// In it, this message translates to:
  /// **'ora'**
  String get mediaCutterDurationHourOne;

  /// Localized text for mediaCutterDurationHourFew.
  ///
  /// In it, this message translates to:
  /// **'ore'**
  String get mediaCutterDurationHourFew;

  /// Localized text for mediaCutterDurationHourMany.
  ///
  /// In it, this message translates to:
  /// **'ore'**
  String get mediaCutterDurationHourMany;

  /// Localized text for mediaCutterDurationMinuteOne.
  ///
  /// In it, this message translates to:
  /// **'minuto'**
  String get mediaCutterDurationMinuteOne;

  /// Localized text for mediaCutterDurationMinuteFew.
  ///
  /// In it, this message translates to:
  /// **'minuti'**
  String get mediaCutterDurationMinuteFew;

  /// Localized text for mediaCutterDurationMinuteMany.
  ///
  /// In it, this message translates to:
  /// **'minuti'**
  String get mediaCutterDurationMinuteMany;

  /// Localized text for mediaCutterDurationSecondOne.
  ///
  /// In it, this message translates to:
  /// **'secondo'**
  String get mediaCutterDurationSecondOne;

  /// Localized text for mediaCutterDurationSecondFew.
  ///
  /// In it, this message translates to:
  /// **'secondi'**
  String get mediaCutterDurationSecondFew;

  /// Localized text for mediaCutterDurationSecondMany.
  ///
  /// In it, this message translates to:
  /// **'secondi'**
  String get mediaCutterDurationSecondMany;

  /// Localized text for mediaCutterDurationAnd.
  ///
  /// In it, this message translates to:
  /// **'e'**
  String get mediaCutterDurationAnd;

  /// Localized text for mediaCutterSeekStepButton.
  ///
  /// In it, this message translates to:
  /// **'Regola lo spostamento del file media: {step}'**
  String mediaCutterSeekStepButton(Object step);

  /// Localized text for mediaCutterSeekStepTitle.
  ///
  /// In it, this message translates to:
  /// **'Spostamento del file media'**
  String get mediaCutterSeekStepTitle;

  /// Localized text for mediaCutterSeekStepSelected.
  ///
  /// In it, this message translates to:
  /// **'Spostamento del file media impostato a {step}.'**
  String mediaCutterSeekStepSelected(Object step);

  /// Localized text for mediaCutterPartEffectBackwards.
  ///
  /// In it, this message translates to:
  /// **'Al contrario'**
  String get mediaCutterPartEffectBackwards;

  /// Localized text for mediaCutterPartEffectTalkingGuitar.
  ///
  /// In it, this message translates to:
  /// **'Chitarra parlante'**
  String get mediaCutterPartEffectTalkingGuitar;

  /// Localized text for mediaCutterPartEffectMosquito.
  ///
  /// In it, this message translates to:
  /// **'Zanzara'**
  String get mediaCutterPartEffectMosquito;

  /// Localized text for mediaCutterPartEffectOneOfMany.
  ///
  /// In it, this message translates to:
  /// **'Una voce in molte'**
  String get mediaCutterPartEffectOneOfMany;

  /// Localized text for mediaCutterPartEffectOrganVocoder.
  ///
  /// In it, this message translates to:
  /// **'Organo parlante'**
  String get mediaCutterPartEffectOrganVocoder;

  /// Localized text for mediaCutterPartEffectWarped.
  ///
  /// In it, this message translates to:
  /// **'Deformato'**
  String get mediaCutterPartEffectWarped;

  /// Localized text for mediaCutterPartEffectSwirling.
  ///
  /// In it, this message translates to:
  /// **'Vortice stereo'**
  String get mediaCutterPartEffectSwirling;

  /// Localized text for mediaCutterPartEffectVader.
  ///
  /// In it, this message translates to:
  /// **'Voce oscura cinematografica'**
  String get mediaCutterPartEffectVader;

  /// Localized text for mediaCutterPartEffectMetallic.
  ///
  /// In it, this message translates to:
  /// **'Metallico'**
  String get mediaCutterPartEffectMetallic;

  /// Localized text for mediaCutterPartEffectSongbird.
  ///
  /// In it, this message translates to:
  /// **'Uccellino'**
  String get mediaCutterPartEffectSongbird;

  /// Localized text for mediaCutterPartEffectExterminator.
  ///
  /// In it, this message translates to:
  /// **'Exterminator'**
  String get mediaCutterPartEffectExterminator;

  /// Localized text for mediaCutterPartEffectRainAndThunder.
  ///
  /// In it, this message translates to:
  /// **'Pioggia e tuoni'**
  String get mediaCutterPartEffectRainAndThunder;

  /// Localized text for mediaCutterPartEffectJungle.
  ///
  /// In it, this message translates to:
  /// **'Giungla'**
  String get mediaCutterPartEffectJungle;

  /// Localized text for mediaCutterPartEffectCrowd.
  ///
  /// In it, this message translates to:
  /// **'Folla'**
  String get mediaCutterPartEffectCrowd;

  /// Localized text for mediaCutterPartEffectSlotMachines.
  ///
  /// In it, this message translates to:
  /// **'Slot machine'**
  String get mediaCutterPartEffectSlotMachines;

  /// Localized text for mediaCutterPartEffectTraffic.
  ///
  /// In it, this message translates to:
  /// **'Traffico'**
  String get mediaCutterPartEffectTraffic;

  /// Localized text for mediaCutterPartEffectSpaceship.
  ///
  /// In it, this message translates to:
  /// **'Astronave'**
  String get mediaCutterPartEffectSpaceship;

  /// Localized text for mediaCutterPartEffectCricket.
  ///
  /// In it, this message translates to:
  /// **'Grillo'**
  String get mediaCutterPartEffectCricket;

  /// Localized text for mediaCutterPartEffectSiren.
  ///
  /// In it, this message translates to:
  /// **'Sirena'**
  String get mediaCutterPartEffectSiren;

  /// Localized text for mediaCutterPartEffectSleighBells.
  ///
  /// In it, this message translates to:
  /// **'Campanelli'**
  String get mediaCutterPartEffectSleighBells;

  /// Localized text for mediaCutterPartEffectDj.
  ///
  /// In it, this message translates to:
  /// **'DJ e scratch'**
  String get mediaCutterPartEffectDj;

  /// Localized text for mediaCutterPartEffectApplause.
  ///
  /// In it, this message translates to:
  /// **'Applausi'**
  String get mediaCutterPartEffectApplause;

  /// Localized text for mediaCutterPartEffectBadMelody.
  ///
  /// In it, this message translates to:
  /// **'Melodia stonata'**
  String get mediaCutterPartEffectBadMelody;

  /// Localized text for mediaCutterPartEffectBadHarmony.
  ///
  /// In it, this message translates to:
  /// **'Armonia dissonante'**
  String get mediaCutterPartEffectBadHarmony;

  /// Localized text for mediaCutterPartEffectWarmVoice.
  ///
  /// In it, this message translates to:
  /// **'Voce calda'**
  String get mediaCutterPartEffectWarmVoice;

  /// Localized text for mediaCutterPartEffectTurtle.
  ///
  /// In it, this message translates to:
  /// **'Tartaruga'**
  String get mediaCutterPartEffectTurtle;

  /// Localized text for mediaCutterPartEffectHaunting.
  ///
  /// In it, this message translates to:
  /// **'Infestato'**
  String get mediaCutterPartEffectHaunting;

  /// Localized text for radioPreviousPage.
  ///
  /// In it, this message translates to:
  /// **'Precedenti'**
  String get radioPreviousPage;

  /// Localized text for noRecentRadios.
  ///
  /// In it, this message translates to:
  /// **'Nessuna radio recente.'**
  String get noRecentRadios;

  /// Localized text for radioBrowseByCity.
  ///
  /// In it, this message translates to:
  /// **'Sfoglia per città'**
  String get radioBrowseByCity;

  /// Localized text for radioCityInputHint.
  ///
  /// In it, this message translates to:
  /// **'Inserisci il nome della città...'**
  String get radioCityInputHint;

  /// Localized text for openItem.
  ///
  /// In it, this message translates to:
  /// **'Apri'**
  String get openItem;

  /// Localized text for clearSearch.
  ///
  /// In it, this message translates to:
  /// **'Cancella ricerca'**
  String get clearSearch;

  /// Localized text for clearText.
  ///
  /// In it, this message translates to:
  /// **'Cancella testo'**
  String get clearText;

  /// Accessibility announcement after clearing a non-secure text or search field.
  ///
  /// In it, this message translates to:
  /// **'{value} eliminato.'**
  String clearedTextAnnouncement(String value);

  /// Accessibility announcement after clearing a secure text field without speaking its contents.
  ///
  /// In it, this message translates to:
  /// **'Testo eliminato.'**
  String get textDeletedAnnouncement;

  /// Localized text for fileTypeLabel.
  ///
  /// In it, this message translates to:
  /// **'File'**
  String get fileTypeLabel;

  /// Localized text for cinemaTrailerLoading.
  ///
  /// In it, this message translates to:
  /// **'Caricamento trailer'**
  String get cinemaTrailerLoading;

  /// Localized text for cinemaNoTrailer.
  ///
  /// In it, this message translates to:
  /// **'Nessun trailer disponibile per questo film'**
  String get cinemaNoTrailer;

  /// Localized text for radioScheduleHours.
  ///
  /// In it, this message translates to:
  /// **'Ore'**
  String get radioScheduleHours;

  /// Localized text for radioScheduleSelectHours.
  ///
  /// In it, this message translates to:
  /// **'Seleziona le ore'**
  String get radioScheduleSelectHours;

  /// Localized text for radioScheduleMinutes.
  ///
  /// In it, this message translates to:
  /// **'Minuti'**
  String get radioScheduleMinutes;

  /// Localized text for radioScheduleSelectMinutes.
  ///
  /// In it, this message translates to:
  /// **'Seleziona i minuti'**
  String get radioScheduleSelectMinutes;

  /// Combines a localized schedule field label with its current value.
  ///
  /// In it, this message translates to:
  /// **'{label}: {value}'**
  String radioScheduleLabeledValue(Object label, Object value);

  /// Localized text for radioScheduleStopCurrentFirst.
  ///
  /// In it, this message translates to:
  /// **'Termina la registrazione in corso prima di programmarne una nuova.'**
  String get radioScheduleStopCurrentFirst;

  /// Localized text for radioScheduleStartTime.
  ///
  /// In it, this message translates to:
  /// **'Ora di inizio'**
  String get radioScheduleStartTime;

  /// Localized text for radioScheduleEndTime.
  ///
  /// In it, this message translates to:
  /// **'Ora di fine'**
  String get radioScheduleEndTime;

  /// Localized text for radioScheduleDialogTitle.
  ///
  /// In it, this message translates to:
  /// **'Programma registrazione'**
  String get radioScheduleDialogTitle;

  /// Localized text for radioScheduleOpenRequirement.
  ///
  /// In it, this message translates to:
  /// **'La registrazione programmata continua a funzionare mentre navighi nelle altre schermate di Sonarpad. Sonarpad deve restare aperto; se l’app viene chiusa o sospesa dal sistema, l’avvio non è garantito.'**
  String get radioScheduleOpenRequirement;

  /// Localized text for radioScheduleStartTimeValue.
  ///
  /// In it, this message translates to:
  /// **'Ora di inizio: {time}'**
  String radioScheduleStartTimeValue(Object time);

  /// Localized text for radioScheduleEndTimeValue.
  ///
  /// In it, this message translates to:
  /// **'Ora di fine: {time}'**
  String radioScheduleEndTimeValue(Object time);

  /// Localized text for radioScheduleOptionalTitle.
  ///
  /// In it, this message translates to:
  /// **'Titolo facoltativo'**
  String get radioScheduleOptionalTitle;

  /// Localized text for radioScheduleTitleHint.
  ///
  /// In it, this message translates to:
  /// **'Lascia vuoto per usare il nome della radio o TV'**
  String get radioScheduleTitleHint;

  /// Localized text for radioScheduleAction.
  ///
  /// In it, this message translates to:
  /// **'Programma'**
  String get radioScheduleAction;

  /// Localized text for radioScheduledRecordingRange.
  ///
  /// In it, this message translates to:
  /// **'Registrazione programmata: {start} - {end}.'**
  String radioScheduledRecordingRange(Object start, Object end);

  /// Localized text for radioScheduledRecordingAlreadyActive.
  ///
  /// In it, this message translates to:
  /// **'Registrazione programmata non avviata: una registrazione è già in corso.'**
  String get radioScheduledRecordingAlreadyActive;

  /// Localized text for radioScheduledRecordingStarted.
  ///
  /// In it, this message translates to:
  /// **'Registrazione programmata avviata.'**
  String get radioScheduledRecordingStarted;

  /// Localized text for radioScheduledRecordingError.
  ///
  /// In it, this message translates to:
  /// **'Errore registrazione programmata: {error}'**
  String radioScheduledRecordingError(Object error);

  /// Localized text for radioScheduledRecordingSaved.
  ///
  /// In it, this message translates to:
  /// **'Registrazione programmata salvata.'**
  String get radioScheduledRecordingSaved;

  /// Localized text for radioScheduledRecordingSaveError.
  ///
  /// In it, this message translates to:
  /// **'Errore salvataggio registrazione programmata: {error}'**
  String radioScheduledRecordingSaveError(Object error);

  /// Localized text for radioScheduledRecordingCancelled.
  ///
  /// In it, this message translates to:
  /// **'Registrazione programmata annullata.'**
  String get radioScheduledRecordingCancelled;

  /// Localized text for radioScheduledRecordingRangeWithTitle.
  ///
  /// In it, this message translates to:
  /// **'Registrazione programmata: {start} - {end}. Titolo: {title}.'**
  String radioScheduledRecordingRangeWithTitle(
    Object start,
    Object end,
    Object title,
  );

  /// Localized text for radioScheduleCancelAction.
  ///
  /// In it, this message translates to:
  /// **'Annulla registrazione programmata'**
  String get radioScheduleCancelAction;

  /// Localized text for radioLanguageTr.
  ///
  /// In it, this message translates to:
  /// **'Turco'**
  String get radioLanguageTr;

  /// Localized text for radioCountryOptionTr.
  ///
  /// In it, this message translates to:
  /// **'Turchia'**
  String get radioCountryOptionTr;

  /// Localized text for radioCommunityLanguageTurkish.
  ///
  /// In it, this message translates to:
  /// **'Turco'**
  String get radioCommunityLanguageTurkish;

  /// Localized name for Simplified Chinese in the language selector.
  ///
  /// In it, this message translates to:
  /// **'Cinese semplificato'**
  String get simplifiedChineseLanguageName;

  /// Localized country name for China.
  ///
  /// In it, this message translates to:
  /// **'Cina'**
  String get chinaCountryName;

  /// Generic localized message used when a service returns a legacy non-localized technical error.
  ///
  /// In it, this message translates to:
  /// **'Errore tecnico. Riprova.'**
  String get technicalErrorGeneric;

  /// Localized error shown when an online video cannot be prepared for AI audio description.
  ///
  /// In it, this message translates to:
  /// **'Impossibile preparare il video.'**
  String get onlineVideoPreparationFailed;

  /// Localized title for the trailer player screen.
  ///
  /// In it, this message translates to:
  /// **'Trailer: {title}'**
  String cinemaTrailerTitle(String title);

  /// Progress label while exporting Media Cutter parts.
  ///
  /// In it, this message translates to:
  /// **'Parte {index} di {total}'**
  String mediaCutterExportPartProgress(int index, int total);

  /// Localized text for mediaCutterExportFinalVerification.
  ///
  /// In it, this message translates to:
  /// **'Verifica finale'**
  String get mediaCutterExportFinalVerification;

  /// Localized text for mediaCutterExportMergeParts.
  ///
  /// In it, this message translates to:
  /// **'Unione delle parti'**
  String get mediaCutterExportMergeParts;

  /// Localized text for mediaCutterExportFileCheck.
  ///
  /// In it, this message translates to:
  /// **'Controllo del file'**
  String get mediaCutterExportFileCheck;

  /// Localized text for mediaCutterExportPublishing.
  ///
  /// In it, this message translates to:
  /// **'Pubblicazione'**
  String get mediaCutterExportPublishing;

  /// Localized text for mediaCutterExportCompletion.
  ///
  /// In it, this message translates to:
  /// **'Completamento'**
  String get mediaCutterExportCompletion;

  /// Localized text for mediaCutterAddTrack.
  ///
  /// In it, this message translates to:
  /// **'Aggiungi nuova traccia'**
  String get mediaCutterAddTrack;

  /// Localized text for mediaCutterChooseAudioTrack.
  ///
  /// In it, this message translates to:
  /// **'Scegli file audio'**
  String get mediaCutterChooseAudioTrack;

  /// Localized text for mediaCutterAddedTrackSelected.
  ///
  /// In it, this message translates to:
  /// **'File audio selezionato: {name}'**
  String mediaCutterAddedTrackSelected(String name);

  /// Localized text for mediaCutterOriginalTrackVolume.
  ///
  /// In it, this message translates to:
  /// **'Volume traccia originale'**
  String get mediaCutterOriginalTrackVolume;

  /// Localized text for mediaCutterNewTrackVolume.
  ///
  /// In it, this message translates to:
  /// **'Volume nuova traccia'**
  String get mediaCutterNewTrackVolume;

  /// Localized text for mediaCutterLoopNewTrack.
  ///
  /// In it, this message translates to:
  /// **'Riproduci la nuova traccia in loop'**
  String get mediaCutterLoopNewTrack;

  /// Localized text for mediaCutterPreviewNewTrack.
  ///
  /// In it, this message translates to:
  /// **'Ascolta anteprima'**
  String get mediaCutterPreviewNewTrack;

  /// Localized text for mediaCutterFinalizeTrack.
  ///
  /// In it, this message translates to:
  /// **'Finalizza'**
  String get mediaCutterFinalizeTrack;

  /// Localized text for mediaCutterAddedTrackApplied.
  ///
  /// In it, this message translates to:
  /// **'Nuova traccia aggiunta: {name}'**
  String mediaCutterAddedTrackApplied(String name);

  /// Localized text for mediaCutterAddedTrackInvalidAudio.
  ///
  /// In it, this message translates to:
  /// **'Il file selezionato non contiene una traccia audio valida.'**
  String get mediaCutterAddedTrackInvalidAudio;

  /// Localized text for mediaCutterAddedTrackPreviewPreparing.
  ///
  /// In it, this message translates to:
  /// **'Preparazione anteprima…'**
  String get mediaCutterAddedTrackPreviewPreparing;

  /// Localized text for mediaCutterAddedTrackPreviewFailed.
  ///
  /// In it, this message translates to:
  /// **'Impossibile creare l’anteprima.'**
  String get mediaCutterAddedTrackPreviewFailed;

  /// Localized text for mediaCutterMixingAddedTrack.
  ///
  /// In it, this message translates to:
  /// **'Mix della nuova traccia'**
  String get mediaCutterMixingAddedTrack;

  /// No description provided for @podcastImportIntoMediaCutter.
  ///
  /// In it, this message translates to:
  /// **'Importa in Taglia file media'**
  String get podcastImportIntoMediaCutter;

  /// Secondary action that downloads and preserves a playable MP3.
  ///
  /// In it, this message translates to:
  /// **'Conserva contenuto'**
  String get preserveMedia;

  /// Status shown while a media file is being downloaded and preserved.
  ///
  /// In it, this message translates to:
  /// **'Conservazione del contenuto…'**
  String get preserveMediaSaving;

  /// Confirmation shown when a preserved media file is saved in Sonarpad Documents.
  ///
  /// In it, this message translates to:
  /// **'Contenuto salvato nei Documenti di Sonarpad.'**
  String get preserveMediaSaved;

  /// Error shown when a playable media file cannot be preserved.
  ///
  /// In it, this message translates to:
  /// **'Impossibile conservare il contenuto.'**
  String get preserveMediaError;

  /// Shown when media processing has completed and the user must choose a destination.
  ///
  /// In it, this message translates to:
  /// **'Elaborazione completata.'**
  String get mediaProcessingCompleted;

  /// Button that saves a generated media file in Sonarpad Documents.
  ///
  /// In it, this message translates to:
  /// **'Salva nei Documenti di Sonarpad'**
  String get saveInSonarpadDocuments;

  /// Button that processes the current Media Cutter edits before choosing a destination.
  ///
  /// In it, this message translates to:
  /// **'Elabora'**
  String get mediaCutterProcess;

  /// No description provided for @sonarTubeGoToChannel.
  ///
  /// In it, this message translates to:
  /// **'Vai al canale'**
  String get sonarTubeGoToChannel;

  /// No description provided for @sonarTubeViewComments.
  ///
  /// In it, this message translates to:
  /// **'Visualizza commenti'**
  String get sonarTubeViewComments;

  /// No description provided for @sonarTubeComments.
  ///
  /// In it, this message translates to:
  /// **'Commenti'**
  String get sonarTubeComments;

  /// No description provided for @sonarTubeNoComments.
  ///
  /// In it, this message translates to:
  /// **'Nessun commento disponibile.'**
  String get sonarTubeNoComments;

  /// No description provided for @sonarTubeLoadMoreComments.
  ///
  /// In it, this message translates to:
  /// **'Carica altri commenti'**
  String get sonarTubeLoadMoreComments;

  /// Secondary action that opens the transcript for a SonarTube video.
  ///
  /// In it, this message translates to:
  /// **'Trascrivi video'**
  String get sonarTubeTranscribeVideo;

  /// Title for the SonarTube transcript screen.
  ///
  /// In it, this message translates to:
  /// **'Trascrizione'**
  String get sonarTubeTranscript;

  /// Message shown when no transcript is available for a SonarTube video.
  ///
  /// In it, this message translates to:
  /// **'Nessuna trascrizione disponibile per questo video.'**
  String get sonarTubeNoTranscript;

  /// Button that copies the complete SonarTube transcript.
  ///
  /// In it, this message translates to:
  /// **'Copia trascrizione'**
  String get sonarTubeCopyTranscript;

  /// Confirmation shown after copying a SonarTube transcript.
  ///
  /// In it, this message translates to:
  /// **'Trascrizione copiata negli appunti'**
  String get sonarTubeTranscriptCopied;

  /// Confirmation shown after saving a SonarTube transcript in Documents.
  ///
  /// In it, this message translates to:
  /// **'La trascrizione è stata salvata nei Documenti.'**
  String get sonarTubeTranscriptSavedInDocuments;

  /// Copy the complete temporary document text to the system clipboard.
  ///
  /// In it, this message translates to:
  /// **'Copia negli appunti'**
  String get copyToClipboard;

  /// Confirmation shown after copying the complete temporary document text.
  ///
  /// In it, this message translates to:
  /// **'Testo copiato negli appunti'**
  String get textCopiedToClipboard;

  /// No description provided for @protectDocumentWithPassword.
  ///
  /// In it, this message translates to:
  /// **'Proteggi con password'**
  String get protectDocumentWithPassword;

  /// No description provided for @removeDocumentPasswordProtection.
  ///
  /// In it, this message translates to:
  /// **'Rimuovi protezione password'**
  String get removeDocumentPasswordProtection;

  /// No description provided for @documentPassword.
  ///
  /// In it, this message translates to:
  /// **'Password'**
  String get documentPassword;

  /// No description provided for @confirmDocumentPassword.
  ///
  /// In it, this message translates to:
  /// **'Conferma password'**
  String get confirmDocumentPassword;

  /// No description provided for @chooseDocumentPassword.
  ///
  /// In it, this message translates to:
  /// **'Inserisci una password e confermala. La password sarà richiesta prima di aprire o condividere questo documento.'**
  String get chooseDocumentPassword;

  /// No description provided for @enterCurrentDocumentPassword.
  ///
  /// In it, this message translates to:
  /// **'Inserisci la password corrente per rimuovere la protezione.'**
  String get enterCurrentDocumentPassword;

  /// No description provided for @documentPasswordRequired.
  ///
  /// In it, this message translates to:
  /// **'Inserisci una password.'**
  String get documentPasswordRequired;

  /// No description provided for @documentPasswordsDoNotMatch.
  ///
  /// In it, this message translates to:
  /// **'Le password non coincidono.'**
  String get documentPasswordsDoNotMatch;

  /// No description provided for @incorrectDocumentPassword.
  ///
  /// In it, this message translates to:
  /// **'Password non corretta.'**
  String get incorrectDocumentPassword;

  /// No description provided for @documentPasswordProtectionEnabled.
  ///
  /// In it, this message translates to:
  /// **'Protezione con password attivata.'**
  String get documentPasswordProtectionEnabled;

  /// No description provided for @documentPasswordProtectionRemoved.
  ///
  /// In it, this message translates to:
  /// **'Protezione con password rimossa.'**
  String get documentPasswordProtectionRemoved;

  /// No description provided for @documentPasswordRequiredTitle.
  ///
  /// In it, this message translates to:
  /// **'Password richiesta'**
  String get documentPasswordRequiredTitle;

  /// No description provided for @enterDocumentPasswordToShare.
  ///
  /// In it, this message translates to:
  /// **'Questo documento è protetto. Inserisci la password per continuare con la condivisione.'**
  String get enterDocumentPasswordToShare;

  /// No description provided for @enterDocumentPasswordToOpen.
  ///
  /// In it, this message translates to:
  /// **'Questo documento è protetto. Inserisci la password per aprirlo.'**
  String get enterDocumentPasswordToOpen;

  /// No description provided for @documentPasswordProtectedStatus.
  ///
  /// In it, this message translates to:
  /// **'Protetto da password'**
  String get documentPasswordProtectedStatus;

  /// No description provided for @rename.
  ///
  /// In it, this message translates to:
  /// **'Rinomina'**
  String get rename;

  /// No description provided for @renameRecording.
  ///
  /// In it, this message translates to:
  /// **'Rinomina registrazione'**
  String get renameRecording;

  /// No description provided for @newRecordingName.
  ///
  /// In it, this message translates to:
  /// **'Nuovo nome della registrazione'**
  String get newRecordingName;

  /// No description provided for @recordingCannotRenameWhileInProgress.
  ///
  /// In it, this message translates to:
  /// **'Non è possibile rinominare una registrazione in corso.'**
  String get recordingCannotRenameWhileInProgress;

  /// No description provided for @recordingNameAlreadyExists.
  ///
  /// In it, this message translates to:
  /// **'Esiste già una registrazione con questo nome.'**
  String get recordingNameAlreadyExists;

  /// No description provided for @renameDocument.
  ///
  /// In it, this message translates to:
  /// **'Rinomina documento'**
  String get renameDocument;

  /// No description provided for @newDocumentName.
  ///
  /// In it, this message translates to:
  /// **'Nuovo nome del documento'**
  String get newDocumentName;

  /// No description provided for @documentNameAlreadyExists.
  ///
  /// In it, this message translates to:
  /// **'Esiste già un documento con questo nome.'**
  String get documentNameAlreadyExists;

  /// No description provided for @recordingExitPrompt.
  ///
  /// In it, this message translates to:
  /// **'La registrazione è in corso. Vuoi fermarla o continuare la registrazione?'**
  String get recordingExitPrompt;

  /// No description provided for @continueRecording.
  ///
  /// In it, this message translates to:
  /// **'Continua registrazione'**
  String get continueRecording;

  /// Show only multilingual Edge voices in the voice picker.
  ///
  /// In it, this message translates to:
  /// **'Visualizza solo le voci multilingue'**
  String get settingsShowOnlyMultilingualEdgeVoices;

  /// Localized text for weatherAirQuality.
  ///
  /// In it, this message translates to:
  /// **'Qualità dell’aria'**
  String get weatherAirQuality;

  /// Localized text for weatherAirQualityGood.
  ///
  /// In it, this message translates to:
  /// **'Buona'**
  String get weatherAirQualityGood;

  /// Localized text for weatherAirQualityFair.
  ///
  /// In it, this message translates to:
  /// **'Discreta'**
  String get weatherAirQualityFair;

  /// Localized text for weatherAirQualityModerate.
  ///
  /// In it, this message translates to:
  /// **'Moderata'**
  String get weatherAirQualityModerate;

  /// Localized text for weatherAirQualityPoor.
  ///
  /// In it, this message translates to:
  /// **'Scarsa'**
  String get weatherAirQualityPoor;

  /// Localized text for weatherAirQualityVeryPoor.
  ///
  /// In it, this message translates to:
  /// **'Molto scarsa'**
  String get weatherAirQualityVeryPoor;

  /// Localized text for weatherAirQualityExtremelyPoor.
  ///
  /// In it, this message translates to:
  /// **'Estremamente scarsa'**
  String get weatherAirQualityExtremelyPoor;

  /// Title of the Sonarpad audio descriptions section.
  ///
  /// In it, this message translates to:
  /// **'Audiodescrizioni Sonarpad'**
  String get sonarpadAudiodescriptionsTitle;

  /// Entry that opens the complete Sonarpad audio descriptions catalog.
  ///
  /// In it, this message translates to:
  /// **'Tutte le audiodescrizioni Sonarpad'**
  String get sonarpadAudiodescriptionsAll;

  /// Search hint for the Sonarpad audio descriptions catalog.
  ///
  /// In it, this message translates to:
  /// **'Cerca un film, una serie o una puntata'**
  String get sonarpadAudiodescriptionsSearchHint;

  /// Generic label for a sort selector.
  ///
  /// In it, this message translates to:
  /// **'Ordina per'**
  String get sortBy;

  /// Alphabetical sort option.
  ///
  /// In it, this message translates to:
  /// **'Alfabetico'**
  String get sortAlphabetical;

  /// Chronological sort option.
  ///
  /// In it, this message translates to:
  /// **'Cronologico'**
  String get sortChronological;

  /// Shown when a media item cannot be opened.
  ///
  /// In it, this message translates to:
  /// **'Contenuto non disponibile.'**
  String get contentUnavailable;

  /// Shown when a media item cannot be downloaded.
  ///
  /// In it, this message translates to:
  /// **'Download non disponibile.'**
  String get downloadUnavailable;

  /// Button and screen title for a channel's public playlists.
  ///
  /// In it, this message translates to:
  /// **'Playlist'**
  String get sonarTubeChannelPlaylists;

  /// Button and screen title for a channel's public Shorts.
  ///
  /// In it, this message translates to:
  /// **'Shorts'**
  String get sonarTubeChannelShorts;

  /// Number of videos contained in a SonarTube playlist.
  ///
  /// In it, this message translates to:
  /// **'{count, plural, =1{1 video} other{{count} video}}'**
  String sonarTubeVideoCount(int count);

  /// Secondary action that opens the complete SonarTube video description.
  ///
  /// In it, this message translates to:
  /// **'Visualizza descrizione'**
  String get sonarTubeViewDescription;

  /// Title for the SonarTube video description screen.
  ///
  /// In it, this message translates to:
  /// **'Descrizione'**
  String get sonarTubeDescription;

  /// Message shown when a SonarTube video has no description.
  ///
  /// In it, this message translates to:
  /// **'Nessuna descrizione disponibile per questo video.'**
  String get sonarTubeNoDescription;

  /// No description provided for @pyannoteTestTitle.
  ///
  /// In it, this message translates to:
  /// **'Test pyannote mobile'**
  String get pyannoteTestTitle;

  /// No description provided for @pyannoteTestInstructions.
  ///
  /// In it, this message translates to:
  /// **'Questo test usa lo stesso modello ONNX pyannote di Windows. Per il primo confronto usa il test rapido sui primi 2 minuti.'**
  String get pyannoteTestInstructions;

  /// No description provided for @pyannoteQuickTest.
  ///
  /// In it, this message translates to:
  /// **'Test rapido pyannote: primi 2 minuti'**
  String get pyannoteQuickTest;

  /// No description provided for @pyannoteFullTest.
  ///
  /// In it, this message translates to:
  /// **'Test completo pyannote: intero file'**
  String get pyannoteFullTest;

  /// No description provided for @pyannoteShareArtifacts.
  ///
  /// In it, this message translates to:
  /// **'Condividi WAV canonico e risultato JSON mobile'**
  String get pyannoteShareArtifacts;

  /// No description provided for @pyannoteInitialStatus.
  ///
  /// In it, this message translates to:
  /// **'Scegli un file audio o video. Per il primo confronto usa il test rapido.'**
  String get pyannoteInitialStatus;

  /// No description provided for @pyannotePreparingQuick.
  ///
  /// In it, this message translates to:
  /// **'Preparazione del test rapido sui primi 2 minuti...'**
  String get pyannotePreparingQuick;

  /// No description provided for @pyannotePreparingFull.
  ///
  /// In it, this message translates to:
  /// **'Preparazione del test completo...'**
  String get pyannotePreparingFull;

  /// No description provided for @pyannoteCompletedStatus.
  ///
  /// In it, this message translates to:
  /// **'Test mobile completato. Condividi WAV e JSON e usa lo stesso WAV nel test Windows.'**
  String get pyannoteCompletedStatus;

  /// No description provided for @pyannoteFilesUnavailable.
  ///
  /// In it, this message translates to:
  /// **'I file dell’ultimo test non sono più disponibili.'**
  String get pyannoteFilesUnavailable;

  /// No description provided for @pyannoteFailure.
  ///
  /// In it, this message translates to:
  /// **'Test pyannote non riuscito.'**
  String get pyannoteFailure;

  /// No description provided for @pyannoteShareText.
  ///
  /// In it, this message translates to:
  /// **'Sonarpad: test di parità pyannote mobile. Usa il WAV canonico allegato anche nel test Windows.'**
  String get pyannoteShareText;

  /// No description provided for @pyannoteShareSubject.
  ///
  /// In it, this message translates to:
  /// **'Test pyannote Sonarpad'**
  String get pyannoteShareSubject;

  /// Localized text for pyannoteBenchmark10Min.
  ///
  /// In it, this message translates to:
  /// **'Benchmark pyannote: primi 10 minuti'**
  String get pyannoteBenchmark10Min;

  /// Localized text for pyannoteBenchmarkPreparing.
  ///
  /// In it, this message translates to:
  /// **'Benchmark pyannote in corso sui primi 10 minuti...'**
  String get pyannoteBenchmarkPreparing;

  /// Localized text for pyannoteBenchmarkCompleted.
  ///
  /// In it, this message translates to:
  /// **'Benchmark completato. I risultati dettagliati sono stati registrati nel log di Sonarpad.'**
  String get pyannoteBenchmarkCompleted;

  /// Localized text for pyannoteCandidateValidation5x10m.
  ///
  /// In it, this message translates to:
  /// **'Valida step 2 + padding 0,35 su 5 spezzoni da 10 minuti'**
  String get pyannoteCandidateValidation5x10m;

  /// Localized text for pyannoteCandidateValidationPreparing.
  ///
  /// In it, this message translates to:
  /// **'Validazione pyannote in corso su 5 spezzoni del film...'**
  String get pyannoteCandidateValidationPreparing;

  /// Localized text for pyannoteCandidateValidationPassed.
  ///
  /// In it, this message translates to:
  /// **'Validazione completata: step 2 + padding 0,35 ha superato i criteri di sicurezza. Controlla il log per i dettagli.'**
  String get pyannoteCandidateValidationPassed;

  /// Localized text for pyannoteCandidateValidationFailed.
  ///
  /// In it, this message translates to:
  /// **'Validazione completata: step 2 + padding 0,35 non ha superato tutti i criteri di sicurezza. Controlla il log per i dettagli.'**
  String get pyannoteCandidateValidationFailed;

  /// Localized text for pyannoteXnnpackBenchmark10Min.
  ///
  /// In it, this message translates to:
  /// **'Benchmark CPU vs XNNPACK: primi 10 minuti'**
  String get pyannoteXnnpackBenchmark10Min;

  /// Localized text for pyannoteXnnpackBenchmarkPreparing.
  ///
  /// In it, this message translates to:
  /// **'Confronto CPU e XNNPACK sui primi 10 minuti...'**
  String get pyannoteXnnpackBenchmarkPreparing;

  /// Localized text for pyannoteXnnpackBenchmarkCompleted.
  ///
  /// In it, this message translates to:
  /// **'Benchmark CPU vs XNNPACK completato. Controlla il log per parità e velocità.'**
  String get pyannoteXnnpackBenchmarkCompleted;

  /// Localized text for audioDescriptionCreateAiTitle.
  ///
  /// In it, this message translates to:
  /// **'Crea audiodescrizione con IA'**
  String get audioDescriptionCreateAiTitle;

  /// Localized text for audioDescriptionChooseVideo.
  ///
  /// In it, this message translates to:
  /// **'Scegli video'**
  String get audioDescriptionChooseVideo;

  /// Localized text for audioDescriptionAiService.
  ///
  /// In it, this message translates to:
  /// **'Servizio IA'**
  String get audioDescriptionAiService;

  /// Localized text for audioDescriptionUseGeminiKey.
  ///
  /// In it, this message translates to:
  /// **'Usa chiave API Gemini'**
  String get audioDescriptionUseGeminiKey;

  /// Localized text for audioDescriptionUseSonarpadAi.
  ///
  /// In it, this message translates to:
  /// **'Usa servizio Sonarpad AI'**
  String get audioDescriptionUseSonarpadAi;

  /// Localized text for audioDescriptionGeminiApiKey.
  ///
  /// In it, this message translates to:
  /// **'Chiave API Gemini'**
  String get audioDescriptionGeminiApiKey;

  /// Localized text for audioDescriptionGeminiModel.
  ///
  /// In it, this message translates to:
  /// **'Modello Gemini'**
  String get audioDescriptionGeminiModel;

  /// Localized text for audioDescriptionRefreshModels.
  ///
  /// In it, this message translates to:
  /// **'Aggiorna elenco modelli'**
  String get audioDescriptionRefreshModels;

  /// Localized text for audioDescriptionRefreshingModels.
  ///
  /// In it, this message translates to:
  /// **'Aggiornamento modelli in corso...'**
  String get audioDescriptionRefreshingModels;

  /// Localized text for audioDescriptionSonarpadCode.
  ///
  /// In it, this message translates to:
  /// **'Codice personale Sonarpad AI'**
  String get audioDescriptionSonarpadCode;

  /// Localized text for audioDescriptionActivateSonarpad.
  ///
  /// In it, this message translates to:
  /// **'Attiva / verifica Sonarpad AI'**
  String get audioDescriptionActivateSonarpad;

  /// Localized text for audioDescriptionActivatingSonarpad.
  ///
  /// In it, this message translates to:
  /// **'Attivazione Sonarpad AI in corso...'**
  String get audioDescriptionActivatingSonarpad;

  /// Localized text for audioDescriptionServerManagedModel.
  ///
  /// In it, this message translates to:
  /// **'Gestito dal servizio Sonarpad AI'**
  String get audioDescriptionServerManagedModel;

  /// Localized text for audioDescriptionLanguage.
  ///
  /// In it, this message translates to:
  /// **'Lingua dell’audiodescrizione'**
  String get audioDescriptionLanguage;

  /// No description provided for @audioDescriptionCustomInstructions.
  ///
  /// In it, this message translates to:
  /// **'Istruzioni per Gemini (facoltative). Ad esempio, descrivi soprattutto gli abiti oppure utilizza un linguaggio più semplice.'**
  String get audioDescriptionCustomInstructions;

  /// Localized text for audioDescriptionDetailLevel.
  ///
  /// In it, this message translates to:
  /// **'Livello di dettaglio'**
  String get audioDescriptionDetailLevel;

  /// Localized text for audioDescriptionDetailConcise.
  ///
  /// In it, this message translates to:
  /// **'Breve'**
  String get audioDescriptionDetailConcise;

  /// Localized text for audioDescriptionDetailNormal.
  ///
  /// In it, this message translates to:
  /// **'Normale'**
  String get audioDescriptionDetailNormal;

  /// Localized text for audioDescriptionDetailDetailed.
  ///
  /// In it, this message translates to:
  /// **'Dettagliata'**
  String get audioDescriptionDetailDetailed;

  /// Localized text for audioDescriptionDetailIntensive.
  ///
  /// In it, this message translates to:
  /// **'Intensiva'**
  String get audioDescriptionDetailIntensive;

  /// Localized text for audioDescriptionExtendedPauses.
  ///
  /// In it, this message translates to:
  /// **'Abilita pause estese quando una descrizione non entra nel silenzio'**
  String get audioDescriptionExtendedPauses;

  /// Localized text for audioDescriptionRecognizeCharacters.
  ///
  /// In it, this message translates to:
  /// **'Prova a riconoscere i personaggi e usa i loro nomi'**
  String get audioDescriptionRecognizeCharacters;

  /// Bitrate slider label for MP3 audio-description output.
  ///
  /// In it, this message translates to:
  /// **'Bitrate MP3'**
  String get audioDescriptionMp3Bitrate;

  /// Base movie volume slider label.
  ///
  /// In it, this message translates to:
  /// **'Volume del film'**
  String get audioDescriptionSourceVolume;

  /// Explains source volume adjustment and continued automatic ducking during audio description.
  ///
  /// In it, this message translates to:
  /// **'Regola il volume di base del film. Durante l’audiodescrizione viene abbassato ulteriormente in automatico.'**
  String get audioDescriptionSourceVolumeHint;

  /// Normal/default marker for audio-description bitrate and source volume.
  ///
  /// In it, this message translates to:
  /// **'Normale'**
  String get audioDescriptionAudioNormal;

  /// Plays a short sample combining movie audio with the selected narration voice.
  ///
  /// In it, this message translates to:
  /// **'Ascolta prova con film e voce'**
  String get audioDescriptionMixPreview;

  /// Status shown while the movie and voice audio sample is being prepared.
  ///
  /// In it, this message translates to:
  /// **'Preparazione della prova audio'**
  String get audioDescriptionMixPreviewPreparing;

  /// Stops the movie and voice audio sample.
  ///
  /// In it, this message translates to:
  /// **'Interrompi prova audio'**
  String get audioDescriptionMixPreviewStop;

  /// Text spoken by the selected narration voice in the movie and voice audio sample.
  ///
  /// In it, this message translates to:
  /// **'Prova audiodescrizione con ducking.'**
  String get audioDescriptionMixPreviewPhrase;

  /// Explains the automatic movie and voice sample after adjusting source volume.
  ///
  /// In it, this message translates to:
  /// **'Dopo la regolazione del volume, parte una breve prova con un tratto del film, la voce scelta e l’abbassamento automatico dell’audio.'**
  String get audioDescriptionMixPreviewHint;

  /// Localized text for audioDescriptionSaveProject.
  ///
  /// In it, this message translates to:
  /// **'Salva anche il progetto per modifiche future'**
  String get audioDescriptionSaveProject;

  /// Localized text for audioDescriptionCreate.
  ///
  /// In it, this message translates to:
  /// **'Crea audiodescrizione'**
  String get audioDescriptionCreate;

  /// Localized text for audioDescriptionVoiceTesting.
  ///
  /// In it, this message translates to:
  /// **'Test voce in corso...'**
  String get audioDescriptionVoiceTesting;

  /// Localized text for audioDescriptionApiKeyRequired.
  ///
  /// In it, this message translates to:
  /// **'Inserisci una chiave API Gemini.'**
  String get audioDescriptionApiKeyRequired;

  /// Localized text for audioDescriptionModelsUpdated.
  ///
  /// In it, this message translates to:
  /// **'Elenco modelli Gemini aggiornato.'**
  String get audioDescriptionModelsUpdated;

  /// Localized text for audioDescriptionModelsError.
  ///
  /// In it, this message translates to:
  /// **'Impossibile aggiornare l’elenco dei modelli Gemini.'**
  String get audioDescriptionModelsError;

  /// Localized text for audioDescriptionSonarpadCodeRequired.
  ///
  /// In it, this message translates to:
  /// **'Inserisci il codice personale Sonarpad AI.'**
  String get audioDescriptionSonarpadCodeRequired;

  /// Localized text for audioDescriptionSonarpadActivated.
  ///
  /// In it, this message translates to:
  /// **'Sonarpad AI è attivo su questo dispositivo.'**
  String get audioDescriptionSonarpadActivated;

  /// Localized text for audioDescriptionSonarpadActivationError.
  ///
  /// In it, this message translates to:
  /// **'Impossibile attivare o verificare Sonarpad AI.'**
  String get audioDescriptionSonarpadActivationError;

  /// Shown when a Sonarpad AI access code has reached its allowed device limit.
  ///
  /// In it, this message translates to:
  /// **'È stato raggiunto il numero massimo di dispositivi associati a questo codice Sonarpad AI. Rimuovi un dispositivo già associato oppure contatta l’assistenza.'**
  String get audioDescriptionSonarpadDeviceLimitReached;

  /// Label for the remaining Sonarpad AI account credit.
  ///
  /// In it, this message translates to:
  /// **'Credito Sonarpad AI'**
  String get audioDescriptionSonarpadBalance;

  /// Shown when the Sonarpad AI credit cannot be read.
  ///
  /// In it, this message translates to:
  /// **'Credito non disponibile.'**
  String get audioDescriptionSonarpadBalanceUnavailable;

  /// Shown when Sonarpad AI cannot continue because the account credit is insufficient.
  ///
  /// In it, this message translates to:
  /// **'Il credito è insufficiente. Ricarica la tua chiave API per continuare ad audiodescrivere i tuoi contenuti.'**
  String get audioDescriptionSonarpadInsufficientCredit;

  /// Localized text for audioDescriptionEdgeVoiceReady.
  ///
  /// In it, this message translates to:
  /// **'La voce Edge selezionata è disponibile.'**
  String get audioDescriptionEdgeVoiceReady;

  /// Localized text for audioDescriptionChooseVideoFirst.
  ///
  /// In it, this message translates to:
  /// **'Scegli prima un file video.'**
  String get audioDescriptionChooseVideoFirst;

  /// Localized text for audioDescriptionStagePreparing.
  ///
  /// In it, this message translates to:
  /// **'Preparazione del video...'**
  String get audioDescriptionStagePreparing;

  /// Localized text for audioDescriptionStageDialogue.
  ///
  /// In it, this message translates to:
  /// **'Rilevamento dialoghi con pyannote...'**
  String get audioDescriptionStageDialogue;

  /// Localized text for audioDescriptionStageVideo.
  ///
  /// In it, this message translates to:
  /// **'Preparazione dei segmenti video...'**
  String get audioDescriptionStageVideo;

  /// Localized text for audioDescriptionStageGemini.
  ///
  /// In it, this message translates to:
  /// **'Generazione delle audiodescrizioni con IA...'**
  String get audioDescriptionStageGemini;

  /// Localized text for audioDescriptionStageTts.
  ///
  /// In it, this message translates to:
  /// **'Creazione delle voci...'**
  String get audioDescriptionStageTts;

  /// Localized text for audioDescriptionStageMixing.
  ///
  /// In it, this message translates to:
  /// **'Creazione dell’MP3 audiodescritto...'**
  String get audioDescriptionStageMixing;

  /// Localized text for audioDescriptionCompleted.
  ///
  /// In it, this message translates to:
  /// **'Audiodescrizione completata.'**
  String get audioDescriptionCompleted;

  /// Localized text for audioDescriptionCancelled.
  ///
  /// In it, this message translates to:
  /// **'Creazione audiodescrizione annullata.'**
  String get audioDescriptionCancelled;

  /// Localized text for audioDescriptionCancelling.
  ///
  /// In it, this message translates to:
  /// **'Annullamento in corso...'**
  String get audioDescriptionCancelling;

  /// Localized text for audioDescriptionGenerationFailed.
  ///
  /// In it, this message translates to:
  /// **'Creazione audiodescrizione non riuscita.'**
  String get audioDescriptionGenerationFailed;

  /// Localized text for audioDescriptionGetGeminiKey.
  ///
  /// In it, this message translates to:
  /// **'Ottieni una chiave API Gemini'**
  String get audioDescriptionGetGeminiKey;

  /// Localized text for audioDescriptionKeepCharacterCatalog.
  ///
  /// In it, this message translates to:
  /// **'Salva e aggiorna il catalogo dei personaggi: utile per una serie'**
  String get audioDescriptionKeepCharacterCatalog;

  /// Localized text for audioDescriptionCharacterCatalogChoose.
  ///
  /// In it, this message translates to:
  /// **'Scegli un catalogo dei personaggi salvato'**
  String get audioDescriptionCharacterCatalogChoose;

  /// Localized text for audioDescriptionCharacterCatalogNew.
  ///
  /// In it, this message translates to:
  /// **'Nuovo catalogo'**
  String get audioDescriptionCharacterCatalogNew;

  /// Localized text for audioDescriptionCharacterCatalogNameTitle.
  ///
  /// In it, this message translates to:
  /// **'Catalogo dei personaggi'**
  String get audioDescriptionCharacterCatalogNameTitle;

  /// Localized text for audioDescriptionCharacterCatalogNamePrompt.
  ///
  /// In it, this message translates to:
  /// **'Come vuoi chiamare il catalogo dei personaggi?'**
  String get audioDescriptionCharacterCatalogNamePrompt;

  /// Localized text for audioDescriptionCharacterCatalogNameError.
  ///
  /// In it, this message translates to:
  /// **'Inserisci un nome per il catalogo dei personaggi.'**
  String get audioDescriptionCharacterCatalogNameError;

  /// Localized text for audioDescriptionCharacterCatalogSaved.
  ///
  /// In it, this message translates to:
  /// **'Catalogo dei personaggi aggiornato.'**
  String get audioDescriptionCharacterCatalogSaved;

  /// Localized text for audioDescriptionCharacterCatalogSaveWarning.
  ///
  /// In it, this message translates to:
  /// **'Audiodescrizione creata, ma non è stato possibile salvare il catalogo dei personaggi:'**
  String get audioDescriptionCharacterCatalogSaveWarning;

  /// Localized text for audioDescriptionRecognizeScreenText.
  ///
  /// In it, this message translates to:
  /// **'Riconosci il testo importante sullo schermo e includilo nell’audiodescrizione'**
  String get audioDescriptionRecognizeScreenText;

  /// Audio-description fallback UI: audioDescriptionHighDemandTitle.
  ///
  /// In it, this message translates to:
  /// **'Servizio IA molto occupato'**
  String get audioDescriptionHighDemandTitle;

  /// Audio-description fallback UI: audioDescriptionHighDemandMessage.
  ///
  /// In it, this message translates to:
  /// **'Il servizio IA è ancora indisponibile dopo diversi tentativi. Continuare ad attendere e riprovare?'**
  String get audioDescriptionHighDemandMessage;

  /// Audio-description fallback UI: audioDescriptionContinueWaiting.
  ///
  /// In it, this message translates to:
  /// **'Continua ad attendere'**
  String get audioDescriptionContinueWaiting;

  /// Audio-description fallback UI: audioDescriptionStopGeneration.
  ///
  /// In it, this message translates to:
  /// **'Interrompi'**
  String get audioDescriptionStopGeneration;

  /// Audio-description fallback UI: audioDescriptionQuotaTitle.
  ///
  /// In it, this message translates to:
  /// **'Quota Gemini esaurita'**
  String get audioDescriptionQuotaTitle;

  /// Audio-description fallback UI: audioDescriptionQuotaMessage.
  ///
  /// In it, this message translates to:
  /// **'Il modello Gemini attuale ha esaurito la quota. Puoi scegliere un altro modello, continuare ad attendere oppure interrompere.'**
  String get audioDescriptionQuotaMessage;

  /// Audio-description fallback UI: audioDescriptionSwitchModel.
  ///
  /// In it, this message translates to:
  /// **'Scegli un altro modello'**
  String get audioDescriptionSwitchModel;

  /// Audio-description fallback UI: audioDescriptionOverlapTitle.
  ///
  /// In it, this message translates to:
  /// **'Fallback finale'**
  String get audioDescriptionOverlapTitle;

  /// Audio-description fallback UI: audioDescriptionOverlapMessage.
  ///
  /// In it, this message translates to:
  /// **'Nessuna descrizione generata entra in modo sicuro negli spazi senza dialogo. Vuoi usare il fallback finale che può inserire la narrazione sopra i dialoghi? Non viene mai attivato automaticamente.'**
  String get audioDescriptionOverlapMessage;

  /// Audio-description fallback UI: audioDescriptionAllowOverlap.
  ///
  /// In it, this message translates to:
  /// **'Usa fallback finale'**
  String get audioDescriptionAllowOverlap;

  /// Audio-description fallback UI: audioDescriptionResumeTitle.
  ///
  /// In it, this message translates to:
  /// **'Trovato un lavoro di audiodescrizione precedente'**
  String get audioDescriptionResumeTitle;

  /// Audio-description fallback UI: audioDescriptionResumeMessage.
  ///
  /// In it, this message translates to:
  /// **'Sonarpad ha trovato un checkpoint compatibile. Riprendere dall’ultimo chunk completato oppure ricominciare dall’inizio?'**
  String get audioDescriptionResumeMessage;

  /// Audio-description fallback UI: audioDescriptionResume.
  ///
  /// In it, this message translates to:
  /// **'Riprendi'**
  String get audioDescriptionResume;

  /// Audio-description fallback UI: audioDescriptionRestart.
  ///
  /// In it, this message translates to:
  /// **'Ricomincia'**
  String get audioDescriptionRestart;

  /// Audio-description fallback UI: audioDescriptionStageBriefRetry.
  ///
  /// In it, this message translates to:
  /// **'Nuova analisi con descrizioni brevi...'**
  String get audioDescriptionStageBriefRetry;

  /// Audio-description fallback UI: audioDescriptionBriefRetryTitle.
  ///
  /// In it, this message translates to:
  /// **'Riprova con descrizioni brevi'**
  String get audioDescriptionBriefRetryTitle;

  /// Audio-description fallback UI: audioDescriptionBriefRetryMessage.
  ///
  /// In it, this message translates to:
  /// **'Nessuna descrizione generata entra in modo sicuro negli spazi senza dialogo. Prima di consentire la narrazione sopra i dialoghi, vuoi ripetere una volta l’analisi usando descrizioni molto brevi?'**
  String get audioDescriptionBriefRetryMessage;

  /// Audio-description fallback UI: audioDescriptionRetryBrief.
  ///
  /// In it, this message translates to:
  /// **'Riprova in modalità Breve'**
  String get audioDescriptionRetryBrief;

  /// No description provided for @audioDescriptionProjectEditorDescriptionOption.
  ///
  /// In it, this message translates to:
  /// **'{index}. {time} s. {text}'**
  String audioDescriptionProjectEditorDescriptionOption(
    String index,
    String time,
    String text,
  );

  /// No description provided for @audioDescriptionLanguageCountry.
  ///
  /// In it, this message translates to:
  /// **'{language} ({country})'**
  String audioDescriptionLanguageCountry(String language, String country);

  /// Confirmation before cancelling an active audio description generation.
  ///
  /// In it, this message translates to:
  /// **'Sei sicuro di voler annullare la creazione dell’audiodescrizione?'**
  String get audioDescriptionCancelConfirmation;

  /// Audio description project selection: audioDescriptionEditProject
  ///
  /// In it, this message translates to:
  /// **'Modifica progetto esistente'**
  String get audioDescriptionEditProject;

  /// Audio description project selection: audioDescriptionFindProject
  ///
  /// In it, this message translates to:
  /// **'Cerca nei Documenti Sonarpad'**
  String get audioDescriptionFindProject;

  /// Audio description project selection: audioDescriptionBrowseProject
  ///
  /// In it, this message translates to:
  /// **'Sfoglia…'**
  String get audioDescriptionBrowseProject;

  /// Audio description project selection: audioDescriptionNoSavedProjects
  ///
  /// In it, this message translates to:
  /// **'Nessun progetto trovato nei Documenti Sonarpad.'**
  String get audioDescriptionNoSavedProjects;

  /// Audio description resume: audioDescriptionContinueAi
  ///
  /// In it, this message translates to:
  /// **'Continua audiodescrizione con IA'**
  String get audioDescriptionContinueAi;

  /// Audio description resume: audioDescriptionNoCheckpoint
  ///
  /// In it, this message translates to:
  /// **'Nessuna audiodescrizione interrotta trovata per questo video. Seleziona il video originale usato in precedenza.'**
  String get audioDescriptionNoCheckpoint;

  /// Prompt shown before saving SonarTube media to choose MP4 or MP3.
  ///
  /// In it, this message translates to:
  /// **'Scegli il formato di salvataggio'**
  String get sonarTubeSaveFormatPrompt;

  /// SonarTube save-media format choice for MP4 video.
  ///
  /// In it, this message translates to:
  /// **'Salva in MP4'**
  String get sonarTubeSaveAsMp4;

  /// SonarTube save-media format choice for MP3 audio.
  ///
  /// In it, this message translates to:
  /// **'Salva in MP3'**
  String get sonarTubeSaveAsMp3;

  /// Localized text for developerReportText.
  ///
  /// In it, this message translates to:
  /// **'Testo della segnalazione'**
  String get developerReportText;

  /// Localized text for audioDescriptionCreateVideoOutput.
  ///
  /// In it, this message translates to:
  /// **'Salva l’audiodescrizione nel video'**
  String get audioDescriptionCreateVideoOutput;

  /// Localized text for audioDescriptionLoadCharacterCatalog.
  ///
  /// In it, this message translates to:
  /// **'Carica catalogo dei personaggi'**
  String get audioDescriptionLoadCharacterCatalog;

  /// Localized text for audioDescriptionImportCharacterCatalog.
  ///
  /// In it, this message translates to:
  /// **'Importa catalogo da file'**
  String get audioDescriptionImportCharacterCatalog;

  /// Localized text for audioDescriptionCharacterCatalogLoaded.
  ///
  /// In it, this message translates to:
  /// **'Catalogo dei personaggi caricato.'**
  String get audioDescriptionCharacterCatalogLoaded;

  /// Localized text for audioDescriptionCreateWithAi.
  ///
  /// In it, this message translates to:
  /// **'Crea audiodescrizione con IA'**
  String get audioDescriptionCreateWithAi;

  /// No description provided for @settingsHomeCustomization.
  ///
  /// In it, this message translates to:
  /// **'Personalizzazione schermata principale'**
  String get settingsHomeCustomization;

  /// No description provided for @settingsHomeCustomizationHint.
  ///
  /// In it, this message translates to:
  /// **'Scegli quali elementi mostrare e, senza categorie, il loro ordine.'**
  String get settingsHomeCustomizationHint;

  /// No description provided for @homeCategories.
  ///
  /// In it, this message translates to:
  /// **'Categorie'**
  String get homeCategories;

  /// No description provided for @homeCategoriesHint.
  ///
  /// In it, this message translates to:
  /// **'Raggruppa gli elementi della schermata principale in categorie.'**
  String get homeCategoriesHint;

  /// No description provided for @homeVisibleItems.
  ///
  /// In it, this message translates to:
  /// **'Elementi visibili'**
  String get homeVisibleItems;

  /// No description provided for @homeReorderItems.
  ///
  /// In it, this message translates to:
  /// **'Riordina elementi'**
  String get homeReorderItems;

  /// No description provided for @homeResetDefaults.
  ///
  /// In it, this message translates to:
  /// **'Ripristina valori predefiniti'**
  String get homeResetDefaults;

  /// No description provided for @homeResetDefaultsConfirmTitle.
  ///
  /// In it, this message translates to:
  /// **'Ripristinare la schermata principale?'**
  String get homeResetDefaultsConfirmTitle;

  /// No description provided for @homeResetDefaultsConfirmMessage.
  ///
  /// In it, this message translates to:
  /// **'Tutte le funzioni disponibili torneranno visibili, le categorie verranno attivate e gli ordini personalizzati saranno cancellati.'**
  String get homeResetDefaultsConfirmMessage;

  /// No description provided for @homeResetDefaultsDone.
  ///
  /// In it, this message translates to:
  /// **'Schermata principale ripristinata ai valori predefiniti.'**
  String get homeResetDefaultsDone;

  /// No description provided for @homeReorderTitle.
  ///
  /// In it, this message translates to:
  /// **'Riordina schermata principale'**
  String get homeReorderTitle;

  /// No description provided for @homeMoveItem.
  ///
  /// In it, this message translates to:
  /// **'Sposta elemento'**
  String get homeMoveItem;

  /// No description provided for @homeDigitalLibrary.
  ///
  /// In it, this message translates to:
  /// **'Biblioteca digitale'**
  String get homeDigitalLibrary;

  /// No description provided for @homeTv.
  ///
  /// In it, this message translates to:
  /// **'TV'**
  String get homeTv;

  /// No description provided for @homeRaiPlay.
  ///
  /// In it, this message translates to:
  /// **'RaiPlay'**
  String get homeRaiPlay;

  /// No description provided for @homeLa7Play.
  ///
  /// In it, this message translates to:
  /// **'LA7 Play'**
  String get homeLa7Play;

  /// No description provided for @homeRaiPlaySound.
  ///
  /// In it, this message translates to:
  /// **'RaiPlay Sound'**
  String get homeRaiPlaySound;

  /// No description provided for @homeOpeningHours.
  ///
  /// In it, this message translates to:
  /// **'Orari di apertura'**
  String get homeOpeningHours;

  /// No description provided for @homeDirectory.
  ///
  /// In it, this message translates to:
  /// **'Cerca luoghi e attività'**
  String get homeDirectory;

  /// Localized text for treccaniTitle.
  ///
  /// In it, this message translates to:
  /// **'Enciclopedia Treccani'**
  String get treccaniTitle;

  /// Localized text for treccaniSearchLabel.
  ///
  /// In it, this message translates to:
  /// **'Cerca nell’Enciclopedia Treccani'**
  String get treccaniSearchLabel;

  /// Localized text for treccaniNoResults.
  ///
  /// In it, this message translates to:
  /// **'Nessuna voce Treccani trovata'**
  String get treccaniNoResults;

  /// Localized text for treccaniWholeEntry.
  ///
  /// In it, this message translates to:
  /// **'Intera voce'**
  String get treccaniWholeEntry;

  /// No description provided for @joinMediaTitle.
  ///
  /// In it, this message translates to:
  /// **'Unisci file media'**
  String get joinMediaTitle;

  /// No description provided for @joinMediaDescription.
  ///
  /// In it, this message translates to:
  /// **'Aggiungi due o più file audio o video, scegli l’ordine, il formato di uscita e uniscili in un unico file.'**
  String get joinMediaDescription;

  /// No description provided for @joinMediaAddFiles.
  ///
  /// In it, this message translates to:
  /// **'Aggiungi file media'**
  String get joinMediaAddFiles;

  /// No description provided for @joinMediaLoadingFiles.
  ///
  /// In it, this message translates to:
  /// **'Controllo dei file selezionati…'**
  String get joinMediaLoadingFiles;

  /// No description provided for @joinMediaFilesTitle.
  ///
  /// In it, this message translates to:
  /// **'File da unire'**
  String get joinMediaFilesTitle;

  /// No description provided for @joinMediaNoFiles.
  ///
  /// In it, this message translates to:
  /// **'Nessun file aggiunto.'**
  String get joinMediaNoFiles;

  /// No description provided for @joinMediaVideoLabel.
  ///
  /// In it, this message translates to:
  /// **'Video'**
  String get joinMediaVideoLabel;

  /// No description provided for @joinMediaAudioLabel.
  ///
  /// In it, this message translates to:
  /// **'Audio'**
  String get joinMediaAudioLabel;

  /// No description provided for @joinMediaActionsHint.
  ///
  /// In it, this message translates to:
  /// **'Azioni disponibili: Sposta su, Sposta giù, Rimuovi.'**
  String get joinMediaActionsHint;

  /// No description provided for @joinMediaRemove.
  ///
  /// In it, this message translates to:
  /// **'Rimuovi'**
  String get joinMediaRemove;

  /// No description provided for @joinMediaOutputMp4.
  ///
  /// In it, this message translates to:
  /// **'Formato di uscita: MP4. I file solo audio useranno uno schermo nero; ai video senza audio verrà aggiunto silenzio.'**
  String get joinMediaOutputMp4;

  /// No description provided for @joinMediaOutputMp3.
  ///
  /// In it, this message translates to:
  /// **'Formato di uscita: MP3.'**
  String get joinMediaOutputMp3;

  /// No description provided for @joinMediaJoin.
  ///
  /// In it, this message translates to:
  /// **'Unisci'**
  String get joinMediaJoin;

  /// No description provided for @joinMediaFileSkipped.
  ///
  /// In it, this message translates to:
  /// **'Un file è stato ignorato perché non è accessibile o non contiene audio o video utilizzabile.'**
  String get joinMediaFileSkipped;

  /// No description provided for @joinMediaFilesAdded.
  ///
  /// In it, this message translates to:
  /// **'File media aggiunti.'**
  String get joinMediaFilesAdded;

  /// No description provided for @joinMediaRemoved.
  ///
  /// In it, this message translates to:
  /// **'Elemento rimosso.'**
  String get joinMediaRemoved;

  /// No description provided for @joinMediaNeedTwoFiles.
  ///
  /// In it, this message translates to:
  /// **'Aggiungi almeno due file da unire.'**
  String get joinMediaNeedTwoFiles;

  /// No description provided for @joinMediaProcessing.
  ///
  /// In it, this message translates to:
  /// **'Unione file media'**
  String get joinMediaProcessing;

  /// No description provided for @joinMediaCancelled.
  ///
  /// In it, this message translates to:
  /// **'Unione annullata.'**
  String get joinMediaCancelled;

  /// No description provided for @joinMediaFailed.
  ///
  /// In it, this message translates to:
  /// **'Impossibile unire i file media.'**
  String get joinMediaFailed;

  /// No description provided for @joinMediaPreparing.
  ///
  /// In it, this message translates to:
  /// **'Preparazione'**
  String get joinMediaPreparing;

  /// No description provided for @joinMediaNormalizing.
  ///
  /// In it, this message translates to:
  /// **'Preparazione file'**
  String get joinMediaNormalizing;

  /// No description provided for @joinMediaMerging.
  ///
  /// In it, this message translates to:
  /// **'Unione file'**
  String get joinMediaMerging;

  /// No description provided for @joinMediaVerifying.
  ///
  /// In it, this message translates to:
  /// **'Verifica finale'**
  String get joinMediaVerifying;

  /// No description provided for @joinMediaCompleting.
  ///
  /// In it, this message translates to:
  /// **'Completamento'**
  String get joinMediaCompleting;

  /// No description provided for @joinMediaCompleted.
  ///
  /// In it, this message translates to:
  /// **'Unione completata. Scegli dove salvare il file.'**
  String get joinMediaCompleted;

  /// Media join: joinMediaFormat
  ///
  /// In it, this message translates to:
  /// **'Formato di unione'**
  String get joinMediaFormat;

  /// Media join: joinMediaChooseFormat
  ///
  /// In it, this message translates to:
  /// **'Scegli formato di unione'**
  String get joinMediaChooseFormat;

  /// Media join: joinMediaAudioFormatHint
  ///
  /// In it, this message translates to:
  /// **'Con soli file audio puoi scegliere MP3, M4A, WAV, FLAC, OGG, OPUS, AAC, WMA o AIFF. Predefinito: MP3.'**
  String get joinMediaAudioFormatHint;

  /// Media join: joinMediaVideoFormatHint
  ///
  /// In it, this message translates to:
  /// **'Con file video o misti puoi scegliere MP4, MKV, MOV, AVI, WMV, MPEG/MPG, FLV, 3GP o TS. Predefinito: MP4.'**
  String get joinMediaVideoFormatHint;

  /// Media join: joinMediaCancelConfirmTitle
  ///
  /// In it, this message translates to:
  /// **'Annullare l’unione?'**
  String get joinMediaCancelConfirmTitle;

  /// Media join: joinMediaCancelConfirmMessage
  ///
  /// In it, this message translates to:
  /// **'Sei sicuro di voler annullare? Il processo FFmpeg in corso verrà interrotto.'**
  String get joinMediaCancelConfirmMessage;

  /// Media join: joinMediaKeepWorking
  ///
  /// In it, this message translates to:
  /// **'Continua'**
  String get joinMediaKeepWorking;

  /// Media join: joinMediaConfirmCancel
  ///
  /// In it, this message translates to:
  /// **'Annulla unione'**
  String get joinMediaConfirmCancel;

  /// Media join: joinMediaCancelling
  ///
  /// In it, this message translates to:
  /// **'Annullamento…'**
  String get joinMediaCancelling;

  /// No description provided for @selectDocuments.
  ///
  /// In it, this message translates to:
  /// **'Seleziona documenti'**
  String get selectDocuments;

  /// No description provided for @deleteSelectedDocumentsConfirmation.
  ///
  /// In it, this message translates to:
  /// **'Vuoi eliminare definitivamente i documenti selezionati?'**
  String get deleteSelectedDocumentsConfirmation;

  /// Number of documents removed from the Sonarpad library.
  ///
  /// In it, this message translates to:
  /// **'Documenti eliminati: {count}.'**
  String documentsRemovedCount(int count);

  /// Live stream player status: streamReconnecting
  ///
  /// In it, this message translates to:
  /// **'Tentativo di riconnessione…'**
  String get streamReconnecting;

  /// Live stream player status: streamPlaybackRetryMessage
  ///
  /// In it, this message translates to:
  /// **'Il canale non si è avviato. Premi Riprova per aggiornare il collegamento.'**
  String get streamPlaybackRetryMessage;

  /// No description provided for @settingsMediaSpeedControl.
  ///
  /// In it, this message translates to:
  /// **'Attiva il controllo della velocità dei file media'**
  String get settingsMediaSpeedControl;

  /// No description provided for @settingsMediaSpeedControlHint.
  ///
  /// In it, this message translates to:
  /// **'Mostra il controllo della velocità per Sonartube, podcast e altri contenuti registrati. Le dirette sono escluse.'**
  String get settingsMediaSpeedControlHint;

  /// No description provided for @settingsPreferRaiAudioDescription.
  ///
  /// In it, this message translates to:
  /// **'Preferisci l\'audiodescrizione quando disponibile'**
  String get settingsPreferRaiAudioDescription;

  /// No description provided for @settingsPreferRaiAudioDescriptionHint.
  ///
  /// In it, this message translates to:
  /// **'Nei canali Rai usa automaticamente la traccia audiodescritta se presente. Disattiva questa opzione per preferire l\'audio italiano normale.'**
  String get settingsPreferRaiAudioDescriptionHint;

  /// No description provided for @mediaPlaybackSpeed.
  ///
  /// In it, this message translates to:
  /// **'Velocità di riproduzione'**
  String get mediaPlaybackSpeed;

  /// No description provided for @mediaPlaybackSpeedNormal.
  ///
  /// In it, this message translates to:
  /// **'Normale'**
  String get mediaPlaybackSpeedNormal;

  /// No description provided for @mediaPlaybackSpeedUnavailable.
  ///
  /// In it, this message translates to:
  /// **'Questa velocità non è supportata per il contenuto. È stata ripristinata la velocità precedente.'**
  String get mediaPlaybackSpeedUnavailable;

  /// No description provided for @mediaPlaybackSpeedRecoveryFailed.
  ///
  /// In it, this message translates to:
  /// **'Non è stato possibile ripristinare la velocità. Riapri il contenuto per riprovare.'**
  String get mediaPlaybackSpeedRecoveryFailed;

  /// No description provided for @mediaPlaybackSpeedChanged.
  ///
  /// In it, this message translates to:
  /// **'Velocità di riproduzione: {speed}'**
  String mediaPlaybackSpeedChanged(String speed);

  /// Route service message migrated from _invalidAddress.
  ///
  /// In it, this message translates to:
  /// **'Indirizzo non valido'**
  String get routeServiceInvalidAddress;

  /// Route service message migrated from _networkGeocodeError.
  ///
  /// In it, this message translates to:
  /// **'Errore di rete geocode: HTTP {statusCode}'**
  String routeServiceGeocodingNetworkError(int statusCode);

  /// Route service message migrated from _networkRouteError.
  ///
  /// In it, this message translates to:
  /// **'Errore di rete route: HTTP {statusCode}'**
  String routeServiceNetworkError(int statusCode);

  /// Route service message migrated from _serverGenericError.
  ///
  /// In it, this message translates to:
  /// **'Errore dal server'**
  String get routeServiceServerError;

  /// Route service message migrated from _routeCalculationServerError.
  ///
  /// In it, this message translates to:
  /// **'Errore di calcolo percorso dal server'**
  String get routeServiceCalculationError;

  /// Route service message migrated from _unauthorizedError.
  ///
  /// In it, this message translates to:
  /// **'Client non autorizzato. Aggiorna Sonarpad o verifica la configurazione dell\'app.'**
  String get routeServiceUnauthorized;

  /// Route address lookup failure.
  ///
  /// In it, this message translates to:
  /// **'Indirizzo di partenza non trovato'**
  String get routeServiceStartNotFound;

  /// Route address lookup failure.
  ///
  /// In it, this message translates to:
  /// **'Indirizzo di arrivo non trovato'**
  String get routeServiceDestinationNotFound;

  /// Romanian language label shared by language pickers.
  ///
  /// In it, this message translates to:
  /// **'Romena'**
  String get radioLanguageRo;

  /// Romania country label for radio pickers.
  ///
  /// In it, this message translates to:
  /// **'Romania'**
  String get radioCountryOptionRo;

  /// SonarTube service failure message migrated to ARB.
  ///
  /// In it, this message translates to:
  /// **'Errore SonarTube'**
  String get sonarTubeServiceError;

  /// SonarTube service failure message migrated to ARB.
  ///
  /// In it, this message translates to:
  /// **'Risposta SonarTube non valida.'**
  String get sonarTubeServiceInvalidResponse;

  /// SonarTube service failure message migrated to ARB.
  ///
  /// In it, this message translates to:
  /// **'Errore API InnerTube.'**
  String get sonarTubeServiceInnerTubeError;

  /// SonarTube service failure message migrated to ARB.
  ///
  /// In it, this message translates to:
  /// **'Risposta InnerTube non valida.'**
  String get sonarTubeServiceInvalidInnerTubeResponse;

  /// SonarTube service failure message migrated to ARB.
  ///
  /// In it, this message translates to:
  /// **'Nessun flusso riproducibile disponibile.'**
  String get sonarTubeServiceNoStream;

  /// SonarTube service failure message migrated to ARB.
  ///
  /// In it, this message translates to:
  /// **'È possibile risolvere soltanto un video.'**
  String get sonarTubeServiceOnlyVideo;

  /// SonarTube service failure message migrated to ARB.
  ///
  /// In it, this message translates to:
  /// **'Un video non è una raccolta SonarTube.'**
  String get sonarTubeServiceNotCollection;

  /// Relative day label for publication timestamps in lists.
  ///
  /// In it, this message translates to:
  /// **'oggi'**
  String get listTimestampToday;

  /// Relative day label for publication timestamps in lists.
  ///
  /// In it, this message translates to:
  /// **'ieri'**
  String get listTimestampYesterday;

  /// Relative day label for publication timestamps in lists.
  ///
  /// In it, this message translates to:
  /// **'l\'altro ieri'**
  String get listTimestampDayBeforeYesterday;

  /// Relative day label for publication timestamps in lists.
  ///
  /// In it, this message translates to:
  /// **'domani'**
  String get listTimestampTomorrow;

  /// Relative day label for publication timestamps in lists.
  ///
  /// In it, this message translates to:
  /// **'dopodomani'**
  String get listTimestampDayAfterTomorrow;

  /// Fallback article title when the imported source has no usable title.
  ///
  /// In it, this message translates to:
  /// **'Titolo non trovato'**
  String get articleTitleNotFound;

  /// Fallback article title when the imported source has no usable title.
  ///
  /// In it, this message translates to:
  /// **'Titolo sconosciuto'**
  String get articleUnknownTitle;

  /// Prefix before the author name in imported article text.
  ///
  /// In it, this message translates to:
  /// **'Di'**
  String get articleAuthorPrefix;

  /// Title and menu command for editing an audio description project.
  ///
  /// In it, this message translates to:
  /// **'Modifica progetto audiodescrizione'**
  String get audioDescriptionProjectEditorTitle;

  /// Audio description project editor text for the legacy open label or status.
  ///
  /// In it, this message translates to:
  /// **'Apri progetto audiodescrizione'**
  String get audioDescriptionProjectOpen;

  /// Audio description project editor text for the legacy project label or status.
  ///
  /// In it, this message translates to:
  /// **'Progetto'**
  String get audioDescriptionProjectLabel;

  /// Audio description project editor text for the legacy chooseSource label or status.
  ///
  /// In it, this message translates to:
  /// **'Scegli video originale'**
  String get audioDescriptionProjectChooseSource;

  /// Audio description project editor text for the legacy source label or status.
  ///
  /// In it, this message translates to:
  /// **'Video originale'**
  String get audioDescriptionProjectSource;

  /// Audio description project editor text for the legacy description label or status.
  ///
  /// In it, this message translates to:
  /// **'Descrizione'**
  String get audioDescriptionProjectDescription;

  /// Audio description project editor text for the legacy text label or status.
  ///
  /// In it, this message translates to:
  /// **'Testo della descrizione'**
  String get audioDescriptionProjectDescriptionText;

  /// Audio description project editor text for the legacy preview label or status.
  ///
  /// In it, this message translates to:
  /// **'Riproduci descrizione'**
  String get audioDescriptionProjectPreviewDescription;

  /// Audio description project editor text for the legacy apply label or status.
  ///
  /// In it, this message translates to:
  /// **'Applica modifica'**
  String get audioDescriptionProjectApplyText;

  /// Audio description project editor text for the legacy delete label or status.
  ///
  /// In it, this message translates to:
  /// **'Elimina descrizione'**
  String get audioDescriptionProjectDeleteDescription;

  /// Audio description project editor text for the legacy deleteConfirm label or status.
  ///
  /// In it, this message translates to:
  /// **'Eliminare la descrizione selezionata dal progetto?'**
  String get audioDescriptionProjectDeleteConfirmation;

  /// Audio description project editor text for the legacy deleteLast label or status.
  ///
  /// In it, this message translates to:
  /// **'Non è possibile eliminare l’unica descrizione del progetto.'**
  String get audioDescriptionProjectCannotDeleteLast;

  /// Audio description project editor text for the legacy changeVoice label or status.
  ///
  /// In it, this message translates to:
  /// **'Applica voce al progetto'**
  String get audioDescriptionProjectApplyVoice;

  /// Audio description project editor text for the legacy engine label or status.
  ///
  /// In it, this message translates to:
  /// **'Motore di lettura'**
  String get audioDescriptionProjectReadingEngine;

  /// Audio description project editor text for the legacy edge label or status.
  ///
  /// In it, this message translates to:
  /// **'Voce Microsoft Edge'**
  String get audioDescriptionProjectEdgeVoice;

  /// Audio description project editor text for the legacy system label or status.
  ///
  /// In it, this message translates to:
  /// **'Voce di sistema / VoiceOver / Android'**
  String get audioDescriptionProjectSystemVoice;

  /// Audio description project editor text for the legacy language label or status.
  ///
  /// In it, this message translates to:
  /// **'Lingua della voce'**
  String get audioDescriptionProjectVoiceLanguage;

  /// Audio description project editor text for the legacy voice label or status.
  ///
  /// In it, this message translates to:
  /// **'Voce'**
  String get audioDescriptionProjectVoice;

  /// Audio description project editor text for the legacy reexport label or status.
  ///
  /// In it, this message translates to:
  /// **'Esporta nuovamente MP3'**
  String get audioDescriptionProjectReexportMp3;

  /// Audio description project editor text for the legacy srt label or status.
  ///
  /// In it, this message translates to:
  /// **'Esporta come SRT'**
  String get audioDescriptionProjectExportSrt;

  /// Audio description project editor text for the legacy vtt label or status.
  ///
  /// In it, this message translates to:
  /// **'Esporta come VTT'**
  String get audioDescriptionProjectExportVtt;

  /// Audio description project editor text for the legacy normal label or status.
  ///
  /// In it, this message translates to:
  /// **'normale con ducking'**
  String get audioDescriptionProjectNormalWithDucking;

  /// Audio description project editor text for the legacy extended label or status.
  ///
  /// In it, this message translates to:
  /// **'pausa estesa'**
  String get audioDescriptionProjectExtendedPause;

  /// Audio description project editor text for the legacy ready label or status.
  ///
  /// In it, this message translates to:
  /// **'Progetto pronto.'**
  String get audioDescriptionProjectReady;

  /// Audio description project editor text for the legacy applied label or status.
  ///
  /// In it, this message translates to:
  /// **'Descrizione verificata e salvata nel progetto.'**
  String get audioDescriptionProjectDescriptionApplied;

  /// Audio description project editor text for the legacy deleted label or status.
  ///
  /// In it, this message translates to:
  /// **'Descrizione eliminata e progetto salvato.'**
  String get audioDescriptionProjectDescriptionDeleted;

  /// Audio description project editor text for the legacy voiceChanged label or status.
  ///
  /// In it, this message translates to:
  /// **'Voce cambiata e tutte le descrizioni sono state verificate.'**
  String get audioDescriptionProjectVoiceChanged;

  /// Duration validation error after synthesizing a description. actual and available are seconds already formatted to two decimal places by the caller; the previous project text remains unchanged.
  ///
  /// In it, this message translates to:
  /// **'La descrizione sintetizzata dura {actual} secondi, ma sono disponibili solo {available} secondi. Il testo precedente non è stato modificato.'**
  String audioDescriptionProjectDescriptionTooLong(
    String actual,
    String available,
  );

  /// Audio description project editor text for the legacy sourceMissing label or status.
  ///
  /// In it, this message translates to:
  /// **'Il video originale non è disponibile. Sceglilo prima di riesportare l’MP3.'**
  String get audioDescriptionProjectSourceMissing;

  /// Audio description project editor text for the legacy invalidProject label or status.
  ///
  /// In it, this message translates to:
  /// **'Il file selezionato non è un progetto audiodescrizione Sonarpad valido.'**
  String get audioDescriptionProjectInvalid;

  /// Audio description project editor text for the legacy unsaved label or status.
  ///
  /// In it, this message translates to:
  /// **'Applica prima la modifica corrente, poi riesporta l’MP3.'**
  String get audioDescriptionProjectUnsavedText;

  /// Audio description project editor text for the legacy working label or status.
  ///
  /// In it, this message translates to:
  /// **'Elaborazione progetto…'**
  String get audioDescriptionProjectWorking;

  /// Audio description project editor text for the legacy completed label or status.
  ///
  /// In it, this message translates to:
  /// **'Progetto esportato.'**
  String get audioDescriptionProjectExported;

  /// Audio description project editor text for the legacy selectFirst label or status.
  ///
  /// In it, this message translates to:
  /// **'Apri prima un progetto.'**
  String get audioDescriptionProjectSelectFirst;

  /// Audio description project editor text for the legacy selectDescription label or status.
  ///
  /// In it, this message translates to:
  /// **'Seleziona una descrizione.'**
  String get audioDescriptionProjectSelectDescription;

  /// Selected description timing summary. source is its scene position; start and end are MP3 positions; duration is synthesized voice length. Times are seconds already formatted to two decimal places; mode is a localized playback mode label.
  ///
  /// In it, this message translates to:
  /// **'Scena {source} s; MP3 {start}-{end} s; voce {duration} s; {mode}'**
  String audioDescriptionProjectDescriptionDetails(
    String source,
    String start,
    String end,
    String duration,
    String mode,
  );

  /// Audio description project editor text for the legacy share label or status.
  ///
  /// In it, this message translates to:
  /// **'Condividi'**
  String get audioDescriptionProjectShare;

  /// Audio description project editor text for the legacy saveDocuments label or status.
  ///
  /// In it, this message translates to:
  /// **'Salva in Documenti Sonarpad'**
  String get audioDescriptionProjectSaveDocuments;

  /// Audio description project editor text for the legacy saved label or status.
  ///
  /// In it, this message translates to:
  /// **'File salvati in Documenti Sonarpad.'**
  String get audioDescriptionProjectSavedDocuments;

  /// Audio description project editor text for the legacy cancel label or status.
  ///
  /// In it, this message translates to:
  /// **'Annulla'**
  String get audioDescriptionProjectCancel;

  /// Source-picker action to choose a video from the Files app.
  ///
  /// In it, this message translates to:
  /// **'Scegli video da File'**
  String get audioDescriptionProjectChooseFromFiles;

  /// Source-picker action to import a video from the Photos app.
  ///
  /// In it, this message translates to:
  /// **'Importa video da Foto'**
  String get audioDescriptionProjectImportFromPhotos;

  /// World-news category label for built-in feeds.
  ///
  /// In it, this message translates to:
  /// **'Mondo'**
  String get newsCategoryWorld;

  /// Business-news category label for built-in feeds.
  ///
  /// In it, this message translates to:
  /// **'Economia'**
  String get newsCategoryBusiness;

  /// Technology-news category label for built-in feeds.
  ///
  /// In it, this message translates to:
  /// **'Tecnologia'**
  String get newsCategoryTechnology;

  /// Entertainment-news category label for built-in feeds.
  ///
  /// In it, this message translates to:
  /// **'Intrattenimento'**
  String get newsCategoryEntertainment;

  /// Sports-news category label for built-in feeds.
  ///
  /// In it, this message translates to:
  /// **'Sport'**
  String get newsCategorySports;

  /// Health-news category label for built-in feeds.
  ///
  /// In it, this message translates to:
  /// **'Salute'**
  String get newsCategoryHealth;

  /// Message shown when the news article requires a subscription.
  ///
  /// In it, this message translates to:
  /// **'Questo articolo è riservato agli abbonati.'**
  String get newsArticleSubscribersOnly;

  /// HTTP failure returned by a Wikipedia search request.
  ///
  /// In it, this message translates to:
  /// **'Errore Wikipedia: {statusCode}'**
  String wikipediaSearchHttpError(int statusCode);

  /// HTTP failure returned by a Wikipedia article import request.
  ///
  /// In it, this message translates to:
  /// **'Errore importazione Wikipedia: {statusCode}'**
  String wikipediaImportHttpError(int statusCode);

  /// HTTP failure returned by a Gutenberg catalog search.
  ///
  /// In it, this message translates to:
  /// **'Errore Gutenberg {statusCode}'**
  String gutenbergSearchHttpError(int statusCode);

  /// HTTP failure while downloading a Gutenberg text file.
  ///
  /// In it, this message translates to:
  /// **'Errore download {statusCode}'**
  String gutenbergDownloadHttpError(int statusCode);

  /// HTTP failure while downloading a Gutenberg EPUB file.
  ///
  /// In it, this message translates to:
  /// **'Errore download EPUB {statusCode}'**
  String gutenbergEpubDownloadHttpError(int statusCode);

  /// Error shown when a Gutenberg download has no valid book identifier.
  ///
  /// In it, this message translates to:
  /// **'ID Gutenberg non valido.'**
  String get gutenbergInvalidBookId;

  /// Error shown when a Gutenberg download times out.
  ///
  /// In it, this message translates to:
  /// **'Download Gutenberg troppo lento. Riprova tra poco o scegli un altro formato.'**
  String get gutenbergDownloadTimeout;

  /// Error shown when a Gutenberg ZIP archive has no readable text.
  ///
  /// In it, this message translates to:
  /// **'Archivio ZIP Gutenberg senza file di testo leggibile.'**
  String get gutenbergUnreadableArchive;

  /// Fallback label for a Gutenberg book with no title.
  ///
  /// In it, this message translates to:
  /// **'Senza titolo'**
  String get gutenbergUntitledBook;

  /// Fallback label for a Gutenberg book with no author.
  ///
  /// In it, this message translates to:
  /// **'Autore sconosciuto'**
  String get gutenbergUnknownAuthor;

  /// Display name for the podcast category selector without a genre filter.
  ///
  /// In it, this message translates to:
  /// **'Tutte le categorie'**
  String get podcastCategoryAll;

  /// Display name for podcast genre 1301 (Arts). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Arti'**
  String get podcastCategoryArts;

  /// Display name for podcast genre 1321 (Business). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Affari'**
  String get podcastCategoryBusiness;

  /// Display name for podcast genre 1303 (Comedy). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Commedia'**
  String get podcastCategoryComedy;

  /// Display name for podcast genre 1304 (Education). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Istruzione'**
  String get podcastCategoryEducation;

  /// Display name for podcast genre 1483 (Fiction). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Narrativa'**
  String get podcastCategoryFiction;

  /// Display name for podcast genre 1511 (Government). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Governo'**
  String get podcastCategoryGovernment;

  /// Display name for podcast genre 1512 (Health & Fitness). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Salute e fitness'**
  String get podcastCategoryHealthAndFitness;

  /// Display name for podcast genre 1487 (History). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Storia'**
  String get podcastCategoryHistory;

  /// Display name for podcast genre 1305 (Kids & Family). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Bambini e famiglia'**
  String get podcastCategoryKidsAndFamily;

  /// Display name for podcast genre 1502 (Leisure). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Tempo libero'**
  String get podcastCategoryLeisure;

  /// Display name for podcast genre 1310 (Music). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Musica'**
  String get podcastCategoryMusic;

  /// Display name for podcast genre 1489 (News). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Notizie'**
  String get podcastCategoryNews;

  /// Display name for podcast genre 1314 (Religion & Spirituality). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Religione e spiritualità'**
  String get podcastCategoryReligionAndSpirituality;

  /// Display name for podcast genre 1533 (Science). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Scienza'**
  String get podcastCategoryScience;

  /// Display name for podcast genre 1324 (Society & Culture). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Società e cultura'**
  String get podcastCategorySocietyAndCulture;

  /// Display name for podcast genre 1545 (Sports). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Sport'**
  String get podcastCategorySports;

  /// Display name for podcast genre 1318 (Technology). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Tecnologia'**
  String get podcastCategoryTechnology;

  /// Display name for podcast genre 1488 (True Crime). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'True crime'**
  String get podcastCategoryTrueCrime;

  /// Display name for podcast genre 1309 (TV & Film). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'TV e film'**
  String get podcastCategoryTvAndFilm;

  /// Display name for podcast genre 1482 (Books). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Libri'**
  String get podcastCategoryBooks;

  /// Display name for podcast genre 1402 (Design). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Design'**
  String get podcastCategoryDesign;

  /// Display name for podcast genre 1459 (Fashion & Beauty). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Moda e bellezza'**
  String get podcastCategoryFashionAndBeauty;

  /// Display name for podcast genre 1306 (Food). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Cibo'**
  String get podcastCategoryFood;

  /// Display name for podcast genre 1405 (Performing Arts). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Arti performative'**
  String get podcastCategoryPerformingArts;

  /// Display name for podcast genre 1406 (Visual Arts). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Arti visive'**
  String get podcastCategoryVisualArts;

  /// Display name for podcast genre 1410 (Careers). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Carriere'**
  String get podcastCategoryCareers;

  /// Display name for podcast genre 1493 (Entrepreneurship). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Imprenditoria'**
  String get podcastCategoryEntrepreneurship;

  /// Display name for podcast genre 1412 (Investing). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Investimenti'**
  String get podcastCategoryInvesting;

  /// Display name for podcast genre 1491 (Management). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Management'**
  String get podcastCategoryManagement;

  /// Display name for podcast genre 1492 (Marketing). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Marketing'**
  String get podcastCategoryMarketing;

  /// Display name for podcast genre 1494 (Non-Profit). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Non profit'**
  String get podcastCategoryNonProfit;

  /// Display name for podcast genre 1496 (Comedy Interviews). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Interviste comiche'**
  String get podcastCategoryComedyInterviews;

  /// Display name for podcast genre 1495 (Improv). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Improvvisazione'**
  String get podcastCategoryImprov;

  /// Display name for podcast genre 1497 (Stand-Up). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Stand-up'**
  String get podcastCategoryStandUp;

  /// Display name for podcast genre 1501 (Courses). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Corsi'**
  String get podcastCategoryCourses;

  /// Display name for podcast genre 1499 (How To). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Come fare'**
  String get podcastCategoryHowTo;

  /// Display name for podcast genre 1498 (Language Learning). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Apprendimento lingue'**
  String get podcastCategoryLanguageLearning;

  /// Display name for podcast genre 1500 (Self-Improvement). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Crescita personale'**
  String get podcastCategorySelfImprovement;

  /// Display name for podcast genre 1486 (Comedy Fiction). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Narrativa comica'**
  String get podcastCategoryComedyFiction;

  /// Display name for podcast genre 1484 (Drama). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Dramma'**
  String get podcastCategoryDrama;

  /// Display name for podcast genre 1485 (Science Fiction). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Fantascienza'**
  String get podcastCategoryScienceFiction;

  /// Display name for podcast genre 1513 (Alternative Health). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Salute alternativa'**
  String get podcastCategoryAlternativeHealth;

  /// Display name for podcast genre 1514 (Fitness). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Fitness'**
  String get podcastCategoryFitness;

  /// Display name for podcast genre 1518 (Medicine). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Medicina'**
  String get podcastCategoryMedicine;

  /// Display name for podcast genre 1517 (Mental Health). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Salute mentale'**
  String get podcastCategoryMentalHealth;

  /// Display name for podcast genre 1515 (Nutrition). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Nutrizione'**
  String get podcastCategoryNutrition;

  /// Display name for podcast genre 1516 (Sexuality). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Sessualità'**
  String get podcastCategorySexuality;

  /// Display name for podcast genre 1519 (Education for Kids). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Educazione per bambini'**
  String get podcastCategoryEducationForKids;

  /// Display name for podcast genre 1521 (Parenting). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Genitorialità'**
  String get podcastCategoryParenting;

  /// Display name for podcast genre 1522 (Pets & Animals). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Animali domestici'**
  String get podcastCategoryPetsAndAnimals;

  /// Display name for podcast genre 1520 (Stories for Kids). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Storie per bambini'**
  String get podcastCategoryStoriesForKids;

  /// Display name for podcast genre 1510 (Animation & Manga). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Animazione e manga'**
  String get podcastCategoryAnimationAndManga;

  /// Display name for podcast genre 1503 (Automotive). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Automobili'**
  String get podcastCategoryAutomotive;

  /// Display name for podcast genre 1504 (Aviation). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Aviazione'**
  String get podcastCategoryAviation;

  /// Display name for podcast genre 1506 (Crafts). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Artigianato'**
  String get podcastCategoryCrafts;

  /// Display name for podcast genre 1507 (Games). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Giochi'**
  String get podcastCategoryGames;

  /// Display name for podcast genre 1505 (Hobbies). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Hobby'**
  String get podcastCategoryHobbies;

  /// Display name for podcast genre 1508 (Home & Garden). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Casa e giardino'**
  String get podcastCategoryHomeAndGarden;

  /// Display name for podcast genre 1509 (Video Games). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Videogiochi'**
  String get podcastCategoryVideoGames;

  /// Display name for podcast genre 1523 (Music Commentary). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Commenti musicali'**
  String get podcastCategoryMusicCommentary;

  /// Display name for podcast genre 1524 (Music History). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Storia della musica'**
  String get podcastCategoryMusicHistory;

  /// Display name for podcast genre 1525 (Music Interviews). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Interviste musicali'**
  String get podcastCategoryMusicInterviews;

  /// Display name for podcast genre 1490 (Business News). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Notizie di economia'**
  String get podcastCategoryBusinessNews;

  /// Display name for podcast genre 1526 (Daily News). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Notizie quotidiane'**
  String get podcastCategoryDailyNews;

  /// Display name for podcast genre 1531 (Entertainment News). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Notizie di spettacolo'**
  String get podcastCategoryEntertainmentNews;

  /// Display name for podcast genre 1530 (News Commentary). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Commenti alle notizie'**
  String get podcastCategoryNewsCommentary;

  /// Display name for podcast genre 1527 (Politics). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Politica'**
  String get podcastCategoryPolitics;

  /// Display name for podcast genre 1529 (Sports News). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Notizie sportive'**
  String get podcastCategorySportsNews;

  /// Display name for podcast genre 1528 (Tech News). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Notizie tecnologiche'**
  String get podcastCategoryTechNews;

  /// Display name for podcast genre 1438 (Buddhism). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Buddismo'**
  String get podcastCategoryBuddhism;

  /// Display name for podcast genre 1439 (Christianity). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Cristianesimo'**
  String get podcastCategoryChristianity;

  /// Display name for podcast genre 1463 (Hinduism). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Induismo'**
  String get podcastCategoryHinduism;

  /// Display name for podcast genre 1440 (Islam). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Islam'**
  String get podcastCategoryIslam;

  /// Display name for podcast genre 1441 (Judaism). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Ebraismo'**
  String get podcastCategoryJudaism;

  /// Display name for podcast genre 1532 (Religion). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Religione'**
  String get podcastCategoryReligion;

  /// Display name for podcast genre 1444 (Spirituality). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Spiritualità'**
  String get podcastCategorySpirituality;

  /// Display name for podcast genre 1538 (Astronomy). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Astronomia'**
  String get podcastCategoryAstronomy;

  /// Display name for podcast genre 1539 (Chemistry). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Chimica'**
  String get podcastCategoryChemistry;

  /// Display name for podcast genre 1540 (Earth Sciences). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Scienze della terra'**
  String get podcastCategoryEarthSciences;

  /// Display name for podcast genre 1541 (Life Sciences). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Scienze della vita'**
  String get podcastCategoryLifeSciences;

  /// Display name for podcast genre 1536 (Mathematics). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Matematica'**
  String get podcastCategoryMathematics;

  /// Display name for podcast genre 1534 (Natural Sciences). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Scienze naturali'**
  String get podcastCategoryNaturalSciences;

  /// Display name for podcast genre 1537 (Nature). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Natura'**
  String get podcastCategoryNature;

  /// Display name for podcast genre 1542 (Physics). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Fisica'**
  String get podcastCategoryPhysics;

  /// Display name for podcast genre 1535 (Social Sciences). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Scienze sociali'**
  String get podcastCategorySocialSciences;

  /// Display name for podcast genre 1543 (Documentary). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Documentari'**
  String get podcastCategoryDocumentary;

  /// Display name for podcast genre 1302 (Personal Journals). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Diari personali'**
  String get podcastCategoryPersonalJournals;

  /// Display name for podcast genre 1443 (Philosophy). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Filosofia'**
  String get podcastCategoryPhilosophy;

  /// Display name for podcast genre 1320 (Places & Travel). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Luoghi e viaggi'**
  String get podcastCategoryPlacesAndTravel;

  /// Display name for podcast genre 1544 (Relationships). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Relazioni'**
  String get podcastCategoryRelationships;

  /// Display name for podcast genre 1549 (Baseball). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Baseball'**
  String get podcastCategoryBaseball;

  /// Display name for podcast genre 1548 (Basketball). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Pallacanestro'**
  String get podcastCategoryBasketball;

  /// Display name for podcast genre 1554 (Cricket). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Cricket'**
  String get podcastCategoryCricket;

  /// Display name for podcast genre 1560 (Fantasy Sports). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Fantasy sport'**
  String get podcastCategoryFantasySports;

  /// Display name for podcast genre 1547 (Football). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Football americano'**
  String get podcastCategoryFootball;

  /// Display name for podcast genre 1553 (Golf). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Golf'**
  String get podcastCategoryGolf;

  /// Display name for podcast genre 1550 (Hockey). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Hockey'**
  String get podcastCategoryHockey;

  /// Display name for podcast genre 1552 (Rugby). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Rugby'**
  String get podcastCategoryRugby;

  /// Display name for podcast genre 1551 (Running). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Corsa'**
  String get podcastCategoryRunning;

  /// Display name for podcast genre 1546 (Soccer). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Calcio'**
  String get podcastCategorySoccer;

  /// Display name for podcast genre 1558 (Swimming). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Nuoto'**
  String get podcastCategorySwimming;

  /// Display name for podcast genre 1556 (Tennis). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Tennis'**
  String get podcastCategoryTennis;

  /// Display name for podcast genre 1557 (Volleyball). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Pallavolo'**
  String get podcastCategoryVolleyball;

  /// Display name for podcast genre 1559 (Wilderness). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Natura selvaggia'**
  String get podcastCategoryWilderness;

  /// Display name for podcast genre 1555 (Wrestling). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Lotta'**
  String get podcastCategoryWrestling;

  /// Display name for podcast genre 1562 (After Shows). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Dopo show'**
  String get podcastCategoryAfterShows;

  /// Display name for podcast genre 1564 (Film History). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Storia del cinema'**
  String get podcastCategoryFilmHistory;

  /// Display name for podcast genre 1565 (Film Interviews). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Interviste sul cinema'**
  String get podcastCategoryFilmInterviews;

  /// Display name for podcast genre 1563 (Film Reviews). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Recensioni di film'**
  String get podcastCategoryFilmReviews;

  /// Display name for podcast genre 1561 (TV Reviews). The genre ID is stable and is not translated.
  ///
  /// In it, this message translates to:
  /// **'Recensioni TV'**
  String get podcastCategoryTvReviews;

  /// Weather condition for WMO code 0. Czech retains the previous Italian fallback; Portuguese and Chinese regional variants retain their previous shared labels.
  ///
  /// In it, this message translates to:
  /// **'Sereno'**
  String get weatherConditionClearSky;

  /// Weather condition for WMO code 1. Czech retains the previous Italian fallback; Portuguese and Chinese regional variants retain their previous shared labels.
  ///
  /// In it, this message translates to:
  /// **'Prevalentemente sereno'**
  String get weatherConditionMainlyClear;

  /// Weather condition for WMO code 2. Czech retains the previous Italian fallback; Portuguese and Chinese regional variants retain their previous shared labels.
  ///
  /// In it, this message translates to:
  /// **'Parzialmente nuvoloso'**
  String get weatherConditionPartlyCloudy;

  /// Weather condition for WMO code 3. Czech retains the previous Italian fallback; Portuguese and Chinese regional variants retain their previous shared labels.
  ///
  /// In it, this message translates to:
  /// **'Coperto'**
  String get weatherConditionOvercast;

  /// Weather condition for WMO code 45. Czech retains the previous Italian fallback; Portuguese and Chinese regional variants retain their previous shared labels.
  ///
  /// In it, this message translates to:
  /// **'Nebbia'**
  String get weatherConditionFog;

  /// Weather condition for WMO code 48. Czech retains the previous Italian fallback; Portuguese and Chinese regional variants retain their previous shared labels.
  ///
  /// In it, this message translates to:
  /// **'Nebbia con brina'**
  String get weatherConditionRimeFog;

  /// Weather condition for WMO code 51. Czech retains the previous Italian fallback; Portuguese and Chinese regional variants retain their previous shared labels.
  ///
  /// In it, this message translates to:
  /// **'Pioviggine leggera'**
  String get weatherConditionLightDrizzle;

  /// Weather condition for WMO code 53. Czech retains the previous Italian fallback; Portuguese and Chinese regional variants retain their previous shared labels.
  ///
  /// In it, this message translates to:
  /// **'Pioviggine moderata'**
  String get weatherConditionModerateDrizzle;

  /// Weather condition for WMO code 55. Czech retains the previous Italian fallback; Portuguese and Chinese regional variants retain their previous shared labels.
  ///
  /// In it, this message translates to:
  /// **'Pioviggine intensa'**
  String get weatherConditionDenseDrizzle;

  /// Weather condition for WMO code 56. Czech retains the previous Italian fallback; Portuguese and Chinese regional variants retain their previous shared labels.
  ///
  /// In it, this message translates to:
  /// **'Pioviggine gelata leggera'**
  String get weatherConditionLightFreezingDrizzle;

  /// Weather condition for WMO code 57. Czech retains the previous Italian fallback; Portuguese and Chinese regional variants retain their previous shared labels.
  ///
  /// In it, this message translates to:
  /// **'Pioviggine gelata intensa'**
  String get weatherConditionDenseFreezingDrizzle;

  /// Weather condition for WMO code 61. Czech retains the previous Italian fallback; Portuguese and Chinese regional variants retain their previous shared labels.
  ///
  /// In it, this message translates to:
  /// **'Pioggia leggera'**
  String get weatherConditionLightRain;

  /// Weather condition for WMO code 63. Czech retains the previous Italian fallback; Portuguese and Chinese regional variants retain their previous shared labels.
  ///
  /// In it, this message translates to:
  /// **'Pioggia moderata'**
  String get weatherConditionModerateRain;

  /// Weather condition for WMO code 65. Czech retains the previous Italian fallback; Portuguese and Chinese regional variants retain their previous shared labels.
  ///
  /// In it, this message translates to:
  /// **'Pioggia intensa'**
  String get weatherConditionHeavyRain;

  /// Weather condition for WMO code 66. Czech retains the previous Italian fallback; Portuguese and Chinese regional variants retain their previous shared labels.
  ///
  /// In it, this message translates to:
  /// **'Pioggia gelata leggera'**
  String get weatherConditionLightFreezingRain;

  /// Weather condition for WMO code 67. Czech retains the previous Italian fallback; Portuguese and Chinese regional variants retain their previous shared labels.
  ///
  /// In it, this message translates to:
  /// **'Pioggia gelata intensa'**
  String get weatherConditionHeavyFreezingRain;

  /// Weather condition for WMO code 71. Czech retains the previous Italian fallback; Portuguese and Chinese regional variants retain their previous shared labels.
  ///
  /// In it, this message translates to:
  /// **'Neve leggera'**
  String get weatherConditionLightSnowfall;

  /// Weather condition for WMO code 73. Czech retains the previous Italian fallback; Portuguese and Chinese regional variants retain their previous shared labels.
  ///
  /// In it, this message translates to:
  /// **'Neve moderata'**
  String get weatherConditionModerateSnowfall;

  /// Weather condition for WMO code 75. Czech retains the previous Italian fallback; Portuguese and Chinese regional variants retain their previous shared labels.
  ///
  /// In it, this message translates to:
  /// **'Neve intensa'**
  String get weatherConditionHeavySnowfall;

  /// Weather condition for WMO code 77. Czech retains the previous Italian fallback; Portuguese and Chinese regional variants retain their previous shared labels.
  ///
  /// In it, this message translates to:
  /// **'Granelli di neve'**
  String get weatherConditionSnowGrains;

  /// Weather condition for WMO code 80. Czech retains the previous Italian fallback; Portuguese and Chinese regional variants retain their previous shared labels.
  ///
  /// In it, this message translates to:
  /// **'Rovesci leggeri'**
  String get weatherConditionLightRainShowers;

  /// Weather condition for WMO code 81. Czech retains the previous Italian fallback; Portuguese and Chinese regional variants retain their previous shared labels.
  ///
  /// In it, this message translates to:
  /// **'Rovesci moderati'**
  String get weatherConditionModerateRainShowers;

  /// Weather condition for WMO code 82. Czech retains the previous Italian fallback; Portuguese and Chinese regional variants retain their previous shared labels.
  ///
  /// In it, this message translates to:
  /// **'Rovesci violenti'**
  String get weatherConditionViolentRainShowers;

  /// Weather condition for WMO code 85. Czech retains the previous Italian fallback; Portuguese and Chinese regional variants retain their previous shared labels.
  ///
  /// In it, this message translates to:
  /// **'Rovesci di neve leggeri'**
  String get weatherConditionLightSnowShowers;

  /// Weather condition for WMO code 86. Czech retains the previous Italian fallback; Portuguese and Chinese regional variants retain their previous shared labels.
  ///
  /// In it, this message translates to:
  /// **'Rovesci di neve intensi'**
  String get weatherConditionHeavySnowShowers;

  /// Weather condition for WMO code 95. Czech retains the previous Italian fallback; Portuguese and Chinese regional variants retain their previous shared labels.
  ///
  /// In it, this message translates to:
  /// **'Temporale'**
  String get weatherConditionThunderstorm;

  /// Weather condition for WMO code 96. Czech retains the previous Italian fallback; Portuguese and Chinese regional variants retain their previous shared labels.
  ///
  /// In it, this message translates to:
  /// **'Temporale con grandine leggera'**
  String get weatherConditionThunderstormLightHail;

  /// Weather condition for WMO code 99. Czech retains the previous Italian fallback; Portuguese and Chinese regional variants retain their previous shared labels.
  ///
  /// In it, this message translates to:
  /// **'Temporale con grandine intensa'**
  String get weatherConditionThunderstormHeavyHail;

  /// Label migrated from _importFromFilesLabel to ARB for all app languages.
  ///
  /// In it, this message translates to:
  /// **'Importa da File'**
  String get documentsImportFromFiles;

  /// Label migrated from _openUrlLabel to ARB for all app languages.
  ///
  /// In it, this message translates to:
  /// **'Apri URL'**
  String get sonarTubeOpenUrl;

  /// Label migrated from _urlPromptLabel to ARB for all app languages.
  ///
  /// In it, this message translates to:
  /// **'Incolla l’URL di un video YouTube'**
  String get sonarTubeUrlPrompt;

  /// SonarMusic label for all, migrated from the existing language table.
  ///
  /// In it, this message translates to:
  /// **'Tutto'**
  String get sonarMusicAll;

  /// SonarMusic label for song, migrated from the existing language table.
  ///
  /// In it, this message translates to:
  /// **'Brani'**
  String get sonarMusicSong;

  /// SonarMusic label for video, migrated from the existing language table.
  ///
  /// In it, this message translates to:
  /// **'Video musicali'**
  String get sonarMusicVideo;

  /// SonarMusic label for album, migrated from the existing language table.
  ///
  /// In it, this message translates to:
  /// **'Album'**
  String get sonarMusicAlbum;

  /// No description provided for @sonarMusicAllAlbums.
  ///
  /// In it, this message translates to:
  /// **'Tutti gli album'**
  String get sonarMusicAllAlbums;

  /// SonarMusic label for artist, migrated from the existing language table.
  ///
  /// In it, this message translates to:
  /// **'Artisti'**
  String get sonarMusicArtist;

  /// SonarMusic label for playlist, migrated from the existing language table.
  ///
  /// In it, this message translates to:
  /// **'Playlist'**
  String get sonarMusicPlaylist;

  /// SonarMusic label for favorites, migrated from the existing language table.
  ///
  /// In it, this message translates to:
  /// **'Preferiti'**
  String get sonarMusicFavorites;

  /// SonarMusic label for recent, migrated from the existing language table.
  ///
  /// In it, this message translates to:
  /// **'Ascoltati di recente'**
  String get sonarMusicRecent;

  /// SonarMusic label for open, migrated from the existing language table.
  ///
  /// In it, this message translates to:
  /// **'Apri URL'**
  String get sonarMusicOpen;

  /// SonarMusic label for load, migrated from the existing language table.
  ///
  /// In it, this message translates to:
  /// **'Carica altri risultati'**
  String get sonarMusicLoad;

  /// SonarMusic label for artist_open, migrated from the existing language table.
  ///
  /// In it, this message translates to:
  /// **'Vai all’artista'**
  String get sonarMusicArtistOpen;

  /// SonarMusic label for album_open, migrated from the existing language table.
  ///
  /// In it, this message translates to:
  /// **'Vai all’album'**
  String get sonarMusicAlbumOpen;

  /// SonarMusic label for play_all, migrated from the existing language table.
  ///
  /// In it, this message translates to:
  /// **'Riproduci tutto'**
  String get sonarMusicPlayAll;

  /// SonarMusic label for share, migrated from the existing language table.
  ///
  /// In it, this message translates to:
  /// **'Condividi'**
  String get sonarMusicShare;

  /// SonarMusic label for add, migrated from the existing language table.
  ///
  /// In it, this message translates to:
  /// **'Aggiungi ai preferiti'**
  String get sonarMusicAdd;

  /// SonarMusic label for remove, migrated from the existing language table.
  ///
  /// In it, this message translates to:
  /// **'Rimuovi dai preferiti'**
  String get sonarMusicRemove;

  /// SonarMusic label for empty, migrated from the existing language table.
  ///
  /// In it, this message translates to:
  /// **'Nessun risultato'**
  String get sonarMusicEmpty;

  /// SonarMusic label for invalid, migrated from the existing language table.
  ///
  /// In it, this message translates to:
  /// **'Impossibile aprire questo elemento'**
  String get sonarMusicInvalid;

  /// SonarMusic label for description, migrated from the existing language table.
  ///
  /// In it, this message translates to:
  /// **'Descrizione'**
  String get sonarMusicDescription;

  /// SonarMusic label for shuffle, migrated from the existing language table.
  ///
  /// In it, this message translates to:
  /// **'Riproduzione casuale'**
  String get sonarMusicShuffle;

  /// SonarMusic label for save, migrated from the existing language table.
  ///
  /// In it, this message translates to:
  /// **'Salva media'**
  String get sonarMusicSave;

  /// SonarMusic label for suggest, migrated from the existing language table.
  ///
  /// In it, this message translates to:
  /// **'Suggerimenti'**
  String get sonarMusicSuggest;

  /// SonarMusic label for search_hint, migrated from the existing language table.
  ///
  /// In it, this message translates to:
  /// **'Titolo, artista o album'**
  String get sonarMusicSearchHint;

  /// Fallback title for missing LibriVox or PoetryDB metadata. Original supplied titles must be retained.
  ///
  /// In it, this message translates to:
  /// **'Senza titolo'**
  String get catalogUntitled;

  /// Fallback author for missing LibriVox or PoetryDB metadata. Original supplied author names must be retained.
  ///
  /// In it, this message translates to:
  /// **'Autore sconosciuto'**
  String get catalogUnknownAuthor;

  /// Fallback title for a LibriVox section whose title is absent; a section number may be added by the screen.
  ///
  /// In it, this message translates to:
  /// **'Capitolo'**
  String get librivoxChapterFallback;

  /// Fallback title for a saved Internet Archive audio track whose title is absent.
  ///
  /// In it, this message translates to:
  /// **'Audio'**
  String get internetArchiveAudioFallback;

  /// LibriVox HTTP failure, localized in the app language while preserving its HTTP status.
  ///
  /// In it, this message translates to:
  /// **'Errore LibriVox {statusCode}'**
  String librivoxHttpError(int statusCode);

  /// A requested LibriVox audiobook is absent, including HTTP 404 or an empty book response.
  ///
  /// In it, this message translates to:
  /// **'Audiolibro non trovato.'**
  String get librivoxBookNotFound;

  /// Internet Archive HTTP failure, localized in the app language while preserving its HTTP status.
  ///
  /// In it, this message translates to:
  /// **'Internet Archive {statusCode}'**
  String internetArchiveHttpError(int statusCode);

  /// PoetryDB HTTP failure, localized in the app language while preserving its HTTP status.
  ///
  /// In it, this message translates to:
  /// **'Errore PoetryDB {statusCode}'**
  String poetryDbHttpError(int statusCode);

  /// Title and accessible status while a chosen cloud file is copied into the app.
  ///
  /// In it, this message translates to:
  /// **'Caricamento del file in corso'**
  String get cloudFilePickerLoading;

  /// Progress message while the document provider prepares a selected cloud file.
  ///
  /// In it, this message translates to:
  /// **'Preparazione del file dal cloud…'**
  String get cloudFilePickerPreparing;

  /// Progress message when the cloud file total byte size is not yet known.
  ///
  /// In it, this message translates to:
  /// **'Caricamento in corso…'**
  String get cloudFilePickerUnknownSize;

  /// Progress message while a requested cloud file import cancellation is being completed.
  ///
  /// In it, this message translates to:
  /// **'Annullamento in corso…'**
  String get cloudFilePickerCancelling;

  /// Android audio notification channel display name; keep the existing channel identifier and audio behavior.
  ///
  /// In it, this message translates to:
  /// **'Riproduzione audio'**
  String get audioPlaybackNotificationChannelName;

  /// Name for a new exported document only when its source display name sanitizes to an empty string; do not rename existing documents.
  ///
  /// In it, this message translates to:
  /// **'Documento'**
  String get documentExportFallbackName;

  /// Descriptive suffix appended to a newly exported audiobook filename; keep user-supplied title unchanged.
  ///
  /// In it, this message translates to:
  /// **'audiolibro'**
  String get documentExportAudiobookSuffix;

  /// Label for 32-bit floating-point PCM audio in the WAV bit-depth selector; does not change the codec or saved choice.
  ///
  /// In it, this message translates to:
  /// **'32 bit a virgola mobile'**
  String get convertMediaWavFloat32;

  /// No description provided for @cloudFilePickerCopying.
  ///
  /// In it, this message translates to:
  /// **'Copia del file in Sonarpad'**
  String get cloudFilePickerCopying;

  /// Localized text for audioDescriptionNonverbalVocals.
  ///
  /// In it, this message translates to:
  /// **'Consenti descrizioni su suoni vocali non verbali'**
  String get audioDescriptionNonverbalVocals;

  /// No description provided for @importVideoFromGallery.
  ///
  /// In it, this message translates to:
  /// **'Scegli dalla galleria'**
  String get importVideoFromGallery;

  /// No description provided for @sharedVideoOpen.
  ///
  /// In it, this message translates to:
  /// **'Apri video'**
  String get sharedVideoOpen;

  /// No description provided for @videoTypeUnavailable.
  ///
  /// In it, this message translates to:
  /// **'Non è possibile aprire questo tipo di video.'**
  String get videoTypeUnavailable;

  /// No description provided for @developerReportEmailOptional.
  ///
  /// In it, this message translates to:
  /// **'Email (facoltativa, per essere ricontattati)'**
  String get developerReportEmailOptional;

  /// No description provided for @developerReportEmailInvalid.
  ///
  /// In it, this message translates to:
  /// **'Inserisci un indirizzo email valido oppure lascia il campo vuoto.'**
  String get developerReportEmailInvalid;

  /// No description provided for @convertMediaDestination.
  ///
  /// In it, this message translates to:
  /// **'Destinazione dei file convertiti'**
  String get convertMediaDestination;

  /// No description provided for @exportAskEveryTime.
  ///
  /// In it, this message translates to:
  /// **'Chiedi ogni volta'**
  String get exportAskEveryTime;

  /// No description provided for @selectAudioTrack.
  ///
  /// In it, this message translates to:
  /// **'Seleziona traccia audio'**
  String get selectAudioTrack;

  /// No description provided for @radioSearchSongWithSonarMusic.
  ///
  /// In it, this message translates to:
  /// **'Cerca il brano con SonarMusic'**
  String get radioSearchSongWithSonarMusic;

  /// No description provided for @radioRecognizeSong.
  ///
  /// In it, this message translates to:
  /// **'Riconosci brano'**
  String get radioRecognizeSong;

  /// No description provided for @radioSongListening.
  ///
  /// In it, this message translates to:
  /// **'Riconoscimento in corso…'**
  String get radioSongListening;

  /// No description provided for @radioSongNoMatch.
  ///
  /// In it, this message translates to:
  /// **'Brano non riconosciuto.'**
  String get radioSongNoMatch;

  /// No description provided for @radioSongFailed.
  ///
  /// In it, this message translates to:
  /// **'Impossibile riconoscere il brano. Riprova.'**
  String get radioSongFailed;

  /// No description provided for @castToDevice.
  ///
  /// In it, this message translates to:
  /// **'Trasmetti a un dispositivo'**
  String get castToDevice;

  /// No description provided for @castAirPlay.
  ///
  /// In it, this message translates to:
  /// **'Scegli un dispositivo AirPlay'**
  String get castAirPlay;

  /// No description provided for @castFormatRejected.
  ///
  /// In it, this message translates to:
  /// **'Il dispositivo non supporta questo formato.'**
  String get castFormatRejected;

  /// No description provided for @castNoDevices.
  ///
  /// In it, this message translates to:
  /// **'Nessun dispositivo trovato. Verifica la connessione alla stessa rete Wi-Fi e riprova.'**
  String get castNoDevices;

  /// No description provided for @castFailure.
  ///
  /// In it, this message translates to:
  /// **'Trasmissione non riuscita o connessione interrotta. Puoi riprendere su questo dispositivo.'**
  String get castFailure;

  /// No description provided for @castResumeHere.
  ///
  /// In it, this message translates to:
  /// **'Riprendi su questo dispositivo'**
  String get castResumeHere;

  /// No description provided for @settingsShowCast.
  ///
  /// In it, this message translates to:
  /// **'Mostra «Trasmetti a un dispositivo» nei player compatibili'**
  String get settingsShowCast;

  /// No description provided for @castStop.
  ///
  /// In it, this message translates to:
  /// **'Interrompi trasmissione'**
  String get castStop;

  /// No description provided for @settingsHideCalendarSaints.
  ///
  /// In it, this message translates to:
  /// **'Nascondi i santi nel calendario'**
  String get settingsHideCalendarSaints;

  /// No description provided for @markdownFormat.
  ///
  /// In it, this message translates to:
  /// **'Markdown (.md)'**
  String get markdownFormat;

  /// No description provided for @htmlFormat.
  ///
  /// In it, this message translates to:
  /// **'HTML (.html)'**
  String get htmlFormat;

  /// No description provided for @recordingNotAdvancing.
  ///
  /// In it, this message translates to:
  /// **'La registrazione non sta acquisendo nuovi dati. Controlla la connessione e riavviala se necessario.'**
  String get recordingNotAdvancing;

  /// YouTube channel courses section
  ///
  /// In it, this message translates to:
  /// **'Corsi'**
  String get sonarTubeChannelCourses;

  /// YouTube channel podcasts section
  ///
  /// In it, this message translates to:
  /// **'Podcast'**
  String get sonarTubeChannelPodcasts;

  /// No description provided for @favoriteVideosLatest.
  ///
  /// In it, this message translates to:
  /// **'Ultimi video'**
  String get favoriteVideosLatest;

  /// No description provided for @favoriteVideosTitle.
  ///
  /// In it, this message translates to:
  /// **'Ultimi video dai preferiti'**
  String get favoriteVideosTitle;

  /// No description provided for @favoriteVideosPartial.
  ///
  /// In it, this message translates to:
  /// **'Non è stato possibile caricare alcuni canali. Sono mostrati i video degli altri canali.'**
  String get favoriteVideosPartial;

  /// No description provided for @favoritesSortAlphabetically.
  ///
  /// In it, this message translates to:
  /// **'Ordina alfabeticamente'**
  String get favoritesSortAlphabetically;

  /// No description provided for @saveMediaContent.
  ///
  /// In it, this message translates to:
  /// **'Salva contenuto'**
  String get saveMediaContent;

  /// No description provided for @saveMp4WithAudiodescription.
  ///
  /// In it, this message translates to:
  /// **'MP4 con audiodescrizione'**
  String get saveMp4WithAudiodescription;

  /// No description provided for @audioDescriptionProjectSegment.
  ///
  /// In it, this message translates to:
  /// **'Segmento da rianalizzare'**
  String get audioDescriptionProjectSegment;

  /// No description provided for @audioDescriptionProjectReanalyze.
  ///
  /// In it, this message translates to:
  /// **'Rianalizza segmento'**
  String get audioDescriptionProjectReanalyze;

  /// No description provided for @audioDescriptionProjectReanalyzeConfirm.
  ///
  /// In it, this message translates to:
  /// **'Rianalizzare il segmento selezionato? I testi aggiornati sostituiranno quelli corrispondenti, mantenendo i tempi salvati. Saranno aggiunte nuove descrizioni solo negli spazi disponibili. Il file audiodescritto andrà riesportato.'**
  String get audioDescriptionProjectReanalyzeConfirm;

  /// No description provided for @convertMediaDocumentAudiobookHint.
  ///
  /// In it, this message translates to:
  /// **'Per trasformare un documento in audiolibro, vai in Documenti → Importa da File. Dopo averlo importato, scegli Esporta documento → Audiolibro MP3 (.mp3).'**
  String get convertMediaDocumentAudiobookHint;

  /// Segment number and start/end timestamps in the audio description project selector.
  ///
  /// In it, this message translates to:
  /// **'{index}: {start} – {end}'**
  String audioDescriptionProjectEditorSegmentOption(
    int index,
    String start,
    String end,
  );

  /// No description provided for @raiPlayMediaUnavailable.
  ///
  /// In it, this message translates to:
  /// **'RaiPlay non ha restituito un indirizzo riproducibile dopo più tentativi. Il contenuto potrebbe essere temporaneamente non disponibile. Riprova più tardi.'**
  String get raiPlayMediaUnavailable;

  /// No description provided for @concertsTicketOneLogin.
  ///
  /// In it, this message translates to:
  /// **'Accedi con il tuo account TicketOne'**
  String get concertsTicketOneLogin;

  /// No description provided for @concertsTicketOneRegister.
  ///
  /// In it, this message translates to:
  /// **'Registra un nuovo account TicketOne'**
  String get concertsTicketOneRegister;

  /// No description provided for @savePdfWithoutPassword.
  ///
  /// In it, this message translates to:
  /// **'Salva PDF senza password'**
  String get savePdfWithoutPassword;

  /// No description provided for @pdfUnprotectedCopyDescription.
  ///
  /// In it, this message translates to:
  /// **'Salva una copia del PDF senza password, mantenendo impaginazione e contenuti. Il PDF originale rimane invariato.'**
  String get pdfUnprotectedCopyDescription;

  /// No description provided for @onlineDictionaryTitle.
  ///
  /// In it, this message translates to:
  /// **'Dizionario online'**
  String get onlineDictionaryTitle;

  /// No description provided for @onlineDictionaryWord.
  ///
  /// In it, this message translates to:
  /// **'Parola:'**
  String get onlineDictionaryWord;

  /// No description provided for @onlineDictionaryLanguage.
  ///
  /// In it, this message translates to:
  /// **'Lingua dizionario:'**
  String get onlineDictionaryLanguage;

  /// No description provided for @onlineDictionaryDefinitions.
  ///
  /// In it, this message translates to:
  /// **'Definizioni'**
  String get onlineDictionaryDefinitions;

  /// No description provided for @onlineDictionarySynonyms.
  ///
  /// In it, this message translates to:
  /// **'Sinonimi'**
  String get onlineDictionarySynonyms;

  /// No description provided for @onlineDictionaryNotFound.
  ///
  /// In it, this message translates to:
  /// **'Parola non trovata.'**
  String get onlineDictionaryNotFound;

  /// No description provided for @onlineDictionaryLimited.
  ///
  /// In it, this message translates to:
  /// **'Risultato troppo lungo, raffina la ricerca.'**
  String get onlineDictionaryLimited;

  /// No description provided for @onlineDictionaryTranslation.
  ///
  /// In it, this message translates to:
  /// **'Lingua traduzione dizionario:'**
  String get onlineDictionaryTranslation;

  /// No description provided for @onlineDictionaryNone.
  ///
  /// In it, this message translates to:
  /// **'Nessuna'**
  String get onlineDictionaryNone;

  /// No description provided for @onlineDictionaryEntryTitle.
  ///
  /// In it, this message translates to:
  /// **'{word} — {language}'**
  String onlineDictionaryEntryTitle(String word, String language);

  /// No description provided for @onlineDictionaryDefinition.
  ///
  /// In it, this message translates to:
  /// **'{number}. {text}'**
  String onlineDictionaryDefinition(int number, String text);

  /// No description provided for @onlineDictionarySource.
  ///
  /// In it, this message translates to:
  /// **'Wiktionary — CC BY-SA 4.0\n{url}'**
  String onlineDictionarySource(String url);

  /// No description provided for @podcastRecorderTitle.
  ///
  /// In it, this message translates to:
  /// **'Registra podcast'**
  String get podcastRecorderTitle;

  /// No description provided for @podcastRecorderHint.
  ///
  /// In it, this message translates to:
  /// **'Registra solo il microfono. La base musicale facoltativa viene aggiunta al termine. I volumi si applicano a tutta la registrazione. Usa le cuffie per non registrare VoiceOver dagli altoparlanti. Con l’opzione background attiva puoi cambiare app o bloccare lo schermo; altrimenti la registrazione va in pausa. Lo stereo dipende dal microfono e dal dispositivo.'**
  String get podcastRecorderHint;

  /// No description provided for @podcastRecorderMicVolume.
  ///
  /// In it, this message translates to:
  /// **'Volume microfono'**
  String get podcastRecorderMicVolume;

  /// No description provided for @podcastRecorderMusicVolume.
  ///
  /// In it, this message translates to:
  /// **'Volume base musicale'**
  String get podcastRecorderMusicVolume;

  /// No description provided for @podcastRecorderListenToMusic.
  ///
  /// In it, this message translates to:
  /// **'Ascolta la base musicale durante la registrazione. Usa le cuffie per evitare che il microfono registri anche la base musicale.'**
  String get podcastRecorderListenToMusic;

  /// No description provided for @podcastRecorderChooseMusic.
  ///
  /// In it, this message translates to:
  /// **'Scegli base musicale (facoltativa)'**
  String get podcastRecorderChooseMusic;

  /// No description provided for @podcastRecorderRemoveMusic.
  ///
  /// In it, this message translates to:
  /// **'Rimuovi base musicale'**
  String get podcastRecorderRemoveMusic;

  /// No description provided for @podcastRecorderReady.
  ///
  /// In it, this message translates to:
  /// **'Registrazione pronta. Regola i volumi, ascolta e salva.'**
  String get podcastRecorderReady;

  /// No description provided for @podcastRecorderRecovered.
  ///
  /// In it, this message translates to:
  /// **'Registrazione precedente recuperata. Puoi ascoltarla e salvarla.'**
  String get podcastRecorderRecovered;

  /// No description provided for @podcastRecorderPermission.
  ///
  /// In it, this message translates to:
  /// **'Consenti l’accesso al microfono nelle impostazioni del dispositivo per registrare.'**
  String get podcastRecorderPermission;

  /// No description provided for @podcastRecorderLeave.
  ///
  /// In it, this message translates to:
  /// **'Vuoi uscire? La registrazione verrà fermata e conservata per la prossima apertura.'**
  String get podcastRecorderLeave;

  /// No description provided for @podcastRecorderDiscard.
  ///
  /// In it, this message translates to:
  /// **'Vuoi eliminare questa registrazione? La copia eventualmente già salvata in Documenti resta disponibile.'**
  String get podcastRecorderDiscard;

  /// No description provided for @podcastRecorderChooseIntro.
  ///
  /// In it, this message translates to:
  /// **'Scegli sigla iniziale (facoltativa)'**
  String get podcastRecorderChooseIntro;

  /// No description provided for @podcastRecorderChooseOutro.
  ///
  /// In it, this message translates to:
  /// **'Scegli sigla finale (facoltativa)'**
  String get podcastRecorderChooseOutro;

  /// No description provided for @podcastRecorderRemoveIntro.
  ///
  /// In it, this message translates to:
  /// **'Rimuovi sigla iniziale'**
  String get podcastRecorderRemoveIntro;

  /// No description provided for @podcastRecorderRemoveOutro.
  ///
  /// In it, this message translates to:
  /// **'Rimuovi sigla finale'**
  String get podcastRecorderRemoveOutro;

  /// Localized name of the Dutch language in menus.
  ///
  /// In it, this message translates to:
  /// **'Olandese'**
  String get dutch;

  /// News article Google translation: newsTranslateToInterface
  ///
  /// In it, this message translates to:
  /// **'Traduci in italiano'**
  String get newsTranslateToInterface;

  /// No description provided for @newsTranslationCompleted.
  ///
  /// In it, this message translates to:
  /// **'Traduzione completata'**
  String get newsTranslationCompleted;

  /// News article Google translation: newsTranslating
  ///
  /// In it, this message translates to:
  /// **'Traduzione in corso'**
  String get newsTranslating;

  /// News article Google translation: newsShowOriginal
  ///
  /// In it, this message translates to:
  /// **'Mostra articolo originale'**
  String get newsShowOriginal;

  /// News article Google translation: newsTranslationFailed
  ///
  /// In it, this message translates to:
  /// **'Traduzione non riuscita. Riprova: l’articolo originale è ancora disponibile.'**
  String get newsTranslationFailed;

  /// Notice that an article translation is incomplete after an error.
  ///
  /// In it, this message translates to:
  /// **'Traduzione parziale: si è verificato un errore. Sono mostrate soltanto le parti già tradotte. Puoi tornare all’articolo originale.'**
  String get newsTranslationPartial;

  /// Document translation: translateDocument
  ///
  /// In it, this message translates to:
  /// **'Traduci documento'**
  String get translateDocument;

  /// Document translation: translationTargetLanguage
  ///
  /// In it, this message translates to:
  /// **'Lingua di destinazione'**
  String get translationTargetLanguage;

  /// Document translation: startTranslation
  ///
  /// In it, this message translates to:
  /// **'Avvia traduzione'**
  String get startTranslation;

  /// Document translation: documentTranslatedSuffix
  ///
  /// In it, this message translates to:
  /// **'tradotto'**
  String get documentTranslatedSuffix;

  /// Document translation: documentTranslationPartial
  ///
  /// In it, this message translates to:
  /// **'Traduzione parziale: un errore ha interrotto la traduzione. Il nuovo documento contiene le parti già tradotte. L’originale è rimasto intatto.'**
  String get documentTranslationPartial;

  /// Document translation: documentTranslationTextOnly
  ///
  /// In it, this message translates to:
  /// **'La traduzione sarà salvata in un nuovo documento di testo (.txt), senza conservare l’impaginazione originale.'**
  String get documentTranslationTextOnly;

  /// Standalone translator: translatorTitle
  ///
  /// In it, this message translates to:
  /// **'Traduttore'**
  String get translatorTitle;

  /// Standalone translator: translationSourceLanguage
  ///
  /// In it, this message translates to:
  /// **'Lingua di partenza'**
  String get translationSourceLanguage;

  /// Standalone translator: translationDetectLanguage
  ///
  /// In it, this message translates to:
  /// **'Rileva automaticamente'**
  String get translationDetectLanguage;

  /// Standalone translator: translationInputText
  ///
  /// In it, this message translates to:
  /// **'Testo da tradurre'**
  String get translationInputText;

  /// Standalone translator: translationChooseFile
  ///
  /// In it, this message translates to:
  /// **'Scegli file'**
  String get translationChooseFile;

  /// Standalone translator: translationResult
  ///
  /// In it, this message translates to:
  /// **'Risultato della traduzione'**
  String get translationResult;

  /// Standalone translator: translationTranslatedText
  ///
  /// In it, this message translates to:
  /// **'Testo tradotto'**
  String get translationTranslatedText;

  /// Standalone translator: translationOriginalText
  ///
  /// In it, this message translates to:
  /// **'Testo originale'**
  String get translationOriginalText;

  /// Standalone translator: translationSave
  ///
  /// In it, this message translates to:
  /// **'Salva traduzione'**
  String get translationSave;

  /// Pick a text document from the Sonarpad library.
  ///
  /// In it, this message translates to:
  /// **'Documenti · Sonarpad'**
  String get translationLibraryDocuments;

  /// No description provided for @sonarTubeChooseTranscriptLanguage.
  ///
  /// In it, this message translates to:
  /// **'Scegli la lingua di trascrizione'**
  String get sonarTubeChooseTranscriptLanguage;

  /// No description provided for @sonarTubeAutomaticCaptions.
  ///
  /// In it, this message translates to:
  /// **'Sottotitoli generati automaticamente'**
  String get sonarTubeAutomaticCaptions;

  /// No description provided for @mediaCutterSaveScope.
  ///
  /// In it, this message translates to:
  /// **'Cosa salvare'**
  String get mediaCutterSaveScope;

  /// No description provided for @mediaCutterSaveAll.
  ///
  /// In it, this message translates to:
  /// **'Salva tutto il file'**
  String get mediaCutterSaveAll;

  /// No description provided for @mediaCutterSaveOnlyPart.
  ///
  /// In it, this message translates to:
  /// **'Salva solo la parte {part}'**
  String mediaCutterSaveOnlyPart(int part);

  /// No description provided for @mediaCutterExportVideo.
  ///
  /// In it, this message translates to:
  /// **'Esporta audio come video'**
  String get mediaCutterExportVideo;

  /// No description provided for @mediaCutterAudioOnly.
  ///
  /// In it, this message translates to:
  /// **'Solo audio'**
  String get mediaCutterAudioOnly;

  /// No description provided for @mediaCutterBlackVideo.
  ///
  /// In it, this message translates to:
  /// **'Video con immagine nera'**
  String get mediaCutterBlackVideo;

  /// No description provided for @mediaCutterImageVideo.
  ///
  /// In it, this message translates to:
  /// **'Video con immagine scelta'**
  String get mediaCutterImageVideo;

  /// No description provided for @mediaCutterChooseImage.
  ///
  /// In it, this message translates to:
  /// **'Scegli immagine'**
  String get mediaCutterChooseImage;

  /// No description provided for @mediaCutterGoToTime.
  ///
  /// In it, this message translates to:
  /// **'Vai al tempo…'**
  String get mediaCutterGoToTime;

  /// No description provided for @mediaCutterTimeHint.
  ///
  /// In it, this message translates to:
  /// **'Secondi, mm:ss oppure hh:mm:ss'**
  String get mediaCutterTimeHint;

  /// No description provided for @mediaCutterInvalidTime.
  ///
  /// In it, this message translates to:
  /// **'Inserisci un tempo valido entro la durata del file.'**
  String get mediaCutterInvalidTime;

  /// No description provided for @mediaCutterClearMarkers.
  ///
  /// In it, this message translates to:
  /// **'Azzera marcatori'**
  String get mediaCutterClearMarkers;

  /// No description provided for @mediaCutterMarkersCleared.
  ///
  /// In it, this message translates to:
  /// **'Marcatori azzerati. I tagli applicati sono conservati.'**
  String get mediaCutterMarkersCleared;

  /// No description provided for @mediaCutterInsertMedia.
  ///
  /// In it, this message translates to:
  /// **'Inserisci un altro file…'**
  String get mediaCutterInsertMedia;

  /// No description provided for @mediaCutterInsertBefore.
  ///
  /// In it, this message translates to:
  /// **'Inserisci prima di…'**
  String get mediaCutterInsertBefore;

  /// No description provided for @mediaCutterAtEnd.
  ///
  /// In it, this message translates to:
  /// **'Alla fine'**
  String get mediaCutterAtEnd;

  /// No description provided for @mediaCutterMediaInserted.
  ///
  /// In it, this message translates to:
  /// **'File inserito. I tagli e gli effetti esistenti sono conservati.'**
  String get mediaCutterMediaInserted;

  /// No description provided for @cloudSyncTitle.
  ///
  /// In it, this message translates to:
  /// **'Sincronizzazione cloud'**
  String get cloudSyncTitle;

  /// No description provided for @cloudSyncDescription.
  ///
  /// In it, this message translates to:
  /// **'Sincronizza radio, notizie, TV, podcast e SonarTube. I file e le password restano sul dispositivo.'**
  String get cloudSyncDescription;

  /// No description provided for @cloudSyncCreate.
  ///
  /// In it, this message translates to:
  /// **'Inizia da questo dispositivo'**
  String get cloudSyncCreate;

  /// No description provided for @cloudSyncJoin.
  ///
  /// In it, this message translates to:
  /// **'Collega con un codice'**
  String get cloudSyncJoin;

  /// No description provided for @cloudSyncCode.
  ///
  /// In it, this message translates to:
  /// **'Codice di collegamento'**
  String get cloudSyncCode;

  /// No description provided for @cloudSyncNow.
  ///
  /// In it, this message translates to:
  /// **'Sincronizza ora'**
  String get cloudSyncNow;

  /// No description provided for @cloudSyncInvite.
  ///
  /// In it, this message translates to:
  /// **'Collega un altro dispositivo'**
  String get cloudSyncInvite;

  /// No description provided for @cloudSyncCodeHelp.
  ///
  /// In it, this message translates to:
  /// **'Sull’altro dispositivo apri Sincronizzazione cloud, scegli Ho già un codice e inserisci questo codice. È monouso e vale 10 minuti.'**
  String get cloudSyncCodeHelp;

  /// No description provided for @cloudSyncDisconnect.
  ///
  /// In it, this message translates to:
  /// **'Scollega questo dispositivo'**
  String get cloudSyncDisconnect;

  /// No description provided for @cloudSyncDisconnectConfirm.
  ///
  /// In it, this message translates to:
  /// **'Scollegare questo dispositivo? I preferiti rimangono disponibili qui.'**
  String get cloudSyncDisconnectConfirm;

  /// No description provided for @cloudSyncReady.
  ///
  /// In it, this message translates to:
  /// **'Dispositivo collegato'**
  String get cloudSyncReady;

  /// No description provided for @cloudSyncDone.
  ///
  /// In it, this message translates to:
  /// **'Sincronizzazione completata'**
  String get cloudSyncDone;

  /// No description provided for @cloudSyncLocalSaveFailed.
  ///
  /// In it, this message translates to:
  /// **'SonarPad non è riuscito a completare il salvataggio dei dati di sincronizzazione su questo dispositivo. Riprova.'**
  String get cloudSyncLocalSaveFailed;

  /// No description provided for @cloudSyncFailed.
  ///
  /// In it, this message translates to:
  /// **'Sincronizzazione non riuscita. I dati locali sono conservati. Controlla la connessione e riprova. Se il dispositivo è stato revocato, scollegalo e collegalo di nuovo.'**
  String get cloudSyncFailed;

  /// No description provided for @cloudSyncBadCode.
  ///
  /// In it, this message translates to:
  /// **'Codice non valido o scaduto. Generane uno nuovo sull’altro dispositivo.'**
  String get cloudSyncBadCode;

  /// No description provided for @cloudSyncCollections.
  ///
  /// In it, this message translates to:
  /// **'Preferiti e raccolte'**
  String get cloudSyncCollections;

  /// No description provided for @cloudSyncPreferences.
  ///
  /// In it, this message translates to:
  /// **'Preferenze dei moduli'**
  String get cloudSyncPreferences;

  /// No description provided for @sonarTubeSearchVideos.
  ///
  /// In it, this message translates to:
  /// **'Video'**
  String get sonarTubeSearchVideos;

  /// No description provided for @cloudSyncHaveCode.
  ///
  /// In it, this message translates to:
  /// **'Ho già un codice'**
  String get cloudSyncHaveCode;

  /// No description provided for @cloudSyncOptions.
  ///
  /// In it, this message translates to:
  /// **'Opzioni di sincronizzazione'**
  String get cloudSyncOptions;

  /// No description provided for @cloudSyncFirstHelp.
  ///
  /// In it, this message translates to:
  /// **'È il primo dispositivo? Scegli Inizia da questo dispositivo: riceverai un codice da inserire sugli altri. Se hai già un codice, scegli Ho già un codice.'**
  String get cloudSyncFirstHelp;

  /// No description provided for @cloudSyncConnectedHelp.
  ///
  /// In it, this message translates to:
  /// **'Scegli Sincronizza ora per aggiornare preferiti e preferenze. Per collegare un altro dispositivo, genera un codice.'**
  String get cloudSyncConnectedHelp;

  /// No description provided for @cloudSyncOptionsHelp.
  ///
  /// In it, this message translates to:
  /// **'Qui puoi scegliere cosa sincronizzare o scollegare questo dispositivo. Normalmente non serve cambiare queste opzioni.'**
  String get cloudSyncOptionsHelp;

  /// No description provided for @cloudSyncJoinHelp.
  ///
  /// In it, this message translates to:
  /// **'Inserisci il codice di 8 cifre generato sull’altro dispositivo.'**
  String get cloudSyncJoinHelp;

  /// No description provided for @cloudSyncWorking.
  ///
  /// In it, this message translates to:
  /// **'Sincronizzazione in corso…'**
  String get cloudSyncWorking;

  /// No description provided for @cloudSyncPending.
  ///
  /// In it, this message translates to:
  /// **'Modifiche in attesa di sincronizzazione.'**
  String get cloudSyncPending;

  /// No description provided for @cloudSyncUpToDate.
  ///
  /// In it, this message translates to:
  /// **'Tutto sincronizzato.'**
  String get cloudSyncUpToDate;

  /// No description provided for @cloudSyncRetrying.
  ///
  /// In it, this message translates to:
  /// **'Sincronizzazione in attesa. Riproverò automaticamente.'**
  String get cloudSyncRetrying;

  /// No description provided for @cloudSyncPaused.
  ///
  /// In it, this message translates to:
  /// **'Sincronizzazione disattivata nelle opzioni.'**
  String get cloudSyncPaused;

  /// No description provided for @cloudSyncLastUpdate.
  ///
  /// In it, this message translates to:
  /// **'Ultima sincronizzazione: {dateTime}.'**
  String cloudSyncLastUpdate(String dateTime);

  /// No description provided for @cloudSyncAutomaticHelp.
  ///
  /// In it, this message translates to:
  /// **'La sincronizzazione è automatica quando usi l’app. Puoi anche scegliere Sincronizza ora.'**
  String get cloudSyncAutomaticHelp;

  /// No description provided for @clearFavorites.
  ///
  /// In it, this message translates to:
  /// **'Svuota preferiti'**
  String get clearFavorites;

  /// No description provided for @confirmClearFavorites.
  ///
  /// In it, this message translates to:
  /// **'Sei sicuro di voler rimuovere tutti i preferiti di questa sezione?'**
  String get confirmClearFavorites;

  /// No description provided for @clearPodcastSubscriptions.
  ///
  /// In it, this message translates to:
  /// **'Rimuovi tutte le iscrizioni'**
  String get clearPodcastSubscriptions;

  /// No description provided for @confirmClearPodcastSubscriptions.
  ///
  /// In it, this message translates to:
  /// **'Sei sicuro di voler rimuovere tutte le iscrizioni ai podcast? I file scaricati non verranno eliminati.'**
  String get confirmClearPodcastSubscriptions;

  /// No description provided for @podcastRecorderChannels.
  ///
  /// In it, this message translates to:
  /// **'Canali di registrazione'**
  String get podcastRecorderChannels;

  /// No description provided for @podcastRecorderMono.
  ///
  /// In it, this message translates to:
  /// **'Mono'**
  String get podcastRecorderMono;

  /// No description provided for @podcastRecorderStereo.
  ///
  /// In it, this message translates to:
  /// **'Stereo'**
  String get podcastRecorderStereo;

  /// No description provided for @podcastRecorderBackground.
  ///
  /// In it, this message translates to:
  /// **'Continua a registrare in background'**
  String get podcastRecorderBackground;

  /// No description provided for @alphabeticalSortCompleted.
  ///
  /// In it, this message translates to:
  /// **'Ordinamento alfabetico completato.'**
  String get alphabeticalSortCompleted;

  /// No description provided for @weatherDailySituation.
  ///
  /// In it, this message translates to:
  /// **'Previsioni della giornata'**
  String get weatherDailySituation;

  /// No description provided for @podcastBookmarks.
  ///
  /// In it, this message translates to:
  /// **'Segnalibri podcast'**
  String get podcastBookmarks;

  /// No description provided for @podcastNoBookmarks.
  ///
  /// In it, this message translates to:
  /// **'Nessun segnalibro podcast.'**
  String get podcastNoBookmarks;

  /// No description provided for @audioDescriptionRepairText.
  ///
  /// In it, this message translates to:
  /// **'La descrizione a {time} dura {actual} s; lo spazio disponibile è {available} s. Vuoi accorciare il testo?'**
  String audioDescriptionRepairText(
    String time,
    String actual,
    String available,
  );

  /// No description provided for @mediaCutterAudioCutMode.
  ///
  /// In it, this message translates to:
  /// **'Modalità taglio audio'**
  String get mediaCutterAudioCutMode;

  /// No description provided for @mediaCutterAudioCutAuto.
  ///
  /// In it, this message translates to:
  /// **'Automatico: senza ricodifica quando possibile'**
  String get mediaCutterAudioCutAuto;

  /// No description provided for @mediaCutterAudioCutPrecise.
  ///
  /// In it, this message translates to:
  /// **'Taglio preciso con ricodifica'**
  String get mediaCutterAudioCutPrecise;

  /// No description provided for @recordingScheduleMissed.
  ///
  /// In it, this message translates to:
  /// **'La registrazione programmata di «{title}» non è stata completata: Sonarpad è stato riaperto dopo la fine del programma.'**
  String recordingScheduleMissed(String title);

  /// No description provided for @manageAllBookmarks.
  ///
  /// In it, this message translates to:
  /// **'Gestisci tutti i segnalibri'**
  String get manageAllBookmarks;

  /// No description provided for @noSavedBookmarks.
  ///
  /// In it, this message translates to:
  /// **'Nessun segnalibro salvato.'**
  String get noSavedBookmarks;

  /// No description provided for @deleteAllBookmarks.
  ///
  /// In it, this message translates to:
  /// **'Elimina tutti i segnalibri'**
  String get deleteAllBookmarks;

  /// No description provided for @deleteAllBookmarksConfirmation.
  ///
  /// In it, this message translates to:
  /// **'Vuoi eliminare tutti i segnalibri? I documenti e i file multimediali non saranno eliminati.'**
  String get deleteAllBookmarksConfirmation;

  /// No description provided for @splitDocument.
  ///
  /// In it, this message translates to:
  /// **'Dividi documento'**
  String get splitDocument;

  /// No description provided for @splitMethod.
  ///
  /// In it, this message translates to:
  /// **'Metodo di divisione'**
  String get splitMethod;

  /// No description provided for @splitByParts.
  ///
  /// In it, this message translates to:
  /// **'Dividi in parti'**
  String get splitByParts;

  /// No description provided for @splitByCharacters.
  ///
  /// In it, this message translates to:
  /// **'Dividi in base ai caratteri'**
  String get splitByCharacters;

  /// No description provided for @splitPartCount.
  ///
  /// In it, this message translates to:
  /// **'Numero di parti'**
  String get splitPartCount;

  /// No description provided for @splitCharacterCount.
  ///
  /// In it, this message translates to:
  /// **'Caratteri per parte'**
  String get splitCharacterCount;

  /// No description provided for @splitCustom.
  ///
  /// In it, this message translates to:
  /// **'Personalizzato'**
  String get splitCustom;

  /// No description provided for @splitRange.
  ///
  /// In it, this message translates to:
  /// **'Inserisci un numero tra 1 e {max}.'**
  String splitRange(int max);

  /// No description provided for @splitSaved.
  ///
  /// In it, this message translates to:
  /// **'Parti salvate in Documenti: {count}.'**
  String splitSaved(int count);

  /// No description provided for @splitMediaFile.
  ///
  /// In it, this message translates to:
  /// **'Dividi file media'**
  String get splitMediaFile;

  /// Title of the dialog offering the official LA7 episode browser.
  ///
  /// In it, this message translates to:
  /// **'Contenuto protetto'**
  String get la7ProtectedContentTitle;

  /// Retry the same protected episode in the in-app Safari browser.
  ///
  /// In it, this message translates to:
  /// **'Riprova in Safari'**
  String get la7RetryInSafari;

  /// Explains playback in the embedded official LA7 browser and rejection of optional cookies.
  ///
  /// In it, this message translates to:
  /// **'Vuoi riprodurre la puntata nel browser interno di Sonarpad? Se LA7 mostra il banner dei cookie, Sonarpad sceglierà «Continua senza accettare».'**
  String get la7OpenProtectedEpisodePrompt;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'cs',
    'de',
    'en',
    'es',
    'fr',
    'it',
    'nl',
    'pl',
    'pt',
    'ro',
    'tr',
    'uk',
    'zh',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'pt':
      {
        switch (locale.countryCode) {
          case 'BR':
            return AppLocalizationsPtBr();
        }
        break;
      }
    case 'zh':
      {
        switch (locale.countryCode) {
          case 'CN':
            return AppLocalizationsZhCn();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'cs':
      return AppLocalizationsCs();
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'it':
      return AppLocalizationsIt();
    case 'nl':
      return AppLocalizationsNl();
    case 'pl':
      return AppLocalizationsPl();
    case 'pt':
      return AppLocalizationsPt();
    case 'ro':
      return AppLocalizationsRo();
    case 'tr':
      return AppLocalizationsTr();
    case 'uk':
      return AppLocalizationsUk();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
