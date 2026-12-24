import '../media_build.dart';
import '../widgets/landscape_video_player.dart';
import '../models/chromecast_media.dart';
import '../models/podcast.dart';
import 'chromecast_screen.dart';
import 'sonarmusic_screen.dart';
import '../services/tv_native_stream.dart';
import '../services/radio_song_recognition.dart';
import '../services/rai_android_player_service.dart';
import 'dart:async';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:media_kit/media_kit.dart' as mk;
import 'package:media_kit_video/media_kit_video.dart' as mkv;
import 'package:path/path.dart' as p;
import '../services/protected_wakelock.dart';
import '../l10n/app_localizations.dart';
import '../l10n/localized_dynamic_labels.dart';
import '../models/radio_station.dart';
import '../services/audio_player_service.dart';
import '../services/android_media_playback_service.dart';
import '../services/global_recording_service.dart';
import '../services/radio_service.dart';
import '../services/recording_feature_access.dart';
import '../widgets/radio_recording_schedule_action.dart';
import '../services/rai_native_player_service.dart';
import '../services/tv_service.dart';
import '../services/stream_diagnostics_service.dart';
import '../widgets/volume_slider.dart';
import 'package:video_player/video_player.dart';
import '../services/app_settings_service.dart';
import '../utils/app_logger.dart';
import '../utils/status_message.dart';
import '../widgets/tv_recording_schedule_action.dart';
import '../widgets/universal_accessible_view.dart';

typedef _LiveChannel = ({TvChannel channel, String url});

Future<void> openTvLivePlayer(BuildContext context, TvChannel first, String url,
    List<TvChannel> channels, {bool autoStartRecording = false}) async {
  final lineup = List<TvChannel>.unmodifiable(channels);
  final navigator = Navigator.of(context);
  _LiveChannel? selected = (channel: first, url: url);
  while (selected != null && context.mounted) {
    final current = selected;
    final index = lineup.indexOf(current.channel);
    final record = autoStartRecording;
    final route = MaterialPageRoute<_LiveChannel>(
      settings: const RouteSettings(name: '/tv/channel/player'),
      builder: (_) => RadioPlayerScreen(
        station: RadioStation(name: current.channel.name, streamUrl: current.url, languageCode: 'it'),
        tvChannel: current.channel,
        previousChannel: index > 0 ? lineup[index - 1] : null,
        nextChannel: index >= 0 && index + 1 < lineup.length ? lineup[index + 1] : null,
        isVideoSupported: true,
        autoStartRecording: record,
      ),
    );
    selected = await navigator.push(route);
    if (selected != null) await route.completed;
    autoStartRecording = false;
  }
}

class RadioPlayerScreen extends StatefulWidget {
  final RadioStation station;
  final bool isVideoSupported;
  final TvChannel? tvChannel;
  final TvChannel? previousChannel;
  final TvChannel? nextChannel;
  final bool autoStartRecording;
  const RadioPlayerScreen({
    super.key,
    required this.station,
    this.isVideoSupported = false,
    this.tvChannel,
    this.previousChannel,
    this.nextChannel,
    this.autoStartRecording = false,
  });

  @override
  State<RadioPlayerScreen> createState() => _RadioPlayerScreenState();
}

class _RadioPlayerScreenState extends State<RadioPlayerScreen> {
  static const _mediaCommands = MethodChannel('sonarpad/tts_commands');
  static const _mediaEvents = EventChannel('sonarpad/tts_events');

  RadioSongRecognition? _songRequest;
  String? _songResult;
  String _recognizedTitle = '';
  bool get _showSongRecognition => audioCatalogsEnabled &&
      (!mediaEnabled || _isRecordingFeatureUnlocked) &&
      (Platform.isIOS || Platform.isAndroid) && widget.tvChannel == null && !widget.isVideoSupported;

  void _cancelSongRecognition() {
    final request = _songRequest;
    _songRequest = null;
    _songResult = null;
    _recognizedTitle = '';
    if (request != null) unawaited(request.cancel());
  }

  Future<void> _recognizeSong() async {
    if (!_showSongRecognition || _songRequest != null || !_audio.isPlaying) return;
    final request = RadioSongRecognition();
    final l10n = AppLocalizations.of(context);
    setState(() {
      _songRequest = request;
      _songResult = null;
      _recognizedTitle = '';
    });
    String message;
    RecognizedRadioSong? match;
    try {
      match = await request.recognize(widget.station.streamUrl);
      message = match?.label ?? l10n.radioSongNoMatch;
    } catch (error) {
      final details = error is PlatformException ? error.details : null;
      final native = details is Map ? details['native'] : null;
      final cause = details is Map ? details['cause'] : null;
      AppLogger.log('Radio recognition: ${error is PlatformException ? error.code : error.runtimeType}'
          '${native == null ? '' : ' native=$native'}${cause == null ? '' : ' cause=$cause'}');
      message = l10n.radioSongFailed;
    }
    if (!mounted || !identical(_songRequest, request)) return;
    setState(() {
      _songRequest = null;
      _songResult = message;
      _recognizedTitle = match?.title ?? '';
    });
    showStatusMessage(context, message);
  }

  Future<void> _searchRecognizedSong() async {
    if (!sonarStreamingEnabled || !_showSongRecognition) return;
    if (mediaEnabled && RecordingFeatureAccess.requiresOnlineMediaCode &&
        !await RecordingFeatureAccess.isUnlocked()) {
      return;
    }
    if (!mounted) return;
    final title = _recognizedTitle;
    if (title.isEmpty || ModalRoute.of(context)?.isCurrent != true) return;
    await _stop();
    if (!mounted || ModalRoute.of(context)?.isCurrent != true) return;
    await Navigator.of(context).push(MaterialPageRoute<void>(
      settings: const RouteSettings(name: '/sonarmusic/search'),
      builder: (_) => SonarMusicScreen(searchQuery: title, searchType: 'song'),
    ));
  }

  bool _showCast = true;
  bool _castRouteOpen = false;
  ChromecastMedia? get _castMedia => ChromecastMedia.fromEpisode(
    PodcastEpisode(
      title: widget.station.name,
      description: '',
      audioUrl: _mediaKitPlaybackUrl ?? widget.station.streamUrl,
      isLive: true,
    ),
    video: widget.tvChannel != null || widget.isVideoSupported,
  );
  bool get _showCastButton => mediaEnabled && _showCast && _castMedia != null;
  Future<void> _openChromecast() async {
    if (!mediaEnabled) return;
    final media = _castMedia;
    if (media == null || _castRouteOpen || _loading) return;
    _castRouteOpen = true;
    var wasPlayingBeforeCast = false;
    try {
      final result = await Navigator.push<ChromecastReturn>(context,
        MaterialPageRoute(settings: const RouteSettings(name: '/radio/chromecast'),
          builder: (_) => ChromecastScreen(media: media, title: widget.station.name,
            extraFeaturesUnlocked: _isRecordingFeatureUnlocked,
            live: true, position: () => Duration.zero,
            onStarted: () async {
              wasPlayingBeforeCast = _isVideoPlaying || _audio.isPlaying;
              await _stop();
            },
            onStartFailed: () async { if (mounted && wasPlayingBeforeCast) await _play(); },
            onPosition: (_) async {})));
      if (mounted && result?.resume == true) await _play();
    } finally {
      _castRouteOpen = false;
      if (mounted) setState(() {});
    }
  }

  final _audio = AudioPlayerService();
  final _androidBackground = AndroidMediaPlaybackService();
  final _settings = AppSettingsService();
  late final _recordingService = GlobalRecordingService.instance;
  late final _raiNativePlayer = Platform.isAndroid
      ? RaiAndroidPlayerService() : RaiNativePlayerService();
  late final GlobalRecordingTarget _recordingTarget;
  StreamSubscription<dynamic>? _mediaEventsSubscription;
  StreamSubscription<dynamic>? _raiNativeEventsSubscription;
  StreamSubscription<bool>? _mediaKitPlayingSubscription;
  StreamSubscription<String>? _mediaKitErrorSubscription;
  StreamSubscription<dynamic>? _mediaKitPositionSubscription;
  StreamSubscription<dynamic>? _mediaKitDurationSubscription;
  StreamSubscription<dynamic>? _mediaKitTracksSubscription;
  StreamSubscription<dynamic>? _mediaKitBufferingSubscription;
  StreamSubscription<dynamic>? _mediaKitCompletedSubscription;
  Timer? _mediaKitDiagnosticsTimer;
  Timer? _raiDirectAudioFallbackTimer;
  Timer? _streamConnectionTimer;
  StreamSubscription<mk.PlayerLog>? _mediaKitLogSubscription;
  StreamDiagnosticsSession? _streamDiagnostics;
  StreamDiagnosticsSession? _mediaKitDiagnosticsSession;
  final _streamRecovery = StreamPlaybackRecoveryState();
  Future<void>? _mediaKitDisposeInFlight;
  int _playRequestId = 0;
  int _mediaKitOpenId = 0;
  String? _mediaKitPlaybackUrl;
  String _mediaKitStage = 'none';
  bool _streamRetryInProgress = false;
  bool _streamUserPaused = false;

  bool get _streamReconnecting =>
      widget.tvChannel != null && _streamRecovery.isReconnecting;
  bool get _showStreamRetry =>
      widget.tvChannel != null && _streamRecovery.canRetry;

  VideoPlayerController? _videoController;
  mk.Player? _mediaKitPlayer;
  mkv.VideoController? _mediaKitController;
  bool _nativeTvFallbackSelected = false;
  bool _nativePlayingTv = false;
  bool get _raiNativeActive => italianStreamingEnabled && _nativePlayingTv;
  bool _raiNativePlaying = false;
  int _tvWindow = 0;
  int _tvDelay = 0;
  int _tvSliderStep = 60;
  String? _lastTvSeekStatus;
  bool _followingLive = true;
  late final bool _supportsTvSeek = widget.tvChannel != null &&
      (widget.tvChannel!.name.toLowerCase().startsWith('rai') ||
       Uri.tryParse(widget.station.streamUrl)?.host.endsWith('.mediaset.net') == true);
  bool get _hasTvSeek => _raiNativeActive && _tvWindow > 0;
  bool _raiNativeBuffering = false;
  bool _raiNativeFallbackInProgress = false;
  int _raiNativeGeneration = 0;
  int _raiNativeAdCheckedGeneration = -1;
  int _raiNativeRestartCount = 0;
  final _raiNativeStability = StreamPlaybackStability();
  final _raiNativeRecoveryClock = Stopwatch()..start();
  Timer? _raiNativeStallTimer;
  bool _isVideoEnabled = false;
  bool _displayVideoInPortrait = false;
  bool _isFavorite = false;
  bool _mediaKitPlaying = false;
  bool _mediaKitVideoSettingApplied = false;
  bool _landscapeFullscreenApplied = false;
  Size? _lastFullscreenVideoSurfaceSize;
  String? _lastFullscreenVideoSurfaceEngine;
  bool _mediaKitRaiAudioTrackApplied = false;
  bool _mediaKitBuffering = false;
  bool _mediaKitCompleted = false;
  bool _mediaKitIsMpd = false;
  bool _mpdWakelockRequested = false;
  Duration? _mediaKitLastPosition;
  Duration? _mediaKitLastDuration;
  DateTime? _mediaKitLastProgressAt;
  DateTime? _mediaKitLastPositionLogAt;
  DateTime? _mediaKitLastAutoRecoveryAt;
  bool _mediaKitAutoRecoveryInProgress = false;
  bool _raiDirectAudioFallbackInProgress = false;
  bool _raiNormalAudioFallbackInProgress = false;
  mk.Player? _raiRecoverySourcePlayer;
  double _mediaKitVolume = 1.0;
  double _videoPlayerVolume = 1.0;
  bool _isRecordingFeatureUnlocked = false;
  bool _preferRaiAudioDescription = true;
  bool _allowExitWithActiveRecording = false;
  bool _recordingExitPromptOpen = false;

  bool _loading = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _androidBackground.onPause = () async {
      if (mounted) await _stop();
    };
    if (mediaEnabled) {
      _recordingTarget = widget.tvChannel == null
          ? radioRecordingTargetForStation(widget.station)
          : tvRecordingTargetForChannel(
              widget.tvChannel!,
              resolvedStreamUrl: widget.station.streamUrl,
            );
      _recordingService.addListener(_onGlobalRecordingChanged);
    }
    if (Platform.isIOS) {
      _mediaEventsSubscription =
          _mediaEvents.receiveBroadcastStream().listen((event) {
        if (event == 'toggle' &&
            mounted &&
            (_videoController != null || _mediaKitPlayer != null || _raiNativeActive)) {
          unawaited(_toggleVideoPlayback());
        }
      });
    }
    if (italianStreamingEnabled && (Platform.isIOS || Platform.isAndroid)) {
      _raiNativeEventsSubscription = _raiNativePlayer.events.listen(_handleRaiNativePlayerEvent);
    }
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      _showCast = mediaEnabled && await _settings.isChromecastButtonEnabled();
      if (_supportsTvSeek) _tvSliderStep = await _settings.loadSeekSliderStep();
      _isVideoEnabled = await _settings.isVideoEnabled();
      _displayVideoInPortrait = await _settings.displayVideoInPortrait();
      _isFavorite = await _loadIsFavorite();
      _isRecordingFeatureUnlocked = mediaEnabled && await RecordingFeatureAccess.isUnlocked();
      _preferRaiAudioDescription = italianStreamingEnabled &&
          await _settings.preferRaiAudioDescription();
      if (widget.tvChannel == null) {
        unawaited(RadioService().addRecentRadio(widget.station));
        unawaited(RadioService().recordRadioBrowserClick(widget.station));
      }
      if (!mounted) return;
      setState(() {});
      if (mediaEnabled && widget.autoStartRecording) {
        unawaited(_playThenStartRecording());
      } else {
        _play();
      }
    });
  }

  Future<void> _playThenStartRecording() async {
    await _play();
    if (!mounted ||
        !widget.autoStartRecording ||
        !_isRecordingFeatureUnlocked ||
        _error != null ||
        _recording ||
        _anotherRecordingActive) {
      return;
    }
    await _toggleRecording();
  }

  bool get _recordingHasIssue => mediaEnabled && _recordingService.hasRecordingIssueFor(_recordingTarget.id);
  void _onGlobalRecordingChanged() {
    if (!mounted) return;
    setState(() {});
  }

  bool get _recording => mediaEnabled &&
      _recordingService.isRecordingFor(_recordingTarget.id);

  bool get _anotherRecordingActive => mediaEnabled &&
      _recordingService.hasAnyActiveRecording && !_recording;

  File? get _recordingOutput =>
      mediaEnabled ? _recordingService.outputFor(_recordingTarget.id) : null;

  Future<bool> _loadIsFavorite() async {
    if (widget.tvChannel != null) {
      final favorites = await TvService().loadFavorites();
      return favorites.any((item) =>
          TvService().isSameFavoriteChannel(item, widget.tvChannel!));
    }
    final favorites = await RadioService().loadFavorites();
    return favorites.any((item) => item.streamUrl == widget.station.streamUrl);
  }

  Future<void> _play({bool reconnecting = false}) async {
    _cancelSongRecognition();
    if (!mounted) return;
    _raiNativeStability.reset();
    final requestId = ++_playRequestId;
    final l10n = AppLocalizations.of(context);
    _raiDirectAudioFallbackTimer?.cancel();
    _raiDirectAudioFallbackTimer = null;
    _raiNativeStallTimer?.cancel();
    _raiNativeStallTimer = null;
    _raiDirectAudioFallbackInProgress = false;
    _raiNormalAudioFallbackInProgress = false;
    _raiRecoverySourcePlayer = null;
    _streamDiagnostics?.close('new_playback_request');
    _streamDiagnostics = widget.tvChannel == null
        ? null
        : StreamDiagnosticsSession(
            channel: widget.station.name,
            videoEnabled: _isVideoEnabled,
            writeLog: (line) => unawaited(AppLogger.log(line)),
          );
    final diagnostics = _streamDiagnostics;
    _lastTvSeekStatus = null;
    diagnostics?.record('tv_seek_setup', {
      'eligible': _supportsTvSeek,
      'host': Uri.tryParse(widget.station.streamUrl)?.host,
      'buttonStepSeconds': 15,
      'sliderStepSeconds': _tvSliderStep,
    });
    _streamRecovery.begin(reconnecting: reconnecting);
    _streamUserPaused = false;
    _scheduleStreamConnectionNotice(requestId);
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      if (Platform.isAndroid &&
          (_requiresTvMediaKitPlayback || _requiresVideoPlayback)) {
        // Start while the user is opening the channel, before URL resolution.
        // Keep the same service through MediaKit replacements and DASH refreshes.
        await _audio.stop();
        if (!mounted || requestId != _playRequestId || _streamUserPaused) return;
        await _androidBackground.start(
          title: widget.station.name,
          pauseLabel: l10n.pause,
        );
        if (!mounted || requestId != _playRequestId || _streamUserPaused) return;
      }
      if (_useNativeTvPlayback) {
        await _playRaiNative(
          reconnecting: reconnecting,
          requestId: requestId,
          diagnostics: diagnostics,
        );
        return;
      }

      if (_requiresRaiAudioDescriptionMediaKitPlayback) {
        await _playRaiMediaKitFallback(
          requestId: requestId,
          diagnostics: diagnostics,
        );
        return;
      }

      // Unsupported streams and failed native attempts retain MediaKit.
      if (_requiresTvMediaKitPlayback) {
        await AppLogger.log(
          'RadioPlayer: TV MediaKit playback selected '
          'station="${widget.station.name}" videoEnabled=$_isVideoEnabled',
        );
        final refreshedUrl = reconnecting && widget.tvChannel != null
            ? await TvService().resolveStreamUrl(widget.tvChannel!, diagnostics: diagnostics)
            : null;
        if (!mounted || requestId != _playRequestId) {
        return;
      }
        await _playMediaKitVideo(streamUrl: refreshedUrl, playRequestId: requestId);
        return;
      }

      if (_requiresVideoPlayback) {
        await _playMediaKitVideo(playRequestId: requestId);
        return;
      }

      if (widget.isVideoSupported && _isVideoEnabled) {
        await _audio.stop();
        await _disposeMediaKitPlayer();
        _videoController?.dispose();
        _videoPlayerVolume = await _settings.loadMediaVolume();
        _videoController = VideoPlayerController.networkUrl(
          Uri.parse(widget.station.streamUrl),
          httpHeaders: widget.tvChannel?.playbackHeaders ?? const {},
          videoPlayerOptions: VideoPlayerOptions(allowBackgroundPlayback: true),
        );
        await _videoController!.initialize();
        await _videoController!.setVolume(_videoPlayerVolume);
        AppLogger.log(
          'RadioPlayer: video_player volume applied after initialize volume=$_videoPlayerVolume',
        );
        if (Platform.isIOS) {
          await _mediaCommands.invokeMethod(
            'setupMagicTap',
            widget.station.name,
          );
        }
        await _videoController!.play();
        if (Platform.isIOS) {
          await _mediaCommands.invokeMethod('setMagicTapPlaying', true);
        }
      } else {
        if (Platform.isIOS && _videoController != null) {
          await _mediaCommands.invokeMethod('clearMagicTap');
        }
        await _disposeMediaKitPlayer();
        _videoController?.pause();
        _videoController?.dispose();
        _videoController = null;
        await _audio.setUrl(
          widget.station.streamUrl,
          title: l10n.nowPlayingTitle(widget.station.name),
          headers: widget.tvChannel?.playbackHeaders,
        );
        if (!mounted) return;
        unawaited(_audio.play().catchError((e) {
          if (!mounted) return;
          setState(() => _error = l10n.technicalErrorGeneric);
        }));
      }
    } catch (e) {
      if (!mounted || requestId != _playRequestId) {
        return;
      }
      if (_mediaKitIsMpd) {
        await _disableMpdWakelock();
      }
      if (!(_raiDirectAudioFallbackTimer?.isActive ?? false)) {
        await _androidBackground.stop();
      }
      if (!mounted || requestId != _playRequestId) {
        return;
      }
      AppLogger.log('RadioPlayer: Error during _play: ${StreamDiagnosticsSession.redact(e.toString())}');
      diagnostics?.record('play_request_error', {
        'category': StreamDiagnosticsSession.classifyError(e),
        'error': e.toString(),
      });
      if (widget.tvChannel != null) {
        if (_requiresRaiAudioDescriptionMediaKitPlayback && !_isVideoEnabled &&
            (_raiDirectAudioFallbackTimer?.isActive ?? false)) {
          _beginStreamReconnection(requestId);
        } else {
          _setStreamFailure(requestId);
        }
      } else {
        setState(() => _error = l10n.technicalErrorGeneric);
      }
    } finally {
      if (mounted && requestId == _playRequestId) {
        setState(() => _loading = false);
        AppLogger.log(
            'RadioPlayer: _play complete. loading=false, isVideo=${_videoController != null || _mediaKitPlayer != null || _raiNativeActive}');
      }
    }
  }

  Future<void> _playRaiNative({
    required bool reconnecting,
    required int requestId,
    required StreamDiagnosticsSession? diagnostics,
  }) async {
    final channel = widget.tvChannel!;
    final generation = ++_raiNativeGeneration;
    final stageClock = Stopwatch()..start();

    if (_raiNativeActive) {
      _nativePlayingTv = false;
      _raiNativePlaying = false;
      _raiNativeBuffering = false;
      await _raiNativePlayer.dispose();
    }

    final masterUrl = _requiresRaiAudioDescriptionMediaKitPlayback || reconnecting
        ? await TvService().resolveStreamUrl(channel, diagnostics: diagnostics)
        : widget.station.streamUrl;
    final headers = _requiresRaiAudioDescriptionMediaKitPlayback
        ? <String, String>{
            'User-Agent': channel.playbackUserAgent,
            ...channel.playbackHeaders,
          }
        : _mediaKitHttpHeaders();
    final format = _requiresRaiAudioDescriptionMediaKitPlayback
        ? TvNativeStreamFormat.hls
        : await TvNativeStream.detect(masterUrl, headers: headers);
    if (!mounted || requestId != _playRequestId ||
        generation != _raiNativeGeneration || _streamUserPaused) {
      return;
    }

    if (!TvNativeStream.supported(format, android: Platform.isAndroid)) {
      _nativeTvFallbackSelected = true;
      diagnostics?.record('native_tv_format_fallback', {
        'format': format?.name ?? 'unknown',
      });
      await _playMediaKitVideo(streamUrl: masterUrl, playRequestId: requestId);
      return;
    }

    await _audio.stop();
    _videoController?.pause();
    _videoController?.dispose();
    _videoController = null;
    await _disposeMediaKitPlayer();
    if (!mounted || requestId != _playRequestId ||
        generation != _raiNativeGeneration || _streamUserPaused) {
      return;
    }

    _mediaKitVolume = await _settings.loadMediaVolume();
    if (!mounted || requestId != _playRequestId ||
        generation != _raiNativeGeneration || _streamUserPaused) {
      return;
    }

    _nativePlayingTv = true;
    _tvWindow = 0;
    _tvDelay = 0;
    _followingLive = true;
    _raiNativePlaying = false;
    _raiNativeBuffering = true;
    _raiNativeFallbackInProgress = false;
    _mediaKitPlaying = false;
    _mediaKitBuffering = true;
    _mediaKitCompleted = false;
    _mediaKitLastPosition = Duration.zero;
    _mediaKitLastDuration = Duration.zero;
    _mediaKitLastProgressAt = DateTime.now();
    _mediaKitPlaybackUrl = masterUrl;
    _mediaKitStage = Platform.isAndroid ? 'native_exoplayer' : 'native_avplayer';
    _mediaKitDiagnosticsSession = diagnostics;

    diagnostics?.record(Platform.isAndroid ? 'native_exoplayer_open_start' : 'native_avplayer_open_start', {
      'stage': _mediaKitStage,
      'url': StreamDiagnosticsSession.safeUrl(masterUrl),
      'videoEnabled': _isVideoEnabled,
      'preferAD': _requiresRaiAudioDescriptionMediaKitPlayback && _preferRaiAudioDescription,
      'userAgent': headers['User-Agent'],
      'architecture': Platform.isAndroid ? 'media3_master_stream' : 'avfoundation_master_hls',
    });
    await AppLogger.log(
      'RadioPlayer: TV ${Platform.isAndroid ? 'Android ExoPlayer' : 'iOS native AVPlayer'} selected '
      'master=${StreamDiagnosticsSession.safeUrl(masterUrl)} '
      'videoEnabled=$_isVideoEnabled preferAD=$_preferRaiAudioDescription',
    );

    if (Platform.isIOS) {
      await _mediaCommands.invokeMethod('setupMagicTap', widget.station.name);
    }
    if (!mounted || requestId != _playRequestId ||
        generation != _raiNativeGeneration || _streamUserPaused) {
      return;
    }

    try {
      await _raiNativePlayer.open(
        url: masterUrl,
        headers: headers,
        preferAudioDescription: _requiresRaiAudioDescriptionMediaKitPlayback &&
            _preferRaiAudioDescription,
        streamFormat: format?.name,
        videoEnabled: _isVideoEnabled,
        volume: _mediaKitVolume,
      );
    } catch (error) {
      if (!mounted || requestId != _playRequestId ||
          generation != _raiNativeGeneration || _streamUserPaused) {
        return;
      }
      diagnostics?.record(Platform.isAndroid ? 'native_exoplayer_open_error' : 'native_avplayer_open_error', {
        'stage': _mediaKitStage,
        'error': error.toString(),
      });
      await AppLogger.log(
        'RadioPlayer: native TV player open failed; using existing MediaKit fallback '
        'error=${StreamDiagnosticsSession.redact(error.toString())}',
      );
      await _activateRaiNativeFallback(reason: 'native_open_failed');
      return;
    }
    if (!mounted || requestId != _playRequestId ||
        generation != _raiNativeGeneration || _streamUserPaused) {
      return;
    }

    diagnostics?.record(Platform.isAndroid ? 'native_exoplayer_open_returned' : 'native_avplayer_open_returned', {
      'stage': _mediaKitStage,
      'stageMs': stageClock.elapsedMilliseconds,
      'note': 'open_returned_is_not_playback_confirmation',
    });
    setState(() {});
  }

  void _handleRaiNativePlayerEvent(dynamic rawEvent) {
    if (!mounted || rawEvent is! Map) {
      return;
    }
    final event = Map<String, dynamic>.from(rawEvent);
    final type = event['type']?.toString() ?? '';

    if (type == 'state') {
      if (!_raiNativeActive) {
        return;
      }
      final playing = event['playing'] == true;
      final buffering = event['buffering'] == true;
      final wasPlaying = _raiNativePlaying;
      _raiNativePlaying = playing;
      _raiNativeBuffering = buffering;
      if (!playing || buffering || _streamUserPaused) {
        _raiNativeStability.reset();
      }
      if (Platform.isAndroid) {
        unawaited(_androidBackground.update(playing: playing, buffering: buffering));
      }
      // Reuse the existing generic stream telemetry fields so connection
      // notices, retry UI and diagnostics behave exactly like other TV paths.
      _mediaKitPlaying = playing;
      _mediaKitBuffering = buffering;
      final positionMs = (event['positionMs'] as num?)?.toInt() ?? 0;
      final durationMs = (event['durationMs'] as num?)?.toInt() ?? 0;
      _mediaKitLastPosition = Duration(milliseconds: positionMs);
      _mediaKitLastDuration = Duration(milliseconds: durationMs);
      if (Platform.isIOS && wasPlaying != playing) {
        unawaited(_mediaCommands.invokeMethod('setMagicTapPlaying', playing));
      }
      _streamDiagnostics?.record(Platform.isAndroid ? 'native_exoplayer_state' : 'native_avplayer_state', {
        'stage': _mediaKitStage,
        'playing': playing,
        'buffering': buffering,
        'reason': event['reason'],
        'positionMs': positionMs,
        'durationMs': durationMs,
      });
      if (mounted) {
        setState(() {});
      }
      return;
    }

    if (type == 'position') {
      if (!_raiNativeActive) {
        return;
      }
      final positionMs = (event['positionMs'] as num?)?.toInt() ?? 0;
      final durationMs = (event['durationMs'] as num?)?.toInt() ?? 0;
      final position = Duration(milliseconds: positionMs);
      if (_supportsTvSeek) {
        final edge = (event['liveEdgeMs'] as num?)?.toInt() ?? 0;
        final cursor = (event['windowPositionMs'] as num?)?.toInt() ?? positionMs;
        final window = edge ~/ 1000;
        final status = window > 0 ? 'available'
            : event['seekableRangeCount'] == 0 ? 'no_seekable_range'
            : event['liveMarginMs'] == -1 ? 'waiting_for_live_margin'
            : 'no_usable_window';
        if (status != _lastTvSeekStatus) {
          _lastTvSeekStatus = status;
          _streamDiagnostics?.record('tv_seek_window', {
            'stage': _mediaKitStage, 'status': status, 'controlsVisible': window > 0,
            'playing': _raiNativePlaying, 'buffering': _raiNativeBuffering,
            'positionMs': positionMs, 'liveEdgeMs': edge,
            for (final key in ['seekableRangeCount', 'rangeStartMs', 'rangeEndMs', 'liveMarginMs'])
              if (event[key] is num) key: event[key] as num,
          });
        }
        if (_streamUserPaused) _followingLive = false;
        final delay = _followingLive ? 0 : ((edge - cursor) / 1000).round().clamp(0, window);
        if (window != _tvWindow || delay != _tvDelay) {
          setState(() {
            _tvWindow = window;
            _tvDelay = delay;
          });
        }
      }
      if (_raiNativeRestartCount > 0 && _raiNativeStability.observe(
        elapsed: _raiNativeRecoveryClock.elapsed,
        position: position,
        playing: _raiNativePlaying,
        buffering: _raiNativeBuffering,
        paused: _streamUserPaused,
      )) {
        _raiNativeRestartCount = 0;
        _raiNativeStability.reset();
        _streamDiagnostics?.record('native_restart_budget_restored', {
          'stage': _mediaKitStage,
          'stableSeconds': 30,
        });
      }
      final previous = _mediaKitLastPosition ?? Duration.zero;
      _mediaKitLastPosition = position;
      _mediaKitLastDuration = Duration(milliseconds: durationMs);
      if (position > previous) {
        _mediaKitLastProgressAt = DateTime.now();
        _raiNativeStallTimer?.cancel();
        _raiNativeStallTimer = null;
      }
      if (position > Duration.zero && _raiNativePlaying && !_raiNativeBuffering) {
        if (_streamRecovery.observe(
          position: position,
          playing: _raiNativePlaying,
          buffering: _raiNativeBuffering,
        )) {
          _streamConnectionTimer?.cancel();
          setState(() => _error = null);
          _streamDiagnostics?.record('first_playback_progress', {
            'stage': _mediaKitStage,
            'positionMs': positionMs,
            'engine': Platform.isAndroid ? 'ExoPlayer' : 'AVPlayer',
          });
        }
      }
      return;
    }

    if (type == 'audio_tracks') {
      if (!_raiNativeActive) {
        return;
      }
      unawaited(AppLogger.log(
        'RadioPlayer: native TV player audio tracks '
        'preferAD=${event['preferAudioDescription']} '
        'selected=${event['selected']} locale=${event['selectedLocale']} '
        'selectedAD=${event['selectedIsAudioDescription']} '
        'tracks=${event['tracks']}',
      ));
      _streamDiagnostics?.record(Platform.isAndroid ? 'native_exoplayer_audio_selection' : 'native_avplayer_audio_selection', {
        'stage': _mediaKitStage,
        'preferAD': event['preferAudioDescription'],
        'selected': event['selected'],
        'selectedLocale': event['selectedLocale'],
        'selectedAD': event['selectedIsAudioDescription'],
      });
      if (Platform.isIOS && _requiresRaiAudioDescriptionMediaKitPlayback &&
          _preferRaiAudioDescription && event['selectedIsAudioDescription'] == true) {
        unawaited(_fallbackUnavailableRaiNativeAudioDescription());
      }
      return;
    }

    if (type == 'stalled') {
      _raiNativeStability.reset();
      if (!_raiNativeActive) {
        return;
      }
      final generation = _raiNativeGeneration;
      final stalledAt = _mediaKitLastPosition ?? Duration.zero;
      _streamDiagnostics?.record(Platform.isAndroid ? 'native_exoplayer_stalled' : 'native_avplayer_stalled', {
        'stage': _mediaKitStage,
        'positionMs': stalledAt.inMilliseconds,
      });
      unawaited(AppLogger.log(
        'RadioPlayer: native TV player reported playback stalled '
        'position=$stalledAt buffering=$_raiNativeBuffering',
      ));
      _raiNativeStallTimer?.cancel();
      _raiNativeStallTimer = Timer(const Duration(seconds: 8), () {
        if (!mounted || !_raiNativeActive ||
            generation != _raiNativeGeneration ||
            (_mediaKitLastPosition ?? Duration.zero) > stalledAt) {
          return;
        }
        unawaited(_recoverRaiNative(reason: 'playback_stalled'));
      });
      return;
    }

    if (type == 'error') {
      _raiNativeStability.reset();
      if (!_raiNativeActive || _raiNativeFallbackInProgress) {
        return;
      }
      final message = event['message']?.toString() ?? 'AVPlayer error';
      _streamDiagnostics?.record(Platform.isAndroid ? 'native_exoplayer_error' : 'native_avplayer_error', {
        'stage': _mediaKitStage,
        'domain': event['domain'],
        'code': event['code'],
        'error': message,
      });
      unawaited(AppLogger.log(
        'RadioPlayer: native TV player native error; trying MediaKit fallback '
        'error=${StreamDiagnosticsSession.redact(message)}',
      ));
      unawaited(_recoverRaiNative(reason: 'native_error'));
      return;
    }

    if (type == 'log') {
      unawaited(AppLogger.log(
        'RadioPlayer: native TV player ${event['category']}: '
        '${StreamDiagnosticsSession.redact(event['message']?.toString() ?? '')}',
      ));
    }
  }

  Future<void> _fallbackUnavailableRaiNativeAudioDescription() async {
    final generation = _raiNativeGeneration;
    final masterUrl = _mediaKitPlaybackUrl;
    final channel = widget.tvChannel;
    if (_raiNativeAdCheckedGeneration == generation || masterUrl == null || channel == null) return;
    _raiNativeAdCheckedGeneration = generation;
    final unavailable = await TvService().isRaiAudioDescriptionUnavailable(
      channel, masterUrl: masterUrl, diagnostics: _streamDiagnostics);
    if (!unavailable || !mounted || !_raiNativeActive || generation != _raiNativeGeneration) return;
    try {
      await AppLogger.log('RadioPlayer: RAI AD playlist unavailable (404/410); '
          'selecting Italian audio on the existing native player');
      if (!mounted || !_raiNativeActive || generation != _raiNativeGeneration) return;
      await _raiNativePlayer.setPreferAudioDescription(false);
      // The saved preference stays unchanged for the next channel/open.
    } catch (error) {
      await AppLogger.log('RadioPlayer: RAI Italian audio fallback failed: ${error.runtimeType}');
    }
  }

  Future<void> _recoverRaiNative({required String reason}) async {
    if (!mounted || !_raiNativeActive || _raiNativeFallbackInProgress ||
        _streamUserPaused) {
      return;
    }
    _raiNativeStability.reset();
    _raiNativeStallTimer?.cancel();
    _raiNativeStallTimer = null;
    if (!_requiresRaiAudioDescriptionMediaKitPlayback) {
      await _activateRaiNativeFallback(reason: reason);
      return;
    }
    if (_raiNativeRestartCount == 0) {
      _raiNativeRestartCount = 1;
      final requestId = _playRequestId;
      _beginStreamReconnection(requestId);
      _streamDiagnostics?.record(Platform.isAndroid ? 'native_exoplayer_restart' : 'native_avplayer_restart', {
        'stage': _mediaKitStage,
        'reason': reason,
        'positionMs': _mediaKitLastPosition?.inMilliseconds,
      });
      await AppLogger.log(
        'RadioPlayer: native TV player restarting once with a fresh Mediapolis URL '
        'reason=$reason station="${widget.station.name}"',
      );
      if (!mounted || requestId != _playRequestId || _streamUserPaused) return;
      await _play(reconnecting: true);
      return;
    }
    await _activateRaiNativeFallback(reason: reason);
  }

  Future<void> _activateRaiNativeFallback({required String reason}) async {
    if (!mounted || !_raiNativeActive || _raiNativeFallbackInProgress ||
        !_requiresTvMediaKitPlayback || _streamUserPaused) {
      return;
    }
    final requestId = _playRequestId;
    _raiNativeStallTimer?.cancel();
    _raiNativeStallTimer = null;
    _raiNativeFallbackInProgress = true;
    ++_raiNativeGeneration;
    _beginStreamReconnection(requestId);
    _streamDiagnostics?.record(Platform.isAndroid ? 'native_exoplayer_fallback' : 'native_avplayer_fallback', {
      'stage': _mediaKitStage,
      'reason': reason,
      'positionMs': _mediaKitLastPosition?.inMilliseconds,
    });

    try {
      await AppLogger.log(
        'RadioPlayer: native TV player fallback to existing MediaKit path '
        'reason=$reason station="${widget.station.name}"',
      );
      if (!mounted || requestId != _playRequestId || _streamUserPaused) return;
      await _raiNativePlayer.dispose();
      _nativePlayingTv = false;
      _raiNativePlaying = false;
      _raiNativeBuffering = false;
      if (!mounted || requestId != _playRequestId || _streamUserPaused) {
        return;
      }
      if (_requiresRaiAudioDescriptionMediaKitPlayback) {
        await _playRaiMediaKitFallback(
          requestId: requestId,
          diagnostics: _streamDiagnostics,
        );
      } else {
        _nativeTvFallbackSelected = true;
        await _playMediaKitVideo(
          streamUrl: _mediaKitPlaybackUrl ?? widget.station.streamUrl,
          playRequestId: requestId,
        );
      }
    } catch (error) {
      await AppLogger.log(
        'RadioPlayer: RAI MediaKit fallback after AVPlayer failed: '
        '${StreamDiagnosticsSession.redact(error.toString())}',
      );
      _setStreamFailure(requestId);
    } finally {
      if (requestId == _playRequestId) {
        _raiNativeFallbackInProgress = false;
      }
      if (mounted) {
        setState(() {});
      }
    }
  }

  Future<void> _playRaiMediaKitFallback({
    required int requestId,
    required StreamDiagnosticsSession? diagnostics,
  }) async {
    final tvChannel = widget.tvChannel!;
    final streams =
        await TvService().resolveAudioDescriptionStreams(
          tvChannel, diagnostics: diagnostics,
        );
    if (!mounted || requestId != _playRequestId) {
      return;
    }

    if (!_isVideoEnabled) {
      final selectedAudioUrl = !_preferRaiAudioDescription &&
              streams.hasAudioDescription
          ? streams.normalAudioUrl
          : streams.audioUrl;
      final selectedAudioIsDescription = _preferRaiAudioDescription &&
          streams.hasAudioDescription &&
          selectedAudioUrl == streams.audioUrl;
      final hasDedicatedAudio = selectedAudioUrl != streams.videoUrl;
      final normalAudioFallbackUrl = selectedAudioIsDescription &&
              streams.normalAudioUrl != streams.videoUrl &&
              streams.normalAudioUrl != selectedAudioUrl
          ? streams.normalAudioUrl
          : null;

      if (hasDedicatedAudio) {
        await AppLogger.log(
          'RadioPlayer: RAI direct audio selected because video is disabled '
          'preferAD=$_preferRaiAudioDescription selectedAD=$selectedAudioIsDescription '
          'url=${StreamDiagnosticsSession.safeUrl(selectedAudioUrl)} '
          'normalFallback=${normalAudioFallbackUrl == null ? 'none' : StreamDiagnosticsSession.safeUrl(normalAudioFallbackUrl)}',
        );
        await _playMediaKitVideo(
          streamUrl: selectedAudioUrl,
          preferRaiAudioDescription: false,
          enableRaiDirectAudioFallback: false,
          raiNormalAudioFallbackUrl: normalAudioFallbackUrl,
          playRequestId: requestId,
          diagnosticStage: selectedAudioIsDescription ? 'direct_ad' : 'direct_ita',
        );
        return;
      }

      // Se il resolver non riesce a estrarre una child audio dedicata,
      // conserviamo il master come compatibilità. In questo raro caso
      // resta attivo anche il recupero master -> audio diretto, così un
      // successivo relinker può ancora restituire AD/ITA utilizzabili.
      await AppLogger.log(
        'RadioPlayer: RAI direct audio unavailable; using master compatibility '
        'videoEnabled=false hasAD=${streams.hasAudioDescription}',
      );
      await _playMediaKitVideo(
        streamUrl: streams.videoUrl,
        selectRaiPreferredAudioTrack: true,
        preferRaiAudioDescription:
            _preferRaiAudioDescription && streams.hasAudioDescription,
        enableRaiDirectAudioFallback: true,
        playRequestId: requestId,
        diagnosticStage: 'master_compatibility',
      );
      return;
    }

    await AppLogger.log(
      'RadioPlayer: RAI MediaKit master playback selected '
      'videoEnabled=true hasAD=${streams.hasAudioDescription}',
    );
    await _playMediaKitVideo(
      streamUrl: streams.videoUrl,
      selectRaiPreferredAudioTrack: true,
      preferRaiAudioDescription:
          _preferRaiAudioDescription && streams.hasAudioDescription,
      enableRaiDirectAudioFallback: false,
      playRequestId: requestId,
      diagnosticStage: 'master_video',
    );
    return;
  }

  Future<void> _playMediaKitVideo({
    String? streamUrl,
    bool selectRaiPreferredAudioTrack = false,
    bool preferRaiAudioDescription = false,
    bool enableRaiDirectAudioFallback = false,
    String? raiNormalAudioFallbackUrl,
    int? playRequestId,
    String diagnosticStage = 'tv_stream',
  }) async {
    final requestId = playRequestId ?? _playRequestId;
    if (!mounted || requestId != _playRequestId) {
      return;
    }
    final openId = ++_mediaKitOpenId;
    final diagnostics = _streamDiagnostics;
    final stage = '$diagnosticStage#$openId';
    bool requestIsCurrent() => mounted && requestId == _playRequestId &&
        openId == _mediaKitOpenId && (!Platform.isAndroid || !_streamUserPaused);
    final playbackUrl = streamUrl ?? widget.station.streamUrl;
    final isMpd = TvService.isDashStreamUrl(playbackUrl);
    final mediaKitHeaders = _mediaKitHttpHeaders();
    await _audio.stop();
    if (!requestIsCurrent()) return;
    _videoController?.pause();
    _videoController?.dispose();
    _videoController = null;
    await _disposeMediaKitPlayer();
    if (!requestIsCurrent()) return;
    _mediaKitIsMpd = isMpd;
    if (isMpd) {
      // AudioPlayerService.stop() disattiva il wakelock globale. Gli MPD live
      // vengono riaperti a ogni finestra DASH, quindi lo riattiviamo anche
      // durante i refresh per lasciare attivi timer e callback su iOS.
      await _enableMpdWakelock();
    } else {
      await _disableMpdWakelock();
    }

    if (!requestIsCurrent()) return;
    final player = mk.Player();
    _mediaKitPlayer = player;
    bool playerIsCurrent() => requestIsCurrent() && _mediaKitPlayer == player;
    if (Platform.isAndroid) {
      final platformPlayer = player.platform;
      if (platformPlayer is mk.NativePlayer) {
        try {
          await platformPlayer.setProperty(
            'ao',
            'audiotrack,opensles',
          );
          AppLogger.log(
            'RadioPlayer: Android MediaKit audio output prefers audiotrack with opensles fallback',
          );
        } catch (error) {
          AppLogger.log(
            'RadioPlayer: unable to set Android MediaKit audio output preference: $error',
          );
        }
      }
    }
    if (!playerIsCurrent()) return;
    final controller = mkv.VideoController(player);
    _mediaKitPlayer = player;
    _mediaKitController = controller;
    _mediaKitPlaying = false;
    _mediaKitVideoSettingApplied = false;
    _mediaKitRaiAudioTrackApplied = false;
    _mediaKitBuffering = false;
    _mediaKitCompleted = false;
    _mediaKitLastPosition = null;
    _mediaKitLastDuration = null;
    _mediaKitLastProgressAt = DateTime.now();
    _mediaKitLastPositionLogAt = null;
    _mediaKitAutoRecoveryInProgress = false;
    _mediaKitVolume = await _settings.loadMediaVolume();
    if (!playerIsCurrent()) return;
    _mediaKitPlaybackUrl = playbackUrl;
    _mediaKitStage = stage;
    _mediaKitDiagnosticsSession = diagnostics;
    final stageClock = Stopwatch()..start();
    var firstProgressLogged = false;
    diagnostics?.record('player_open_start', {
      'stage': stage,
      'tvSeekControlsVisible': false,
      'tvSeekReason': 'mediakit_playback',
      'url': StreamDiagnosticsSession.safeUrl(playbackUrl),
      'videoEnabled': _isVideoEnabled,
      'userAgent': mediaKitHeaders['User-Agent'],
      'preferAD': preferRaiAudioDescription,
      'masterFallback': enableRaiDirectAudioFallback,
      'itaFallback': raiNormalAudioFallbackUrl != null,
    });
    _scheduleStreamConnectionNotice(requestId);
    var initialVolumeApplied = false;
    var postStartStabilizationScheduled = false;

    AppLogger.log(
      'RadioPlayer: MediaKit open start station="${widget.station.name}" url=${StreamDiagnosticsSession.safeUrl(playbackUrl)} videoEnabled=$_isVideoEnabled volume=$_mediaKitVolume preferRaiAD=$preferRaiAudioDescription',
    );

    _mediaKitPlayingSubscription = player.stream.playing.listen((playing) {
      if (!playerIsCurrent()) return;
      AppLogger.log(
        'RadioPlayer: MediaKit playing emitted playing=$playing buffering=$_mediaKitBuffering completed=$_mediaKitCompleted position=$_mediaKitLastPosition duration=$_mediaKitLastDuration videoEnabled=$_isVideoEnabled videoApplied=$_mediaKitVideoSettingApplied',
      );
      if (playing) {
        if (!initialVolumeApplied) {
          initialVolumeApplied = true;
          unawaited(player.setVolume(_mediaKitVolume * 100).then((_) {
            AppLogger.log(
              'RadioPlayer: MediaKit volume applied after start volume=$_mediaKitVolume',
            );
          }).catchError((error) {
            AppLogger.log(
              'RadioPlayer: failed to apply MediaKit volume after start: $error',
            );
          }));
        }
        if (!_mediaKitVideoSettingApplied) {
          _mediaKitVideoSettingApplied = true;
          unawaited(_applyMediaKitVideoEnabled(player, _isVideoEnabled));
        }
        if (!postStartStabilizationScheduled) {
          postStartStabilizationScheduled = true;
          unawaited(_stabilizeMediaKitAfterStart(player));
        }
      }
      if (!mounted) return;
      setState(() => _mediaKitPlaying = playing);
      unawaited(_androidBackground.update(
        playing: playing, buffering: _mediaKitBuffering,
      ));
      if (Platform.isIOS) {
        unawaited(_mediaCommands.invokeMethod('setMagicTapPlaying', playing));
      }
    });
    _mediaKitErrorSubscription = player.stream.error.listen((error) {
      if (!playerIsCurrent()) return;
      AppLogger.log(
        'RadioPlayer: MediaKit error station="${widget.station.name}" error=${StreamDiagnosticsSession.redact(error)} position=$_mediaKitLastPosition duration=$_mediaKitLastDuration buffering=$_mediaKitBuffering playing=$_mediaKitPlaying',
      );
      diagnostics?.record('player_error', {
        'stage': stage,
        'stageMs': stageClock.elapsedMilliseconds,
        'category': StreamDiagnosticsSession.classifyError(error),
        'error': error,
        'positionMs': _mediaKitLastPosition?.inMilliseconds,
        'buffering': _mediaKitBuffering,
      });
      _probeCurrentStream('native_error');
      if (widget.tvChannel != null) {
        final recoveryPending = _requiresRaiAudioDescriptionMediaKitPlayback &&
            !_isVideoEnabled &&
            ((_raiDirectAudioFallbackTimer?.isActive ?? false) ||
                identical(_raiRecoverySourcePlayer, player));
        if (recoveryPending) {
          _beginStreamReconnection(requestId);
        } else {
          _setStreamFailure(requestId);
        }
      } else {
        setState(() => _error = AppLocalizations.of(context).technicalErrorGeneric);
      }
    });
    if (diagnostics != null) {
      _mediaKitLogSubscription = player.stream.log.listen((entry) {
        if (!playerIsCurrent()) return;
        diagnostics.nativeMessage(
          stage: stage, level: entry.level, prefix: entry.prefix, text: entry.text,
        );
      });
    }
    _mediaKitPositionSubscription = player.stream.position.listen((position) {
      if (!playerIsCurrent()) return;
      final previous = _mediaKitLastPosition;
      _mediaKitLastPosition = position;
      if (previous == null || position > previous) {
        _mediaKitLastProgressAt = DateTime.now();
      }
      if (position > Duration.zero && _mediaKitPlaying && !_mediaKitBuffering) {
        if (!firstProgressLogged) {
          firstProgressLogged = true;
          diagnostics?.record('first_playback_progress', {
            'stage': stage,
            'stageMs': stageClock.elapsedMilliseconds,
            'positionMs': position.inMilliseconds,
          });
        }
        if (_streamRecovery.observe(
          position: position, playing: _mediaKitPlaying, buffering: _mediaKitBuffering,
        )) {
          _streamConnectionTimer?.cancel();
          if (widget.tvChannel != null) setState(() => _error = null);
        }
      }
      final now = DateTime.now();
      final lastLog = _mediaKitLastPositionLogAt;
      if (lastLog == null ||
          now.difference(lastLog) >= const Duration(seconds: 5)) {
        _mediaKitLastPositionLogAt = now;
        AppLogger.log(
          'RadioPlayer: MediaKit position position=$position duration=$_mediaKitLastDuration playing=$_mediaKitPlaying buffering=$_mediaKitBuffering completed=$_mediaKitCompleted',
        );
      }
      if (_shouldPreemptivelyRefreshMediaKitDashLiveWindow(player)) {
        unawaited(_refreshMediaKitDashLiveWindow(player, reason: 'preemptive'));
      }
    });
    _mediaKitDurationSubscription = player.stream.duration.listen((duration) {
      if (!playerIsCurrent()) return;
      _mediaKitLastDuration = duration;
      AppLogger.log(
        'RadioPlayer: MediaKit duration emitted duration=$duration station="${widget.station.name}"',
      );
    });
    _mediaKitBufferingSubscription =
        player.stream.buffering.listen((buffering) {
      if (!playerIsCurrent()) return;
      diagnostics?.record('buffering', {
        'stage': stage, 'value': buffering,
        'stageMs': stageClock.elapsedMilliseconds,
        'positionMs': _mediaKitLastPosition?.inMilliseconds,
      });
      _mediaKitBuffering = buffering;
      unawaited(_androidBackground.update(
        playing: _mediaKitPlaying, buffering: buffering,
      ));
      AppLogger.log(
        'RadioPlayer: MediaKit buffering emitted buffering=$buffering playing=$_mediaKitPlaying position=$_mediaKitLastPosition duration=$_mediaKitLastDuration',
      );
    });
    _mediaKitCompletedSubscription =
        player.stream.completed.listen((completed) {
      if (!playerIsCurrent()) return;
      _mediaKitCompleted = completed;
      AppLogger.log(
        'RadioPlayer: MediaKit completed emitted completed=$completed playing=$_mediaKitPlaying position=$_mediaKitLastPosition duration=$_mediaKitLastDuration buffering=$_mediaKitBuffering',
      );
    });
    _startMediaKitDiagnostics(player);

    if (selectRaiPreferredAudioTrack) {
      _mediaKitTracksSubscription = player.stream.tracks.listen((tracks) {
        unawaited(_selectMediaKitRaiPreferredAudioTrack(
          player,
          tracks,
          preferAudioDescription: preferRaiAudioDescription,
        ));
      });
      unawaited(_retrySelectMediaKitRaiPreferredAudioTrack(
        player,
        preferAudioDescription: preferRaiAudioDescription,
      ));
    }

    if (Platform.isIOS) {
      await _mediaCommands.invokeMethod(
        'setupMagicTap',
        widget.station.name,
      );
    }
    if (!playerIsCurrent()) return;
    if (enableRaiDirectAudioFallback) {
      _scheduleRaiDirectAudioFallback(player);
    } else if (raiNormalAudioFallbackUrl != null &&
        raiNormalAudioFallbackUrl.isNotEmpty &&
        raiNormalAudioFallbackUrl != playbackUrl) {
      _scheduleRaiNormalAudioFallback(
        player,
        raiNormalAudioFallbackUrl,
      );
    }
    try {
      await player.open(
        mk.Media(
          playbackUrl,
          httpHeaders: mediaKitHeaders,
        ),
      );
      // Pause can arrive from the lock screen while native open is pending.
      if (Platform.isAndroid && _streamUserPaused && _mediaKitPlayer == player) {
        await player.pause();
      }
    } catch (error) {
      if (!playerIsCurrent()) {
        await AppLogger.log(
          'RadioPlayer: MediaKit open superseded by a newer playback request; ignoring stale error: ${StreamDiagnosticsSession.redact(error.toString())}',
        );
        return;
      }
      diagnostics?.record('player_open_exception', {
        'stage': stage, 'stageMs': stageClock.elapsedMilliseconds,
        'category': StreamDiagnosticsSession.classifyError(error),
        'error': error.toString(),
      });
      _probeCurrentStream('open_exception');
      rethrow;
    }
    if (!playerIsCurrent()) {
      await AppLogger.log(
        'RadioPlayer: MediaKit open completed after playback was superseded; ignoring stale completion',
      );
      return;
    }
    diagnostics?.record('player_open_returned', {
      'stage': stage, 'stageMs': stageClock.elapsedMilliseconds,
      'positionMs': _mediaKitLastPosition?.inMilliseconds,
      'buffering': _mediaKitBuffering,
      'note': 'open_returned_is_not_playback_confirmation',
    });
    if (mounted && !_mediaKitVideoSettingApplied) {
      _mediaKitVideoSettingApplied = true;
      await _applyMediaKitVideoEnabled(player, _isVideoEnabled);
    }
    AppLogger.log(
      'RadioPlayer: MediaKit open completed station="${widget.station.name}" playing=$_mediaKitPlaying buffering=$_mediaKitBuffering position=$_mediaKitLastPosition duration=$_mediaKitLastDuration preferRaiAD=$preferRaiAudioDescription',
    );
  }

  Future<void> _retryStreamPlayback() async {
    if (!mounted || _streamRetryInProgress || widget.tvChannel == null) return;
    _streamDiagnostics?.record('manual_retry');
    _nativeTvFallbackSelected = false;
    _raiNativeRestartCount = 0;
    setState(() => _streamRetryInProgress = true);
    try {
      // _play resolves the RAI relinker again; no expired stream is reused.
      // Request tokens invalidate all callbacks belonging to the old attempt.
      await _play(reconnecting: true);
    } finally {
      if (mounted) setState(() => _streamRetryInProgress = false);
    }
  }

  void _beginStreamReconnection(int requestId) {
    if (!mounted || requestId != _playRequestId) {
      return;
    }
    setState(() {
      _streamRecovery.reconnect();
      _error = null;
    });
    _streamDiagnostics?.record('reconnecting', {'stage': _mediaKitStage});
    _scheduleStreamConnectionNotice(requestId);
  }

  void _setStreamFailure(int requestId) {
    if (!mounted || requestId != _playRequestId) {
      return;
    }
    final message = AppLocalizations.of(context).streamPlaybackRetryMessage;
    _streamConnectionTimer?.cancel();
    setState(() {
      _streamRecovery.fail();
      _error = message;
      _loading = false;
    });
  }

  void _scheduleStreamConnectionNotice(int requestId) {
    _streamConnectionTimer?.cancel();
    if (widget.tvChannel == null) return;
    // UI deadline only: no new retries, timeouts or stops in native playback.
    _streamConnectionTimer = Timer(const Duration(seconds: 20), () {
      if (!mounted ||
          requestId != _playRequestId ||
          _streamRecovery.hasProgress ||
          _streamUserPaused) {
        return;
      }
      // Some live streams expose buffered media before their position clock.
      // Do not turn that into a spurious startup error on a working channel.
      if ((_mediaKitLastDuration ?? Duration.zero) > Duration.zero &&
          _mediaKitPlaying &&
          !_mediaKitBuffering) {
        return;
      }
      _streamDiagnostics?.record('startup_wait_exceeded', {
        'stage': _mediaKitStage,
        'playerPresent': _mediaKitPlayer != null || _raiNativeActive,
        'nativeEngine': _raiNativeActive ? (Platform.isAndroid ? 'ExoPlayer' : 'AVPlayer') : 'MediaKit',
        'nativeDisposePending': _mediaKitDisposeInFlight != null,
        'positionMs': _mediaKitLastPosition?.inMilliseconds,
        'buffering': _mediaKitBuffering,
      });
      _probeCurrentStream('startup_wait_exceeded');
      if (_raiNativeActive && !_raiNativeFallbackInProgress) {
        unawaited(_recoverRaiNative(reason: 'startup_wait_exceeded'));
        return;
      }
      // A slow startup is not a playback failure. Keep waiting for progress
      // or an actual player error, without showing a premature retry prompt.
    });
  }

  void _probeCurrentStream(String reason) {
    final url = _mediaKitPlaybackUrl;
    final diagnostics = _mediaKitDiagnosticsSession;
    if (url == null ||
        diagnostics == null ||
        diagnostics != _streamDiagnostics) {
      return;
    }
    unawaited(diagnostics.probeFailure(
      url: url,
      stage: _mediaKitStage,
      reason: reason,
      headers: _mediaKitHttpHeaders(),
    ));
  }

  void _scheduleRaiDirectAudioFallback(mk.Player player) {
    final requestId = _playRequestId;
    _raiDirectAudioFallbackTimer?.cancel();
    _raiDirectAudioFallbackTimer = Timer(const Duration(seconds: 6), () {
      _raiDirectAudioFallbackTimer = null;
      if (!mounted || requestId != _playRequestId ||
          _mediaKitPlayer != player ||
          _raiDirectAudioFallbackInProgress ||
          _isVideoEnabled) {
        return;
      }

      final position = _mediaKitLastPosition ?? Duration.zero;
      final duration = _mediaKitLastDuration ?? Duration.zero;
      if (position > Duration.zero || duration > Duration.zero) {
        unawaited(AppLogger.log(
          'RadioPlayer: RAI direct-audio fallback not needed after 6s; primary playback has progress position=$position duration=$duration',
        ));
        return;
      }

      unawaited(_activateRaiDirectAudioFallback(player));
    });
  }

  Future<void> _activateRaiDirectAudioFallback(mk.Player stalledPlayer) async {
    if (!mounted ||
        _mediaKitPlayer != stalledPlayer ||
        _raiDirectAudioFallbackInProgress ||
        _isVideoEnabled) {
      return;
    }

    final requestId = _playRequestId;
    final diagnostics = _streamDiagnostics;
    _raiDirectAudioFallbackInProgress = true;
    _raiRecoverySourcePlayer = stalledPlayer;
    _beginStreamReconnection(requestId);
    _probeCurrentStream('master_startup_stalled');
    try {
      await AppLogger.log(
        'RadioPlayer: RAI primary MediaKit playback stalled for 6s; resolving a fresh direct-audio fallback station="${widget.station.name}" position=$_mediaKitLastPosition duration=$_mediaKitLastDuration buffering=$_mediaKitBuffering playing=$_mediaKitPlaying',
      );

      final channel = widget.tvChannel;
      if (channel == null || !mounted || requestId != _playRequestId) return;
      final streams = await TvService().resolveAudioDescriptionStreams(
        channel, diagnostics: diagnostics,
      );

      if (!mounted || requestId != _playRequestId ||
          _mediaKitPlayer != stalledPlayer ||
          _isVideoEnabled) {
        return;
      }

      // Il relinker può impiegare qualche istante. Se nel frattempo il master
      // originale ha iniziato davvero a riprodurre, non lo interrompiamo.
      final position = _mediaKitLastPosition ?? Duration.zero;
      final duration = _mediaKitLastDuration ?? Duration.zero;
      if (position > Duration.zero || duration > Duration.zero) {
        await AppLogger.log(
          'RadioPlayer: RAI primary playback recovered while resolving fallback; keeping current stream position=$position duration=$duration',
        );
        return;
      }

      final selectedAudioUrl = !_preferRaiAudioDescription &&
              streams.hasAudioDescription
          ? streams.normalAudioUrl
          : streams.audioUrl;
      final selectedAudioIsDescription = _preferRaiAudioDescription &&
          streams.hasAudioDescription &&
          selectedAudioUrl == streams.audioUrl;
      final normalAudioFallbackUrl = selectedAudioIsDescription &&
              streams.normalAudioUrl != streams.videoUrl &&
              streams.normalAudioUrl != selectedAudioUrl
          ? streams.normalAudioUrl
          : null;

      await _stopStalledRaiMediaKitPlayer(
        stalledPlayer,
        stage: 'master',
      );
      if (!mounted || requestId != _playRequestId ||
          _mediaKitPlayer != stalledPlayer || _isVideoEnabled) {
        return;
      }

      await AppLogger.log(
        'RadioPlayer: RAI direct-audio fallback starting with fresh relinker URL '
        'preferAD=$_preferRaiAudioDescription selectedAD=$selectedAudioIsDescription '
        'url=${StreamDiagnosticsSession.safeUrl(selectedAudioUrl)} '
        'normalFallback=${normalAudioFallbackUrl == null ? 'none' : StreamDiagnosticsSession.safeUrl(normalAudioFallbackUrl)}',
      );
      await _playMediaKitVideo(
        streamUrl: selectedAudioUrl,
        preferRaiAudioDescription: false,
        enableRaiDirectAudioFallback: false,
        raiNormalAudioFallbackUrl: normalAudioFallbackUrl,
        playRequestId: requestId,
        diagnosticStage: 'compatibility_recovery',
      );
    } catch (error) {
      await AppLogger.log(
        'RadioPlayer: RAI direct-audio fallback failed: ${StreamDiagnosticsSession.redact(error.toString())}',
      );
      _setStreamFailure(requestId);
    } finally {
      if (requestId == _playRequestId) _raiDirectAudioFallbackInProgress = false;
      if (identical(_raiRecoverySourcePlayer, stalledPlayer)) {
        _raiRecoverySourcePlayer = null;
      }
    }
  }

  void _scheduleRaiNormalAudioFallback(
    mk.Player player,
    String normalAudioUrl,
  ) {
    final requestId = _playRequestId;
    _raiDirectAudioFallbackTimer?.cancel();
    _raiDirectAudioFallbackTimer = Timer(const Duration(seconds: 6), () {
      _raiDirectAudioFallbackTimer = null;
      if (!mounted || requestId != _playRequestId ||
          _mediaKitPlayer != player ||
          _raiNormalAudioFallbackInProgress ||
          _isVideoEnabled) {
        return;
      }

      final position = _mediaKitLastPosition ?? Duration.zero;
      final duration = _mediaKitLastDuration ?? Duration.zero;
      if (position > Duration.zero || duration > Duration.zero) {
        unawaited(AppLogger.log(
          'RadioPlayer: RAI direct AD fallback not needed after 6s; direct AD has progress position=$position duration=$duration',
        ));
        return;
      }

      unawaited(_activateRaiNormalAudioFallback(player, normalAudioUrl));
    });
  }

  Future<void> _activateRaiNormalAudioFallback(
    mk.Player stalledPlayer,
    String normalAudioUrl,
  ) async {
    if (!mounted ||
        _mediaKitPlayer != stalledPlayer ||
        _raiNormalAudioFallbackInProgress ||
        _isVideoEnabled) {
      return;
    }

    final position = _mediaKitLastPosition ?? Duration.zero;
    final duration = _mediaKitLastDuration ?? Duration.zero;
    if (position > Duration.zero || duration > Duration.zero) {
      await AppLogger.log(
        'RadioPlayer: RAI direct AD recovered before ITA fallback; keeping current stream position=$position duration=$duration',
      );
      return;
    }

    final requestId = _playRequestId;
    _raiNormalAudioFallbackInProgress = true;
    _raiRecoverySourcePlayer = stalledPlayer;
    _beginStreamReconnection(requestId);
    _probeCurrentStream('direct_ad_startup_stalled');
    try {
      await AppLogger.log(
        'RadioPlayer: RAI direct AD stalled for 6s; falling back to direct ITA station="${widget.station.name}" url=${StreamDiagnosticsSession.safeUrl(normalAudioUrl)}',
      );
      await _stopStalledRaiMediaKitPlayer(
        stalledPlayer,
        stage: 'direct AD',
      );
      if (!mounted || requestId != _playRequestId ||
          _mediaKitPlayer != stalledPlayer || _isVideoEnabled) {
        return;
      }
      await _playMediaKitVideo(
        streamUrl: normalAudioUrl,
        preferRaiAudioDescription: false,
        enableRaiDirectAudioFallback: false,
        playRequestId: requestId,
        diagnosticStage: 'direct_ita_fallback',
      );
    } catch (error) {
      await AppLogger.log(
        'RadioPlayer: RAI direct ITA fallback failed: ${StreamDiagnosticsSession.redact(error.toString())}',
      );
      _setStreamFailure(requestId);
    } finally {
      if (requestId == _playRequestId) _raiNormalAudioFallbackInProgress = false;
      if (identical(_raiRecoverySourcePlayer, stalledPlayer)) {
        _raiRecoverySourcePlayer = null;
      }
    }
  }

  Future<void> _stopStalledRaiMediaKitPlayer(
    mk.Player player, {
    required String stage,
  }) async {
    if (_mediaKitPlayer != player) return;
    final diagnostics = _mediaKitDiagnosticsSession;
    final clock = Stopwatch()..start();
    diagnostics?.record('native_stop_start', {'stage': stage});
    try {
      await AppLogger.log(
        'RadioPlayer: RAI stalled playback stop before dispose stage=$stage',
      );
      await player.stop().timeout(const Duration(seconds: 2));
      diagnostics?.record('native_stop_end', {
        'stage': stage, 'elapsedMs': clock.elapsedMilliseconds,
      });
      await AppLogger.log(
        'RadioPlayer: RAI stalled playback stop completed stage=$stage',
      );
    } on TimeoutException {
      diagnostics?.record('native_stop_wait_timeout', {
        'stage': stage, 'elapsedMs': clock.elapsedMilliseconds,
        'note': 'native_operation_may_still_be_pending',
      });
      await AppLogger.log(
        'RadioPlayer: RAI stalled playback stop timed out after 2s stage=$stage; continuing with normal dispose',
      );
    } catch (error) {
      await AppLogger.log(
        'RadioPlayer: RAI stalled playback stop failed stage=$stage error=${StreamDiagnosticsSession.redact(error.toString())}; continuing with normal dispose',
      );
    }
  }

  Map<String, String> _mediaKitHttpHeaders() {
    final tvHeaders = widget.tvChannel?.playbackHeaders ?? const {};
    if (tvHeaders.isNotEmpty) {
      return tvHeaders;
    }

    return const {
      'User-Agent':
          'Mozilla/5.0 (iPhone; CPU iPhone OS 17_0 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/17.0 Mobile/15E148 Safari/604.1',
    };
  }

  Future<void> _retrySelectMediaKitRaiPreferredAudioTrack(
    mk.Player player, {
    required bool preferAudioDescription,
  }) async {
    for (final delay in const [
      Duration(milliseconds: 500),
      Duration(seconds: 1),
      Duration(seconds: 2),
      Duration(seconds: 4),
    ]) {
      await Future.delayed(delay);
      if (!mounted ||
          _mediaKitPlayer != player ||
          _mediaKitRaiAudioTrackApplied) {
        return;
      }
      try {
        final tracks = (player.state as dynamic).tracks;
        await _selectMediaKitRaiPreferredAudioTrack(
          player,
          tracks,
          preferAudioDescription: preferAudioDescription,
        );
      } catch (error) {
        AppLogger.log(
          'RadioPlayer: RAI preferred audio track retry not ready yet: $error',
        );
      }
    }
  }

  Future<void> _selectMediaKitRaiPreferredAudioTrack(
    mk.Player player,
    dynamic tracks, {
    required bool preferAudioDescription,
  }) async {
    if (!mounted ||
        _mediaKitPlayer != player ||
        _mediaKitRaiAudioTrackApplied) {
      return;
    }

    try {
      final audioTracks =
          List<dynamic>.from((tracks as dynamic).audio as Iterable);
      if (audioTracks.isEmpty) return;

      dynamic describedTrack;
      dynamic italianTrack;
      for (final track in audioTracks) {
        final language = _mediaKitTrackField(track, 'language').toLowerCase();
        final title = _mediaKitTrackField(track, 'title').toLowerCase();
        final id = _mediaKitTrackField(track, 'id');
        AppLogger.log(
          'RadioPlayer: MediaKit audio track candidate id=$id language=$language title=$title',
        );

        if (describedTrack == null &&
            (language == 'des' ||
                title.contains('audiodescri') ||
                title.contains('audio descri'))) {
          describedTrack = track;
        }
        if (italianTrack == null &&
            (language == 'ita' ||
                language == 'it' ||
                title.contains('italiano'))) {
          italianTrack = track;
        }
      }

      final selectedTrack = preferAudioDescription
          ? (describedTrack ?? italianTrack)
          : italianTrack;
      if (selectedTrack == null) return;

      await player.setAudioTrack(selectedTrack);
      _mediaKitRaiAudioTrackApplied = true;
      await AppLogger.log(
        'RadioPlayer: MediaKit selected RAI preferred audio track preferAD=$preferAudioDescription '
        'id=${_mediaKitTrackField(selectedTrack, 'id')} '
        'language=${_mediaKitTrackField(selectedTrack, 'language')} '
        'title=${_mediaKitTrackField(selectedTrack, 'title')}',
      );
    } catch (error) {
      AppLogger.log(
        'RadioPlayer: failed to select RAI preferred audio track: $error',
      );
    }
  }

  String _mediaKitTrackField(dynamic track, String fieldName) {
    try {
      final value = switch (fieldName) {
        'id' => (track as dynamic).id,
        'language' => (track as dynamic).language,
        'title' => (track as dynamic).title,
        _ => null,
      };
      return value?.toString() ?? '';
    } catch (_) {
      return '';
    }
  }

  void _startMediaKitDiagnostics(mk.Player player) {
    _mediaKitDiagnosticsTimer?.cancel();
    _mediaKitDiagnosticsTimer =
        Timer.periodic(const Duration(seconds: 5), (timer) {
      if (!mounted || _mediaKitPlayer != player) {
        timer.cancel();
        return;
      }
      final lastProgress = _mediaKitLastProgressAt;
      final stallText = lastProgress == null
          ? 'unknown'
          : '${DateTime.now().difference(lastProgress).inSeconds}s';
      AppLogger.log(
        'RadioPlayer: MediaKit heartbeat station="${widget.station.name}" playing=$_mediaKitPlaying buffering=$_mediaKitBuffering completed=$_mediaKitCompleted position=$_mediaKitLastPosition duration=$_mediaKitLastDuration stalledFor=$stallText videoEnabled=$_isVideoEnabled videoApplied=$_mediaKitVideoSettingApplied volume=$_mediaKitVolume',
      );
      if (!_streamUserPaused && lastProgress != null &&
          (_mediaKitBuffering ||
              (_mediaKitLastDuration ?? Duration.zero) == Duration.zero) &&
          DateTime.now().difference(lastProgress) >= const Duration(seconds: 10)) {
        _probeCurrentStream('playback_stalled');
      }
      if (_shouldRecoverMediaKitDashStall(player)) {
        unawaited(_recoverMediaKitDashStall(player));
      }
    });
  }

  bool _shouldPreemptivelyRefreshMediaKitDashLiveWindow(mk.Player player) {
    if (Platform.isAndroid && _streamUserPaused) return false;
    if (!_requiresVideoPlayback || _mediaKitPlayer != player) return false;
    if (_mediaKitAutoRecoveryInProgress) return false;
    if (!_mediaKitPlaying || _mediaKitCompleted) return false;
    if (_mediaKitBuffering) return false;

    final position = _mediaKitLastPosition;
    final duration = _mediaKitLastDuration;
    if (position == null || duration == null) return false;

    // DASH/HBBTV live streams such as La7 Cinema can expose a short finite
    // window of about 36 seconds. Refresh just before the end of that window,
    // while playback is still alive, so the user should hear much less of the
    // stall than with a recovery after buffering has already started.
    if (duration < const Duration(seconds: 20)) return false;
    if (position < const Duration(seconds: 10)) return false;

    final remaining = duration - position;
    if (remaining > const Duration(seconds: 3)) return false;

    final lastRecovery = _mediaKitLastAutoRecoveryAt;
    if (lastRecovery != null &&
        DateTime.now().difference(lastRecovery) < const Duration(seconds: 20)) {
      return false;
    }

    return true;
  }

  bool _shouldRecoverMediaKitDashStall(mk.Player player) {
    if (Platform.isAndroid && _streamUserPaused) return false;
    if (!_requiresVideoPlayback || _mediaKitPlayer != player) return false;
    if (_mediaKitAutoRecoveryInProgress) return false;
    if (!_mediaKitPlaying || !_mediaKitBuffering || _mediaKitCompleted) {
      return false;
    }

    final position = _mediaKitLastPosition;
    final duration = _mediaKitLastDuration;
    final lastProgress = _mediaKitLastProgressAt;
    if (position == null || duration == null || lastProgress == null) {
      return false;
    }

    final stalledFor = DateTime.now().difference(lastProgress);
    if (stalledFor < const Duration(seconds: 7)) return false;

    // La7 Cinema and similar HBBTV DASH live streams can expose a short
    // moving window as a finite duration. On iOS/MediaKit the stream may
    // reach the end of that window, keep reporting playing=true, then stay
    // buffering forever until the MPD is reopened. Recover only when we are
    // clearly stalled near the end of the current window.
    final nearLiveWindowEnd = duration > Duration.zero &&
        duration - position <= const Duration(seconds: 2);
    if (!nearLiveWindowEnd) return false;

    final lastRecovery = _mediaKitLastAutoRecoveryAt;
    if (lastRecovery != null &&
        DateTime.now().difference(lastRecovery) < const Duration(seconds: 20)) {
      return false;
    }

    return true;
  }

  Future<void> _recoverMediaKitDashStall(mk.Player player) async {
    await _refreshMediaKitDashLiveWindow(player, reason: 'stalled');
  }

  Future<void> _refreshMediaKitDashLiveWindow(
    mk.Player player, {
    required String reason,
  }) async {
    if ((Platform.isAndroid && _streamUserPaused) ||
        _mediaKitAutoRecoveryInProgress || _mediaKitPlayer != player) {
      return;
    }
    _mediaKitAutoRecoveryInProgress = true;
    _mediaKitLastAutoRecoveryAt = DateTime.now();
    final remaining =
        (_mediaKitLastDuration != null && _mediaKitLastPosition != null)
            ? _mediaKitLastDuration! - _mediaKitLastPosition!
            : null;
    AppLogger.log(
      'RadioPlayer: MediaKit DASH live window refresh reason=$reason station="${widget.station.name}" position=$_mediaKitLastPosition duration=$_mediaKitLastDuration remaining=$remaining buffering=$_mediaKitBuffering playing=$_mediaKitPlaying videoEnabled=$_isVideoEnabled',
    );
    try {
      await _play();
    } catch (error) {
      AppLogger.log(
        'RadioPlayer: MediaKit DASH live window refresh failed reason=$reason error=$error',
      );
    } finally {
      _mediaKitAutoRecoveryInProgress = false;
    }
  }

  Future<void> _stabilizeMediaKitAfterStart(mk.Player player) async {
    // Some DASH/MPD HBBTV streams on iOS need the stream to start before
    // applying playback parameters. Do not select tracks before play here:
    // that can break some channels. This only reapplies the volume shortly
    // after startup, which is safe and helps streams that become silent while
    // still reporting a playing state.
    for (final delay in const [Duration(seconds: 2), Duration(seconds: 6)]) {
      await Future.delayed(delay);
      if (!mounted || _mediaKitPlayer != player || !_mediaKitPlaying) return;
      try {
        await player.setVolume(_mediaKitVolume * 100);
        AppLogger.log(
          'RadioPlayer: MediaKit volume re-applied after start volume=$_mediaKitVolume delay=${delay.inSeconds}s',
        );
      } catch (error) {
        AppLogger.log(
          'RadioPlayer: failed to re-apply MediaKit volume after start: $error',
        );
      }
    }
  }

  Future<void> _stop() async {
    _cancelSongRecognition();
    if (Platform.isAndroid) {
      _streamUserPaused = true;
      _streamConnectionTimer?.cancel();
      _raiDirectAudioFallbackTimer?.cancel();
      _raiDirectAudioFallbackTimer = null;
      await _androidBackground.stop();
    }
    if (_raiNativeActive) {
      _streamUserPaused = true;
      _streamDiagnostics?.record('user_pause', {'stage': _mediaKitStage});
      await _raiNativePlayer.pause();
      return;
    }
    if (_mediaKitPlayer != null) {
      await _mediaKitPlayer!.pause();
      if (Platform.isAndroid) _mediaKitPlaying = false;
      if (_mediaKitIsMpd) {
        await _disableMpdWakelock();
      }
      if (mounted) {
        setState(() {});
      }
    } else if (_videoController != null) {
      await _videoController!.pause();
      setState(() {});
    } else {
      await _audio.stop();
    }
  }

  Future<void> _enableMpdWakelock() async {
    if (!(Platform.isIOS || Platform.isAndroid)) return;
    _mpdWakelockRequested = true;
    try {
      // La chiamata è intenzionalmente ripetuta: _audio.stop() può avere
      // disattivato il wakelock durante la riapertura della finestra MPD.
      await WakelockPlus.enable();
      await AppLogger.log('RadioPlayer: MPD wakelock enabled');
    } catch (error) {
      await AppLogger.log(
        'RadioPlayer: MPD wakelock enable failed: $error',
      );
    }
  }

  Future<void> _disableMpdWakelock() async {
    if (!_mpdWakelockRequested || !(Platform.isIOS || Platform.isAndroid)) {
      return;
    }
    _mpdWakelockRequested = false;
    try {
      await WakelockPlus.disable();
      await AppLogger.log('RadioPlayer: MPD wakelock disabled');
    } catch (error) {
      await AppLogger.log(
        'RadioPlayer: MPD wakelock disable failed: $error',
      );
    }
  }

  Future<bool> _applyMediaKitVideoEnabled(
    mk.Player player,
    bool enable,
  ) async {
    try {
      await player.setVideoTrack(
        enable ? mk.VideoTrack.auto() : mk.VideoTrack.no(),
      );
      AppLogger.log(
        'RadioPlayer: MediaKit video ${enable ? 'enabled' : 'disabled'} after start',
      );
      return true;
    } catch (error) {
      AppLogger.log(
        'RadioPlayer: failed to apply MediaKit video setting after start: $error',
      );
      return false;
    }
  }

  Future<void> _applyTvMediaKitVideoSetting(bool enable) async {
    await _settings.setVideoEnabled(enable);
    if (!mounted) return;

    final player = _mediaKitPlayer;
    if (player == null) {
      await _play();
      return;
    }

    _mediaKitVideoSettingApplied = true;
    final applied = await _applyMediaKitVideoEnabled(player, enable);
    if (!mounted || _mediaKitPlayer != player) return;
    if (!applied) {
      AppLogger.log(
        'RadioPlayer: restarting TV MediaKit because the video track setting could not be applied',
      );
      await _play();
      return;
    }
    setState(() {});
  }

  Future<void> _applyMpdVideoSetting(bool enable) async {
    await _settings.setVideoEnabled(enable);
    if (!mounted) return;
    AppLogger.log(
      'RadioPlayer: MPD video setting changed to $enable; restarting DASH stream to apply cleanly position=$_mediaKitLastPosition duration=$_mediaKitLastDuration buffering=$_mediaKitBuffering playing=$_mediaKitPlaying',
    );
    await _play();
  }

  void _setMediaKitVolume(double value) {
    final clamped = value.clamp(0.0, 1.0).toDouble();
    setState(() => _mediaKitVolume = clamped);
    unawaited(_settings.saveMediaVolume(clamped));
    if (_raiNativeActive) {
      unawaited(_raiNativePlayer.setVolume(clamped).catchError((error) {
        AppLogger.log('RadioPlayer: failed to set RAI AVPlayer volume: $error');
      }));
    }
    final player = _mediaKitPlayer;
    if (player != null) {
      unawaited(player.setVolume(clamped * 100).catchError((error) {
        AppLogger.log('RadioPlayer: failed to set MediaKit volume: $error');
      }));
    }
  }

  void _setVideoPlayerVolume(double value) {
    final clamped = value.clamp(0.0, 1.0).toDouble();
    setState(() => _videoPlayerVolume = clamped);
    unawaited(_settings.saveMediaVolume(clamped));
    final controller = _videoController;
    if (controller != null) {
      unawaited(controller.setVolume(clamped).catchError((error) {
        AppLogger.log('RadioPlayer: failed to set video_player volume: $error');
      }));
    }
  }

  Future<void> _toggleVideoPlayback() async {
    if (_raiNativeActive) {
      if (Platform.isAndroid) {
        if (_raiNativePlaying) { await _stop(); return; }
        _streamUserPaused = false;
        await _androidBackground.start(title: widget.station.name,
            pauseLabel: AppLocalizations.of(context).pause);
        if (!mounted || _streamUserPaused || !_raiNativeActive) return;
      }
      if (_raiNativePlaying) {
        _streamUserPaused = true;
        _raiNativeStability.reset();
        _raiNativeStallTimer?.cancel();
        _raiNativeStallTimer = null;
        _streamDiagnostics?.record('user_pause', {'stage': _mediaKitStage});
        await _raiNativePlayer.pause();
        if (Platform.isIOS) {
          await _mediaCommands.invokeMethod('setMagicTapPlaying', false);
        }
      } else {
        _streamUserPaused = false;
        _streamDiagnostics?.record('user_play', {'stage': _mediaKitStage});
        if (!_streamRecovery.hasProgress) {
          _scheduleStreamConnectionNotice(_playRequestId);
        }
        await _raiNativePlayer.play();
        if (Platform.isIOS) {
          await _mediaCommands.invokeMethod('setMagicTapPlaying', true);
        }
      }
      return;
    }

    final mediaKitPlayer = _mediaKitPlayer;
    if (mediaKitPlayer != null) {
      if (_mediaKitPlaying) {
        _streamUserPaused = true;
        _streamDiagnostics?.record('user_pause', {'stage': _mediaKitStage});
        if (Platform.isAndroid) {
          await _stop();
        } else {
          await mediaKitPlayer.pause();
          if (_mediaKitIsMpd) await _disableMpdWakelock();
        }
      } else {
        if (_mediaKitIsMpd) {
          await _enableMpdWakelock();
        }
        if (!mounted) return;
        try {
          _streamUserPaused = false;
          await _androidBackground.start(
            title: widget.station.name,
            pauseLabel: AppLocalizations.of(context).pause,
          );
          if (!mounted || _streamUserPaused || _mediaKitPlayer != mediaKitPlayer) return;
          _streamDiagnostics?.record('user_play', {'stage': _mediaKitStage});
          if (!_streamRecovery.hasProgress) {
            _scheduleStreamConnectionNotice(_playRequestId);
          }
          await mediaKitPlayer.play();
        } catch (_) {
          await _androidBackground.stop();
          if (_mediaKitIsMpd) {
            await _disableMpdWakelock();
          }
          rethrow;
        }
      }
      return;
    }

    final controller = _videoController;
    if (controller == null || !controller.value.isInitialized) return;
    if (controller.value.isPlaying) {
      await controller.pause();
      if (Platform.isIOS) {
        await _mediaCommands.invokeMethod('setMagicTapPlaying', false);
      }
    } else {
      await controller.play();
      if (Platform.isIOS) {
        await _mediaCommands.invokeMethod('setMagicTapPlaying', true);
      }
    }
    if (mounted) setState(() {});
  }

  void _toggleVideo(bool enable) {
    _streamDiagnostics?.record('video_mode_change', {
      'stage': _mediaKitStage, 'enabled': enable,
      'positionMs': _mediaKitLastPosition?.inMilliseconds,
    });
    AppLogger.log(
      'RadioPlayer: enable video switch changed enable=$enable requiresVideoPlayback=$_requiresVideoPlayback requiresRaiADMediaKit=$_requiresRaiAudioDescriptionMediaKitPlayback position=$_mediaKitLastPosition duration=$_mediaKitLastDuration buffering=$_mediaKitBuffering playing=$_mediaKitPlaying',
    );
    setState(() => _isVideoEnabled = enable);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || _isVideoEnabled != enable) return;
      if (_raiNativeActive) {
        unawaited(_settings.setVideoEnabled(enable));
        unawaited(_raiNativePlayer.setVideoEnabled(enable));
        setState(() {});
      } else if (_requiresVideoPlayback) {
        // I live DASH mantengono il riavvio già previsto, perché alcuni MPD
        // applicano in modo affidabile il cambio traccia solo alla riapertura.
        unawaited(_applyMpdVideoSetting(enable));
      } else if (_requiresTvMediaKitPlayback) {
        unawaited(_applyTvMediaKitVideoSetting(enable));
      } else {
        unawaited(_applyVideoSetting(enable));
      }
    });
  }

  Future<void> _applyVideoSetting(bool enable) async {
    await _settings.setVideoEnabled(enable);
    await _play();
  }

  Future<void> _toggleFavorite() async {
    final l10n = AppLocalizations.of(context);
    if (widget.tvChannel != null) {
      final service = TvService();
      final channel = widget.tvChannel!;
      final favorites = await service.loadFavorites();
      final alreadyFavorite = favorites.any(
        (item) => service.isSameFavoriteChannel(item, channel),
      );
      final next = alreadyFavorite
          ? favorites
              .where((item) => !service.isSameFavoriteChannel(item, channel))
              .toList()
          : [...favorites, channel];
      await service.saveFavorites(next, explicitlyRemoved: alreadyFavorite ? favorites.where((favorite) => service.isSameFavoriteChannel(favorite, channel)).map((favorite) => favorite.name).toList() : []);
      if (!mounted) return;
      setState(() => _isFavorite = !alreadyFavorite);
      showStatusMessage(
          context,
          alreadyFavorite
              ? l10n.radioFavoriteRemoved(channel.name)
              : l10n.radioFavoriteAdded(channel.name));
      return;
    }

    final service = RadioService();
    final favorites = await service.loadFavorites();
    final alreadyFavorite = favorites.any(
      (item) => item.streamUrl == widget.station.streamUrl,
    );
    final next = alreadyFavorite
        ? favorites
            .where((item) => item.streamUrl != widget.station.streamUrl)
            .toList()
        : [...favorites, widget.station];
    await service.saveFavorites(next, explicitlyRemoved: alreadyFavorite ? [widget.station.streamUrl] : []);
    if (!mounted) return;
    setState(() => _isFavorite = !alreadyFavorite);
    showStatusMessage(
        context,
        alreadyFavorite
            ? l10n.radioFavoriteRemoved(widget.station.name)
            : l10n.radioFavoriteAdded(widget.station.name));
  }

  Future<void> _toggleRecordingPause() async {
    try {
      await _recordingService.toggleRecordingPause();
    } catch (error) {
      await AppLogger.log('Recording pause/resume failed: $error');
      if (!mounted) return;
      final l10n = AppLocalizations.of(context);
      showStatusMessage(context, l10n.recordingError(l10n.technicalErrorGeneric));
    }
  }

  Widget _recordingPauseButton(AppLocalizations l10n) => FilledButton.icon(
    onPressed: _recordingService.isRecordingTransitioning ? null : _toggleRecordingPause,
    icon: Icon(_recordingService.isPaused ? Icons.fiber_manual_record : Icons.pause),
    label: Text(_recordingService.isPaused ? l10n.resumeRecording : l10n.pauseRecording),
  );

  Future<void> _toggleRecording() async {
    try {
      if (_recording) {
        await _stopRecordingNow();
        return;
      }
      if (_anotherRecordingActive) {
        return;
      }
      await _startRecordingNow();
    } catch (error) {
      if (!mounted) return;
      showStatusMessage(
        context,
        AppLocalizations.of(context).recordingError(AppLocalizations.of(context).technicalErrorGeneric),
      );
    }
  }

  Future<File?> _stopRecordingNow({bool showMessage = true}) async {
    final l10n = AppLocalizations.of(context);
    final file = await _recordingService.stopActive();
    if (!mounted) return file;
    if (showMessage) {
      showStatusMessage(
        context,
        l10n.recordingSaved(
          file == null ? '' : p.basenameWithoutExtension(file.path),
        ),
      );
    }
    return file;
  }

  Future<File> _startRecordingNow({
    String? titleOverride,
    bool showMessage = true,
  }) async {
    final l10n = AppLocalizations.of(context);
    final file = await _recordingService.startNow(
      _recordingTarget,
      titleOverride: titleOverride,
    );
    if (!mounted) return file;
    if (showMessage) {
      showStatusMessage(context, l10n.recordingStarted);
    }
    return file;
  }

  Future<TimeOfDay?> _showScheduledRecordingTimePicker({
    required BuildContext context,
    required TimeOfDay initialTime,
    required String title,
  }) async {
    int selectedHour = initialTime.hour;
    int selectedMinute = initialTime.minute;

    String twoDigits(int value) => value.toString().padLeft(2, '0');
    int clampInt(int value, int min, int max) => value.clamp(min, max).toInt();

    return showDialog<TimeOfDay>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            final l10n = AppLocalizations.of(context);
            final nextHour = twoDigits(clampInt(selectedHour + 1, 0, 23));
            final previousHour = twoDigits(clampInt(selectedHour - 1, 0, 23));
            final nextMinute = twoDigits(clampInt(selectedMinute + 1, 0, 59));
            final previousMinute =
                twoDigits(clampInt(selectedMinute - 1, 0, 59));

            void setHour(int value) {
              setDialogState(() {
                selectedHour = clampInt(value, 0, 23);
              });
            }

            void setMinute(int value) {
              setDialogState(() {
                selectedMinute = clampInt(value, 0, 59);
              });
            }

            Widget buildValueSlider({
              required String visibleLabel,
              required String semanticsLabel,
              required int value,
              required int min,
              required int max,
              required String increasedValue,
              required String decreasedValue,
              required ValueChanged<int> onChanged,
            }) {
              final valueText = twoDigits(value);
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ExcludeSemantics(
                    child: Text('$visibleLabel: $valueText'),
                  ),
                  Semantics(
                    slider: true,
                    label: semanticsLabel,
                    value: valueText,
                    increasedValue: increasedValue,
                    decreasedValue: decreasedValue,
                    onIncrease: () => onChanged(value + 1),
                    onDecrease: () => onChanged(value - 1),
                    child: ExcludeSemantics(
                      child: Slider(
                        value: value.toDouble(),
                        min: min.toDouble(),
                        max: max.toDouble(),
                        divisions: max - min,
                        label: valueText,
                        onChanged: (newValue) => onChanged(newValue.round()),
                      ),
                    ),
                  ),
                ],
              );
            }

            return AlertDialog(
              title: Text(title),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  buildValueSlider(
                    visibleLabel: l10n.radioScheduleHours,
                    semanticsLabel: l10n.radioScheduleSelectHours,
                    value: selectedHour,
                    min: 0,
                    max: 23,
                    increasedValue: nextHour,
                    decreasedValue: previousHour,
                    onChanged: setHour,
                  ),
                  const SizedBox(height: 16),
                  buildValueSlider(
                    visibleLabel: l10n.radioScheduleMinutes,
                    semanticsLabel: l10n.radioScheduleSelectMinutes,
                    value: selectedMinute,
                    min: 0,
                    max: 59,
                    increasedValue: nextMinute,
                    decreasedValue: previousMinute,
                    onChanged: setMinute,
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(dialogContext),
                  child: Text(l10n.cancel),
                ),
                FilledButton(
                  onPressed: () => Navigator.pop(
                    dialogContext,
                    TimeOfDay(hour: selectedHour, minute: selectedMinute),
                  ),
                  child: Text(l10n.ok),
                ),
              ],
            );
          },
        );
      },
    );
  }

  bool get _canScheduleRecording => RecordingFeatureAccess.canAccessRecordings(
        AppLocalizations.of(context).localeName,
        _isRecordingFeatureUnlocked,
      );

  Future<void> _showScheduleRecordingDialog() async {
    if (!_canScheduleRecording) return;
    if (widget.tvChannel == null) {
      await showRadioScheduleRecordingAction(context, widget.station);
      return;
    }
    final l10n = AppLocalizations.of(context);
    if (_recordingService.hasAnyActiveRecording) {
      showStatusMessage(
        context,
        l10n.radioScheduleStopCurrentFirst,
      );
      return;
    }
    final now = DateTime.now();
    TimeOfDay startTime = TimeOfDay.fromDateTime(
      now.add(const Duration(minutes: 5)),
    );
    TimeOfDay endTime = TimeOfDay.fromDateTime(
      now.add(const Duration(minutes: 35)),
    );
    final titleController = TextEditingController();
    try {
      final request = await showDialog<_ScheduledRecordingRequest>(
        context: context,
        barrierDismissible: false,
        builder: (dialogContext) {
          return StatefulBuilder(
            builder: (context, setDialogState) {
              Future<void> pickStart() async {
                final picked = await _showScheduledRecordingTimePicker(
                  context: context,
                  initialTime: startTime,
                  title: l10n.radioScheduleStartTime,
                );
                if (picked != null) {
                  setDialogState(() => startTime = picked);
                }
              }

              Future<void> pickEnd() async {
                final picked = await _showScheduledRecordingTimePicker(
                  context: context,
                  initialTime: endTime,
                  title: l10n.radioScheduleEndTime,
                );
                if (picked != null) {
                  setDialogState(() => endTime = picked);
                }
              }

              return AlertDialog(
                title: Text(l10n.radioScheduleDialogTitle),
                content: SizedBox(
                  width: double.maxFinite,
                  height: 360,
                  child: useSharedAccessibleViewModel
                      ? UniversalAccessibleList(
                          sections: [AccessibleListSection(rows: [
                            AccessibleListRow(
                              id: 'info',
                              kind: 'text',
                              title: l10n.radioScheduleOpenRequirement,
                            ),
                            AccessibleListRow(
                              id: 'start',
                              title: l10n.radioScheduleStartTimeValue(_formatTimeOfDay(startTime)),
                            ),
                            AccessibleListRow(
                              id: 'end',
                              title: l10n.radioScheduleEndTimeValue(_formatTimeOfDay(endTime)),
                            ),
                            AccessibleListRow(
                              id: 'title',
                              kind: 'textField',
                              title: l10n.radioScheduleOptionalTitle,
                              placeholder: l10n.radioScheduleTitleHint,
                              value: titleController.text,
                            ),
                          ])],
                          onEvent: (event) {
                            if (event.id == 'start' && event.type == 'activate') {
                              pickStart();
                            } else if (event.id == 'end' && event.type == 'activate') {
                              pickEnd();
                            } else if (event.id == 'title' && event.type == 'textChanged') {
                              titleController.text = event.value?.toString() ?? '';
                            }
                          },
                        )
                      : SingleChildScrollView(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Text(l10n.radioScheduleOpenRequirement),
                              const SizedBox(height: 16),
                              OutlinedButton.icon(
                                onPressed: pickStart,
                                icon: const Icon(Icons.schedule),
                                label: Text(l10n.radioScheduleStartTimeValue(_formatTimeOfDay(startTime))),
                              ),
                              const SizedBox(height: 8),
                              OutlinedButton.icon(
                                onPressed: pickEnd,
                                icon: const Icon(Icons.schedule),
                                label: Text(l10n.radioScheduleEndTimeValue(_formatTimeOfDay(endTime))),
                              ),
                              const SizedBox(height: 16),
                              TextField(
                                controller: titleController,
                                decoration: InputDecoration(
                                  labelText: l10n.radioScheduleOptionalTitle,
                                  hintText: l10n.radioScheduleTitleHint,
                                ),
                                textInputAction: TextInputAction.done,
                              ),
                            ],
                          ),
                        ),
                ),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(dialogContext),
                    child: Text(l10n.cancel),
                  ),
                  FilledButton(
                    onPressed: () {
                      Navigator.pop(
                        dialogContext,
                        _ScheduledRecordingRequest(
                          startTime: startTime,
                          endTime: endTime,
                          title: titleController.text.trim(),
                        ),
                      );
                    },
                    child: Text(l10n.radioScheduleAction),
                  ),
                ],
              );
            },
          );
        },
      );
      if (request == null || !mounted) return;
      await _scheduleRecording(request);
    } finally {
      titleController.dispose();
    }
  }

  Future<void> _scheduleRecording(_ScheduledRecordingRequest request) async {
    final l10n = AppLocalizations.of(context);
    final now = DateTime.now();
    var start = DateTime(
      now.year,
      now.month,
      now.day,
      request.startTime.hour,
      request.startTime.minute,
    );
    if (!start.isAfter(now)) {
      start = start.add(const Duration(days: 1));
    }
    var end = DateTime(
      start.year,
      start.month,
      start.day,
      request.endTime.hour,
      request.endTime.minute,
    );
    if (!end.isAfter(start)) {
      end = end.add(const Duration(days: 1));
    }

    final title = request.title.trim().isEmpty ? null : request.title.trim();
    try {
      await _recordingService.schedule(
        target: _recordingTarget,
        start: start,
        end: end,
        title: title,
      );
    } catch (error) {
      if (!mounted) return;
      showStatusMessage(context, l10n.radioScheduledRecordingError(l10n.technicalErrorGeneric));
      return;
    }
    if (!mounted) return;
    showStatusMessage(
      context,
      l10n.radioScheduledRecordingRange(
        _formatScheduledDateTime(start),
        _formatScheduledDateTime(end),
      ),
    );
  }

  void _cancelScheduledRecording({bool showMessage = true}) {
    if (!mounted || !_hasPendingScheduledRecording) return;
    final cancelled =
        _recordingService.cancelSchedule(targetId: _recordingTarget.id);
    if (showMessage && cancelled && mounted) {
      showStatusMessage(
        context,
        AppLocalizations.of(context).radioScheduledRecordingCancelled,
      );
    }
  }

  static String _formatTimeOfDay(TimeOfDay time) {
    final hour = time.hour.toString().padLeft(2, '0');
    final minute = time.minute.toString().padLeft(2, '0');
    return '$hour:$minute';
  }

  static String _formatScheduledDateTime(DateTime value) {
    final day = value.day.toString().padLeft(2, '0');
    final month = value.month.toString().padLeft(2, '0');
    final hour = value.hour.toString().padLeft(2, '0');
    final minute = value.minute.toString().padLeft(2, '0');
    return '$day/$month $hour:$minute';
  }

  String? get _scheduledRecordingSummary {
    if (!_canScheduleRecording) return null;
    final start =
        _recordingService.scheduledStartFor(_recordingTarget.id);
    final end = _recordingService.scheduledEndFor(_recordingTarget.id);
    if (start == null || end == null) return null;
    final l10n = AppLocalizations.of(context);
    final startText = _formatScheduledDateTime(start);
    final endText = _formatScheduledDateTime(end);
    final title =
        _recordingService.scheduledTitleFor(_recordingTarget.id);
    if (title == null || title.isEmpty) {
      return l10n.radioScheduledRecordingRange(startText, endText);
    }
    return l10n.radioScheduledRecordingRangeWithTitle(
      startText,
      endText,
      title,
    );
  }

  bool get _hasPendingScheduledRecording =>
      _canScheduleRecording &&
      _recordingService.hasPendingScheduleFor(_recordingTarget.id);

  bool get _useNativeTvPlayback => italianStreamingEnabled &&
      (Platform.isIOS || Platform.isAndroid) &&
      _requiresTvMediaKitPlayback && !_nativeTvFallbackSelected;

  bool get _requiresRaiAudioDescriptionMediaKitPlayback => italianStreamingEnabled &&
      widget.isVideoSupported &&
      widget.tvChannel != null &&
      TvService().isRaiAudioDescriptionChannel(widget.tvChannel!);

  bool get _requiresTvMediaKitPlayback => italianStreamingEnabled &&
      widget.isVideoSupported && widget.tvChannel != null;

  bool get _requiresVideoPlayback => italianStreamingEnabled &&
      widget.isVideoSupported &&
      TvService.isDashStreamUrl(widget.station.streamUrl);

  bool get _isVideoPlaying => _raiNativeActive
      ? _raiNativePlaying
      : (_mediaKitPlayer != null
          ? _mediaKitPlaying
          : (_videoController?.value.isPlaying ?? false));

  bool get _canRecordStream => mediaEnabled && _isRecordingFeatureUnlocked;

  bool get _useLandscapeFullscreenVideo =>
      _displayVideoInPortrait &&
      _isVideoEnabled &&
      ((_videoController != null && _videoController!.value.isInitialized) ||
          _mediaKitController != null ||
          _raiNativeActive);

  void _syncLandscapeFullscreenOrientation() {
    final enable = _useLandscapeFullscreenVideo;
    if (_landscapeFullscreenApplied == enable) return;
    _landscapeFullscreenApplied = enable;
    unawaited(AppLogger.log(
      'RadioPlayer: fullscreen orientation change enable=$enable '
      'setting=$_displayVideoInPortrait videoEnabled=$_isVideoEnabled '
      'mediaKitController=${_mediaKitController != null} '
      'videoPlayerInitialized=${_videoController?.value.isInitialized ?? false}',
    ));
    if (!enable) {
      _lastFullscreenVideoSurfaceSize = null;
      _lastFullscreenVideoSurfaceEngine = null;
    }
    if (Platform.isIOS || Platform.isAndroid) {
      if (enable) {
        unawaited(SystemChrome.setPreferredOrientations(const [
          DeviceOrientation.landscapeLeft,
          DeviceOrientation.landscapeRight,
        ]));
        unawaited(
            SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky));
      } else {
        unawaited(
            SystemChrome.setPreferredOrientations(DeviceOrientation.values));
        unawaited(SystemChrome.setEnabledSystemUIMode(
          SystemUiMode.manual,
          overlays: SystemUiOverlay.values,
        ));
      }
    }
  }

  void _restoreSystemOrientation() {
    if (!Platform.isIOS && !Platform.isAndroid) return;
    _landscapeFullscreenApplied = false;
    unawaited(SystemChrome.setPreferredOrientations(DeviceOrientation.values));
    unawaited(SystemChrome.setEnabledSystemUIMode(
      SystemUiMode.manual,
      overlays: SystemUiOverlay.values,
    ));
  }

  bool _changingChannel = false;

  Future<void> _switchChannel(TvChannel channel) async {
    if (_changingChannel || _recordingExitPromptOpen) return;
    _changingChannel = true;
    try {
      final url = await TvService().resolveStreamUrl(channel);
      if (!mounted || ModalRoute.of(context)?.isCurrent != true) return;
      await _requestPlayerExit(switchTo: (channel: channel, url: url));
    } catch (_) {
      if (mounted) showStatusMessage(context, AppLocalizations.of(context).technicalErrorGeneric);
    } finally {
      _changingChannel = false;
    }
  }

  Iterable<AccessibleListRow> _channelActions(AppLocalizations l10n) sync* {
    if (widget.previousChannel case final channel?) {
      yield AccessibleListRow(id: 'previous_channel', title: l10n.tvPreviousChannel,
          kind: 'button', onActivate: () => _switchChannel(channel));
    }
    if (widget.nextChannel case final channel?) {
      yield AccessibleListRow(id: 'next_channel', title: l10n.tvNextChannel,
          kind: 'button', onActivate: () => _switchChannel(channel));
    }
  }

  Iterable<Widget> _channelButtons(AppLocalizations l10n) =>
      _channelActions(l10n).map((row) =>
          OutlinedButton(onPressed: row.onActivate, child: Text(row.title)));

  Future<void> _requestPlayerExit({_LiveChannel? switchTo}) async {
    if (!mounted || _recordingExitPromptOpen) return;
    if (!_recording) {
      Navigator.of(context).pop(switchTo);
      return;
    }

    _recordingExitPromptOpen = true;
    final l10n = AppLocalizations.of(context);
    try {
      final stopRecording = await showDialog<bool>(
        context: context,
        barrierDismissible: false,
        builder: (dialogContext) => PopScope(
          canPop: false,
          child: AlertDialog(
            title: Text(l10n.recordingInProgressStatus),
            content: Text(l10n.recordingExitPrompt),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(dialogContext, true),
                child: Text(l10n.stopRecording),
              ),
              FilledButton(
                onPressed: () => Navigator.pop(dialogContext, false),
                child: Text(l10n.continueRecording),
              ),
            ],
          ),
        ),
      );

      if (!mounted || stopRecording == null) return;
      if (stopRecording) {
        try {
          await _stopRecordingNow(showMessage: false);
        } catch (error) {
          if (!mounted) return;
          showStatusMessage(
            context,
            l10n.recordingError(l10n.technicalErrorGeneric),
          );
          return;
        }
      }

      if (!mounted) return;
      setState(() => _allowExitWithActiveRecording = true);
      await WidgetsBinding.instance.endOfFrame;
      if (mounted) Navigator.of(context).pop(switchTo);
    } finally {
      _recordingExitPromptOpen = false;
    }
  }

  Widget _withRecordingExitGuard(Widget child) {
    return PopScope<Object?>(
      canPop: !_recording || _allowExitWithActiveRecording,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop || _allowExitWithActiveRecording) return;
        unawaited(_requestPlayerExit());
      },
      child: child,
    );
  }

  @override
  void dispose() {
    _cancelSongRecognition();
    ++_playRequestId;
    ++_mediaKitOpenId;
    _streamConnectionTimer?.cancel();
    _streamDiagnostics?.close();
    _raiDirectAudioFallbackTimer?.cancel();
    _raiDirectAudioFallbackTimer = null;
    _raiNativeStallTimer?.cancel();
    _raiNativeStallTimer = null;
    if (mediaEnabled) _recordingService.removeListener(_onGlobalRecordingChanged);
    FocusManager.instance.primaryFocus?.unfocus();
    if (Platform.isIOS &&
        (_videoController != null || _mediaKitPlayer != null || _raiNativeActive)) {
      unawaited(_mediaCommands.invokeMethod('clearMagicTap'));
    }
    _restoreSystemOrientation();
    unawaited(_androidBackground.dispose());
    unawaited(_mediaEventsSubscription?.cancel() ?? Future<void>.value());
    unawaited(_raiNativeEventsSubscription?.cancel() ?? Future<void>.value());
    if (italianStreamingEnabled) unawaited(_raiNativePlayer.dispose());
    unawaited(_disableMpdWakelock());
    unawaited(_disposeMediaKitPlayer());
    _videoController?.dispose();
    unawaited(_audio.stopAndDispose());
    super.dispose();
  }

  Future<void> _disposeMediaKitPlayer() {
    final pending = _mediaKitDisposeInFlight;
    if (pending != null) return pending;
    final future = _disposeMediaKitPlayerInternal();
    _mediaKitDisposeInFlight = future;
    return future.whenComplete(() {
      if (identical(_mediaKitDisposeInFlight, future)) {
        _mediaKitDisposeInFlight = null;
      }
    });
  }

  Future<void> _disposeMediaKitPlayerInternal() async {
    final diagnostics = _streamDiagnostics ?? _mediaKitDiagnosticsSession;
    final previousAttempt = _mediaKitDiagnosticsSession?.id;
    final stage = _mediaKitStage;
    final clock = Stopwatch()..start();
    _raiDirectAudioFallbackTimer?.cancel();
    _raiDirectAudioFallbackTimer = null;
    _mediaKitDiagnosticsTimer?.cancel();
    _mediaKitDiagnosticsTimer = null;
    await _mediaKitPlayingSubscription?.cancel();
    await _mediaKitErrorSubscription?.cancel();
    await _mediaKitPositionSubscription?.cancel();
    await _mediaKitDurationSubscription?.cancel();
    await _mediaKitTracksSubscription?.cancel();
    await _mediaKitBufferingSubscription?.cancel();
    await _mediaKitCompletedSubscription?.cancel();
    await _mediaKitLogSubscription?.cancel();
    _mediaKitLogSubscription = null;
    _mediaKitPlayingSubscription = null;
    _mediaKitErrorSubscription = null;
    _mediaKitPositionSubscription = null;
    _mediaKitDurationSubscription = null;
    _mediaKitTracksSubscription = null;
    _mediaKitBufferingSubscription = null;
    _mediaKitCompletedSubscription = null;
    final player = _mediaKitPlayer;
    AppLogger.log(
      'RadioPlayer: MediaKit dispose start playerPresent=${player != null} position=$_mediaKitLastPosition duration=$_mediaKitLastDuration buffering=$_mediaKitBuffering playing=$_mediaKitPlaying completed=$_mediaKitCompleted',
    );
    diagnostics?.record('native_dispose_start', {
      'stage': stage,
      'playerPresent': player != null,
      'previousAttempt': previousAttempt,
      'positionMs': _mediaKitLastPosition?.inMilliseconds,
      'buffering': _mediaKitBuffering,
    });
    _mediaKitPlayer = null;
    if (identical(_raiRecoverySourcePlayer, player)) _raiRecoverySourcePlayer = null;
    _mediaKitPlaybackUrl = null;
    _mediaKitDiagnosticsSession = null;
    _mediaKitController = null;
    _mediaKitPlaying = false;
    _mediaKitVideoSettingApplied = false;
    _mediaKitRaiAudioTrackApplied = false;
    _mediaKitBuffering = false;
    _mediaKitCompleted = false;
    _mediaKitLastPosition = null;
    _mediaKitLastDuration = null;
    _mediaKitLastProgressAt = null;
    _mediaKitLastPositionLogAt = null;
    _mediaKitAutoRecoveryInProgress = false;
    if (player != null) {
      await player.dispose();
      diagnostics?.record('native_dispose_end', {
        'stage': stage, 'elapsedMs': clock.elapsedMilliseconds,
      });
      AppLogger.log('RadioPlayer: MediaKit dispose completed');
    }
  }

  Widget _buildVideoPlayerSurface(VideoPlayerController controller) {
    final aspect = controller.value.aspectRatio > 0
        ? controller.value.aspectRatio
        : 16 / 9;
    return AspectRatio(
      aspectRatio: aspect,
      child: VideoPlayer(controller),
    );
  }

  Widget _buildMediaKitVideoSurface() {
    return AspectRatio(
      aspectRatio: 16 / 9,
      child: mkv.Video(
        controller: _mediaKitController!,
        controls: mkv.AdaptiveVideoControls,
      ),
    );
  }

  Widget _buildRaiNativeVideoSurface() {
    return AspectRatio(
      aspectRatio: 16 / 9,
      child: Platform.isAndroid ? const RaiAndroidVideoView() : const RaiNativeVideoView(),
    );
  }

  Widget _buildFullscreenVideoSurface({
    required Widget child,
    required double aspectRatio,
    required String engine,
  }) {
    final safeAspect = aspectRatio > 0 && aspectRatio.isFinite
        ? aspectRatio
        : 16 / 9;
    return ColoredBox(
      color: Colors.black,
      child: ClipRect(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final mediaSize = MediaQuery.sizeOf(context);
            final maxWidth = constraints.maxWidth.isFinite
                ? constraints.maxWidth
                : mediaSize.width;
            final maxHeight = constraints.maxHeight.isFinite
                ? constraints.maxHeight
                : mediaSize.height;

            var width = maxWidth;
            var height = width / safeAspect;
            if (height < maxHeight) {
              height = maxHeight;
              width = height * safeAspect;
            }

            final surfaceSize = Size(width, height);
            if (_lastFullscreenVideoSurfaceEngine != engine ||
                _lastFullscreenVideoSurfaceSize != surfaceSize) {
              _lastFullscreenVideoSurfaceEngine = engine;
              _lastFullscreenVideoSurfaceSize = surfaceSize;
              unawaited(AppLogger.log(
                'RadioPlayer: fullscreen video layout engine=$engine '
                'available=${maxWidth.toStringAsFixed(1)}x${maxHeight.toStringAsFixed(1)} '
                'surface=${width.toStringAsFixed(1)}x${height.toStringAsFixed(1)} '
                'aspect=${safeAspect.toStringAsFixed(4)} '
                'playing=$_mediaKitPlaying videoEnabled=$_isVideoEnabled',
              ));
            }

            return Center(
              child: OverflowBox(
                alignment: Alignment.center,
                minWidth: width,
                maxWidth: width,
                minHeight: height,
                maxHeight: height,
                child: SizedBox(
                  width: width,
                  height: height,
                  child: child,
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildVideoPlayerFullscreenSurface(VideoPlayerController controller) {
    final aspect = controller.value.aspectRatio > 0
        ? controller.value.aspectRatio
        : 16 / 9;
    return _buildFullscreenVideoSurface(
      child: VideoPlayer(controller),
      aspectRatio: aspect,
      engine: 'video_player',
    );
  }

  Widget _buildMediaKitVideoFullscreenSurface() {
    return _buildFullscreenVideoSurface(
      child: mkv.Video(
        controller: _mediaKitController!,
        controls: mkv.AdaptiveVideoControls,
      ),
      aspectRatio: 16 / 9,
      engine: 'media_kit',
    );
  }

  Widget _buildRaiNativeVideoFullscreenSurface() {
    return _buildFullscreenVideoSurface(
      child: Platform.isAndroid ? const RaiAndroidVideoView() : const RaiNativeVideoView(),
      aspectRatio: 16 / 9,
      engine: Platform.isAndroid ? 'exoplayer' : 'avplayer',
    );
  }

  Widget _buildLandscapeFullscreenControls(AppLocalizations l10n) {
    return Material(
      color: Colors.black54,
      child: DefaultTextStyle.merge(
        style: const TextStyle(color: Colors.white),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (_streamReconnecting)
                Text(l10n.streamReconnecting, textAlign: TextAlign.center),
              if (_error != null)
                Text(_error!, textAlign: TextAlign.center),
              if (_showStreamRetry)
                OutlinedButton.icon(
                  onPressed: _streamRetryInProgress ? null : _retryStreamPlayback,
                  icon: const Icon(Icons.refresh),
                  label: Text(l10n.retry),
                ),
              SwitchListTile(
                title: Text(
                  l10n.enableVideo,
                  style: const TextStyle(color: Colors.white),
                ),
                value: _isVideoEnabled,
                onChanged: _loading ? null : _toggleVideo,
                contentPadding: EdgeInsets.zero,
                dense: true,
              ),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                alignment: WrapAlignment.center,
                children: [
                  if (_hasTvSeek) _tvSeekButton(l10n, forward: false),
                  FilledButton.icon(
                    onPressed: _loading ? null : _toggleVideoPlayback,
                    icon:
                        Icon(_isVideoPlaying ? Icons.pause : Icons.play_arrow),
                    label: Text(_isVideoPlaying ? l10n.pause : l10n.play),
                  ),
                  if (_hasTvSeek) _tvSeekButton(l10n, forward: true),
                  if (_canRecordStream && _recording)
                    _recordingPauseButton(l10n),
                  if (_canRecordStream)
                    FilledButton.icon(
                      onPressed: (_loading && !_recording) || _anotherRecordingActive || _recordingService.isRecordingTransitioning ? null : _toggleRecording,
                      icon: Icon(
                        _recording ? Icons.stop : Icons.fiber_manual_record,
                      ),
                      label: Text(
                        _recording ? l10n.stopRecording : l10n.startRecording,
                      ),
                    ),
                  if (_canScheduleRecording)
                    OutlinedButton.icon(
                      onPressed: _loading || _recordingService.hasAnyActiveRecording
                          ? null
                          : _showScheduleRecordingDialog,
                      icon: const Icon(Icons.schedule),
                      label: Text(l10n.radioScheduleDialogTitle),
                    ),
                ],
              ),
              if (_recordingHasIssue)
                Text(l10n.recordingNotAdvancing),
              if (_recordingOutput != null) ...[
                const SizedBox(height: 12),
                Text(
                  p.basenameWithoutExtension(_recordingOutput!.path),
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.white),
                ),
              ],
              if (_scheduledRecordingSummary != null) ...[
                const SizedBox(height: 12),
                Text(
                  _scheduledRecordingSummary!,
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.white),
                ),
                if (_hasPendingScheduledRecording)
                  TextButton.icon(
                    onPressed: () => _cancelScheduledRecording(),
                    icon: const Icon(Icons.cancel, color: Colors.white),
                    label: Text(
                      l10n.radioScheduleCancelAction,
                      style: const TextStyle(color: Colors.white),
                    ),
                  ),
              ],
              if (_videoController != null &&
                  _videoController!.value.isInitialized) ...[
                const SizedBox(height: 12),
                _PlayerVolumeSlider(
                  volume: _videoPlayerVolume,
                  onChanged: _setVideoPlayerVolume,
                ),
              ],
              if (_mediaKitPlayer != null || _raiNativeActive) ...[
                const SizedBox(height: 12),
                _PlayerVolumeSlider(
                  volume: _mediaKitVolume,
                  onChanged: _setMediaKitVolume,
                ),
              ],
              if (_hasTvSeek) _tvPositionSlider(l10n),
              ..._channelButtons(l10n),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLandscapeFullscreenScaffold(AppLocalizations l10n) {
    final videoSurface = _raiNativeActive
        ? _buildRaiNativeVideoFullscreenSurface()
        : (_videoController != null && _videoController!.value.isInitialized
            ? _buildVideoPlayerFullscreenSurface(_videoController!)
            : _buildMediaKitVideoFullscreenSurface());

    return LandscapeVideoPlayer(
      surface: videoSurface,
      controller: _raiNativeActive || _mediaKitPlayer != null ? null : _videoController,
      playing: _isVideoPlaying,
      controls: SingleChildScrollView(
        child: _buildLandscapeFullscreenControls(l10n),
      ),
      navigation: [
        Material(
          color: Colors.black54,
          shape: const CircleBorder(),
          child: SonarpadBackSemantics(
            onBack: _requestPlayerExit,
            child: IconButton(
              color: Colors.white,
              tooltip:
                  MaterialLocalizations.of(context).backButtonTooltip,
              icon: const Icon(Icons.arrow_back),
              onPressed: _requestPlayerExit,
            ),
          ),
        ),
        const SizedBox(width: 4),
        const Material(
          color: Colors.black54,
          shape: CircleBorder(),
          child: SonarpadVisualHomeButton(
            color: Colors.white,
            compact: true,
          ),
        ),
      ],
    );
  }

  Future<void> _seekTv(int secondsBehind) async {
    if (!_hasTvSeek) return;
    final target = secondsBehind.clamp(0, _tvWindow);
    setState(() {
      _followingLive = target == 0;
      _tvDelay = target;
    });
    await _raiNativePlayer.seekBehindLive(target);
  }

  String _tvPositionLabel(AppLocalizations l10n, int delay) => delay <= 0
      ? l10n.sonarTubeLive
      : '−${l10n.formatPlaybackSpokenDuration(Duration(seconds: delay))}';

  Widget _tvSeekButton(AppLocalizations l10n, {required bool forward}) {
    final enabled = forward ? _tvDelay > 0 : _tvDelay < _tvWindow;
    return FilledButton.icon(
      onPressed: enabled ? () => _seekTv(_tvDelay + (forward ? -15 : 15)) : null,
      icon: Icon(forward ? Icons.forward : Icons.replay),
      label: Text(forward ? l10n.forward15s : l10n.rewind15s),
    );
  }

  Widget _tvPositionSlider(AppLocalizations l10n) => Semantics(
    label: l10n.playbackPosition,
    child: Slider(
      value: (_tvWindow - _tvDelay).toDouble(),
      max: _tvWindow.toDouble(),
      semanticFormatterCallback: (v) => _tvPositionLabel(l10n, _tvWindow - v.round()),
      onChanged: (v) => _seekTv(_tvWindow - v.round()),
    ),
  );

  Widget _buildSharedAccessiblePlayerBody(AppLocalizations l10n, bool showStationDetails) {
    Widget buildControls(bool audioPlaying) {
      final videoMode =
          _raiNativeActive || _mediaKitPlayer != null || _videoController != null;
      final rows = <AccessibleListRow>[
        AccessibleListRow(id: 'title', kind: 'header', title: l10n.nowPlayingTitle(widget.station.name)),
        if (showStationDetails) AccessibleListRow(id: 'details', kind: 'text', title: widget.station.detailsText),
        if (_loading) AccessibleListRow(id: 'loading', kind: 'text', title: l10n.loading),
        if (_streamReconnecting)
          AccessibleListRow(id: 'reconnecting', kind: 'text', title: l10n.streamReconnecting),
        if (_error != null) AccessibleListRow(id: 'error', kind: 'text', title: _error!),
        if (_showStreamRetry)
          AccessibleListRow(id: 'retry_stream', kind: 'button', title: l10n.retry,
              enabled: !_streamRetryInProgress),
        if (widget.isVideoSupported) AccessibleListRow(id: 'video', title: l10n.enableVideo, kind: 'toggle', toggleValue: _isVideoEnabled),
        if (_showSongRecognition)
          AccessibleListRow(id: 'recognize_song', kind: 'button',
            title: _songRequest == null ? l10n.radioRecognizeSong : l10n.radioSongListening,
            enabled: audioPlaying && _songRequest == null),
        if (_showSongRecognition && _songResult != null)
          AccessibleListRow(id: 'recognized_song', kind: 'text', title: _songResult!),
        if (sonarStreamingEnabled && _showSongRecognition && _recognizedTitle.isNotEmpty)
          AccessibleListRow(id: 'search_recognized_song', kind: 'button', title: l10n.radioSearchSongWithSonarMusic),
        if (_showCastButton) AccessibleListRow(id: 'chromecast',
          title: l10n.castToDevice, kind: 'button', enabled: !_loading && !_castRouteOpen),
        if (_hasTvSeek)
          AccessibleListRow(id: 'rewind', kind: 'button', title: l10n.rewind15s,
              enabled: _tvDelay < _tvWindow),
        AccessibleListRow(
          id: 'play_pause',
          title: videoMode ? (_isVideoPlaying ? l10n.pause : l10n.play) : (audioPlaying ? l10n.pause : l10n.play),
          kind: 'button',
          enabled: !_loading,
        ),
        if (_hasTvSeek) ...[
          AccessibleListRow(id: 'forward', kind: 'button', title: l10n.forward15s,
              enabled: _tvDelay > 0),
          AccessibleListRow(id: 'accessible_volume', kind: 'slider', title: l10n.adjustVolume,
              valueLabel: '${(_mediaKitVolume * 100).round()}%', sliderValue: _mediaKitVolume,
              sliderIncreasedValueLabel: '${((_mediaKitVolume + 0.1).clamp(0, 1) * 100).round()}%',
              sliderDecreasedValueLabel: '${((_mediaKitVolume - 0.1).clamp(0, 1) * 100).round()}%',
              sliderMin: 0, sliderMax: 1, sliderStep: 0.1, nativeSliderAccessibilityElement: true),
          AccessibleListRow(id: 'accessible_position', kind: 'slider', title: l10n.playbackPosition,
              valueLabel: _tvPositionLabel(l10n, _tvDelay),
              sliderValue: (_tvWindow - _tvDelay).toDouble(),
              sliderMin: 0, sliderMax: _tvWindow.toDouble(), sliderStep: _tvSliderStep.toDouble(),
              sliderIncreasedValueLabel: _tvPositionLabel(l10n, _tvDelay - _tvSliderStep),
              sliderDecreasedValueLabel: _tvPositionLabel(l10n, (_tvDelay + _tvSliderStep).clamp(0, _tvWindow)),
              nativeSliderAccessibilityElement: true),
        ],
        if (_canRecordStream && _recording)
          AccessibleListRow(id: 'pause_recording', kind: 'button', title: _recordingService.isPaused ? l10n.resumeRecording : l10n.pauseRecording, enabled: !_recordingService.isRecordingTransitioning),
        if (_canRecordStream)
          AccessibleListRow(id: 'record', title: _recording ? l10n.stopRecording : l10n.startRecording, kind: 'button', enabled: (!_loading || _recording) && !_anotherRecordingActive && !_recordingService.isRecordingTransitioning),
        if (_canScheduleRecording)
          AccessibleListRow(
            id: 'schedule',
            title: l10n.radioScheduleDialogTitle,
            enabled: !_loading && !_recordingService.hasAnyActiveRecording,
          ),
        if (_recordingHasIssue)
          AccessibleListRow(id: 'recording_issue', kind: 'text', title: l10n.recordingNotAdvancing),
        if (_recordingOutput != null)
          AccessibleListRow(id: 'recording_name', kind: 'text', title: p.basenameWithoutExtension(_recordingOutput!.path)),
        if (_scheduledRecordingSummary != null)
          AccessibleListRow(id: 'schedule_summary', kind: 'text', title: _scheduledRecordingSummary!),
        if (_hasPendingScheduledRecording)
          AccessibleListRow(
            id: 'cancel_schedule',
            title: l10n.radioScheduleCancelAction,
          ),
        AccessibleListRow(
          id: 'favorite',
          title: _isFavorite ? l10n.radioRemoveFavorite : l10n.radioAddFavorite,
          kind: 'button',
        ),
        ..._channelActions(l10n),
      ];
      return UniversalAccessibleList(
        sections: [AccessibleListSection(rows: rows)],
        onEvent: (event) async {
          if (_hasTvSeek && event.type == 'activate' && event.id == 'rewind') {
            await _seekTv(_tvDelay + 15);
          } else if (_hasTvSeek && event.type == 'activate' && event.id == 'forward') {
            await _seekTv(_tvDelay - 15);
          } else if (_hasTvSeek && event.type == 'slider' && event.value is num) {
            final value = event.value as num;
            if (event.id == 'accessible_position') await _seekTv(_tvWindow - value.round());
            if (event.id == 'accessible_volume') _setMediaKitVolume(value.toDouble());
          } else if (event.id == 'recognize_song' && event.type == 'activate') {
            await _recognizeSong();
          } else if (event.id == 'search_recognized_song' && event.type == 'activate') {
            await _searchRecognizedSong();
          } else if (event.id == 'chromecast' && event.type == 'activate') {
            await _openChromecast();
          } else if (event.id == 'retry_stream' && event.type == 'activate') {
            await _retryStreamPlayback();
          } else if (event.id == 'video' && event.type == 'toggle') {
            _toggleVideo(event.value == true);
          } else if (event.id == 'play_pause' && event.type == 'activate') {
            if (videoMode) {
              await _toggleVideoPlayback();
            } else if (audioPlaying) {
              await _stop();
            } else {
              await _play();
            }
          } else if (_canRecordStream && event.id == 'pause_recording' && event.type == 'activate') {
            await _toggleRecordingPause();
          } else if (_canRecordStream && event.id == 'record' && event.type == 'activate') {
            await _toggleRecording();
          } else if (_canScheduleRecording && event.id == 'schedule' && event.type == 'activate' && !_recordingService.hasAnyActiveRecording) {
            await _showScheduleRecordingDialog();
          } else if (event.id == 'cancel_schedule' && event.type == 'activate') {
            _cancelScheduledRecording();
          } else if (event.id == 'favorite' && event.type == 'activate') {
            await _toggleFavorite();
          }
        },
      );
    }

    final nativeList = (!_raiNativeActive &&
            _mediaKitPlayer == null &&
            _videoController == null)
        ? StreamBuilder<bool>(
            stream: _audio.playingStream,
            builder: (context, snapshot) => buildControls(snapshot.data ?? false),
          )
        : buildControls(false);

    return Column(
      children: [
        if (_isVideoEnabled &&
            _videoController != null &&
            _videoController!.value.isInitialized)
          Padding(padding: const EdgeInsets.all(12), child: _buildVideoPlayerSurface(_videoController!)),
        if (_raiNativeActive && _isVideoEnabled)
          Padding(padding: const EdgeInsets.all(12), child: _buildRaiNativeVideoSurface()),
        if (_mediaKitController != null && _isVideoEnabled)
          Padding(padding: const EdgeInsets.all(12), child: _buildMediaKitVideoSurface()),
        Expanded(child: nativeList),
        if (!_raiNativeActive && _videoController == null && _mediaKitPlayer == null)
          Padding(padding: const EdgeInsets.fromLTRB(16, 0, 16, 12), child: VolumeSlider(audioPlayer: _audio)),
        if (_videoController != null && _videoController!.value.isInitialized)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
            child: _PlayerVolumeSlider(volume: _videoPlayerVolume, onChanged: _setVideoPlayerVolume),
          ),
        if ((_mediaKitPlayer != null || _raiNativeActive) && !_hasTvSeek)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
            child: _PlayerVolumeSlider(volume: _mediaKitVolume, onChanged: _setMediaKitVolume),
          ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    AppLogger.log(
        'RadioPlayer: build() called. loading=$_loading, error=$_error, videoEnabled=$_isVideoEnabled, videoControllerInit=${_videoController?.value.isInitialized}');
    _syncLandscapeFullscreenOrientation();
    final l10n = AppLocalizations.of(context);
    final showStationDetails = widget.tvChannel == null &&
        widget.station.detailsText.trim().isNotEmpty;
    if (_useLandscapeFullscreenVideo) {
      return _withRecordingExitGuard(
        _buildLandscapeFullscreenScaffold(l10n),
      );
    }
    return _withRecordingExitGuard(Scaffold(
      appBar: SonarpadAppBar(
        excludeHeaderSemantics: true,
        title: ExcludeSemantics(
          child: Text(l10n.nowPlayingTitle(widget.station.name)),
        ),
        leading: SonarpadBackButton(
          onPressed: _requestPlayerExit,
        ),
      ),
      body: useSharedAccessibleViewModel
          ? _buildSharedAccessiblePlayerBody(l10n, showStationDetails)
          : ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Semantics(
            header: true,
            headingLevel: 1,
            child: Text(
              l10n.nowPlayingTitle(widget.station.name),
              style: Theme.of(context).textTheme.headlineSmall,
              textAlign: TextAlign.center,
            ),
          ),
          if (showStationDetails) ...[
            const SizedBox(height: 8),
            Text(
              widget.station.detailsText,
              textAlign: TextAlign.center,
            ),
          ],
          if (_showSongRecognition)
            StreamBuilder<bool>(
              stream: _audio.playingStream,
              initialData: _audio.isPlaying,
              builder: (_, state) => OutlinedButton.icon(
                onPressed: state.data == true && _songRequest == null ? _recognizeSong : null,
                icon: const Icon(Icons.music_note),
                label: Text(_songRequest == null ? l10n.radioRecognizeSong : l10n.radioSongListening),
              ),
            ),
          if (_showSongRecognition && _songResult != null) Text(_songResult!),
          if (sonarStreamingEnabled && _showSongRecognition && _recognizedTitle.isNotEmpty)
            OutlinedButton.icon(onPressed: _searchRecognizedSong, icon: const Icon(Icons.search),
              label: Text(l10n.radioSearchSongWithSonarMusic)),
          if (_showCastButton) OutlinedButton.icon(
            onPressed: _loading || _castRouteOpen ? null : _openChromecast,
            icon: const Icon(Icons.cast), label: Text(l10n.castToDevice)),
          const SizedBox(height: 32),
          if (_loading || _streamReconnecting)
            LinearProgressIndicator(semanticsLabel: _streamReconnecting
                ? l10n.streamReconnecting : l10n.loading),
          if (_streamReconnecting)
            Text(l10n.streamReconnecting, textAlign: TextAlign.center),
          if (_showStreamRetry)
            OutlinedButton.icon(
              onPressed: _streamRetryInProgress ? null : _retryStreamPlayback,
              icon: const Icon(Icons.refresh),
              label: Text(l10n.retry),
            ),
          if (_error != null) ...[
            const SizedBox(height: 12),
            Text(
              _error!,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
              textAlign: TextAlign.center,
            ),
          ],
          const SizedBox(height: 24),
          if (widget.isVideoSupported) ...[
            const SizedBox(height: 16),
            SwitchListTile(
              title: Text(l10n.enableVideo),
              value: _isVideoEnabled,
              onChanged: _toggleVideo,
              contentPadding: EdgeInsets.zero,
            ),
          ],
          if (_isVideoEnabled &&
              _videoController != null &&
              _videoController!.value.isInitialized) ...[
            const SizedBox(height: 24),
            _buildVideoPlayerSurface(_videoController!),
          ],
          if (_raiNativeActive && _isVideoEnabled) ...[
            const SizedBox(height: 24),
            _buildRaiNativeVideoSurface(),
          ],
          if (_mediaKitController != null && _isVideoEnabled) ...[
            const SizedBox(height: 24),
            _buildMediaKitVideoSurface(),
          ],
          const SizedBox(height: 24),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            alignment: WrapAlignment.center,
            children: [
              if (_hasTvSeek) _tvSeekButton(l10n, forward: false),
              if (_raiNativeActive ||
                  _mediaKitPlayer != null ||
                  _videoController != null)
                FilledButton.icon(
                  onPressed: _loading ? null : _toggleVideoPlayback,
                  icon: Icon(_isVideoPlaying ? Icons.pause : Icons.play_arrow),
                  label: Text(_isVideoPlaying ? l10n.pause : l10n.play),
                )
              else
                StreamBuilder<bool>(
                  stream: _audio.playingStream,
                  builder: (context, snapshot) {
                    final isPlaying = snapshot.data ?? false;
                    return FilledButton.icon(
                      onPressed: _loading ? null : (isPlaying ? _stop : _play),
                      icon: Icon(isPlaying ? Icons.pause : Icons.play_arrow),
                      label: Text(isPlaying ? l10n.pause : l10n.play),
                    );
                  },
                ),
              if (_hasTvSeek) _tvSeekButton(l10n, forward: true),
              if (_canRecordStream && _recording)
                _recordingPauseButton(l10n),
              if (_canRecordStream)
                FilledButton.icon(
                  onPressed: (_loading && !_recording) || _anotherRecordingActive || _recordingService.isRecordingTransitioning ? null : _toggleRecording,
                  icon:
                      Icon(_recording ? Icons.stop : Icons.fiber_manual_record),
                  label: Text(
                      _recording ? l10n.stopRecording : l10n.startRecording),
                ),
              if (_canScheduleRecording)
                OutlinedButton.icon(
                  onPressed: _loading || _recordingService.hasAnyActiveRecording
                      ? null
                      : _showScheduleRecordingDialog,
                  icon: const Icon(Icons.schedule),
                  label: Text(l10n.radioScheduleDialogTitle),
                ),
            ],
          ),
          if (_recordingHasIssue)
            Text(l10n.recordingNotAdvancing),
          if (_recordingOutput != null) ...[
            const SizedBox(height: 12),
            Text(
              p.basenameWithoutExtension(_recordingOutput!.path),
              textAlign: TextAlign.center,
            ),
          ],
          if (_scheduledRecordingSummary != null) ...[
            const SizedBox(height: 12),
            Text(
              _scheduledRecordingSummary!,
              textAlign: TextAlign.center,
            ),
            if (_hasPendingScheduledRecording)
              TextButton.icon(
                onPressed: () => _cancelScheduledRecording(),
                icon: const Icon(Icons.cancel),
                label: Text(l10n.radioScheduleCancelAction),
              ),
          ],
          if (!_raiNativeActive &&
              _videoController == null &&
              _mediaKitPlayer == null) ...[
            const SizedBox(height: 24),
            VolumeSlider(audioPlayer: _audio),
          ],
          if (_videoController != null &&
              _videoController!.value.isInitialized) ...[
            const SizedBox(height: 24),
            _PlayerVolumeSlider(
              volume: _videoPlayerVolume,
              onChanged: _setVideoPlayerVolume,
            ),
          ],
          if (_mediaKitPlayer != null || _raiNativeActive) ...[
            const SizedBox(height: 24),
            _PlayerVolumeSlider(
              volume: _mediaKitVolume,
              onChanged: _setMediaKitVolume,
            ),
          ],
          if (_hasTvSeek) _tvPositionSlider(l10n),
          const SizedBox(height: 24),
          OutlinedButton.icon(
            onPressed: _toggleFavorite,
            icon: Icon(_isFavorite ? Icons.favorite : Icons.favorite_border),
            label: Text(
              _isFavorite ? l10n.radioRemoveFavorite : l10n.radioAddFavorite,
            ),
          ),
          ..._channelButtons(l10n),
        ],
      ),
    ));
  }
}

class _ScheduledRecordingRequest {
  const _ScheduledRecordingRequest({
    required this.startTime,
    required this.endTime,
    required this.title,
  });

  final TimeOfDay startTime;
  final TimeOfDay endTime;
  final String title;
}

class _PlayerVolumeSlider extends StatelessWidget {
  const _PlayerVolumeSlider({
    required this.volume,
    required this.onChanged,
  });

  final double volume;
  final ValueChanged<double> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final percentage = (volume * 100).round();
    final label = l10n.volumeValue(percentage);
    final increased = ((volume + 0.1).clamp(0.0, 1.0) * 100).round();
    final decreased = ((volume - 0.1).clamp(0.0, 1.0) * 100).round();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ExcludeSemantics(
          child: Text(
            label,
            textAlign: TextAlign.center,
          ),
        ),
        Semantics(
          key: const ValueKey('mediakit_volume_slider_semantics'),
          slider: true,
          label: l10n.adjustVolume,
          value: '$percentage%',
          increasedValue: '$increased%',
          decreasedValue: '$decreased%',
          onIncrease: () =>
              onChanged((volume + 0.1).clamp(0.0, 1.0).toDouble()),
          onDecrease: () =>
              onChanged((volume - 0.1).clamp(0.0, 1.0).toDouble()),
          child: ExcludeSemantics(
            child: Slider(
              value: volume,
              min: 0.0,
              max: 1.0,
              divisions: 10,
              onChanged: onChanged,
            ),
          ),
        ),
      ],
    );
  }
}
