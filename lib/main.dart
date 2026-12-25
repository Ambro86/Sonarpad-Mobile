import 'services/activation_link_service.dart';
import 'services/cloud_sync_service.dart';
import 'services/global_recording_service.dart';
import 'widgets/activation_link_dialog.dart';
import 'dart:async';
import 'dart:collection';
import 'dart:io';
import 'media_build.dart';

import 'widgets/shared_video_action_dialog.dart';

import 'package:app_links/app_links.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:media_kit/media_kit.dart';
import 'package:path/path.dart' as p;
import 'package:rhttp_plus/rhttp_plus.dart' as rhttp;

import 'l10n/app_localizations.dart';
import 'l10n/app_localizations_lookup.dart';
import 'models/podcast.dart';
import 'utils/app_logger.dart';
import 'services/app_cache_service.dart';
import 'services/app_settings_service.dart';
import 'widgets/universal_accessible_view.dart';
import 'services/changelog_service.dart';
import 'services/document_library_service.dart';
import 'services/media_export_destination_service.dart';
import 'utils/status_message.dart';
import 'screens/changelog_screen.dart';
import 'screens/convert_media_screen.dart';
import 'screens/create_ai_audiodescription_screen.dart';
import 'screens/audio_description_project_editor_screen.dart';
import 'screens/media_cutter_screen.dart';
import 'screens/media_join_screen.dart';
import 'screens/documents_screen.dart';
import 'screens/document_reader_screen.dart';
import 'screens/gutenberg_screen.dart';
import 'screens/home_screen.dart';
import 'screens/info_screen.dart';
import 'screens/internet_archive_screen.dart';
import 'screens/librivox_screen.dart';
import 'screens/la7_play_screen.dart';
import 'screens/news_screen.dart';
import 'screens/cinema_screen.dart';
import 'screens/podcast_screen.dart';
import 'screens/sonartube_screen.dart';
import 'widgets/online_media_access.dart';
import 'services/recording_feature_access.dart';
import 'services/raiplay_service.dart';
import 'services/raiplay_sound_service.dart';
import 'services/tv_service.dart';
import 'screens/dailyemotion_screen.dart';
import 'screens/sonarmusic_screen.dart';
import 'screens/radio_screen.dart';
import 'screens/radio_recordings_screen.dart';
import 'screens/raiplay_screen.dart';
import 'screens/raiplaysound_screen.dart';
import 'screens/settings_screen.dart';
import 'screens/tv_screen.dart';
import 'screens/tv_recordings_screen.dart';
import 'screens/aifa_search_screen.dart';
import 'screens/wikipedia_screen.dart';
import 'screens/online_dictionary_screen.dart';
import 'screens/podcast_recorder_screen.dart';
import 'screens/treccani_screen.dart';
import 'screens/translator_screen.dart';
import 'screens/weather_screen.dart';
import 'screens/bdciechi_login_screen.dart';
import 'screens/route_screen.dart';
import 'screens/travel_screen.dart';
import 'screens/concert_search_screen.dart';
import 'screens/audiodescription_recent_screen.dart';
import 'screens/sonarpad_audiodescriptions_screen.dart';
import 'screens/orari_apertura_search_screen.dart';
import 'screens/italiaonline_screen.dart';
import 'screens/calendar_screen.dart';
import 'screens/podcast_episode_player_screen.dart';
import 'screens/poetrydb_screen.dart';
import 'screens/voice_dictionary_screen.dart';

import 'package:just_audio_background/just_audio_background.dart';
import 'package:timezone/data/latest_all.dart' as tz_data;

ThemeData sonarpadTheme() {
  const primaryBlue = Color(0xFF0072CE);
  return ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: primaryBlue,
      primary: primaryBlue,
      secondary: const Color(0xFF005A9E),
      tertiary: const Color(0xFFE6F2FF),
      surface: Colors.white,
      error: Colors.red.shade700,
    ),
    scaffoldBackgroundColor: Colors.white,
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.white,
      foregroundColor: Colors.black87,
      elevation: 0,
      scrolledUnderElevation: 0,
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(
        borderSide: BorderSide(color: Colors.grey.shade300),
      ),
      enabledBorder: OutlineInputBorder(
        borderSide: BorderSide(color: Colors.grey.shade300),
      ),
    ),
    visualDensity: VisualDensity.adaptivePlatformDensity,
  );
}

ThemeData sonarpadDarkTheme() {
  const primaryBlue = Color(0xFF64B5F6);
  final colorScheme = ColorScheme.fromSeed(
    seedColor: primaryBlue,
    brightness: Brightness.dark,
    primary: primaryBlue,
    secondary: const Color(0xFF90CAF9),
    error: Colors.redAccent,
  );
  return ThemeData(
    useMaterial3: true,
    colorScheme: colorScheme,
    scaffoldBackgroundColor: colorScheme.surface,
    appBarTheme: AppBarTheme(
      backgroundColor: colorScheme.surface,
      foregroundColor: colorScheme.onSurface,
      elevation: 0,
      scrolledUnderElevation: 0,
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: colorScheme.surfaceContainerHighest,
      border: OutlineInputBorder(
        borderSide: BorderSide(color: colorScheme.outline),
      ),
      enabledBorder: OutlineInputBorder(
        borderSide: BorderSide(color: colorScheme.outline),
      ),
    ),
    visualDensity: VisualDensity.adaptivePlatformDensity,
  );
}

ThemeMode _materialThemeMode(SonarpadThemeMode mode) => switch (mode) {
      SonarpadThemeMode.system => ThemeMode.system,
      SonarpadThemeMode.light => ThemeMode.light,
      SonarpadThemeMode.dark => ThemeMode.dark,
    };

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final startupSettings = AppSettingsService();
  final developerModeEnabled =
      await startupSettings.isDeveloperModeEnabled();
  final useFlutterRendererOnIos = developerModeEnabled &&
      await startupSettings.useFlutterAccessibleRendererOnIos();
  configureAccessibleRendererRuntime(
    useFlutterOnIos: useFlutterRendererOnIos,
  );
  if (localMediaEnabled) {
    MediaKit.ensureInitialized();
  }
  await AppLogger.cleanupVisibleDebugArtifacts();
  await AppLogger.log(
    'Sonarpad bootstrap start platform=${Platform.operatingSystem} '
    'version=${Platform.operatingSystemVersion} pid=$pid '
    'developerMode=$developerModeEnabled '
    'accessibleRenderer=$effectiveAccessibleRendererMode',
  );
  if (italianStreamingEnabled) {
    unawaited(ActivationLinkService.logContext('startup'));
  }
  await AppCacheService.cleanupAtStartup();
  tz_data.initializeTimeZones();
  await AppLogger.log('Sonarpad bootstrap timezone data initialized');
  try {
    await rhttp.Rhttp.init();
    await AppLogger.log('Sonarpad bootstrap rhttp_plus initialized');
  } catch (error) {
    debugPrint('Errore inizializzazione rhttp_plus: $error');
    await AppLogger.log('Sonarpad bootstrap rhttp_plus init failed: $error');
  }
  try {
    final startupLanguage = await startupSettings.loadAppLanguage();
    final startupL10n = lookupSupportedAppLocalizations(
      startupLanguage,
      fallbackLanguage: 'it',
    );
    await AppLogger.log('Sonarpad bootstrap just_audio_background init start');
    await JustAudioBackground.init(
      androidNotificationChannelId: 'com.ryanheise.bg_demo.channel.audio',
      androidNotificationChannelName:
          startupL10n.audioPlaybackNotificationChannelName,
      androidNotificationOngoing: true,
    );
    await AppLogger.log('Sonarpad bootstrap just_audio_background init ok');
  } catch (error) {
    await AppLogger.log(
      'Sonarpad bootstrap just_audio_background init failed: $error',
    );
    rethrow;
  }
  await AppLogger.log('Sonarpad bootstrap runApp');
  runApp(const SonarpadApp());
}

class SonarpadApp extends StatefulWidget {
  const SonarpadApp({super.key});

  static void setLocale(BuildContext context, Locale newLocale) {
    context.findAncestorStateOfType<_SonarpadAppState>()?.setLocale(newLocale);
  }

  static Locale localeForLanguageCode(String languageCode) {
    final normalized = languageCode.replaceAll('-', '_');
    if (normalized.toLowerCase() == 'pt_br') {
      return const Locale('pt', 'BR');
    }
    if (normalized.toLowerCase() == 'zh_cn') {
      return const Locale('zh', 'CN');
    }
    return Locale(normalized.split('_').first);
  }

  @override
  State<SonarpadApp> createState() => _SonarpadAppState();
}

class _SonarpadAppState extends State<SonarpadApp> with WidgetsBindingObserver {
  final _cloudSync = CloudSyncService();
  Timer? _cloudSyncTimer;
  static const _sharedMediaChannel = MethodChannel('sonarpad/shared_media');
  static const _sharedMediaEvents =
      EventChannel('sonarpad/shared_media_events');
  final _navigatorKey = GlobalKey<NavigatorState>();
  StreamSubscription<Uri>? _linkSubscription;
  StreamSubscription<dynamic>? _sharedMediaSubscription;
  final _pendingSharedUris = Queue<Uri>();
  final _seenSharedUris = <Uri>{};
  bool _handlingSharedFile = false;
  bool _sharedCopyFailed = false;
  Locale? _locale;
  SonarpadThemeMode? _themeMode;
  bool _changelogChecked = false;
  bool _startupDialogsComplete = false;
  bool _pendingRecordingAnnouncement = false;

  void _announceScheduledRecording() {
    final context = _navigatorKey.currentState?.overlay?.context;
    _pendingRecordingAnnouncement = context == null;
    if (context != null) {
      announceStatusMessage(context, AppLocalizations.of(context).radioScheduledRecordingStarted);
    }
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    if (mediaEnabled) {
      GlobalRecordingService.instance.onScheduledRecordingStarted = _announceScheduledRecording;
    }
    _startCloudSync();
    unawaited(AppLogger.log('SonarpadApp initState'));
    _initAppLinks();
    _initSharedMediaIntents();
    unawaited(_loadStartupSettings());
  }

  void _startCloudSync() {
    _cloudSyncTimer?.cancel();
    _cloudSync.wake();
    unawaited(_cloudSync.automaticTick());
    _cloudSyncTimer = Timer.periodic(const Duration(seconds: 10), (_) {
      unawaited(_cloudSync.automaticTick());
    });
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _startCloudSync();
    } else {
      _cloudSyncTimer?.cancel();
    }
  }

  Future<void> _loadStartupSettings() async {
    final restoreRecording = mediaEnabled
        ? GlobalRecordingService.instance.restoreSchedule()
        : null;
    final settings = AppSettingsService();
    final lang = await settings.loadAppLanguage();
    final themeMode = await settings.loadThemeMode();
    if (!mounted) return;
    unawaited(AppLogger.log('SonarpadApp language loaded: $lang'));
    setState(() {
      _locale = SonarpadApp.localeForLanguageCode(lang);
      _themeMode = themeMode;
    });
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (mounted && _pendingRecordingAnnouncement) _announceScheduledRecording();
      await _showChangelogIfNeeded(lang);
      final missedRecording = await restoreRecording;
      final dialogContext = _navigatorKey.currentState?.overlay?.context;
      if (missedRecording != null && dialogContext != null && dialogContext.mounted) {
        final l10n = AppLocalizations.of(dialogContext);
        await showDialog<void>(
          barrierDismissible: false,
          context: dialogContext,
          builder: (context) => AlertDialog(
            content: Text(l10n.recordingScheduleMissed(missedRecording)),
            actions: [TextButton(onPressed: () => Navigator.pop(context), child: Text(l10n.ok))],
          ),
        );
      }
      _startupDialogsComplete = true;
      unawaited(_drainSharedFiles());
    });
  }

  Future<void> _showChangelogIfNeeded(String languageCode) async {
    if (_changelogChecked) return;

    if (_navigatorKey.currentState?.overlay?.context == null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _showChangelogIfNeeded(languageCode);
      });
      return;
    }
    _changelogChecked = true;

    try {
      final service = ChangelogService();
      final entry = await service.loadCurrentEntryIfUnseen();
      if (entry == null || !mounted) return;
      final context = _navigatorKey.currentState?.overlay?.context;
      if (context == null || !context.mounted) return;
      await showChangelogDialog(
        context: context,
        entry: entry,
        languageCode: languageCode,
      );
      await service.markSeen(entry.version);
    } catch (error) {
      debugPrint('SonarpadApp: errore caricamento changelog: $error');
    }
  }

  void _initAppLinks() {
    if (Platform.environment.containsKey('FLUTTER_TEST')) return;
    try {
      final appLinks = AppLinks();
      void handleLink(Uri? uri) {
        if (uri == null) return;
        // iOS supplies a coordinated local copy via shared_media. Opening
        // the original URL as well can race the copy or import it twice.
        if ((italianStreamingEnabled && ActivationLinkService.recognizes(uri)) ||
            (uri.scheme == 'file' && !Platform.isIOS)) {
          _handleIncomingFile(uri);
        }
      }
      appLinks.getInitialLink().then(handleLink).catchError((_) {});
      _linkSubscription = appLinks.uriLinkStream.listen(handleLink, onError: (_) {});
    } catch (_) {}
  }

  void _initSharedMediaIntents() {
    if (Platform.environment.containsKey('FLUTTER_TEST')) return;
    void handlePath(dynamic path) {
      if (path is String && path.isNotEmpty) _handleIncomingFile(Uri.file(path));
    }
    void handleError(Object error) {
      if (error is! PlatformException || error.code != 'shared_file_copy') return;
      unawaited(AppLogger.log('Shared file: native copy failed code=${error.details}'));
      _sharedCopyFailed = true;
      unawaited(_drainSharedFiles());
    }
    _sharedMediaChannel.invokeMethod<String>('getInitialSharedFile')
        .then(handlePath).catchError(handleError);
    _sharedMediaSubscription = _sharedMediaEvents.receiveBroadcastStream()
        .listen(handlePath, onError: handleError);
  }

  void _handleIncomingFile(Uri uri) {
    if (italianStreamingEnabled && ActivationLinkService.recognizes(uri)) {
      unawaited(ActivationLinkService.logContext('link_received'));
    }
    if (!_seenSharedUris.add(uri)) return;
    if (uri.scheme == 'file') unawaited(AppLogger.log('Shared file: queued'));
    _pendingSharedUris.add(uri);
    unawaited(_drainSharedFiles());
  }

  Future<void> _drainSharedFiles() async {
    if (_handlingSharedFile || !_startupDialogsComplete || !mounted ||
        _navigatorKey.currentState == null || _locale == null) {
      return;
    }
    _handlingSharedFile = true;
    try {
      while (mounted && _pendingSharedUris.isNotEmpty) {
        final uri = _pendingSharedUris.removeFirst();
        try {
          if (italianStreamingEnabled && ActivationLinkService.recognizes(uri)) {
            final context = _navigatorKey.currentState?.overlay?.context;
            if (context != null && context.mounted) {
              await showDialog<void>(
                context: context,
                barrierDismissible: false,
                builder: (_) => ActivationLinkDialog(uri: uri),
              );
            }
          } else {
            await _openIncomingFile(uri);
          }
        } catch (error) {
          unawaited(AppLogger.log(ActivationLinkService.recognizes(uri)
              ? 'Activation link: dialog failed'
              : 'Shared file import failed: ${error.runtimeType}'));
          _showSharedFileError();
        } finally {
          // Only suppress duplicates while queued or being opened.
          _seenSharedUris.remove(uri);
        }
      }
      if (_sharedCopyFailed) {
        _sharedCopyFailed = false;
        _showSharedFileError();
      }
    } finally {
      _handlingSharedFile = false;
    }
  }

  void _showSharedFileError() {
    final context = _navigatorKey.currentState?.overlay?.context;
    if (context == null || !context.mounted) return;
    final l10n = AppLocalizations.of(context);
    ScaffoldMessenger.maybeOf(context)?.showSnackBar(
      SnackBar(content: Text(l10n.fileOpenError(l10n.technicalErrorGeneric))),
    );
  }

  Future<void> _openIncomingFile(Uri uri) async {
    try {
      final decodedPath = uri.toFilePath();
      final originalFile = File(decodedPath);
      if (!await originalFile.exists()) {
        throw const FileSystemException('Shared file unavailable');
      }

      final basename = p.basename(originalFile.path);
      final displayName = _sharedMediaDisplayName(basename);
      final ext = p.extension(originalFile.path).toLowerCase();
      final isAudio =
          ['.mp3', '.m4a', '.m4b', '.wav', '.ogg', '.flac', '.aac'].contains(ext);
      final isVideo = ['.mp4', '.avi', '.mov', '.mkv', '.m4v', '.webm', '.ts', '.mts', '.m2ts', '.3gp'].contains(ext);
      final navigator = _navigatorKey.currentState;
      if (navigator == null || !mounted) return;

      if (!localMediaEnabled && (isAudio || isVideo)) {
        _showSharedFileError();
        return;
      }
      if (podcastsAndCreationEnabled && isVideo) {
        final dialogContext = navigator.overlay!.context;
        if (!dialogContext.mounted) return;
        final action = await showSharedVideoActionDialog(
          dialogContext, filename: displayName,
        );
        if (action == null || !navigator.mounted) return;
        if (action == SharedVideoAction.describe) {
          navigator.push(MaterialPageRoute<void>(
            settings: const RouteSettings(name: '/create_ai_audiodescription'),
            builder: (_) => CreateAiAudiodescriptionScreen(
              initialSourcePath: originalFile.path,
            ),
          ));
          return;
        }
      }

      if (localMediaEnabled && (isAudio || isVideo)) {
        var saving = false;
        var saved = false;
        final episode = PodcastEpisode(
          id: basename,
          title: displayName,
          audioUrl: originalFile.uri.toString(),
          publishedAt: DateTime.now(),
          description: '',
        );
        navigator.push(
          MaterialPageRoute(
            settings: const RouteSettings(name: '/local_media_player'),
            builder: (playerContext) => PodcastEpisodePlayerScreen(
              episode: episode,
              localDocument: !mediaEnabled,
              isVideoSupported: isVideo,
              startWithVideo: isVideo,
              extraActions: [
                PodcastPlayerExtraAction(
                  id: 'save_shared_media',
                  label: () => AppLocalizations.of(playerContext).saveInSonarpadDocuments,
                  icon: Icons.save,
                  onPressed: () async {
                    if (saving) return;
                    saving = true;
                    final l10n = AppLocalizations.of(playerContext);
                    try {
                      if (!saved) {
                        await MediaExportDestinationService().saveInSonarpadDocuments(
                          originalFile.path,
                          originalName: displayName,
                        );
                        saved = true;
                      }
                      if (!playerContext.mounted) return;
                      await showDialog<void>(
                        context: playerContext,
                        barrierDismissible: false,
                        builder: (dialogContext) => AlertDialog(
                          content: Text(l10n.exportSavedInSonarpad),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(dialogContext),
                              child: Text(l10n.ok),
                            ),
                          ],
                        ),
                      );
                    } catch (error) {
                      await AppLogger.log('Shared media: save in Documents failed: $error');
                      if (playerContext.mounted) {
                        showStatusMessage(playerContext, l10n.saveError);
                      }
                    } finally {
                      saving = false;
                    }
                  },
                ),
              ],
            ),
          ),
        );
        return;
      }

      final lib = DocumentLibraryService();
      await lib.load();
      final doc = await lib.importFile(originalFile, originalName: displayName);
      await lib.add(doc);
      unawaited(AppLogger.log('Shared file: document imported'));

      if (doc.extension.toLowerCase() == 'rar') {
        navigator.pushAndRemoveUntil(
          MaterialPageRoute<void>(
            settings: const RouteSettings(name: '/documents'),
            builder: (_) => DocumentsScreen(initialArchive: doc),
          ),
          (route) => route.isFirst,
        );
        return;
      }

      navigator.pushAndRemoveUntil(
        MaterialPageRoute<void>(
          settings: const RouteSettings(name: '/documents'),
          builder: (_) => const DocumentsScreen(),
        ),
        (route) => route.isFirst,
      );
      navigator.push(
        MaterialPageRoute(
          settings: const RouteSettings(name: '/documents/reader'),
          builder: (_) => DocumentReaderScreen(document: doc),
        ),
      );
    } catch (e) {
      debugPrint('SonarpadApp: Errore importazione file condiviso: $e');
      rethrow;
    }
  }

  String _sharedMediaDisplayName(String basename) {
    return basename.replaceFirst(
      RegExp(
        r'^[0-9A-Fa-f]{8}-[0-9A-Fa-f]{4}-[0-9A-Fa-f]{4}-[0-9A-Fa-f]{4}-[0-9A-Fa-f]{12}_',
      ),
      '',
    );
  }

  void setLocale(Locale newLocale) {
    setState(() {
      _locale = newLocale;
    });
  }

  void setThemeMode(SonarpadThemeMode mode) {
    setState(() {
      _themeMode = mode;
    });
  }

  @override
  void dispose() {
    if (mediaEnabled) {
      GlobalRecordingService.instance.onScheduledRecordingStarted = null;
    }
    WidgetsBinding.instance.removeObserver(this);
    _cloudSyncTimer?.cancel();
    _cloudSync.api.close();
    _linkSubscription?.cancel();
    _sharedMediaSubscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_locale == null || _themeMode == null) {
      return const MaterialApp(
        home: Scaffold(
          body: Center(child: CircularProgressIndicator()),
        ),
      );
    }

    if (_pendingSharedUris.isNotEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        unawaited(_drainSharedFiles());
      });
    }

    Widget italianOnlyRoute(BuildContext routeContext, Widget child) {
      return AppLocalizations.of(routeContext).localeName == 'it'
          ? child
          : const HomeScreen();
    }

    Widget streamRoute(BuildContext context, Widget child, bool Function(String) validate) =>
        italianOnlyRoute(context, mediaEnabled ? child :
            OnlineMediaAccess(validateCode: validate, child: child));

    return MaterialApp(
      navigatorKey: _navigatorKey,
      title: 'Sonarpad',
      debugShowCheckedModeBanner: false,
      locale: _locale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      theme: sonarpadTheme(),
      darkTheme: sonarpadDarkTheme(),
      themeMode: _materialThemeMode(_themeMode!),
      home: const HomeScreen(),
      routes: {
        '/documents': (_) => const DocumentsScreen(),
        '/news': (_) => const NewsScreen(),
        if (videoStreamingEnabled) ...{
          '/cinema': (_) => mediaEnabled
              ? const OnlineMediaAccess(child: CinemaScreen())
              : const CinemaScreen(),
          '/dailyemotion': (_) => const DailyEmotionScreen(),
        },
        '/meteo': (_) => const WeatherScreen(),
        if (localMediaEnabled) ...{
          '/convert_media': (_) => const ConvertMediaScreen(),
          '/media_cutter': (_) => const MediaCutterScreen(),
          '/media_join': (_) => const MediaJoinScreen(),
        },
        if (podcastsAndCreationEnabled) ...{
          '/podcasts': (_) => mediaEnabled
              ? const OnlineMediaAccess(child: PodcastScreen())
              : const PodcastScreen(),
          '/podcast-recorder': (_) => const PodcastRecorderScreen(),
          '/create_ai_audiodescription': (_) => const CreateAiAudiodescriptionScreen(),
          '/edit_audio_description_project': (_) => const AudioDescriptionProjectEditorScreen(),
        },
        if (radioEnabled)
          '/radio': (_) => mediaEnabled
              ? const OnlineMediaAccess(child: RadioScreen())
              : const RadioScreen(),
        if (sonarStreamingEnabled) ...{
          '/sonartube': (_) => mediaEnabled
              ? const OnlineMediaAccess(child: SonarTubeScreen())
              : const SonarTubeScreen(),
          '/sonarmusic': (_) => mediaEnabled
              ? const OnlineMediaAccess(child: SonarMusicScreen())
              : const SonarMusicScreen(),
        },
        if (mediaEnabled) ...{
          '/radio/recordings': (_) =>
              const OnlineMediaAccess(child: RadioRecordingsScreen()),
          '/tv/recordings': (context) =>
              italianOnlyRoute(context, const TvRecordingsScreen()),
        },
        if (italianStreamingEnabled) ...{
          '/tv': (context) => streamRoute(context, const TvScreen(), TvService().isSecretCodeValid),
          '/raiplaysound': (context) => streamRoute(context, const RaiPlaySoundScreen(), RaiPlaySoundService().isSecretCodeValid),
          '/raiplay': (context) => streamRoute(context, const RaiPlayScreen(), RaiPlayService().isSecretCodeValid),
          '/la7play': (context) => streamRoute(context, const La7PlayScreen(), RaiPlayService().isSecretCodeValid),
          '/audiodescriptions': (context) => streamRoute(context, const AudiodescriptionRecentScreen(), RaiPlaySoundService().isSecretCodeValid),
          '/sonarpad_audiodescriptions': (context) => streamRoute(context, const SonarpadAudiodescriptionsScreen(), RecordingFeatureAccess.isStreamingCodeValid),
        },
        '/wikipedia': (_) => const WikipediaScreen(),
        '/translator': (_) => const TranslatorScreen(),
          '/online-dictionary': (_) => const OnlineDictionaryScreen(),
        '/treccani': (context) =>
            italianOnlyRoute(context, const TreccaniScreen()),
        '/gutenberg': (_) => const GutenbergScreen(),
        if (audioCatalogsEnabled) '/internet_archive': (_) => const InternetArchiveScreen(),
        if (audioCatalogsEnabled) '/librivox': (_) => const LibrivoxScreen(),
        '/poetrydb': (_) => const PoetryDbScreen(),
        '/bdciechi': (context) =>
            italianOnlyRoute(context, const BdCiechiLoginScreen()),
        '/settings': (_) => SettingsScreen(onThemeModeChanged: setThemeMode),
        '/aifa': (context) =>
            italianOnlyRoute(context, const AifaSearchScreen()),
        '/orari_apertura': (context) =>
            italianOnlyRoute(context, OrariAperturaSearchScreen()),
        '/italiaonline': (context) =>
            const ItaliaOnlineScreen(),
        '/route': (_) => const RouteScreen(),
        '/travel': (_) => const TravelScreen(),
        '/concerts': (_) => const ConcertSearchScreen(),
        '/info': (_) => const InfoScreen(),
        '/calendar': (_) => const CalendarScreen(),
        '/voice_dictionary': (_) => const VoiceDictionaryScreen(),
      },
    );
  }
}
