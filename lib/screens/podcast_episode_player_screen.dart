import '../media_build.dart';
import '../widgets/landscape_video_player.dart';
import '../services/podcast_bookmarks_service.dart';
import '../models/chromecast_media.dart';
import 'chromecast_screen.dart';
import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';

import '../l10n/app_localizations.dart';
import '../l10n/localized_dynamic_labels.dart';
import '../models/podcast.dart';
import '../models/media_playback_speed.dart';
import '../services/media_playback_rate_transaction.dart';
import '../services/temporary_stream_recovery.dart';
import '../services/sonartube_service.dart' show SonarTubePlaybackUnavailable;
import '../utils/status_message.dart';
import 'package:intl/intl.dart';
import '../services/app_settings_service.dart';
import '../services/recording_feature_access.dart';
import '../services/audio_player_service.dart';
import '../services/android_video_playback_service.dart';
import '../services/podcast_service.dart';
import '../widgets/volume_slider.dart';
import '../widgets/universal_accessible_view.dart';
import 'package:video_player/video_player.dart';
import '../utils/app_logger.dart';
import 'podcast_chapters_screen.dart';

class PodcastPlayerExtraAction {
  const PodcastPlayerExtraAction({
    required this.id,
    required this.label,
    required this.icon,
    required this.onPressed,
    this.onPressedWithEpisode,
    this.pauseBeforeOpen = false,
  });

  final String id;
  final String Function() label;
  final IconData icon;
  final Future<void> Function() onPressed;
  final Future<void> Function(PodcastEpisode episode)? onPressedWithEpisode;
  final bool pauseBeforeOpen;
}

enum _PlaybackSpeedChangeResult { applied, recovered, failed }

class PodcastEpisodePlayerScreen extends StatefulWidget {
  const PodcastEpisodePlayerScreen({
    super.key,
    required this.episode,
    this.localDocument = false,
    this.italianStream = false,
    this.speedCategory = MediaPlaybackSpeedCategory.media,
    this.isVideoSupported = false,
    this.startWithVideo = false,
    this.startWithVideoThenRestorePreference = false,
    this.refreshEpisode,
    this.retryEpisode,
    this.navigateEpisode,
    this.previewNextEpisode,
    this.hasPreviousEpisode,
    this.hasNextEpisode,
    this.previousEpisodeLabel,
    this.nextEpisodeLabel,
    this.showPreviousEpisodeAction = true,
    this.showNextEpisodeAction = true,
    this.autoNavigateNext = false,
    this.extraActions = const <PodcastPlayerExtraAction>[],
    this.initialPlaybackPosition,
    this.folderId,
    this.folderTracks = const [],
    this.folderIndex = 0,
  });

  final PodcastEpisode episode;
  final bool localDocument;
  final bool italianStream;
  final Duration? initialPlaybackPosition;
  final String? folderId;
  final List<PodcastEpisode> folderTracks;
  final int folderIndex;
  final MediaPlaybackSpeedCategory speedCategory;
  final bool isVideoSupported;
  final bool startWithVideo;

  /// Used by SonarTube: when the saved preference is audio-only, initialize
  /// and start the video stream first, then immediately switch back to audio.
  /// This avoids asking the audio backend to bootstrap a progressive YouTube
  /// video URL directly on iOS.
  final bool startWithVideoThenRestorePreference;

  /// Optional one-shot media refresh used when a temporary signed stream URL
  /// fails. Other players leave this null and preserve their old behavior.
  final Future<PodcastEpisode?> Function()? refreshEpisode;

  /// Resolve the current item as a new open once if the initial stream refresh fails.
  final Future<PodcastEpisode?> Function()? retryEpisode;

  /// Optional adjacent-item navigation. SonarTube supplies this only when a
  /// video was opened from a channel or playlist. The callback resolves the
  /// adjacent item on demand and returns fresh playable URLs.
  final Future<PodcastEpisode?> Function(int direction)? navigateEpisode;
  final Future<PodcastEpisode?> Function()? previewNextEpisode;
  final bool Function()? hasPreviousEpisode;
  final bool Function()? hasNextEpisode;
  final String? previousEpisodeLabel;
  final String? nextEpisodeLabel;
  final bool showPreviousEpisodeAction;
  final bool showNextEpisodeAction;
  final bool autoNavigateNext;
  final List<PodcastPlayerExtraAction> extraActions;

  bool get _sonarPlayer => sonarStreamingEnabled &&
      (speedCategory == MediaPlaybackSpeedCategory.sonartube ||
          (videoStreamingEnabled && speedCategory == MediaPlaybackSpeedCategory.media &&
              episode.id?.startsWith('news-video:') == true)) &&
      !localDocument && !italianStream && folderId == null && folderTracks.isEmpty;

  bool _supportsSonarEpisode(PodcastEpisode item) {
    final id = item.id ?? '';
    if (speedCategory == MediaPlaybackSpeedCategory.media) {
      return videoStreamingEnabled && id.startsWith('news-video:') &&
          isVideoSupported && item.videoUrl == item.audioUrl &&
          PodcastBookmarksService.isUrl(item.audioUrl) && item.audioTracks.isEmpty &&
          navigateEpisode == null && previewNextEpisode == null;
    }
    return (id.startsWith('sonartube:') || id.startsWith('sonarmusic:') ||
            (videoStreamingEnabled &&
                (id.startsWith('dailyemotion:') || id.startsWith('cinema_trailer:')))) &&
        PodcastBookmarksService.isUrl(item.audioUrl) &&
        (item.videoUrl == null ||
            (isVideoSupported && PodcastBookmarksService.isUrl(item.videoUrl!))) &&
        item.audioTracks.every((track) =>
            PodcastBookmarksService.isUrl(track.url) &&
            track.fallbackUrls.every(PodcastBookmarksService.isUrl));
  }

  // Check every track before handing a folder queue to the native player.
  bool get supportsBuild {
    if (mediaEnabled) return true;
    if (_sonarPlayer) return _supportsSonarEpisode(episode);
    if (italianStream) {
      final video = episode.videoUrl;
      return italianStreamingEnabled && !localDocument &&
          PodcastBookmarksService.isUrl(episode.audioUrl) &&
          (video == null || (isVideoSupported && PodcastBookmarksService.isUrl(video))) &&
          episode.audioTracks.isEmpty && folderTracks.isEmpty && folderId == null &&
          refreshEpisode == null && retryEpisode == null &&
          navigateEpisode == null && previewNextEpisode == null;
    }
    final catalogTrack = audioCatalogsEnabled &&
        ((speedCategory == MediaPlaybackSpeedCategory.audiobooks &&
                episode.id?.startsWith('librivox:') == true) ||
            (speedCategory == MediaPlaybackSpeedCategory.media &&
                episode.id?.startsWith('archive:') == true));
    final newsAudio = videoStreamingEnabled &&
        speedCategory == MediaPlaybackSpeedCategory.media &&
        episode.id?.startsWith('news-audio:') == true;
    if (podcastsAndCreationEnabled && !localDocument &&
        (speedCategory == MediaPlaybackSpeedCategory.podcasts || catalogTrack || newsAudio)) {
      return PodcastBookmarksService.isUrl(episode.audioUrl) &&
          PodcastService.supportsFeed(episode.audioUrl) &&
          !episode.isLive && episode.videoUrl == null && !isVideoSupported &&
          episode.audioTracks.isEmpty && folderTracks.isEmpty && folderId == null &&
          refreshEpisode == null && retryEpisode == null && navigateEpisode == null && previewNextEpisode == null;
    }
    bool localFile(PodcastEpisode track) {
      final uri = Uri.tryParse(track.audioUrl);
      return uri != null && uri.scheme == 'file' && uri.host.isEmpty &&
          uri.path.startsWith('/') && !track.isLive &&
          track.videoUrl == null && track.audioTracks.isEmpty;
    }
    return localMediaEnabled && localDocument && localFile(episode) &&
        folderTracks.every(localFile) && refreshEpisode == null && retryEpisode == null &&
        navigateEpisode == null && previewNextEpisode == null;
  }

  @override
  State<PodcastEpisodePlayerScreen> createState() =>
      _PodcastEpisodePlayerScreenState();
}

class _PodcastEpisodePlayerScreenState
    extends State<PodcastEpisodePlayerScreen> with WidgetsBindingObserver {
  static const _mediaCommands = MethodChannel('sonarpad/tts_commands');
  static const _mediaEvents = EventChannel('sonarpad/tts_events');

  final _audio = AudioPlayerService();
  bool _initialPlaybackPositionApplied = false;
  final _androidVideoBackground = AndroidVideoPlaybackService();
  final _settings = AppSettingsService();
  late final _podcastService = PodcastService();
  bool get _canUseChapters => mediaEnabled ||
      (podcastsAndCreationEnabled && !widget.localDocument && !widget.italianStream &&
          widget.speedCategory == MediaPlaybackSpeedCategory.podcasts && widget.supportsBuild);
  bool get _hasChapters => _canUseChapters &&
      (_podcastService.hasChapterSource(_episode) ||
          (_detectedChapters?.isNotEmpty ?? false));
  StreamSubscription<dynamic>? _mediaEventsSubscription;
  StreamSubscription<void>? _audioCompletionSubscription;
  StreamSubscription<int?>? _nativeQueueIndexSubscription;
  StreamSubscription<bool>? _externalAudioPlayingSubscription;
  int _androidPauseGeneration = 0;

  VideoPlayerController? _videoController;
  bool _videoUsesExternalAudio = false;
  bool _isVideoEnabled = false;
  bool _displayVideoInPortrait = false;
  bool _landscapeFullscreenApplied = false;

  final _sharedPlayerController = AccessibleListController();
  final _playbackSpeedFocusNode = FocusNode();
  bool _mediaSpeedControlEnabled = false;
  bool _changingPlaybackSpeed = false;
  double? _requestedPlaybackSpeed;
  double _preferredPlaybackSpeed = 1.0;
  double _playbackSpeed = 1.0;
  double _lastConfirmedVideoSpeed = 1.0;

  bool get _showPlaybackSpeed => _mediaSpeedControlEnabled && !_episode.isLive;
  // Keep the focused adjustable enabled while an engine applies a rate. Rapid
  // flicks/drag events update the requested value and are applied serially.
  bool get _canChangePlaybackSpeed => _showPlaybackSpeed && _loaded &&
      !_loading && !_switchingVideoMode;

  double get _sliderPlaybackSpeed => _requestedPlaybackSpeed ?? _playbackSpeed;
  int get _playbackSpeedIndex => mediaPlaybackSpeeds.indexOf(_sliderPlaybackSpeed);

  double _playbackSpeedAtIndex(int index) =>
      mediaPlaybackSpeeds[index.clamp(0, mediaPlaybackSpeeds.length - 1).toInt()];

  bool _showCast = false; // Wait for the saved preference before exposing the button.
  bool _extraFeaturesUnlocked = false;
  bool _castRouteOpen = false;
  bool _casting = false;
  bool _loaded = false;
  bool _loading = false;
  List<PodcastChapter>? _detectedChapters;
  String? _error;
  int _seekStep = 60;
  double _accessibleVolume = 1.0;
  bool _accessibleVolumeLoaded = false;
  Duration _accessibleAudioPosition = Duration.zero;
  Duration _accessibleAudioDuration = Duration.zero;
  StreamSubscription<Duration>? _accessiblePositionSubscription;
  StreamSubscription<Duration?>? _accessibleDurationSubscription;
  Timer? _accessiblePositionRefreshTimer;
  int _lastVideoBookmarkSecond = -1;
  Timer? _diagnosticHeartbeat;
  AppLifecycleState? _lastLifecycleState;
  PodcastEpisode? _refreshedEpisode;
  bool _restoreVideoOffAfterBootstrap = false;
  bool _refreshingEpisode = false;
  bool _switchingVideoMode = false;
  bool _choosingAudioTrack = false;
  String? _autoAdvanceHandledMediaId;
  PodcastEpisode? _nativeQueuedNext;
  int? _nativeQueuedNextIndex;
  bool _nativeQueuePreparing = false;
  bool _nativeQueueAdvancing = false;
  int _nativeQueueRevision = 0;

  TemporaryStreamRecovery _temporaryRecovery = TemporaryStreamRecovery();
  bool _recoveringTemporaryStream = false;
  bool _temporaryHlsTimeoutRetried = false;
  int _temporaryPauseGeneration = 0;
  bool get _canUseStreamQueue => mediaEnabled || widget._sonarPlayer;
  bool get _isTemporaryYoutubeStream => _canUseStreamQueue && widget.refreshEpisode != null &&
      ((_episode.id ?? '').startsWith('sonartube:') ||
       (_episode.id ?? '').startsWith('sonarmusic:') ||
       (_episode.id ?? '').startsWith('cinema_trailer:'));

  Future<void> _checkTemporaryStream({bool failed = false}) async {
    if (!mounted || !_isTemporaryYoutubeStream || !_loaded || _loading ||
        _casting || _castRouteOpen || _recoveringTemporaryStream ||
        _switchingVideoMode || _changingPlaybackSpeed) {
      return;
    }
    final video = _videoController?.value;
    final position = video?.position ?? _audio.position;
    if (failed || (video?.hasError ?? false)) {
      _episode.resolutionDiagnostic?.delivery('runtime_failure',
        phase: video == null ? 'audio' : 'video',
        url: video == null ? _episode.audioUrl : _episode.videoUrl ?? _episode.audioUrl,
        error: video?.errorDescription ?? 'audio_player_error');
    }
    final reason = _temporaryRecovery.observe(now: DateTime.now(),
      position: position, duration: video?.duration ?? _accessibleAudioDuration,
      playing: video?.isPlaying ?? _audio.isPlaying,
      completed: video?.isCompleted ?? false,
      failed: failed || (video?.hasError ?? false));
    if (reason == null) { return; }
    _recoveringTemporaryStream = true;
    final pauseGeneration = _temporaryPauseGeneration;
    setState(() => _loading = true);
    try {
      if (await _refreshEpisodeAfterPlaybackFailure(reason) && mounted) {
        await _play(allowMediaRefresh: false, resumePosition: position,
          shouldPlay: pauseGeneration == _temporaryPauseGeneration);
        if (mounted && pauseGeneration != _temporaryPauseGeneration) {
          await _pause(force: true);
        }
      }
    } catch (error) {
      await AppLogger.log('Temporary stream recovery failed: $error');
    } finally {
      _recoveringTemporaryStream = false;
      if (mounted) { setState(() => _loading = false); }
    }
  }

  PodcastEpisode get _episode => _refreshedEpisode ?? widget.episode;

  String get _logSubject =>
      'episodeTitle="${_episode.title}", url=${_episode.audioUrl}, '
      'stableId=${_getStableId()}, '
      'resolveAttemptId=${_episode.resolutionDiagnostic?.attempt.id ?? 'unavailable'}';

  String _getStableId() {
    if (podcastsAndCreationEnabled && !widget.italianStream && widget.speedCategory == MediaPlaybackSpeedCategory.podcasts &&
        PodcastBookmarksService.isUrl(_episode.audioUrl)) {
      return PodcastBookmarksService.prefix + _episode.audioUrl.trim();
    }
    if (_episode.id != null) {
      return _episode.id!;
    }
    final uri = Uri.parse(_episode.audioUrl);
    return 'media:${uri.scheme}://${uri.host}${uri.path}';
  }

  Future<void> _prepareVideoBackground(bool shouldPlay) async {
    if (!mounted) return;
    await _androidVideoBackground.prepare(
      title: _episode.title,
      pauseLabel: AppLocalizations.of(context).pause,
      externalAudio: _videoUsesExternalAudio,
      shouldPlay: shouldPlay,
    );
  }

  Future<void> _syncVideoBackground() async {
    final video = _videoController;
    if (!mounted || video == null) return;
    final value = video.value;
    await _androidVideoBackground.update(
      playing: value.isPlaying,
      buffering: value.isBuffering,
      completed: value.isCompleted,
      failed: value.hasError,
      transitioning: _loading || _switchingVideoMode || _changingPlaybackSpeed,
      keepForNext: widget.autoNavigateNext && _hasNavigableNext,
    );
  }

  Future<void> _syncExternalVideoToAudio(bool playing) async {
    final video = _videoController;
    if (!mounted || video == null || !_videoUsesExternalAudio ||
        _loading || _switchingVideoMode || _changingPlaybackSpeed) {
      return;
    }
    try {
      if (!playing) {
        ++_androidPauseGeneration;
        await _androidVideoBackground.pause();
        await video.pause();
      } else if (!video.value.isPlaying) {
        // Lock-screen/headset commands belong to just_audio in this mode.
        await _prepareVideoBackground(true);
        if (!mounted || video != _videoController || !_audio.isPlaying) return;
        await video.seekTo(_audio.position);
        if (!mounted || video != _videoController || !_audio.isPlaying) return;
        if (!await _resumeVideoAtSelectedSpeed(video)) await _audio.pause();
      }
    } catch (error) {
      AppLogger.log('PodcastPlayer: external audio/video sync failed: $error');
      await _audio.pause();
    }
  }

  Future<void> _saveVideoBookmark() async {
    if (_casting) return;
    if (_videoController == null) return;
    final pos = _videoController!.value.position;
    final dur = _videoController!.value.duration;
    if (pos.inSeconds < 3) return;

    if (await _settings.isAutoBookmarkEnabled()) {
      bool isFinished = false;
      final durationSecs = dur.inSeconds;
      final remaining = durationSecs - pos.inSeconds;

      if (durationSecs > 600) {
        if (remaining < 30) isFinished = true;
      } else {
        if (durationSecs > 0 && (pos.inSeconds / durationSecs) > 0.95) isFinished = true;
      }

      final stableId = _getStableId();
      if (isFinished) {
        await _settings.saveMediaBookmark(stableId, 0);
      } else {
        await _settings.saveMediaBookmark(stableId, pos.inSeconds, title: _episode.title);
      }
    }
  }

  Future<void> _play({
    bool allowMediaRefresh = true,
    Duration? resumePosition,
    bool shouldPlay = true,
  }) async {
    if (_changingPlaybackSpeed || !mounted) {
      return;
    }
    final initialPosition = resumePosition ??
        (!_initialPlaybackPositionApplied ? widget.initialPlaybackPosition : null);
    final deliveryDiagnostic = _episode.resolutionDiagnostic;
    final deliveryPhase = '${_switchingVideoMode ? 'mode_transition' : 'play'}_${widget.isVideoSupported && _isVideoEnabled ? 'video' : 'audio'}';
    final deliveryUrl = widget.isVideoSupported && _isVideoEnabled
        ? _episode.videoUrl ?? _episode.audioUrl : _episode.audioUrl;
    AppLogger.log(
      'PodcastPlayer: _play start mounted=$mounted loaded=$_loaded '
      'loading=$_loading videoEnabled=$_isVideoEnabled '
      'videoSupported=${widget.isVideoSupported}, $_logSubject',
    );
    final l10n = AppLocalizations.of(context);
    final pauseGeneration = _androidPauseGeneration;
    setState(() {
      _loading = true;
      _error = null;
    });
    AppLogger.log('PodcastPlayer: _play set loading=true');
    try {
      if (!widget.supportsBuild) throw UnsupportedError('Unsupported media source');
      await _loadPlaybackSpeedPreference();
      if (!mounted) return;
      if (widget.isVideoSupported && _isVideoEnabled) {
        AppLogger.log(
          'PodcastPlayer: video branch start loaded=$_loaded, $_logSubject',
        );
        // The audio-only player may still be running even when `_loaded` was
        // reset for a mode change. Stop it unconditionally before creating the
        // video controller, otherwise both engines remain audible on iOS.
        await _audio.stop();
        final previousVideoController = _videoController;
        if (previousVideoController != null) {
          await previousVideoController.pause();
          await previousVideoController.dispose();
          _videoController = null;
        }
        final playbackUrl = _episode.videoUrl ?? _episode.audioUrl;
        final useExternalAudio = _episode.videoUrl != null &&
            _episode.videoUrl != _episode.audioUrl;
        _videoUsesExternalAudio = useExternalAudio;
        await _prepareVideoBackground(shouldPlay && (!Platform.isAndroid ||
            pauseGeneration == _androidPauseGeneration));
        if (!mounted) return;
        AppLogger.log(
          'PodcastPlayer: video playback url selected url=$playbackUrl, '
          'audioUrl=${_episode.audioUrl}, '
          'externalAudio=$useExternalAudio, $_logSubject',
        );
        final uri = Uri.parse(playbackUrl);
        if (uri.scheme == 'file') {
          _videoController = VideoPlayerController.file(
            File(uri.toFilePath()),
            videoPlayerOptions: VideoPlayerOptions(
              allowBackgroundPlayback: true,
              // Focus is owned by our service or by the separate audio player.
              mixWithOthers: Platform.isAndroid,
            ),
          );
        } else if (_canUseStreamQueue || (italianStreamingEnabled && widget.italianStream)) {
          _videoController = VideoPlayerController.networkUrl(
            uri,
            videoPlayerOptions: VideoPlayerOptions(
              allowBackgroundPlayback: true,
              mixWithOthers: Platform.isAndroid,
            ),
          );
        }
        deliveryDiagnostic?.delivery('initialize_start', phase: deliveryPhase, url: playbackUrl);
        AppLogger.log('PodcastPlayer: video initialize start, $_logSubject');
        final initializedVideo = _videoController!;
        if (_isTemporaryYoutubeStream) {
          await initializedVideo.initialize().timeout(const Duration(seconds: 60));
        } else {
          await initializedVideo.initialize();
        }
        if (!mounted || _videoController != initializedVideo) return;
        deliveryDiagnostic?.delivery('initialize_success', phase: deliveryPhase, url: playbackUrl);
        AppLogger.log('PodcastPlayer: video initialize completed, $_logSubject');
        _lastConfirmedVideoSpeed = 1.0;
        if (useExternalAudio) {
          await _videoController!.setVolume(0);
          await _loadEpisodeAudio(l10n);
          _loaded = true;
          AppLogger.log(
            'PodcastPlayer: external audio setUrl completed for video, '
            '$_logSubject',
          );
        } else {
          final savedVolume =
              (await _settings.loadMediaVolume()).clamp(0.0, 1.0).toDouble();
          _accessibleVolume = savedVolume;
          _accessibleVolumeLoaded = true;
          await _videoController!.setVolume(savedVolume);
        }
        if (Platform.isIOS) {
          await _mediaCommands.invokeMethod(
            'setupMagicTap',
            _episode.title,
          );
        }

        initializedVideo.addListener(() {
          if (!mounted || _videoController != initializedVideo) return;
          unawaited(_syncVideoBackground());
          final value = _videoController!.value;
          final currentSecond = value.position.inSeconds;
          if (currentSecond > 0 && currentSecond % 15 == 0) {
            if (_lastVideoBookmarkSecond != currentSecond) {
              _lastVideoBookmarkSecond = currentSecond;
              _saveVideoBookmark();
            }
          }
          if (value.isCompleted) {
            if (_isTemporaryYoutubeStream && value.duration > const Duration(seconds: 5) &&
                value.position < const Duration(seconds: 1)) {
              unawaited(_checkTemporaryStream(failed: true));
            } else {
              unawaited(_handlePlaybackCompleted());
            }
          }
        });

        final stableId = _getStableId();
        if (initialPosition != null && !_episode.isLive) {
          await _videoController!.seekTo(initialPosition);
          if (useExternalAudio) {
            await _audio.seek(initialPosition);
          }
          _initialPlaybackPositionApplied = true;
          AppLogger.log(
            'PodcastPlayer: video transition restored position='
            '${initialPosition.inMilliseconds}ms, $_logSubject',
          );
        } else if (!_episode.isLive && await _settings.isAutoBookmarkEnabled()) {
          final savedPos = await _settings.getMediaBookmark(stableId);
          if (savedPos != null && savedPos >= 3) {
            final dur = _videoController!.value.duration;
            if (savedPos < (dur.inSeconds - 30)) {
              await _videoController!.seekTo(Duration(seconds: savedPos));
              if (useExternalAudio) {
                await _audio.seek(Duration(seconds: savedPos));
              }
            }
          }
        }

        AppLogger.log(
          'PodcastPlayer: video ready shouldPlay=$shouldPlay, $_logSubject',
        );
        await _applyPreferredPlaybackSpeed(
          video: _videoController,
          startVideo: shouldPlay,
        );
        if (!mounted) return;
        if (!_androidVideoBackground.playbackRequested) {
          await _videoController?.pause();
        }
        _loaded = true;
        if (useExternalAudio && shouldPlay && _androidVideoBackground.playbackRequested) {
          unawaited(_audio.play().catchError((Object e, StackTrace stackTrace) {
            deliveryDiagnostic?.delivery('failure', phase: 'video_external_audio', url: _episode.audioUrl, error: e);
            AppLogger.log(
              'PodcastPlayer: external audio play async error: $e, $_logSubject',
            );
            if (mounted) {
              setState(() => _error = l10n.episodeError(l10n.technicalErrorGeneric));
            }
          }));
        }
        if (Platform.isIOS) {
          await _mediaCommands.invokeMethod(
            'setMagicTapPlaying',
            shouldPlay,
          );
        }
        AppLogger.log('PodcastPlayer: video play completed, $_logSubject');
        if (_restoreVideoOffAfterBootstrap) {
          _restoreVideoOffAfterBootstrap = false;
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (!mounted || !_isVideoEnabled) return;
            AppLogger.log(
              'PodcastPlayer: SonarTube bootstrap completed; restoring audio-only preference, $_logSubject',
            );
            _toggleVideo(false);
          });
        }
      } else {
        await _androidVideoBackground.pause();
        AppLogger.log(
          'PodcastPlayer: audio branch start loaded=$_loaded, $_logSubject',
        );
        await _saveVideoBookmark();
        if (Platform.isIOS && _videoController != null) {
          await _mediaCommands.invokeMethod('clearMagicTap');
        }
        final previousVideoController = _videoController;
        if (previousVideoController != null) {
          await previousVideoController.pause();
          await previousVideoController.dispose();
        }
        _videoController = null;
        _videoUsesExternalAudio = false;

        if (!_loaded) {
          AppLogger.log('PodcastPlayer: audio setUrl start, $_logSubject');
          await _loadEpisodeAudio(l10n);
          _loaded = true;
          AppLogger.log(
            'PodcastPlayer: audio setUrl completed loaded=$_loaded, '
            'title="In riproduzione: ${_episode.title}", $_logSubject',
          );
        }
        // A cast handoff retains the loaded player. Restore its position too.
        if (resumePosition != null && !_episode.isLive) {
          await _audio.seek(resumePosition);
          AppLogger.log('PodcastPlayer: audio transition restored position=${resumePosition.inMilliseconds}ms');
        }
        await _applyPreferredPlaybackSpeed();
        if (!mounted) return;
        AppLogger.log(
          'PodcastPlayer: audio play scheduled, '
          'title="In riproduzione: ${_episode.title}", $_logSubject',
        );
        if (shouldPlay && (!Platform.isAndroid ||
            pauseGeneration == _androidPauseGeneration)) {
          unawaited(_audio.play().catchError((Object e, StackTrace stackTrace) {
            deliveryDiagnostic?.delivery('failure', phase: deliveryPhase, url: deliveryUrl, error: e);
            AppLogger.log(
              'PodcastPlayer: audio play async error: $e, $_logSubject',
            );
            unawaited(_checkTemporaryStream(failed: true));
          }));
        }
      }
      if (!mounted) return;
    } catch (e) {
      deliveryDiagnostic?.delivery('failure', phase: deliveryPhase, url: deliveryUrl, error: e);
      if (!mounted) return;
      final retryHlsTimeout = _isTemporaryYoutubeStream && !allowMediaRefresh &&
          e is TimeoutException && !_temporaryHlsTimeoutRetried;
      if (retryHlsTimeout) { _temporaryHlsTimeoutRetried = true; }
      if ((allowMediaRefresh || retryHlsTimeout) &&
          await _refreshEpisodeAfterPlaybackFailure(e, retryOpen: allowMediaRefresh && !_loaded)) {
        if (!mounted) return;
        setState(() {
          _loading = false;
          _error = null;
        });
        await _play(
          allowMediaRefresh: false,
          resumePosition: resumePosition,
          shouldPlay: shouldPlay && (!Platform.isAndroid ||
              pauseGeneration == _androidPauseGeneration),
        );
        return;
      }
      AppLogger.log('PodcastPlayer: Error during _play: $e, $_logSubject');
      await _androidVideoBackground.pause();
      if (!mounted) return;
      setState(() => _error ??= l10n.episodeError(l10n.technicalErrorGeneric));
    } finally {
      if (mounted) {
        setState(() => _loading = false);
        unawaited(_syncVideoBackground());
        if (_lastLifecycleState == AppLifecycleState.paused ||
            _lastLifecycleState == AppLifecycleState.inactive ||
            _lastLifecycleState == AppLifecycleState.hidden) {
          unawaited(_prepareNativeQueuedNext());
        }
        AppLogger.log(
          'PodcastPlayer: _play complete. loading=false, loaded=$_loaded, '
          'isVideo=${_videoController != null}, $_logSubject',
        );
      }
    }
  }

  ChromecastMedia? _castMediaFor(PodcastEpisode episode) =>
      ChromecastMedia.fromEpisode(episode, video: widget.isVideoSupported,
          allowSplitTracks: _extraFeaturesUnlocked,
          videoEnabled: _isVideoEnabled, localDocument: widget.localDocument);

  ChromecastMedia? get _castMedia => _castMediaFor(_episode);

  bool get _showCastButton => _showCast && _castMedia != null;

  Widget _castButton(AppLocalizations l10n) => OutlinedButton.icon(
    key: const ValueKey('player_chromecast'),
    onPressed: _loaded && !_loading && !_switchingVideoMode &&
        !_changingPlaybackSpeed && !_castRouteOpen ? _openChromecast : null,
    icon: const Icon(Icons.cast), label: Text(l10n.castToDevice),
  );

  Future<void> _openChromecast() async {
    if (!mediaEnabled) return;
    final media = _castMedia;
    if (media == null || _castRouteOpen || !_loaded || _loading ||
        _changingPlaybackSpeed || _switchingVideoMode) { return; }
    _castRouteOpen = true;
    var wasPlayingBeforeCast = false;
    Duration? positionBeforeCast;
    final bookmarkEnabled = await _settings.isAutoBookmarkEnabled();
    if (!mounted) { _castRouteOpen = false; return; }
    try {
      final result = await Navigator.push<ChromecastReturn>(context,
        MaterialPageRoute(settings: const RouteSettings(name: '/player/chromecast'),
          builder: (_) => ChromecastScreen(media: media, title: _episode.title,
            extraFeaturesUnlocked: _extraFeaturesUnlocked,
            live: _episode.isLive,
            initialSpeed: _playbackSpeed,
            nextMedia: widget.autoNavigateNext ? _nextChromecastMedia : null,
            onStartFailed: () async {
              _casting = false;
              if (mounted) await _play(resumePosition: positionBeforeCast, shouldPlay: wasPlayingBeforeCast);
            },
            position: () => _videoController?.value.position ?? _audio.position,
            onStarted: () async {
              wasPlayingBeforeCast = _videoController?.value.isPlaying ?? _audio.isPlaying;
              positionBeforeCast = _videoController?.value.position ?? _audio.position;
              await _pause(force: true);
              _casting = true;
              AppLogger.log('Cast: local playback paused; player retained');
            },
            onPosition: (position) async {
              final mediaId = _getStableId();
              if (bookmarkEnabled && !_episode.isLive) {
                await _settings.saveMediaBookmark(mediaId, position.inSeconds, title: _episode.title);
              }
            },
          )));
      _casting = false;
      if (mounted && result != null) {
        AppLogger.log('Cast: returning locally resume=${result.resume} positionMs=${result.position.inMilliseconds}');
        await _play(resumePosition: result.position, shouldPlay: result.resume);
      }
    } finally {
      _casting = false;
      _castRouteOpen = false;
      if (mounted) setState(() {});
    }
  }

  Future<ChromecastQueueItem?> _nextChromecastMedia(bool Function() isActive) async {
    if (!mounted || !isActive() || !_hasNavigableNext) return null;
    final replacement = await widget.navigateEpisode!(1);
    if (!mounted || !isActive() || replacement == null) return null;
    final media = _castMediaFor(replacement);
    if (media == null) throw StateError('cast_next_media_unsupported');
    final previousId = _getStableId();
    // Discard the paused local position so it cannot overwrite the completed
    // remote bookmark when playback eventually returns to this screen.
    if (_videoController == null || _videoUsesExternalAudio) {
      await _audio.seek(Duration.zero);
    }
    if (!mounted || !isActive()) return null;
    final oldVideo = _videoController;
    _videoController = null;
    if (oldVideo != null) unawaited(oldVideo.dispose());
    if (await _settings.isAutoBookmarkEnabled()) {
      await _settings.saveMediaBookmark(previousId, 0);
    }
    if (!mounted || !isActive()) return null;
    setState(() {
      _loaded = false;
      _videoUsesExternalAudio = false;
      _detectedChapters = null;
      _lastVideoBookmarkSecond = -1;
      _temporaryHlsTimeoutRetried = false;
      _temporaryRecovery = TemporaryStreamRecovery();
      _refreshedEpisode = replacement;
      _autoAdvanceHandledMediaId = null;
      _restoreVideoOffAfterBootstrap = false;
    });
    return ChromecastQueueItem(media: media, title: replacement.title, live: replacement.isLive);
  }

  bool get _canSelectAudioTrack => _episode.audioTracks.length > 1 &&
      _loaded && !_loading && !_switchingVideoMode && !_changingPlaybackSpeed;

  Widget _audioTrackButton(AppLocalizations l10n) => OutlinedButton.icon(
    key: const ValueKey('player_audio_track'),
    onPressed: _canSelectAudioTrack ? _selectAudioTrack : null,
    icon: const Icon(Icons.language),
    label: Text(l10n.selectAudioTrack),
  );

  Future<void> _loadEpisodeAudio(AppLocalizations l10n) async {
    final episode = _episode;
    if (widget.folderId != null) {
      await _audio.setUrl(episode.audioUrl, title: episode.title, mediaId: episode.id,
          folderId: widget.folderId, folderTracks: widget.folderTracks,
          folderIndex: widget.folderIndex,
          folderPosition: widget.initialPlaybackPosition ?? Duration.zero);
      return;
    }
    if (podcastsAndCreationEnabled && !widget.italianStream && widget.speedCategory == MediaPlaybackSpeedCategory.podcasts &&
        PodcastBookmarksService.isUrl(episode.audioUrl)) {
      final uri = Uri.parse(episode.audioUrl);
      await PodcastBookmarksService().register(episode.audioUrl.trim(), episode.title,
          episode.id ?? 'media:${uri.scheme}://${uri.host}${uri.path}');
    }
    final tracks = episode.audioTracks.where(
      (track) => track.id == episode.selectedAudioTrackId,
    );
    final urls = <String>{episode.audioUrl,
      if (tracks.isNotEmpty && episode.audioUrl != episode.videoUrl)
        ...tracks.first.fallbackUrls,
    }.toList();
    final phase = '${_switchingVideoMode ? 'mode_transition' : 'play'}_${_videoUsesExternalAudio ? 'video_external_audio' : 'audio'}';
    for (var index = 0; index < urls.length; index++) {
      episode.resolutionDiagnostic?.delivery('initialize_start', phase: phase, url: urls[index]);
      try {
        await _audio.setUrl(urls[index], isLive: episode.isLive,
          title: l10n.nowPlayingTitle(episode.title), mediaId: _getStableId());
        episode.resolutionDiagnostic?.delivery('initialize_success', phase: phase, url: urls[index]);
        if (!_initialPlaybackPositionApplied && !episode.isLive && widget.initialPlaybackPosition != null) {
          await _audio.seek(widget.initialPlaybackPosition!);
          _initialPlaybackPositionApplied = true;
        }
        if (index > 0 && mounted) {
          _refreshedEpisode = episode.withAudioTrack(
            episode.selectedAudioTrackId!, playbackUrl: urls[index]);
        }
        return;
      } catch (error) {
        episode.resolutionDiagnostic?.delivery('source_failure', phase: phase, url: urls[index], error: error);
        if (!mounted || index == urls.length - 1) rethrow;
        await AppLogger.log('Player: audio track=${episode.selectedAudioTrackId} '
            'encoding failed: $error; trying alternate encoding ${index + 1}');
      }
    }
  }

  Future<void> _selectAudioTrack() async {
    if (!_canSelectAudioTrack || _choosingAudioTrack) return;
    _choosingAudioTrack = true;
    final source = _episode;
    try {
      final selected = await showDialog<String>(
        barrierDismissible: false,
        context: context,
        builder: (context) => SimpleDialog(
          title: Text(AppLocalizations.of(context).selectAudioTrack),
          children: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text(AppLocalizations.of(context).cancel)),for (final track in source.audioTracks)
            Semantics(
              selected: track.id == source.selectedAudioTrackId,
              child: SimpleDialogOption(
                onPressed: () => Navigator.pop(context, track.id),
                child: Row(children: [
                  Expanded(child: Text(track.label)),
                  if (track.id == source.selectedAudioTrackId)
                    const Icon(Icons.check),
                ]),
              ),
            ),
          ],
        ),
      );
      if (!mounted || selected == null || selected == _episode.selectedAudioTrackId ||
          !identical(source, _episode) || !_canSelectAudioTrack) {
        return;
      }
      final position = _videoController?.value.position ?? _audio.position;
      final wasPlaying = _videoController?.value.isPlaying ?? _audio.isPlaying;
      final pauseGeneration = _androidPauseGeneration;
      setState(() {
        _switchingVideoMode = true;
        _loading = true;
      });
      try {
        await _saveVideoBookmark();
        await _videoController?.pause();
        await _audio.stop();
        if (!mounted) return;
        _refreshedEpisode = source.withAudioTrack(selected);
        _loaded = false;
        await AppLogger.log('Player: audio track=$selected '
            'position_ms=${position.inMilliseconds} playing=$wasPlaying');
        await _play(resumePosition: position,
          shouldPlay: wasPlaying && (!Platform.isAndroid ||
              pauseGeneration == _androidPauseGeneration));
        if (mounted && _error != null) {
          // Keep a failed alternate stream from replacing a working track.
          _refreshedEpisode = source;
          _loaded = false;
          await _play(allowMediaRefresh: false, resumePosition: position,
            shouldPlay: wasPlaying && (!Platform.isAndroid ||
                pauseGeneration == _androidPauseGeneration));
          if (mounted) {
            showStatusMessage(context, AppLocalizations.of(context).technicalErrorGeneric);
          }
        }
      } catch (error) {
        await AppLogger.log('Player: audio track switch failed: $error');
        if (mounted) {
          _refreshedEpisode = source;
          _loaded = false;
          await _play(allowMediaRefresh: false, resumePosition: position,
            shouldPlay: wasPlaying && (!Platform.isAndroid ||
                pauseGeneration == _androidPauseGeneration));
          if (mounted) {
            showStatusMessage(context, AppLocalizations.of(context).technicalErrorGeneric);
          }
        }
      } finally {
        if (mounted) {
          setState(() {
            _switchingVideoMode = false;
            _loading = false;
          });
        }
      }
    } finally {
      _choosingAudioTrack = false;
    }
  }

  Future<bool> _refreshEpisodeAfterPlaybackFailure(Object error, {bool retryOpen = false}) async {
    if (!_canUseStreamQueue) return false;
    _invalidateNativeQueuedNext();
    final refresh = widget.refreshEpisode;
    if (refresh == null || _refreshingEpisode) return false;
    _refreshingEpisode = true;
    final rejected = _episode;
    final rejectedUrl = _videoController != null || _isVideoEnabled
        ? rejected.videoUrl ?? rejected.audioUrl : rejected.audioUrl;
    rejected.resolutionDiagnostic?.delivery('recovery_requested',
      phase: _videoController != null || _isVideoEnabled ? 'video' : 'audio',
      url: rejectedUrl, error: error);
    AppLogger.log(
      'PodcastPlayer: refreshing temporary media after playback failure: $error, $_logSubject',
    );
    try {
      final attempt = rejected.resolutionDiagnostic?.attempt;
      PodcastEpisode? refreshed;
      try {
        refreshed = await (attempt?.follow(refresh) ?? refresh());
      } on Exception catch (failure) {
        final reopen = widget.retryEpisode;
        if (!retryOpen || reopen == null || !mounted || failure is SonarTubePlaybackUnavailable) {
          rethrow;
        }
        AppLogger.log('PodcastPlayer: refresh failed, reopening current item once');
        refreshed = await (attempt?.follow(reopen) ?? reopen());
      }
      if (!mounted || refreshed == null) return false;
      if (!mediaEnabled && !widget._supportsSonarEpisode(refreshed)) return false;
      await _saveVideoBookmark();
      _videoController?.pause();
      _videoController?.dispose();
      _videoController = null;
      _videoUsesExternalAudio = false;
      if (_loaded) {
        await _audio.stop();
      }
      _loaded = false;
      _refreshedEpisode = _episode.selectedAudioTrackId == null
          ? refreshed
          : refreshed.withAudioTrack(_episode.selectedAudioTrackId!);
      final replacementDiagnostic = _episode.resolutionDiagnostic;
      if (replacementDiagnostic != null) {
        rejected.resolutionDiagnostic?.compare(replacementDiagnostic,
          rejectedUrl: rejectedUrl, replacementUrl: _isVideoEnabled
              ? _episode.videoUrl ?? _episode.audioUrl : _episode.audioUrl);
      }
      AppLogger.log('PodcastPlayer: temporary media refreshed, $_logSubject');
      return true;
    } catch (refreshError) {
      rejected.resolutionDiagnostic?.delivery('recovery_failed',
        phase: 'resolver_refresh', url: rejectedUrl, error: refreshError);
      if (mounted && refreshError is SonarTubePlaybackUnavailable &&
          (_episode.id ?? '').startsWith('cinema_trailer:')) {
        setState(() => _error = refreshError.message);
      }
      AppLogger.log(
        'PodcastPlayer: temporary media refresh failed: $refreshError, $_logSubject',
      );
      return false;
    } finally {
      _refreshingEpisode = false;
    }
  }

  bool get _hasNavigablePrevious =>
      _canUseStreamQueue && widget.navigateEpisode != null &&
      (widget.hasPreviousEpisode?.call() ?? false);

  bool get _hasNavigableNext =>
      _canUseStreamQueue && widget.navigateEpisode != null &&
      (widget.hasNextEpisode?.call() ?? false);

  bool get _canNavigatePrevious =>
      widget.showPreviousEpisodeAction &&
      widget.previousEpisodeLabel != null &&
      (widget.folderId != null ? _loaded && _audio.canSkipFolderFile(-1) : _hasNavigablePrevious);

  bool get _canNavigateNext =>
      widget.showNextEpisodeAction &&
      widget.nextEpisodeLabel != null &&
      (widget.folderId != null ? _loaded && _audio.canSkipFolderFile(1) : _hasNavigableNext);

  void _invalidateNativeQueuedNext() {
    ++_nativeQueueRevision;
    _nativeQueuedNext = null;
    _nativeQueuedNextIndex = null;
  }

  /// Screen-locked audio-only SonarTube/Music: queue before the current media
  /// finishes, allowing the native audio engine to continue without Dart.
  Future<void> _prepareNativeQueuedNext() async {
    if (!_canUseStreamQueue) return;
    final preview = widget.previewNextEpisode;
    if (!mounted || !widget.autoNavigateNext || preview == null ||
        !_loaded || _loading || _isVideoEnabled || _videoController != null ||
        _casting || _castRouteOpen || _nativeQueuePreparing ||
        _nativeQueueAdvancing || _nativeQueuedNext != null || !_hasNavigableNext) {
      return;
    }
    final revision = _nativeQueueRevision;
    final previousId = _getStableId();
    _nativeQueuePreparing = true;
    try {
      final next = await preview();
      if (!mounted || revision != _nativeQueueRevision ||
          previousId != _getStableId() || _isVideoEnabled ||
          _videoController != null || !_hasNavigableNext || next == null) {
        return;
      }
      if (!mediaEnabled && !widget._supportsSonarEpisode(next)) return;
      final uri = Uri.parse(next.audioUrl);
      final id = next.id ?? 'media:${uri.scheme}://${uri.host}${uri.path}';
      final index = await _audio.queueNextUrl(next.audioUrl,
        title: AppLocalizations.of(context).nowPlayingTitle(next.title),
        mediaId: id);
      if (!mounted || revision != _nativeQueueRevision || index == null) return;
      _nativeQueuedNext = next;
      _nativeQueuedNextIndex = index;
      AppLogger.log('PodcastPlayer: lock-screen native next queued index=$index id=$id');
      if (_audio.currentIndex == index) {
        unawaited(_handleNativeQueuedAdvance(index));
      }
    } catch (error) {
      AppLogger.log('PodcastPlayer: native next not ready, original autoplay retained: $error');
    } finally {
      _nativeQueuePreparing = false;
    }
  }

  Future<void> _handleNativeQueuedAdvance(int index) async {
    if (!_canUseStreamQueue) return;
    final next = _nativeQueuedNext;
    if (!mounted || next == null || index != _nativeQueuedNextIndex ||
        _nativeQueueAdvancing) {
      return;
    }
    _nativeQueueAdvancing = true;
    _invalidateNativeQueuedNext();
    final previousId = _getStableId();
    try {
      // The native decoder is already playing; do not stop or reload it.
      final committed = await widget.navigateEpisode?.call(1);
      if (!mounted || committed == null) return;
      setState(() {
        _refreshedEpisode = next;
        _autoAdvanceHandledMediaId = null;
        _detectedChapters = null;
        _temporaryRecovery = TemporaryStreamRecovery();
        _temporaryHlsTimeoutRetried = false;
      });
      unawaited(_settings.saveMediaBookmark(previousId, 0));
      unawaited(_detectChapters());
      AppLogger.log('PodcastPlayer: native queue advanced index=$index');
    } catch (error) {
      AppLogger.log('PodcastPlayer: native queue metadata sync error=$error');
    } finally {
      _nativeQueueAdvancing = false;
      if (mounted && _audio.currentIndex == index) {
        unawaited(_prepareNativeQueuedNext());
      }
    }
  }

  Future<void> _handlePlaybackCompleted() async {
    if (_castRouteOpen) return;
    if (!widget.autoNavigateNext || !mounted || _changingPlaybackSpeed ||
        _nativeQueueAdvancing) {
      return;
    }
    final mediaId = _getStableId();
    if (_autoAdvanceHandledMediaId == mediaId) return;
    _autoAdvanceHandledMediaId = mediaId;

    if (!_hasNavigableNext) {
      AppLogger.log(
        'PodcastPlayer: autoplay reached end of queue; no next item, $_logSubject',
      );
      return;
    }

    AppLogger.log('PodcastPlayer: autoplay advancing to next item, $_logSubject');
    await _navigateAdjacentEpisodeSilently(1);
  }

  Future<void> _runExtraAction(PodcastPlayerExtraAction action) async {
    if (_loading || _changingPlaybackSpeed) {
      return;
    }
    if (action.pauseBeforeOpen) {
      await _pause();
      if (Platform.isIOS && _videoController != null) {
        await _mediaCommands.invokeMethod('setMagicTapPlaying', false);
      }
    }
    final withEpisode = action.onPressedWithEpisode;
    if (withEpisode != null) {
      await withEpisode(_episode);
    } else {
      await action.onPressed();
    }
    if (mounted) setState(() {});
  }

  Future<void> _navigateAdjacentEpisode(int direction) async {
    await _navigateAdjacentEpisodeInternal(direction, silentFailure: false);
  }

  Future<void> _navigateAdjacentEpisodeSilently(int direction) async {
    await _navigateAdjacentEpisodeInternal(direction, silentFailure: true);
  }

  Future<void> _navigateAdjacentEpisodeInternal(
    int direction, {
    required bool silentFailure,
  }) async {
    final navigate = widget.navigateEpisode;
    if ((navigate == null && widget.folderId == null) || _loading || _refreshingEpisode ||
        _changingPlaybackSpeed) {
      return;
    }
    if (widget.folderId == null) {
      if (direction < 0 && !_hasNavigablePrevious) return;
      if (direction > 0 && !_hasNavigableNext) return;
    }
    final pauseGeneration = _androidPauseGeneration;
    _invalidateNativeQueuedNext();

    AppLogger.log(
      'PodcastPlayer: adjacent navigation start direction=$direction, $_logSubject',
    );
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      if (widget.folderId != null) {
        await _audio.skipFolderFile(direction);
        return;
      }
      final replacement = await navigate!(direction);
      if (!mounted || replacement == null) return;
      if (!mediaEnabled && !widget._supportsSonarEpisode(replacement)) return;

      await _saveVideoBookmark();
      if (_videoController == null) {
        await _audio.saveCurrentBookmark();
      }
      final previousVideoController = _videoController;
      if (Platform.isIOS && previousVideoController != null) {
        await _mediaCommands.invokeMethod('clearMagicTap');
      }
      if (previousVideoController != null) {
        await previousVideoController.pause();
        previousVideoController.dispose();
      }
      _videoController = null;
      _videoUsesExternalAudio = false;
      if (_loaded) {
        await _audio.stop();
      }

      _loaded = false;
      _detectedChapters = null;
      _lastVideoBookmarkSecond = -1;
      _refreshedEpisode = replacement;
      _autoAdvanceHandledMediaId = null;
      _restoreVideoOffAfterBootstrap = false;
      if (!mounted) return;
      setState(() {
        _loading = false;
        _error = null;
      });
      unawaited(_detectChapters());
      await _play(shouldPlay: !Platform.isAndroid ||
          pauseGeneration == _androidPauseGeneration);
      AppLogger.log(
        'PodcastPlayer: adjacent navigation complete direction=$direction, $_logSubject',
      );
    } catch (error) {
      AppLogger.log(
        'PodcastPlayer: adjacent navigation failed direction=$direction error=$error, $_logSubject',
      );
      if (mounted && !silentFailure) {
        final l10n = AppLocalizations.of(context);
        setState(() => _error = l10n.episodeError(l10n.technicalErrorGeneric));
      }
    } finally {
      if (mounted && _loading) setState(() => _loading = false);
      if (Platform.isAndroid && _videoController?.value.isCompleted == true) {
        await _androidVideoBackground.pause();
      }
    }
  }

  Future<void> _pause({bool force = false}) async {
    if (_changingPlaybackSpeed && !force) {
      return;
    }
    ++_temporaryPauseGeneration;
    if (Platform.isAndroid) ++_androidPauseGeneration;
    await _androidVideoBackground.pause();
    AppLogger.log(
      'PodcastPlayer: _pause start video=${_videoController != null} '
      'loaded=$_loaded loading=$_loading, $_logSubject',
    );
    if (_videoController != null) {
      await _videoController!.pause();
      if (_videoUsesExternalAudio) {
        await _audio.pause();
      }
      await _saveVideoBookmark();
      if (mounted) setState(() {});
    } else {
      await _audio.pause();
      await _audio.saveCurrentBookmark();
    }
  }

  Future<void> _toggleVideoPlayback() async {
    if (_changingPlaybackSpeed) {
      return;
    }
    final controller = _videoController;
    if (controller == null || !controller.value.isInitialized) return;
    if (controller.value.isPlaying) {
      await _pause();
      if (Platform.isIOS) {
        await _mediaCommands.invokeMethod('setMagicTapPlaying', false);
      }
    } else {
      try {
        await _prepareVideoBackground(true);
      } catch (error) {
        AppLogger.log('PodcastPlayer: background resume failed: $error');
        if (mounted) {
          showStatusMessage(context, AppLocalizations.of(context).technicalErrorGeneric);
        }
        return;
      }
      if (!mounted || !_androidVideoBackground.playbackRequested) return;
      final resumed = await _resumeVideoAtSelectedSpeed(controller);
      if (!resumed || !mounted) {
        await _androidVideoBackground.pause();
        return;
      }
      if (_videoUsesExternalAudio) {
        // play() completes at pause/end; do not keep this UI action pending.
        unawaited(_audio.play().catchError((Object error) {
          AppLogger.log('PodcastPlayer: external audio resume failed: $error');
          if (mounted) unawaited(_pause(force: true));
        }));
      }
      if (Platform.isIOS) {
        await _mediaCommands.invokeMethod('setMagicTapPlaying', true);
      }
    }
    if (mounted) setState(() {});
  }

  Future<void> _seekBackward() async {
    if (_changingPlaybackSpeed) {
      return;
    }
    if (_videoController != null) {
      final position = _videoController!.value.position;
      final newPosition = position - Duration(seconds: _seekStep);
      final target = newPosition < Duration.zero ? Duration.zero : newPosition;
      await _videoController!.seekTo(target);
      if (_videoUsesExternalAudio) {
        await _audio.seek(target);
      }
      if (mounted) setState(() {});
      return;
    }
    await _audio.seekBackward();
  }

  Future<void> _seekForward() async {
    if (_changingPlaybackSpeed) {
      return;
    }
    if (_videoController != null) {
      final position = _videoController!.value.position;
      final duration = _videoController!.value.duration;
      final newPosition = position + Duration(seconds: _seekStep);
      final target = duration > Duration.zero && newPosition > duration
          ? duration
          : newPosition;
      await _videoController!.seekTo(target);
      if (_videoUsesExternalAudio) {
        await _audio.seek(target);
      }
      if (mounted) setState(() {});
      return;
    }
    await _audio.seekForward();
  }


  Future<void> _openChapters() async {
    if (!_canUseChapters) return;
    if (_changingPlaybackSpeed) {
      return;
    }
    AppLogger.log('PodcastPlayer: open chapters, $_logSubject');
    final position = await Navigator.push<Duration>(
      context,
      MaterialPageRoute(
        settings: const RouteSettings(name: '/podcasts/chapters'),
        builder: (_) => PodcastChaptersScreen(
          episode: _episode,
          chapters: _detectedChapters,
        ),
      ),
    );
    if (position == null || !mounted) return;
    AppLogger.log(
      'PodcastPlayer: selected chapter position=${position.inMilliseconds}ms, '
      'video=${_videoController != null}, $_logSubject',
    );
    if (_videoController != null) {
      await _videoController!.seekTo(position);
      if (_videoUsesExternalAudio) {
        await _audio.seek(position);
      }
      if (mounted) setState(() {});
    } else {
      await _audio.seek(position);
    }
  }

  Future<void> _detectChapters() async {
    if (!_canUseChapters) return;
    final chapters = await _podcastService.fetchEpisodeChapters(_episode);
    if (!mounted) return;
    setState(() => _detectedChapters = chapters);
  }

  void _toggleVideo(bool enable) {
    if (_loading || _switchingVideoMode || _changingPlaybackSpeed) {
      AppLogger.log(
        'PodcastPlayer: _toggleVideo ignored during transition enable=$enable, '
        '$_logSubject',
      );
      return;
    }
    _restoreVideoOffAfterBootstrap = false;
    AppLogger.log('PodcastPlayer: _toggleVideo enable=$enable, $_logSubject');
    setState(() {
      _isVideoEnabled = enable;
      _switchingVideoMode = true;
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || _isVideoEnabled != enable) {
        _switchingVideoMode = false;
        return;
      }
      unawaited(_applyVideoSetting(enable));
    });
  }

  Future<void> _applyVideoSetting(bool enable) async {
    _invalidateNativeQueuedNext();
    final pauseGeneration = _androidPauseGeneration;
    final previousVideoController = _videoController;
    final wasPlaying = previousVideoController?.value.isPlaying ??
        _audio.isPlaying;
    final resumePosition = previousVideoController?.value.position ??
        _audio.position;

    AppLogger.log(
      'PodcastPlayer: mode transition start enableVideo=$enable '
      'wasPlaying=$wasPlaying position=${resumePosition.inMilliseconds}ms '
      'source=${previousVideoController == null ? 'audio' : 'video'}, '
      '$_logSubject',
    );

    try {
      if (previousVideoController != null) {
        await _saveVideoBookmark();
        if (Platform.isIOS) {
          await _mediaCommands.invokeMethod('clearMagicTap');
        }
        await previousVideoController.pause();
        if (_videoUsesExternalAudio || _audio.isPlaying) {
          await _audio.stop();
        }
        await previousVideoController.dispose();
        _videoController = null;
        _videoUsesExternalAudio = false;
      } else {
        // This is the critical audio-only -> video path from the reported log.
        // Stop just_audio before a VideoPlayerController is initialized.
        await _audio.stop();
      }

      await _settings.setVideoEnabled(enable);
      _loaded = false; // Force a reload only after the old engine is stopped.
      // A live HLS position belongs to the old player's sliding window.
      // Let the new engine choose its current live position instead.
      if (_episode.isLive) {
        AppLogger.log('PodcastPlayer: live mode transition keeps default live position');
      }
      await _play(
        resumePosition: _episode.isLive ? null : resumePosition,
        shouldPlay: wasPlaying && (!Platform.isAndroid ||
            pauseGeneration == _androidPauseGeneration),
      );
    } catch (error, stackTrace) {
      await _androidVideoBackground.pause();
      AppLogger.log(
        'PodcastPlayer: mode transition failed error=$error '
        'stack=$stackTrace, $_logSubject',
      );
      if (mounted) {
        final l10n = AppLocalizations.of(context);
        setState(
          () => _error = l10n.episodeError(l10n.technicalErrorGeneric),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _switchingVideoMode = false);
        unawaited(_syncVideoBackground());
      }
    }
  }

  void _startDiagnosticHeartbeat() {
    _diagnosticHeartbeat?.cancel();
    _diagnosticHeartbeat = Timer.periodic(const Duration(seconds: 5), (_) {
      if (!mounted) return;
      unawaited(_checkTemporaryStream());
      final route = ModalRoute.of(context);
      final focus = FocusManager.instance.primaryFocus;
      AppLogger.log(
        'PodcastPlayer: heartbeat mounted=$mounted loaded=$_loaded '
        'loading=$_loading playing=${_audio.isPlaying} '
        'routeCurrent=${route?.isCurrent} routeActive=${route?.isActive} '
        'lifecycle=$_lastLifecycleState '
        'primaryFocus=${focus?.context?.widget.runtimeType}, $_logSubject',
      );
      
      final rootNode = RendererBinding.instance.rootPipelineOwner.semanticsOwner?.rootSemanticsNode;
      if (rootNode != null) {
        AppLogger.log('PodcastPlayer Semantics Tree:\n${rootNode.toStringDeep()}');
      } else {
        AppLogger.log('PodcastPlayer Semantics Tree: NULL (semantics not generated/enabled)');
      }
    });
  }

  @override
  void initState() {
    super.initState();
    _androidVideoBackground.onPause = () async {
      if (mounted) await _pause(force: true);
    };
    if (Platform.isAndroid) {
      _externalAudioPlayingSubscription = _audio.playingStream.listen((playing) {
        unawaited(_syncExternalVideoToAudio(playing));
      });
    }
    _nativeQueueIndexSubscription = _audio.currentIndexStream.listen((index) {
      if (mounted && widget.folderId != null && index != null &&
          index >= 0 && index < widget.folderTracks.length) {
        setState(() {
          _refreshedEpisode = widget.folderTracks[index];
          _detectedChapters = null;
        });
      }
      if (index != null && index == _nativeQueuedNextIndex) {
        unawaited(_handleNativeQueuedAdvance(index));
      }
    });
    _audioCompletionSubscription = _audio.completionStream.listen((_) {
      if (_isTemporaryYoutubeStream && _accessibleAudioDuration > const Duration(seconds: 5) &&
          _audio.position < const Duration(seconds: 1)) {
        unawaited(_checkTemporaryStream(failed: true));
      } else {
        unawaited(_handlePlaybackCompleted());
      }
    });
    _accessiblePositionSubscription = _audio.positionStream.listen((position) {
      _accessibleAudioPosition = position;
    });
    _accessibleDurationSubscription = _audio.durationStream.listen((duration) {
      _accessibleAudioDuration = duration ?? Duration.zero;
    });
    _accessiblePositionRefreshTimer = Timer.periodic(
      const Duration(seconds: 1),
      (_) {
        if (!mounted || !useSharedAccessibleViewModel) return;
        setState(() {});
      },
    );
    if (Platform.isIOS) {
      _mediaEventsSubscription =
          _mediaEvents.receiveBroadcastStream().listen((event) {
        if (event == 'toggle' && mounted && !_casting && _videoController != null) {
          unawaited(_toggleVideoPlayback());
        }
      });
    }
    WidgetsBinding.instance.addObserver(this);
    _lastLifecycleState = WidgetsBinding.instance.lifecycleState;
    _startDiagnosticHeartbeat();
    AppLogger.log(
      'PodcastPlayer: initState title=${_episode.title} '
      'url=${_episode.audioUrl} isVideoSupported=${widget.isVideoSupported}, '
      '$_logSubject',
    );
    _loadSettings();
    unawaited(_detectChapters());
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      AppLogger.log(
        'PodcastPlayer: postFrame callback start mounted=$mounted, $_logSubject',
      );
      final savedVideoEnabled = await _settings.isVideoEnabled();
      _restoreVideoOffAfterBootstrap =
          widget.isVideoSupported &&
          widget.startWithVideoThenRestorePreference &&
          !savedVideoEnabled;
      _isVideoEnabled =
          widget.startWithVideo ||
          savedVideoEnabled ||
          _restoreVideoOffAfterBootstrap;
      _displayVideoInPortrait =
          await _settings.displayVideoInPortrait();
      if (!mounted) return;
      setState(() {});
      AppLogger.log(
        'PodcastPlayer: postFrame settings loaded '
        'videoEnabled=$_isVideoEnabled, $_logSubject',
      );
      unawaited(_play().catchError((Object e, StackTrace stackTrace) {
        AppLogger.log('PodcastPlayer: postFrame _play error: $e, $_logSubject');
      }));
    });
  }

  Future<void> _loadPlaybackSpeedPreference() async {
    // Resolve before starting either engine; unknown duration is not a live flag.
    final enabled = await _settings.isMediaSpeedControlEnabled();
    final speed = enabled && !_episode.isLive
        ? await _settings.loadMediaPlaybackSpeed(widget.speedCategory)
        : 1.0;
    if (!mounted) {
      return;
    }
    setState(() {
      _mediaSpeedControlEnabled = enabled;
      _preferredPlaybackSpeed = speed;
    });
  }

  List<MediaPlaybackRateTarget> _playbackRateTargets(
    VideoPlayerController? video,
  ) => [
        if (video != null)
          MediaPlaybackRateTarget(
            previousRate: video.value.playbackSpeed,
            setRate: video.setPlaybackSpeed,
          ),
        if (video == null || _videoUsesExternalAudio)
          MediaPlaybackRateTarget(
            previousRate: _audio.playbackSpeed,
            setRate: _audio.setPlaybackSpeed,
          ),
      ];

  Future<void> _applyPreferredPlaybackSpeed({
    VideoPlayerController? video,
    bool startVideo = false,
  }) async {
    var targets = _playbackRateTargets(video);
    // A recreated video engine starts at 1x while just_audio can retain the
    // previous source's rate. Establish a common rollback point first.
    if (targets.any((target) => target.previousRate != targets.first.previousRate)) {
      await applyMediaPlaybackRate(rate: 1.0, targets: targets);
      targets = _playbackRateTargets(video);
    }
    final rate = _preferredPlaybackSpeed;
    try {
      if (targets.any((target) => target.previousRate != rate)) {
        await applyMediaPlaybackRate(
          rate: rate,
          targets: targets,
          afterApply: () async {
            if (mounted && startVideo && video == _videoController &&
                _androidVideoBackground.playbackRequested) {
              await video?.play();
            }
          },
          beforeRollback: () async {
            await video?.pause();
          },
        );
      } else if (mounted && startVideo && video == _videoController &&
          _androidVideoBackground.playbackRequested) {
        // Default/disabled setting keeps the existing playback path unchanged.
        await video?.play();
      }
      if (mounted) {
        _playbackSpeed = rate;
        if (startVideo) {
          _lastConfirmedVideoSpeed = rate;
        }
      }
    } on MediaPlaybackRateException catch (error) {
      AppLogger.log('media_speed_restore_failed rollback=${error.rollbackFailed} '
          'error=${error.cause}');
      if (!mounted) {
        return;
      }
      final previous = targets.first.previousRate;
      if (error.rollbackFailed || (_episode.isLive && previous != 1.0)) {
        await video?.pause();
        await _audio.pause();
        rethrow;
      }
      _playbackSpeed = previous;
      if (startVideo && video == _videoController &&
          _androidVideoBackground.playbackRequested) {
        await video?.play();
        _lastConfirmedVideoSpeed = previous;
      }
      if (mounted) {
        showStatusMessage(context,
            AppLocalizations.of(context).mediaPlaybackSpeedUnavailable);
      }
    }
  }

  Future<bool> _resumeVideoAtSelectedSpeed(VideoPlayerController controller) async {
    if (!mounted || !_androidVideoBackground.playbackRequested) return false;
    try {
      await controller.play();
      if (!mounted || !_androidVideoBackground.playbackRequested) {
        await controller.pause();
        return false;
      }
      _lastConfirmedVideoSpeed = _playbackSpeed;
      return true;
    } catch (error) {
      // video_player can defer platform rate validation until play(). This also
      // covers a rate chosen while paused; never leave external audio running
      // at a rate which the video engine rejected.
      AppLogger.log('media_speed_video_resume_failed error=$error');
      if (!mounted) {
        return false;
      }
      final l10n = AppLocalizations.of(context);
      try {
        await controller.pause();
        if (_videoUsesExternalAudio) {
          await _audio.pause();
        }
        if (_playbackSpeed == _lastConfirmedVideoSpeed) {
          if (!mounted) {
            return false;
          }
          showStatusMessage(context, l10n.technicalErrorGeneric);
          return false;
        }
        await applyMediaPlaybackRate(
          rate: _lastConfirmedVideoSpeed,
          targets: _playbackRateTargets(controller),
          afterApply: () async {
            if (!mounted || !_androidVideoBackground.playbackRequested) {
              return;
            }
            if (_videoUsesExternalAudio) {
              await _audio.seek(controller.value.position);
            }
            if (mounted && _androidVideoBackground.playbackRequested) {
              await controller.play();
            }
          },
          beforeRollback: controller.pause,
        );
        if (!mounted || !_androidVideoBackground.playbackRequested) {
          await controller.pause();
          return false;
        }
        setState(() {
          _playbackSpeed = _lastConfirmedVideoSpeed;
          _preferredPlaybackSpeed = _lastConfirmedVideoSpeed;
        });
        try {
          await _settings.saveMediaPlaybackSpeed(widget.speedCategory, _playbackSpeed);
        } catch (saveError) {
          AppLogger.log('media_speed_preference_save_failed error=$saveError');
        }
        if (mounted) {
          showStatusMessage(context, l10n.mediaPlaybackSpeedUnavailable);
        }
        return mounted;
      } catch (recoveryError) {
        AppLogger.log('media_speed_video_recovery_failed error=$recoveryError');
        try {
          try {
            await controller.pause();
          } finally {
            if (_videoUsesExternalAudio) {
              await _audio.pause();
            }
          }
        } catch (pauseError) {
          AppLogger.log('media_speed_pause_failed error=$pauseError');
        }
        if (mounted) {
          showStatusMessage(context, l10n.mediaPlaybackSpeedRecoveryFailed);
        }
        return false;
      }
    }
  }

  String _playbackSpeedLabel(AppLocalizations l10n, double speed) {
    final number = NumberFormat('0.##', l10n.localeName).format(speed);
    return speed == 1.0 ? '$number× (${l10n.mediaPlaybackSpeedNormal})' : '$number×';
  }

  Future<void> _setPlaybackSpeedFromSlider(double index) async {
    if (!index.isFinite) return;
    await _changePlaybackSpeed(_playbackSpeedAtIndex(index.round()));
  }

  Future<void> _changePlaybackSpeed(double rate) async {
    if (!mounted || !_canChangePlaybackSpeed ||
        !mediaPlaybackSpeeds.contains(rate) || rate == _sliderPlaybackSpeed) {
      return;
    }
    // Update the same semantics node immediately. Do not disable/recreate it
    // or navigate to a picker: that can move VoiceOver away from the slider.
    setState(() => _requestedPlaybackSpeed = rate);
    if (_changingPlaybackSpeed) return;
    final wasPlaying = _videoController?.value.isPlaying ?? _audio.isPlaying;
    final pauseGeneration = _androidPauseGeneration;
    setState(() => _changingPlaybackSpeed = true);
    try {
      while (mounted && _requestedPlaybackSpeed != null) {
        final requested = _requestedPlaybackSpeed!;
        final result = await _applyPlaybackSpeed(
          requested,
          wasPlaying: wasPlaying,
          pauseGeneration: pauseGeneration,
        );
        if (!mounted) return;
        // Coalesce intermediate choices while retaining the final flick or
        // drag position. A recovered rejection can still apply a newer choice;
        // a failed recovery stops the queue with both engines paused.
        if (result == _PlaybackSpeedChangeResult.failed ||
            _requestedPlaybackSpeed == requested) {
          setState(() => _requestedPlaybackSpeed = null);
        }
      }
    } finally {
      if (mounted) {
        setState(() {
          _requestedPlaybackSpeed = null;
          _changingPlaybackSpeed = false;
        });
        final video = _videoController;
        if (video != null && !video.value.isPlaying && !video.value.isBuffering) {
          await _androidVideoBackground.pause();
        } else {
          unawaited(_syncVideoBackground());
        }
      }
    }
  }

  Future<_PlaybackSpeedChangeResult> _applyPlaybackSpeed(
    double rate, {
    required bool wasPlaying,
    required int pauseGeneration,
  }) async {
    final video = _videoController;
    final externalAudio = video != null && _videoUsesExternalAudio;
    final previousRate = _playbackSpeed;
    final l10n = AppLocalizations.of(context);

    Future<void> pauseEngines() async {
      // Attempt both pauses even if one backend rejects its operation.
      try {
        await video?.pause();
      } finally {
        if (video == null || externalAudio) {
          await _audio.pause();
        }
      }
    }

    Future<void> resumeEngines() async {
      if (!mounted || video != _videoController ||
          pauseGeneration != _androidPauseGeneration ||
          (video != null && !_androidVideoBackground.playbackRequested)) {
        return;
      }
      if (wasPlaying) {
        await video?.play();
        if (!mounted || (video != null && !_androidVideoBackground.playbackRequested)) {
          await video?.pause();
          return;
        }
        if (video == null || externalAudio) {
          // just_audio.play completes at pause/end, not when playback starts.
          unawaited(_audio.play().catchError((Object error) {
            AppLogger.log('media_speed_resume_failed error=$error');
            if (mounted) {
              showStatusMessage(context, l10n.technicalErrorGeneric);
            }
          }));
        }
      }
    }

    try {
      await pauseEngines();
      if (!mounted) {
        return _PlaybackSpeedChangeResult.failed;
      }
      final position = video?.value.position ?? _audio.position;
      await applyMediaPlaybackRate(
        rate: rate,
        targets: _playbackRateTargets(video),
        afterApply: () async {
          if (!mounted) {
            return;
          }
          if (video != null && externalAudio) {
            await video.seekTo(position);
            await _audio.seek(position);
          }
          await resumeEngines();
        },
        beforeRollback: pauseEngines,
      );
      if (!mounted) {
        return _PlaybackSpeedChangeResult.failed;
      }
      setState(() {
        _playbackSpeed = rate;
        _preferredPlaybackSpeed = rate;
        if (video != null && video.value.isPlaying) {
          _lastConfirmedVideoSpeed = rate;
        }
      });
      AppLogger.log('media_speed_applied category=${widget.speedCategory.name} '
          'rate=$rate externalAudio=$externalAudio');
      try {
        await _settings.saveMediaPlaybackSpeed(widget.speedCategory, rate);
      } catch (error) {
        AppLogger.log('media_speed_preference_save_failed error=$error');
      }
      // The adjustable control announces its own selected value. A second
      // announcement here would repeat every flick and can speak a stale
      // intermediate rate while a newer slider choice is already queued.
      return _PlaybackSpeedChangeResult.applied;
    } catch (error) {
      AppLogger.log('media_speed_change_failed error=$error');
      if (!mounted) {
        return _PlaybackSpeedChangeResult.failed;
      }
      var recovered = error is MediaPlaybackRateException && !error.rollbackFailed;
      if (recovered) {
        try {
          await resumeEngines();
        } catch (_) {
          recovered = false;
        }
      }
      if (!recovered) {
        try {
          await pauseEngines();
        } catch (_) {
          // Never start another engine as an error recovery side effect.
        }
      }
      if (mounted) {
        setState(() => _playbackSpeed = previousRate);
        // A newer slider choice is already being applied next. Do not announce
        // the intermediate recovered failure over that new selection.
        if (!recovered || _requestedPlaybackSpeed == rate) {
          showStatusMessage(context, recovered
              ? l10n.mediaPlaybackSpeedUnavailable
              : l10n.mediaPlaybackSpeedRecoveryFailed);
        }
      }
      return recovered
          ? _PlaybackSpeedChangeResult.recovered
          : _PlaybackSpeedChangeResult.failed;
    }
  }

  Widget _buildPlaybackSpeedSlider(AppLocalizations l10n) {
    final index = _playbackSpeedIndex;
    final label = _playbackSpeedLabel(l10n, _sliderPlaybackSpeed);
    return Semantics(
      key: const ValueKey('media_playback_speed'),
      slider: true,
      label: l10n.mediaPlaybackSpeed,
      value: label,
      enabled: _canChangePlaybackSpeed,
      increasedValue: _playbackSpeedLabel(l10n, _playbackSpeedAtIndex(index + 1)),
      decreasedValue: _playbackSpeedLabel(l10n, _playbackSpeedAtIndex(index - 1)),
      onIncrease: _canChangePlaybackSpeed
          ? () => _setPlaybackSpeedFromSlider((_playbackSpeedIndex + 1).toDouble())
          : null,
      onDecrease: _canChangePlaybackSpeed
          ? () => _setPlaybackSpeedFromSlider((_playbackSpeedIndex - 1).toDouble())
          : null,
      child: ExcludeSemantics(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(l10n.mediaPlaybackSpeedChanged(label)),
            Slider(
              focusNode: _playbackSpeedFocusNode,
              value: index.toDouble(),
              min: 0,
              max: (mediaPlaybackSpeeds.length - 1).toDouble(),
              divisions: mediaPlaybackSpeeds.length - 1,
              label: label,
              onChanged: _canChangePlaybackSpeed
                  ? _setPlaybackSpeedFromSlider
                  : null,
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _loadSettings() async {
    AppLogger.log('PodcastPlayer: load seek step start, $_logSubject');
    final results = await Future.wait<Object>([
      _settings.loadSeekSliderStep(),
      _settings.loadMediaVolume(),
      if (mediaEnabled) _settings.isChromecastButtonEnabled(),
      if (mediaEnabled) RecordingFeatureAccess.isUnlocked(),
    ]);
    final step = results[0] as int;
    final volume = (results[1] as double).clamp(0.0, 1.0).toDouble();
    if (mounted) {
      setState(() {
        if (mediaEnabled) {
          _showCast = results[2] as bool;
          _extraFeaturesUnlocked = results[3] as bool;
        }
        _seekStep = step;
        _accessibleVolume = volume;
        _accessibleVolumeLoaded = true;
      });
    }
    AppLogger.log(
      'PodcastPlayer: load seek step completed step=$step mounted=$mounted, '
      '$_logSubject',
    );
  }

  void _setAccessibleVolume(double value) {
    final clamped = value.clamp(0.0, 1.0).toDouble();
    if (mounted) {
      setState(() {
        _accessibleVolume = clamped;
        _accessibleVolumeLoaded = true;
      });
    } else {
      _accessibleVolume = clamped;
      _accessibleVolumeLoaded = true;
    }
    final controller = _videoController;
    if (controller != null && !_videoUsesExternalAudio) {
      unawaited(controller.setVolume(clamped));
    } else {
      unawaited(_audio.setVolume(clamped));
    }
    unawaited(_settings.saveMediaVolume(clamped));
  }

  Future<void> _setAccessiblePosition(Duration target) async {
    if (_changingPlaybackSpeed) {
      return;
    }
    final controller = _videoController;
    try {
      if (controller != null && controller.value.isInitialized) {
        final duration = controller.value.duration;
        final clamped = target < Duration.zero
            ? Duration.zero
            : (duration > Duration.zero && target > duration ? duration : target);
        await controller.seekTo(clamped);
        if (_videoUsesExternalAudio) {
          await _audio.seek(clamped);
        }
      } else {
        final duration = _accessibleAudioDuration;
        final clamped = target < Duration.zero
            ? Duration.zero
            : (duration > Duration.zero && target > duration ? duration : target);
        _accessibleAudioPosition = clamped;
        await _audio.seek(clamped);
      }
      if (mounted) setState(() {});
    } catch (error) {
      AppLogger.log(
        'PodcastPlayer: accessible position seek failed '
        'target=${target.inMilliseconds}ms error=$error, $_logSubject',
      );
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (!_casting && (state == AppLifecycleState.paused ||
        state == AppLifecycleState.detached ||
        state == AppLifecycleState.inactive)) {
      _saveVideoBookmark();
      _audio.saveCurrentBookmark();
    }
    _lastLifecycleState = state;
    if (state == AppLifecycleState.inactive || state == AppLifecycleState.paused ||
        state == AppLifecycleState.hidden) {
      unawaited(_prepareNativeQueuedNext());
    }
    AppLogger.log(
      'PodcastPlayer: lifecycle state=$state mounted=$mounted '
      'loaded=$_loaded loading=$_loading video=${_videoController != null}, '
      '$_logSubject',
    );
  }

  bool get _useLandscapeFullscreenVideo =>
      _displayVideoInPortrait &&
      _isVideoEnabled &&
      _videoController != null &&
      _videoController!.value.isInitialized;

  void _syncLandscapeFullscreenOrientation() {
    final enable = _useLandscapeFullscreenVideo;
    if (_landscapeFullscreenApplied == enable) return;
    _landscapeFullscreenApplied = enable;
    if (Platform.isIOS || Platform.isAndroid) {
      if (enable) {
        unawaited(SystemChrome.setPreferredOrientations(const [
          DeviceOrientation.landscapeLeft,
          DeviceOrientation.landscapeRight,
        ]));
        unawaited(SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky));
      } else {
        unawaited(SystemChrome.setPreferredOrientations(DeviceOrientation.values));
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

  @override
  void dispose() {
    AppLogger.log(
      'PodcastPlayer: dispose start loaded=$_loaded loading=$_loading '
      'video=${_videoController != null}, $_logSubject',
    );
    WidgetsBinding.instance.removeObserver(this);
    unawaited(_androidVideoBackground.dispose());
    unawaited(_externalAudioPlayingSubscription?.cancel() ?? Future<void>.value());
    _playbackSpeedFocusNode.dispose();
    _diagnosticHeartbeat?.cancel();
    _accessiblePositionRefreshTimer?.cancel();
    unawaited(_accessiblePositionSubscription?.cancel() ?? Future<void>.value());
    unawaited(_accessibleDurationSubscription?.cancel() ?? Future<void>.value());
    if (Platform.isIOS && _videoController != null) {
      unawaited(_mediaCommands.invokeMethod('clearMagicTap'));
    }
    _restoreSystemOrientation();
    unawaited(_mediaEventsSubscription?.cancel() ?? Future<void>.value());
    unawaited(_audioCompletionSubscription?.cancel() ?? Future<void>.value());
    unawaited(_nativeQueueIndexSubscription?.cancel() ?? Future<void>.value());
    unawaited(_saveVideoBookmark());
    _videoController?.dispose();
    unawaited(_audio.stopAndDispose());
    super.dispose();
    AppLogger.log('PodcastPlayer: dispose end, $_logSubject');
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

  Widget _buildVideoPlayerFullscreenSurface(VideoPlayerController controller) {
    final safeAspect = controller.value.aspectRatio > 0 &&
            controller.value.aspectRatio.isFinite
        ? controller.value.aspectRatio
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
            final isPortraitVideo = safeAspect < 1;
            if (isPortraitVideo && height > maxHeight) {
              // A vertical SonarTube video must remain completely visible.
              // It uses the same real-sized surface as TV, but with contain
              // sizing so faces and captions are not cropped above or below.
              height = maxHeight;
              width = height * safeAspect;
            } else if (!isPortraitVideo && height < maxHeight) {
              // Horizontal videos keep the proven TV fullscreen cover layout.
              height = maxHeight;
              width = height * safeAspect;
            }

            AppLogger.log(
              'PodcastPlayer: fullscreen video layout available='
              '${maxWidth}x$maxHeight surface=${width}x$height '
              'aspect=$safeAspect fit=${isPortraitVideo ? 'contain' : 'cover'}, '
              '$_logSubject',
            );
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
                  child: VideoPlayer(controller),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildLandscapeFullscreenControls(
    AppLocalizations l10n,
    bool canSeek,
  ) {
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
            SwitchListTile(
              title: Text(
                l10n.enableVideo,
                style: const TextStyle(color: Colors.white),
              ),
              value: _isVideoEnabled,
              onChanged: _changingPlaybackSpeed || _loading || _switchingVideoMode ? null : _toggleVideo,
              contentPadding: EdgeInsets.zero,
              dense: true,
            ),
            if (mediaEnabled && _showCastButton) _castButton(l10n),
              if (_episode.audioTracks.length > 1) _audioTrackButton(l10n),
            if (_showPlaybackSpeed) _buildPlaybackSpeedSlider(l10n),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              alignment: WrapAlignment.center,
              children: [
                if (_canNavigatePrevious)
                  FilledButton.icon(
                    key: const ValueKey('podcast_fullscreen_previous_episode'),
                    onPressed: _changingPlaybackSpeed || _loading
                        ? null
                        : () => _navigateAdjacentEpisode(-1),
                    icon: const Icon(Icons.skip_previous),
                    label: Text(widget.previousEpisodeLabel!),
                  ),
                if (canSeek)
                  FilledButton.icon(
                    onPressed: _changingPlaybackSpeed || _loading || !_loaded ? null : _seekBackward,
                    icon: const Icon(Icons.fast_rewind),
                    label: Text(l10n.rewind15s),
                  ),
                FilledButton.icon(
                  key: const ValueKey('podcast_video_fullscreen_play_pause'),
                  onPressed: _changingPlaybackSpeed || _loading ? null : _toggleVideoPlayback,
                  icon: Icon(
                    _videoController!.value.isPlaying
                        ? Icons.pause
                        : Icons.play_arrow,
                  ),
                  label: Text(
                    _videoController!.value.isPlaying ? l10n.pause : l10n.play,
                  ),
                ),
                if (canSeek)
                  FilledButton.icon(
                    onPressed: _changingPlaybackSpeed || _loading || !_loaded ? null : _seekForward,
                    icon: const Icon(Icons.fast_forward),
                    label: Text(l10n.forward15s),
                  ),
                if (_canNavigateNext)
                  FilledButton.icon(
                    key: const ValueKey('podcast_fullscreen_next_episode'),
                    onPressed: _changingPlaybackSpeed || _loading
                        ? null
                        : () => _navigateAdjacentEpisode(1),
                    icon: const Icon(Icons.skip_next),
                    label: Text(widget.nextEpisodeLabel!),
                  ),
                for (final action in widget.extraActions)
                  FilledButton.tonalIcon(
                    key: ValueKey('podcast_fullscreen_extra_${action.id}'),
                    onPressed: _changingPlaybackSpeed || _loading ? null : () => _runExtraAction(action),
                    icon: Icon(action.icon),
                    label: Text(action.label()),
                  ),
              ],
            ),
            if (canSeek) ...[
              const SizedBox(height: 12),
              _VideoPositionControl(
                controller: _videoController!,
                audio: _videoUsesExternalAudio ? _audio : null,
                seekStep: _seekStep,
                logSubject: _logSubject,
              ),
            ],
            const SizedBox(height: 12),
            if (_videoUsesExternalAudio)
              VolumeSlider(audioPlayer: _audio)
            else
              _VideoVolumeSlider(controller: _videoController!),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLandscapeFullscreenScaffold(
    AppLocalizations l10n,
    bool canSeek,
  ) {
    final surface = _videoUsesExternalAudio
        ? Semantics(
            key: const ValueKey('podcast_video_fullscreen_external_audio'),
            label: l10n.nowPlayingTitle(_episode.title),
            value: _videoController!.value.isPlaying ? l10n.pause : l10n.play,
            child: _buildVideoPlayerFullscreenSurface(_videoController!),
          )
        : KeyedSubtree(
            key: const ValueKey('podcast_video_fullscreen_inline_audio'),
            child: _buildVideoPlayerFullscreenSurface(_videoController!),
          );

    return LandscapeVideoPlayer(
      surface: surface,
      controller: _videoController,
      playing: _videoController!.value.isPlaying,
      controls: SingleChildScrollView(
        child: _buildLandscapeFullscreenControls(l10n, canSeek),
      ),
      navigation: [
        Material(
          color: Colors.black54,
          shape: const CircleBorder(),
          child: SonarpadBackSemantics(
            onBack: () {
              AppLogger.log(
                'PodcastPlayer: fullscreen back pressed, $_logSubject',
              );
              Navigator.pop(context);
            },
            child: IconButton(
              color: Colors.white,
              tooltip: MaterialLocalizations.of(context).backButtonTooltip,
              icon: const Icon(Icons.arrow_back),
              onPressed: () {
                AppLogger.log(
                  'PodcastPlayer: fullscreen back pressed, $_logSubject',
                );
                Navigator.pop(context);
              },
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

  Widget _buildSharedAccessiblePlayerBody(AppLocalizations l10n, bool canSeek) {
    Widget buildControls(
      bool isPlaying,
      Duration position,
      Duration duration,
    ) {
      final videoReady =
          _videoController != null && _videoController!.value.isInitialized;
      final videoPlaying = videoReady && _videoController!.value.isPlaying;
      final hasPositionSlider = canSeek && duration > Duration.zero;

      var positionStep = _seekStep;
      if (hasPositionSlider && duration.inSeconds < positionStep) {
        positionStep = (duration.inSeconds * 0.2).round();
        if (positionStep < 1) positionStep = 1;
      }

      final clampedPosition = position < Duration.zero
          ? Duration.zero
          : (duration > Duration.zero && position > duration
              ? duration
              : position);
      final increasedPosition = hasPositionSlider
          ? clampedPosition + Duration(seconds: positionStep) > duration
              ? duration
              : clampedPosition + Duration(seconds: positionStep)
          : clampedPosition;
      final decreasedPosition = hasPositionSlider
          ? clampedPosition - Duration(seconds: positionStep) < Duration.zero
              ? Duration.zero
              : clampedPosition - Duration(seconds: positionStep)
          : clampedPosition;
      final spokenPosition = hasPositionSlider
          ? l10n.playbackPositionValue(
              l10n.formatPlaybackSpokenDuration(clampedPosition),
              l10n.formatPlaybackSpokenDuration(duration),
            )
          : null;

      final rows = <AccessibleListRow>[
        AccessibleListRow(
          id: 'now_playing_title',
          kind: 'header',
          title: l10n.nowPlayingTitle(_episode.title),
          accessibilityButtonTrait: false,
        ),
        if (_loading)
          AccessibleListRow(
            id: 'loading',
            kind: 'text',
            title: l10n.loadingEpisodeAudio,
          ),
        if (_error != null)
          AccessibleListRow(
            id: 'error',
            kind: 'text',
            title: _error!,
          ),
        if (_hasChapters)
          AccessibleListRow(id: 'chapters', title: l10n.podcastChapters),
        if (widget.isVideoSupported)
          AccessibleListRow(
            id: 'video',
            title: l10n.enableVideo,
            kind: 'toggle',
            toggleValue: _isVideoEnabled,
            enabled: !_changingPlaybackSpeed && !_loading && !_switchingVideoMode,
          ),
        if (mediaEnabled && _showCastButton)
          AccessibleListRow(id: 'chromecast', title: l10n.castToDevice,
            kind: 'button', enabled: _loaded && !_loading &&
                !_switchingVideoMode && !_changingPlaybackSpeed && !_castRouteOpen),
        if (_episode.audioTracks.length > 1)
          AccessibleListRow(
            id: 'audio_track', title: l10n.selectAudioTrack,
            kind: 'button', enabled: _canSelectAudioTrack,
          ),
        if (canSeek)
          AccessibleListRow(
            id: 'rewind',
            title: l10n.rewind15s,
            kind: 'button',
            enabled: !_changingPlaybackSpeed && !_loading && _loaded,
          ),
        AccessibleListRow(
          id: 'play_pause',
          title: _videoController != null
              ? (videoPlaying ? l10n.pause : l10n.play)
              : (isPlaying ? l10n.pause : l10n.play),
          kind: 'button',
          enabled: !_changingPlaybackSpeed && !_loading,
        ),
        if (canSeek)
          AccessibleListRow(
            id: 'forward',
            title: l10n.forward15s,
            kind: 'button',
            enabled: !_changingPlaybackSpeed && !_loading && _loaded,
          ),
        if (_showPlaybackSpeed)
          AccessibleListRow(
            id: 'playback_speed',
            title: l10n.mediaPlaybackSpeed,
            value: _playbackSpeedLabel(l10n, _sliderPlaybackSpeed),
            valueLabel: _playbackSpeedLabel(l10n, _sliderPlaybackSpeed),
            kind: 'slider',
            nativeSliderAccessibilityElement: true,
            accessibilityButtonTrait: false,
            sliderValue: _playbackSpeedIndex.toDouble(),
            sliderMin: 0,
            sliderMax: (mediaPlaybackSpeeds.length - 1).toDouble(),
            sliderStep: 1,
            sliderIncreasedValueLabel: _playbackSpeedLabel(
              l10n, _playbackSpeedAtIndex(_playbackSpeedIndex + 1),
            ),
            sliderDecreasedValueLabel: _playbackSpeedLabel(
              l10n, _playbackSpeedAtIndex(_playbackSpeedIndex - 1),
            ),
            options: [
              for (var index = 0; index < mediaPlaybackSpeeds.length; index++)
                AccessibleOption(
                  value: index,
                  label: _playbackSpeedLabel(l10n, mediaPlaybackSpeeds[index]),
                ),
            ],
            enabled: _canChangePlaybackSpeed,
          ),
        if (_accessibleVolumeLoaded)
          AccessibleListRow(
            id: 'accessible_volume',
            title: l10n.adjustVolume,
            kind: 'slider',
            value: '${(_accessibleVolume * 100).round()}%',
            valueLabel: '${(_accessibleVolume * 100).round()}%',
            sliderValue: _accessibleVolume,
            sliderMin: 0.0,
            sliderMax: 1.0,
            sliderStep: 0.1,
            sliderIncreasedValueLabel:
                '${((_accessibleVolume + 0.1).clamp(0.0, 1.0) * 100).round()}%',
            sliderDecreasedValueLabel:
                '${((_accessibleVolume - 0.1).clamp(0.0, 1.0) * 100).round()}%',
            nativeSliderAccessibilityElement: true,
            enabled: !_changingPlaybackSpeed && !_loading,
          ),
        if (hasPositionSlider)
          AccessibleListRow(
            id: 'accessible_position',
            title: l10n.playbackPosition,
            kind: 'slider',
            value: spokenPosition,
            valueLabel: spokenPosition,
            sliderValue: clampedPosition.inMilliseconds / 1000.0,
            sliderMin: 0.0,
            sliderMax: duration.inMilliseconds / 1000.0,
            sliderStep: positionStep.toDouble(),
            sliderIncreasedValueLabel:
                l10n.formatPlaybackSpokenDuration(increasedPosition),
            sliderDecreasedValueLabel:
                l10n.formatPlaybackSpokenDuration(decreasedPosition),
            nativeSliderAccessibilityElement: true,
            enabled: !_changingPlaybackSpeed && !_loading && _loaded,
          ),
        if (_canNavigatePrevious)
          AccessibleListRow(
            id: 'previous_episode',
            title: widget.previousEpisodeLabel!,
            kind: 'button',
            enabled: !_changingPlaybackSpeed && !_loading,
          ),
        if (_canNavigateNext)
          AccessibleListRow(
            id: 'next_episode',
            title: widget.nextEpisodeLabel!,
            kind: 'button',
            enabled: !_changingPlaybackSpeed && !_loading,
          ),
        for (final action in widget.extraActions)
          AccessibleListRow(
            id: 'extra_${action.id}',
            title: action.label(),
            kind: 'button',
            enabled: !_changingPlaybackSpeed && !_loading,
          ),
      ];
      return UniversalAccessibleList(
        controller: _sharedPlayerController,
        sections: [AccessibleListSection(rows: rows)],
        onEvent: (event) async {
          // Speed changes are coalesced while the engines apply the current
          // rate; other transport operations remain locked until completion.
          if (event.id == 'playback_speed' && event.type == 'slider') {
            final value = (event.value as num?)?.toDouble();
            if (value != null) await _setPlaybackSpeedFromSlider(value);
            return;
          }
          if (_changingPlaybackSpeed) {
            return;
          }
          if (event.id == 'accessible_volume' && event.type == 'slider') {
            final value = (event.value as num?)?.toDouble();
            if (value != null) _setAccessibleVolume(value);
          } else if (event.id == 'accessible_position' &&
              event.type == 'slider') {
            final value = (event.value as num?)?.toDouble();
            if (value != null) {
              await _setAccessiblePosition(
                Duration(milliseconds: (value * 1000).round()),
              );
            }
          } else if (event.id == 'chromecast' && event.type == 'activate') {
            await _openChromecast();
          } else if (event.id == 'audio_track' && event.type == 'activate') {
            await _selectAudioTrack();
          } else if (event.id == 'chapters' && event.type == 'activate') {
            await _openChapters();
          } else if (event.id == 'video' && event.type == 'toggle') {
            _toggleVideo(event.value == true);
          } else if (event.id == 'previous_episode' &&
              event.type == 'activate') {
            await _navigateAdjacentEpisode(-1);
          } else if (event.id == 'rewind' && event.type == 'activate') {
            await _seekBackward();
          } else if (event.id == 'forward' && event.type == 'activate') {
            await _seekForward();
          } else if (event.id == 'next_episode' &&
              event.type == 'activate') {
            await _navigateAdjacentEpisode(1);
          } else if (event.type == 'activate' &&
              event.id?.startsWith('extra_') == true) {
            final actionId = event.id!.substring('extra_'.length);
            for (final action in widget.extraActions) {
              if (action.id == actionId) {
                await _runExtraAction(action);
                break;
              }
            }
          } else if (event.id == 'play_pause' && event.type == 'activate') {
            if (_videoController != null) {
              await _toggleVideoPlayback();
            } else if (isPlaying) {
              await _pause();
            } else {
              await _play();
            }
          }
        },
      );
    }

    final controller = _videoController;
    final position = controller != null && controller.value.isInitialized
        ? controller.value.position
        : _accessibleAudioPosition;
    final duration = controller != null && controller.value.isInitialized
        ? controller.value.duration
        : _accessibleAudioDuration;

    final nativeList = controller == null
        ? StreamBuilder<bool>(
            stream: _audio.playingStream,
            builder: (context, snapshot) => buildControls(
              snapshot.data ?? false,
              position,
              duration,
            ),
          )
        : buildControls(false, position, duration);

    return Column(
      children: [
        if (controller != null && controller.value.isInitialized)
          Padding(
            padding: const EdgeInsets.all(12),
            child: ExcludeSemantics(
              child: _buildVideoPlayerSurface(controller),
            ),
          ),
        Expanded(child: nativeList),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    AppLogger.log(
      'PodcastPlayer: build() called. loading=$_loading, loaded=$_loaded, '
      'error=$_error, videoEnabled=$_isVideoEnabled, '
      'videoControllerInit=${_videoController?.value.isInitialized}, '
      '$_logSubject',
    );
    _syncLandscapeFullscreenOrientation();
    final l10n = AppLocalizations.of(context);
    final canSeek = _videoController == null ||
        (_videoController!.value.isInitialized &&
            _videoController!.value.duration > Duration.zero);
    if (_useLandscapeFullscreenVideo) {
      return _buildLandscapeFullscreenScaffold(l10n, canSeek);
    }
    return Scaffold(
      appBar: SonarpadAppBar(
        automaticallyImplyLeading: false,
        excludeHeaderSemantics: true,
        leading: SonarpadBackButton(
          key: const ValueKey('podcast_player_back'),
          onPressed: () {
            AppLogger.log('PodcastPlayer: appbar back pressed, $_logSubject');
            Navigator.pop(context);
          },
        ),
        title: ExcludeSemantics(
          child: Text(l10n.nowPlayingTitle(_episode.title)),
        ),
      ),
      body: useSharedAccessibleViewModel
            ? _buildSharedAccessiblePlayerBody(l10n, canSeek)
            : Semantics(
          container: Platform.isIOS,
          explicitChildNodes: Platform.isIOS,
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Semantics(
                header: true,
                headingLevel: 1,
                child: Text(
                  l10n.nowPlayingTitle(_episode.title),
                  key: const ValueKey('podcast_player_now_playing_title'),
                  style: Theme.of(context).textTheme.headlineSmall,
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 32),
              if (_loading)
                LinearProgressIndicator(semanticsLabel: l10n.loadingEpisodeAudio),
              if (_error != null) ...[
                const SizedBox(height: 12),
                Text(
                  _error!,
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                  textAlign: TextAlign.center,
                ),
              ],
              if (_hasChapters) ...[
                const SizedBox(height: 16),
                Center(
                  child: OutlinedButton.icon(
                    key: const ValueKey('podcast_chapters_button'),
                    onPressed: _openChapters,
                    icon: const Icon(Icons.list),
                    label: Text(l10n.podcastChapters),
                  ),
                ),
              ],
              if (widget.isVideoSupported) ...[
                const SizedBox(height: 16),
                SwitchListTile(
                  key: const ValueKey('podcast_video_toggle'),
                  title: Text(l10n.enableVideo),
                  value: _isVideoEnabled,
                  onChanged: _changingPlaybackSpeed || _loading || _switchingVideoMode
                      ? null
                      : _toggleVideo,
                  contentPadding: EdgeInsets.zero,
                ),
              ],
              if (mediaEnabled && _showCastButton) _castButton(l10n),
              if (_episode.audioTracks.length > 1) _audioTrackButton(l10n),
              if (_showPlaybackSpeed) ...[
                const SizedBox(height: 16),
                _buildPlaybackSpeedSlider(l10n),
              ],
              if (_videoController != null && _videoController!.value.isInitialized) ...[
                const SizedBox(height: 24),
                if (_videoUsesExternalAudio)
                  ExcludeSemantics(
                    key: const ValueKey('podcast_video_external_audio'),
                    child: _buildVideoPlayerSurface(_videoController!),
                  )
                else
                  KeyedSubtree(
                    key: const ValueKey('podcast_video_inline_audio'),
                    child: _buildVideoPlayerSurface(_videoController!),
                  ),
              ],
              const SizedBox(height: 24),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                alignment: WrapAlignment.center,
                children: [
                  if (_canNavigatePrevious)
                    FilledButton.icon(
                      key: const ValueKey('podcast_previous_episode'),
                      onPressed: _changingPlaybackSpeed || _loading
                          ? null
                          : () => _navigateAdjacentEpisode(-1),
                      icon: const Icon(Icons.skip_previous),
                      label: Text(widget.previousEpisodeLabel!),
                    ),
                  if (canSeek)
                    FilledButton.icon(
                      onPressed:
                          _loading || !_loaded ? null : _seekBackward,
                      icon: const Icon(Icons.fast_rewind),
                      label: Text(l10n.rewind15s),
                    ),
                  if (_videoController != null)
                    FilledButton.icon(
                      key: const ValueKey('podcast_video_play_pause'),
                      onPressed: _changingPlaybackSpeed || _loading ? null : _toggleVideoPlayback,
                      icon: Icon(_videoController!.value.isPlaying ? Icons.pause : Icons.play_arrow),
                      label: Text(_videoController!.value.isPlaying ? l10n.pause : l10n.play),
                    )
                  else
                    StreamBuilder<bool>(
                      stream: _audio.playingStream,
                      builder: (context, snapshot) {
                        final isPlaying = snapshot.data ?? false;
                        return FilledButton.icon(
                          onPressed:
                              _loading ? null : (isPlaying ? _pause : _play),
                          icon: Icon(isPlaying ? Icons.pause : Icons.play_arrow),
                          label: Text(isPlaying ? l10n.pause : l10n.play),
                        );
                      },
                    ),
                  if (canSeek)
                    FilledButton.icon(
                      onPressed:
                          _loading || !_loaded ? null : _seekForward,
                      icon: const Icon(Icons.fast_forward),
                      label: Text(l10n.forward15s),
                    ),
                  if (_canNavigateNext)
                    FilledButton.icon(
                      key: const ValueKey('podcast_next_episode'),
                      onPressed: _changingPlaybackSpeed || _loading
                          ? null
                          : () => _navigateAdjacentEpisode(1),
                      icon: const Icon(Icons.skip_next),
                      label: Text(widget.nextEpisodeLabel!),
                    ),
                  for (final action in widget.extraActions)
                    FilledButton.tonalIcon(
                      key: ValueKey('podcast_player_extra_${action.id}'),
                      onPressed: _changingPlaybackSpeed || _loading ? null : () => _runExtraAction(action),
                      icon: Icon(action.icon),
                      label: Text(action.label()),
                    ),
                ],
              ),
              const SizedBox(height: 24),
              if (_videoController != null && canSeek)
                _VideoPositionControl(
                  controller: _videoController!,
                  audio: _videoUsesExternalAudio ? _audio : null,
                  seekStep: _seekStep,
                  logSubject: _logSubject,
                )
              else
                _PodcastPositionControl(
                  audio: _audio,
                  seekStep: _seekStep,
                  logSubject: _logSubject,
                ),
              const SizedBox(height: 24),
              if (_videoController != null && !_videoUsesExternalAudio)
                _VideoVolumeSlider(controller: _videoController!)
              else
                VolumeSlider(audioPlayer: _audio),
            ],
          ),
        ),
    );
  }
}

class _VideoVolumeSlider extends StatefulWidget {
  const _VideoVolumeSlider({required this.controller});

  final VideoPlayerController controller;

  @override
  State<_VideoVolumeSlider> createState() => _VideoVolumeSliderState();
}

class _VideoVolumeSliderState extends State<_VideoVolumeSlider> {
  final AppSettingsService _settings = AppSettingsService();
  double _volume = 1.0;
  bool _initialized = false;

  @override
  void initState() {
    super.initState();
    _loadVolume();
  }

  @override
  void didUpdateWidget(covariant _VideoVolumeSlider oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller && _initialized) {
      unawaited(widget.controller.setVolume(_volume));
    }
  }

  Future<void> _loadVolume() async {
    final volume = await _settings.loadMediaVolume();
    if (!mounted) return;
    final clamped = volume.clamp(0.0, 1.0).toDouble();
    await widget.controller.setVolume(clamped);
    if (!mounted) return;
    setState(() {
      _volume = clamped;
      _initialized = true;
    });
  }

  void _setVolume(double value) {
    final clamped = value.clamp(0.0, 1.0).toDouble();
    setState(() => _volume = clamped);
    unawaited(widget.controller.setVolume(clamped));
    unawaited(_settings.saveMediaVolume(clamped));
  }

  @override
  Widget build(BuildContext context) {
    if (!_initialized) return const SizedBox();

    final l10n = AppLocalizations.of(context);
    final percentage = (_volume * 100).round();
    final increasedPercentage =
        ((_volume + 0.1).clamp(0.0, 1.0) * 100).round();
    final decreasedPercentage =
        ((_volume - 0.1).clamp(0.0, 1.0) * 100).round();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ExcludeSemantics(
          child: Text(
            l10n.volumeValue(percentage),
            textAlign: TextAlign.center,
          ),
        ),
        Semantics(
          key: const ValueKey('video_volume_slider_semantics'),
          slider: true,
          label: l10n.adjustVolume,
          value: '$percentage%',
          increasedValue: '$increasedPercentage%',
          decreasedValue: '$decreasedPercentage%',
          onIncrease: () => _setVolume((_volume + 0.1).clamp(0.0, 1.0)),
          onDecrease: () => _setVolume((_volume - 0.1).clamp(0.0, 1.0)),
          child: ExcludeSemantics(
            child: Slider(
              value: _volume,
              min: 0.0,
              max: 1.0,
              divisions: 10,
              onChanged: _setVolume,
            ),
          ),
        ),
      ],
    );
  }
}

class _PodcastPositionControl extends StatefulWidget {
  const _PodcastPositionControl({
    required this.audio,
    required this.seekStep,
    required this.logSubject,
  });

  final AudioPlayerService audio;
  final int seekStep;
  final String logSubject;

  @override
  State<_PodcastPositionControl> createState() => _PodcastPositionControlState();
}

class _PodcastPositionControlState extends State<_PodcastPositionControl> {
  StreamSubscription<Duration?>? _durationSubscription;
  StreamSubscription<Duration>? _positionSubscription;
  Timer? _refreshTimer;
  Duration _duration = Duration.zero;
  Duration _latestPosition = Duration.zero;
  Duration _visiblePosition = Duration.zero;
  Duration? _pendingSeekTarget;
  bool _seekDrainRunning = false;
  int _lastPositionLogSecond = -1;

  @override
  void initState() {
    super.initState();
    _durationSubscription = widget.audio.durationStream.listen((duration) {
      if (!mounted) return;
      setState(() => _duration = duration ?? Duration.zero);
    });
    _positionSubscription = widget.audio.positionStream.listen((position) {
      _latestPosition = position;
    });
    _refreshTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted || _latestPosition == _visiblePosition) return;
      if (_seekDrainRunning || _pendingSeekTarget != null) return;
      if (WidgetsBinding.instance.lifecycleState != AppLifecycleState.resumed) return;
      setState(() => _visiblePosition = _latestPosition);
    });
  }

  @override
  void dispose() {
    _refreshTimer?.cancel();
    _durationSubscription?.cancel();
    _positionSubscription?.cancel();
    super.dispose();
  }


  void _queueSeek(Duration target) {
    _pendingSeekTarget = target;
    if (_seekDrainRunning) return;
    _seekDrainRunning = true;
    unawaited(_drainSeekQueue());
  }

  Future<void> _drainSeekQueue() async {
    try {
      while (mounted) {
        final target = _pendingSeekTarget;
        if (target == null) break;
        _pendingSeekTarget = null;
        try {
          await widget.audio.seek(target);
        } catch (error) {
          AppLogger.log(
            'PodcastPlayer: position seek failed target=${target.inSeconds}s '
            'error=$error, ${widget.logSubject}',
          );
        }
      }
    } finally {
      _seekDrainRunning = false;
      if (mounted && _pendingSeekTarget != null) {
        _seekDrainRunning = true;
        unawaited(_drainSeekQueue());
      }
    }
  }

  void _seekBy(int seconds) {
    var newPos = _visiblePosition + Duration(seconds: seconds);
    if (newPos < Duration.zero) {
      newPos = Duration.zero;
    } else if (newPos > _duration) {
      newPos = _duration;
    }
    setState(() {
      _visiblePosition = newPos;
      _latestPosition = newPos;
    });
    _queueSeek(newPos);
  }

  int _computeCurrentStep() {
    int step = widget.seekStep;
    if (_duration.inSeconds < step) {
      step = (_duration.inSeconds * 0.2).round();
      if (step < 1) step = 1;
    }
    return step;
  }

  void _handleIncrease() => _seekBy(_computeCurrentStep());
  void _handleDecrease() => _seekBy(-_computeCurrentStep());

  @override
  Widget build(BuildContext context) {
    if (_duration == Duration.zero) return const SizedBox();
    final l10n = AppLocalizations.of(context);
    final position = _visiblePosition;
    if (_lastPositionLogSecond != position.inSeconds &&
        position.inSeconds % 5 == 0) {
      _lastPositionLogSecond = position.inSeconds;
      AppLogger.log(
        'PodcastPlayer: position control updated, pos: ${position.inSeconds}s, '
        'dur: ${_duration.inSeconds}s, ${widget.logSubject}',
      );
    }

    int currentStep = widget.seekStep;
    if (_duration.inSeconds < currentStep) {
      currentStep = (_duration.inSeconds * 0.2).round();
      if (currentStep < 1) currentStep = 1;
    }

    final posSecs = position.inSeconds.toDouble();
    final durSecs = _duration.inSeconds.toDouble();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ExcludeSemantics(
          child: Text(
            '${l10n.formatPlaybackClock(position)} / ${l10n.formatPlaybackClock(_duration)}',
            textAlign: TextAlign.center,
          ),
        ),
        Semantics(
          key: const ValueKey('podcast_position_slider_semantics'),
          slider: true,
          label: l10n.playbackPosition,
          value: l10n.playbackPositionValue(
            l10n.formatPlaybackSpokenDuration(position),
            l10n.formatPlaybackSpokenDuration(_duration),
          ),
          increasedValue: l10n.formatPlaybackSpokenDuration(
            position + Duration(seconds: currentStep),
          ),
          decreasedValue: l10n.formatPlaybackSpokenDuration(
            position - Duration(seconds: currentStep),
          ),
          onIncrease: _handleIncrease,
          onDecrease: _handleDecrease,
          child: ExcludeSemantics(
            child: Slider(
              value: posSecs.clamp(0.0, durSecs),
              min: 0,
              max: durSecs,
              onChanged: (val) {
                final newPos = Duration(seconds: val.toInt());
                setState(() {
                  _visiblePosition = newPos;
                  _latestPosition = newPos;
                });
                _queueSeek(newPos);
              },
            ),
          ),
        ),
      ],
    );
  }
}

class _VideoPositionControl extends StatefulWidget {
  const _VideoPositionControl({
    required this.controller,
    required this.seekStep,
    required this.logSubject,
    this.audio,
  });

  final VideoPlayerController controller;
  final AudioPlayerService? audio;
  final int seekStep;
  final String logSubject;

  @override
  State<_VideoPositionControl> createState() => _VideoPositionControlState();
}

class _VideoPositionControlState extends State<_VideoPositionControl> {
  Timer? _refreshTimer;
  Duration _visiblePosition = Duration.zero;
  Duration? _pendingSeekTarget;
  bool _seekDrainRunning = false;
  int _lastPositionLogSecond = -1;

  @override
  void initState() {
    super.initState();
    _visiblePosition = widget.controller.value.position;
    _refreshTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted) return;
      if (_seekDrainRunning || _pendingSeekTarget != null) return;
      if (WidgetsBinding.instance.lifecycleState != AppLifecycleState.resumed) return;
      final position = widget.controller.value.position;
      if (position == _visiblePosition) return;
      setState(() => _visiblePosition = position);
    });
  }

  @override
  void dispose() {
    _refreshTimer?.cancel();
    super.dispose();
  }

  void _queueSeek(Duration target) {
    _pendingSeekTarget = target;
    if (_seekDrainRunning) return;
    _seekDrainRunning = true;
    unawaited(_drainSeekQueue());
  }

  Future<void> _drainSeekQueue() async {
    try {
      while (mounted) {
        final target = _pendingSeekTarget;
        if (target == null) break;
        _pendingSeekTarget = null;
        try {
          await widget.controller.seekTo(target);
          await widget.audio?.seek(target);
        } catch (error) {
          AppLogger.log(
            'PodcastPlayer: video position seek failed '
            'target=${target.inSeconds}s error=$error, ${widget.logSubject}',
          );
        }
      }
    } finally {
      _seekDrainRunning = false;
      if (mounted && _pendingSeekTarget != null) {
        _seekDrainRunning = true;
        unawaited(_drainSeekQueue());
      }
    }
  }

  void _seekTo(Duration position) {
    setState(() => _visiblePosition = position);
    _queueSeek(position);
  }

  int _computeCurrentStep(Duration duration) {
    int step = widget.seekStep;
    if (duration.inSeconds < step) {
      step = (duration.inSeconds * 0.2).round();
      if (step < 1) step = 1;
    }
    return step;
  }

  void _seekBy(int seconds) {
    final duration = widget.controller.value.duration;
    var newPos = _visiblePosition + Duration(seconds: seconds);
    if (newPos < Duration.zero) {
      newPos = Duration.zero;
    } else if (duration > Duration.zero && newPos > duration) {
      newPos = duration;
    }
    _seekTo(newPos);
  }

  @override
  Widget build(BuildContext context) {
    final duration = widget.controller.value.duration;
    if (duration == Duration.zero) return const SizedBox();
    final l10n = AppLocalizations.of(context);
    final position = _visiblePosition;
    if (_lastPositionLogSecond != position.inSeconds &&
        position.inSeconds % 5 == 0) {
      _lastPositionLogSecond = position.inSeconds;
      AppLogger.log(
        'PodcastPlayer: video position control updated, '
        'pos: ${position.inSeconds}s, dur: ${duration.inSeconds}s, '
        '${widget.logSubject}',
      );
    }

    final currentStep = _computeCurrentStep(duration);
    final posSecs = position.inSeconds.toDouble();
    final durSecs = duration.inSeconds.toDouble();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ExcludeSemantics(
          child: Text(
            '${l10n.formatPlaybackClock(position)} / ${l10n.formatPlaybackClock(duration)}',
            textAlign: TextAlign.center,
          ),
        ),
        Semantics(
          key: const ValueKey('podcast_video_position_slider_semantics'),
          slider: true,
          label: l10n.playbackPosition,
          value: l10n.playbackPositionValue(
            l10n.formatPlaybackSpokenDuration(position),
            l10n.formatPlaybackSpokenDuration(duration),
          ),
          increasedValue: l10n.formatPlaybackSpokenDuration(
            position + Duration(seconds: currentStep),
          ),
          decreasedValue: l10n.formatPlaybackSpokenDuration(
            position - Duration(seconds: currentStep),
          ),
          onIncrease: () => _seekBy(currentStep),
          onDecrease: () => _seekBy(-currentStep),
          child: ExcludeSemantics(
            child: Slider(
              value: posSecs.clamp(0.0, durSecs),
              min: 0,
              max: durSecs,
              onChanged: (val) {
                _seekTo(Duration(seconds: val.toInt()));
              },
            ),
          ),
        ),
      ],
    );
  }
}
