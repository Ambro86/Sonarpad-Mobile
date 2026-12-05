import 'dart:io';
import 'dart:async';
import 'package:audio_session/audio_session.dart';
import 'package:flutter/foundation.dart';
import 'package:just_audio/just_audio.dart';
import 'package:just_audio_background/just_audio_background.dart';
import 'package:path_provider/path_provider.dart';
import 'protected_wakelock.dart';

import 'app_settings_service.dart';
import '../models/podcast.dart';
import '../utils/app_logger.dart';

/// Tipo di sessione audio.
///
/// - [speech]: per la lettura TTS (Edge TTS), usa la categoria `speech`.
/// - [playback]: per radio, podcast, RaiPlay. Usa la categoria `playback`
///   che abilita la riproduzione in background su iOS.
enum AudioSessionType { speech, playback }

class AudioPlayerService {
  static const _audioSessionTimeout = Duration(seconds: 4);
  static Future<void>? _pendingDispose;
  static Future<void> _playerTransition = Future<void>.value();
  static AudioPlayerService? _activeService;
  bool _yieldedToAnotherPlayer = false;
  bool _disposed = false;
  String? _folderId;
  List<PodcastEpisode> _folderTracks = const [];
  bool _folderFinished = false;
  (int, int)? _manualFolderTransition;
  StreamSubscription<int?>? _folderIndexSubscription;
  bool _bookmarkSourceReady = false;
  final Completer<void> _disposeFinished = Completer<void>();
  final Duration _sourceLoadTimeout;

  // just_audio_background owns one native player. Serialize activation and
  // release the previous owner, including paused players, before loading.
  Future<T?> _withActivePlayer<T>(Future<T> Function() action) {
    final operation = _playerTransition.then<T?>((_) async {
      await _pendingDispose;
      if (_disposed || _yieldedToAnotherPlayer || _stopRequested) return null;
      final previous = _activeService;
      if (previous != null && !identical(previous, this)) {
        await AppLogger.log(
          'Sonarpad audio: handing background player to another reader',
        );
        previous._yieldedToAnotherPlayer = true;
        previous._stopRequested = true;
        previous._cancelVoicePreview();
        await previous.saveCurrentBookmark();
        // stop releases native resources but retains source/index/position.
        await previous._player.stop();
        previous._sessionReady = false;
      }
      _activeService = this;
      // Native plugins may leave a load Future pending after disposal. Do not
      // let that abandoned Future hold the shared player queue forever.
      return Future.any<T?>([
        action(),
        _disposeFinished.future.then<T?>((_) => null),
      ]);
    });
    // A failed load must not poison the next user's playback request.
    _playerTransition = operation.then<void>(
      (_) {},
      onError: (Object _, StackTrace _) {},
    );
    return operation;
  }

  Future<void> _playOwned() async {
    Future<void>? playback;
    await _withActivePlayer<void>(() async {
      if (_stopRequested) return;
      playback = _player.play();
      // Attach immediately: play can fail before the transition completes.
      unawaited(
        playback!.then<void>((_) {}, onError: (Object _, StackTrace _) {}),
      );
    });
    await playback;
  }

  Future<Duration?> _loadSource(
    AudioSource source, {
    Duration? initialPosition,
  }) => _withActivePlayer<Duration?>(
    () => _boundedSourceLoad(
      () => _player.setAudioSource(source, initialPosition: initialPosition),
    ),
  );

  Future<Duration?> _loadSources(
    List<AudioSource> sources, {
    int initialIndex = 0,
    Duration initialPosition = Duration.zero,
  }) => _withActivePlayer<Duration?>(
    () => _boundedSourceLoad(
      () => _player.setAudioSources(
        sources,
        initialIndex: initialIndex,
        initialPosition: initialPosition,
      ),
    ),
  );

  Future<Duration?> _boundedSourceLoad(
    Future<Duration?> Function() load,
  ) async {
    AppLogger.log(
      'Sonarpad audio: native source load entered mediaId=$_currentMediaId',
    );
    try {
      return await Future.any<Duration?>([
        load(),
        _disposeFinished.future.then<Duration?>((_) => null),
      ]).timeout(_sourceLoadTimeout);
    } on TimeoutException {
      AppLogger.log(
        'Sonarpad audio: native source load timed out mediaId=$_currentMediaId',
      );
      // Stop the native request before releasing ownership or refreshing a URL.
      // If this screen was already closed, never stop a newer player's backend.
      if (!_disposed && identical(_activeService, this)) {
        await _player.stop().timeout(_audioSessionTimeout);
      }
      rethrow;
    }
  }

  final AudioPlayer _player;
  StreamSubscription<PlayerException>? _nativeErrorSubscription;
  final bool _isAndroid;
  Completer<void>? _voicePreviewCancelled;
  Future<void> Function(bool paused)? _voicePreviewPauseControl;
  Future<void> _voicePreviewControls = Future<void>.value();
  bool _stopRequested = false;
  bool _sessionReady = false;
  AudioSessionType _currentSessionType = AudioSessionType.speech;

  // ignore: unused_field
  StreamSubscription<Duration>? _positionSubscription;
  String? _currentMediaId;
  int? _lastPodcastBookmarkPosition;
  String? _currentTitle;
  final Map<int, (String, String)> _queuedTrackMetadata = {};
  StreamSubscription<int?>? _queuedTrackIndexSubscription;
  Duration? _currentDuration;
  final AppSettingsService _settings = AppSettingsService();

  AudioPlayerService({
    AudioPlayer? player,
    bool? isAndroid,
    Duration sourceLoadTimeout = const Duration(seconds: 20),
  }) : _sourceLoadTimeout = sourceLoadTimeout,
       _player = player ?? AudioPlayer(),
       _isAndroid = isAndroid ?? Platform.isAndroid {
    _initBookmarkListener();
  }

  String get _playerDebugState =>
      'playing=${_player.playing},processingState=${_player.processingState},'
      'position=${_player.position},duration=${_player.duration},'
      'session=$_currentSessionType,sessionReady=$_sessionReady,'
      'stopRequested=$_stopRequested,mediaId=$_currentMediaId,'
      'title="${_currentTitle ?? 'none'}"';

  int _lastSavedBookmarkSecond = -1;

  void _initBookmarkListener() {
    _nativeErrorSubscription = _player.errorStream.listen((error) {
      // URLs may contain signed credentials: log only safe playback metadata.
      final message = (error.message ?? '').replaceAll(
        RegExp(r'https?://[^\s]+'), '[URL]');
      unawaited(AppLogger.log(
        'Sonarpad audio: native player error code=${error.code} '
        'message=$message state=${_player.processingState} '
        'positionMs=${_player.position.inMilliseconds}',
      ));
    });
    _player.durationStream.listen(
      (d) {
        AppLogger.log('Sonarpad audio: durationStream emitted $d');
        _currentDuration = d;
      },
      onError: (Object error, StackTrace stackTrace) {
        AppLogger.log('Sonarpad audio: durationStream error: $error');
      },
      onDone: () {
        AppLogger.log('Sonarpad audio: durationStream done');
      },
    );
    _player.playerStateStream.listen(
      (state) {
        AppLogger.log('Sonarpad audio: playerStateStream emitted $state');
        if (state.processingState == ProcessingState.completed ||
            !state.playing) {
          saveCurrentBookmark();
        }
      },
      onError: (Object error, StackTrace stackTrace) {
        AppLogger.log('Sonarpad audio: playerStateStream error: $error');
      },
      onDone: () {
        AppLogger.log('Sonarpad audio: playerStateStream done');
      },
    );
    _positionSubscription = _player.positionStream.listen(
      (pos) async {
        if (_bookmarkSourceReady &&
            _currentMediaId != null &&
            _currentSessionType == AudioSessionType.playback) {
          final currentSecond = pos.inSeconds;
          // Salva ogni 15 secondi, assicurandoci di non martellare il disco
          if (currentSecond > 0 && currentSecond % 15 == 0) {
            if (_lastSavedBookmarkSecond != currentSecond) {
              _lastSavedBookmarkSecond = currentSecond;
              AppLogger.log(
                'Sonarpad audio: background auto-save at $currentSecond sec',
              );
              await saveCurrentBookmark();
            }
          }
        }
      },
      onError: (Object error, StackTrace stackTrace) {
        AppLogger.log('Sonarpad audio: positionStream error: $error');
      },
      onDone: () {
        AppLogger.log('Sonarpad audio: positionStream done');
      },
    );
  }

  Future<void> saveCurrentBookmark() async {
    // Keep identity, position and duration from the same loaded source across
    // asynchronous settings access. Loading events can still carry old times.
    final mediaId = _currentMediaId;
    final sourceDuration = _currentDuration;
    if (!_bookmarkSourceReady ||
        mediaId == null ||
        _currentSessionType != AudioSessionType.playback) {
      return;
    }

    final pos = _player.position;
    final folder = _folderId;
    if (folder != null) {
      final index = _player.currentIndex;
      if (index == null || index < 0 || index >= _folderTracks.length) return;
      final track = _folderTracks[index];
      if (_player.processingState == ProcessingState.completed) {
        _folderFinished = true;
      } else if (_player.playing && _player.processingState == ProcessingState.ready) {
        _folderFinished = false;
      }
      await _settings.saveFolderPlayback(folder, track.id!, track.title, pos,
          finished: _folderFinished);
      return;
    }
    final isPodcast = mediaId.startsWith('podcast:');
    if (isPodcast && _lastPodcastBookmarkPosition == pos.inSeconds) return;
    if (pos.inSeconds < 3) {
      return; // Abbassato per permettere test rapidi
    }

    AppLogger.log(
      'Sonarpad audio: saveCurrentBookmark() called, position: ${pos.inSeconds}s, duration: ${sourceDuration?.inSeconds}s',
    );

    if (await _settings.isAutoBookmarkEnabled()) {
      if (isPodcast) _lastPodcastBookmarkPosition = pos.inSeconds;
      bool isFinished = false;

      if (sourceDuration != null && sourceDuration.inSeconds > 0) {
        final durationSecs = sourceDuration.inSeconds;
        final remaining = durationSecs - pos.inSeconds;

        if (durationSecs > 600) {
          if (remaining < 30) {
            isFinished = true;
          }
        } else {
          if ((pos.inSeconds / durationSecs) > 0.95) {
            isFinished = true;
          }
        }
      }

      if (isFinished) {
        AppLogger.log(
          'Sonarpad audio: saveCurrentBookmark() saving 0 (finished)',
        );
        await _settings.saveMediaBookmark(mediaId, 0);
      } else {
        AppLogger.log(
          'Sonarpad audio: saveCurrentBookmark() saving ${pos.inSeconds}',
        );
        await _settings.saveMediaBookmark(mediaId, pos.inSeconds, title: _currentTitle);
      }
    }
  }

  Stream<bool> get playingStream => _player.playingStream;

  Stream<Duration> get positionStream => _player.positionStream;

  Stream<Duration?> get durationStream => _player.durationStream;
  Stream<int?> get currentIndexStream => _player.currentIndexStream;
  int? get currentIndex => _player.currentIndex;

  bool canSkipFolderFile(int direction) {
    final index = _player.currentIndex;
    return _folderId != null && _bookmarkSourceReady && index != null &&
        (direction == -1 || direction == 1) &&
        index + direction >= 0 && index + direction < _folderTracks.length;
  }

  Future<void> skipFolderFile(int direction) async {
    if (!canSkipFolderFile(direction)) return;
    final index = _player.currentIndex!;
    await saveCurrentBookmark();
    if (_disposed || _stopRequested || _player.currentIndex != index) return;
    final target = index + direction;
    _manualFolderTransition = (index, target);
    try {
      await _player.seek(Duration.zero, index: target);
      _folderFinished = false;
      await saveCurrentBookmark();
    } catch (_) {
      _manualFolderTransition = null;
      rethrow;
    }
  }

  /// Prepare one already-resolved successor on the native player. No change to
  /// regular setUrl or other media readers. Native playback survives Dart
  /// suspension at EOF on both iOS and Android.
  Future<int?> queueNextUrl(String url, {
    required String title,
    required String mediaId,
  }) async {
    if (_disposed || _stopRequested) return null;
    // The extra index listener belongs only to the opt-in native playlist.
    // Keep ordinary audio readers and their lightweight test players intact.
    _queuedTrackIndexSubscription ??= _player.currentIndexStream.listen((index) {
      final metadata = index == null ? null : _queuedTrackMetadata[index];
      if (metadata == null) return;
      _currentMediaId = metadata.$1;
      _currentTitle = metadata.$2;
      _currentDuration = null;
      _lastSavedBookmarkSecond = -1;
    }, onError: (Object error, StackTrace stackTrace) {
      AppLogger.log('Sonarpad audio: native queue index stream error=$error');
    });
    int? result;
    await _withActivePlayer<void>(() async {
      if (_disposed || _stopRequested ||
          _player.processingState == ProcessingState.completed) {
        return;
      }
      final index = _player.audioSources.length;
      if (index == 0 || _player.currentIndex != index - 1) {
        return;
      }
      _queuedTrackMetadata[index] = (mediaId, title);
      try {
        await _player.addAudioSource(AudioSource.uri(Uri.parse(url),
          tag: MediaItem(id: mediaId, album: 'Sonarpad', title: title)));
        result = index;
      } catch (_) {
        _queuedTrackMetadata.remove(index);
        rethrow;
      }
    });
    return result;
  }

  Stream<void> get completionStream => _player.playerStateStream
      .where((state) => state.processingState == ProcessingState.completed)
      .map<void>((_) {});

  bool get isPlaying => _player.playing;

  Duration get position => _player.position;

  /// Explicitly controlled by the recorded-media screen, never by TTS settings.
  double get playbackSpeed => _player.speed;

  Future<void> setPlaybackSpeed(double speed) => _player.setSpeed(speed);

  Future<void> _prepareAudioSession(AudioSessionType type) async {
    if (_pendingDispose != null) {
      AppLogger.log(
        'Sonarpad audio: waiting for previous player to dispose...',
      );
      await _pendingDispose;
      AppLogger.log('Sonarpad audio: previous player dispose completed');
    }

    final stopwatch = Stopwatch()..start();
    AppLogger.log(
      'Sonarpad audio: prepare session start type=$type state=$_playerDebugState',
    );
    final session = await AudioSession.instance;
    AppLogger.log(
      'Sonarpad audio: AudioSession.instance completed after ${stopwatch.elapsedMilliseconds}ms',
    );

    if (!_sessionReady || _currentSessionType != type) {
      if (type == AudioSessionType.playback) {
        AppLogger.log('Sonarpad audio: configuring music session');
        await session.configure(const AudioSessionConfiguration.music());
      } else {
        AppLogger.log('Sonarpad audio: configuring speech session');
        await session.configure(const AudioSessionConfiguration.speech());
      }
      _currentSessionType = type;
      _sessionReady = true;
      AppLogger.log('Sonarpad audio: session configured type=$type');
    }

    AppLogger.log('Sonarpad audio: setActive(true) start');
    await session
        .setActive(true)
        .timeout(
          _audioSessionTimeout,
          onTimeout: () async {
            await AppLogger.log(
              'Sonarpad audio: setActive(true) timeout after '
              '${_audioSessionTimeout.inSeconds}s; continuing state=$_playerDebugState',
            );
            return true;
          },
        );
    AppLogger.log(
      'Sonarpad audio: setActive(true) completed/continued after '
      '${stopwatch.elapsedMilliseconds}ms',
    );
    if (type == AudioSessionType.playback) {
      AppLogger.log('Sonarpad audio: loadMediaVolume start');
      final vol = await _settings.loadMediaVolume();
      AppLogger.log('Sonarpad audio: loadMediaVolume completed vol=$vol');
      await _player.setVolume(vol);
      AppLogger.log('Sonarpad audio: player volume set for playback');
    } else {
      await _player.setVolume(1);
      AppLogger.log('Sonarpad audio: player volume set for speech');
    }
    AppLogger.log(
      'Sonarpad audio: prepare session done after ${stopwatch.elapsedMilliseconds}ms state=$_playerDebugState',
    );
  }

  Future<void> setVolume(double volume) async {
    await _player.setVolume(volume);
    await _settings.saveMediaVolume(volume);
  }

  /// Attiva il wakelock (schermo sempre acceso) se non siamo su desktop/web.
  Future<void> _enableWakelock() async {
    if (!kIsWeb && (Platform.isIOS || Platform.isAndroid)) {
      AppLogger.log('Sonarpad audio: wakelock enable start');
      await WakelockPlus.enable();
      AppLogger.log('Sonarpad audio: wakelock enabled');
    }
  }

  /// Disattiva il wakelock quando la riproduzione termina o viene fermata.
  Future<void> _disableWakelock() async {
    if (_activeService != null && !identical(_activeService, this)) return;
    if (!kIsWeb && (Platform.isIOS || Platform.isAndroid)) {
      AppLogger.log('Sonarpad audio: wakelock disable start');
      await WakelockPlus.disable();
      AppLogger.log('Sonarpad audio: wakelock disabled');
    }
  }

  Future<void> playUrl(
    String url, {
    AudioSessionType sessionType = AudioSessionType.playback,
    String? title,
    String? mediaId,
    Map<String, String>? headers,
  }) async {
    AppLogger.log(
      'Sonarpad audio: playUrl start url=$url, title="${title ?? 'none'}", '
      'mediaId=$mediaId, sessionType=$sessionType',
    );
    _yieldedToAnotherPlayer = false;
    _stopRequested = false;
    await setUrl(
      url,
      sessionType: sessionType,
      title: title,
      mediaId: mediaId,
      headers: headers,
    );
    if (!_stopRequested) {
      await play();
    } else {
      AppLogger.log(
        'Sonarpad audio: playUrl skipped play because stop requested '
        'state=$_playerDebugState',
      );
    }
  }

  Future<void> setUrl(
    String url, {
    AudioSessionType sessionType = AudioSessionType.playback,
    String? title,
    String? mediaId,
    Map<String, String>? headers,
    bool isLive = false,
    String? folderId,
    List<PodcastEpisode> folderTracks = const [],
    int folderIndex = 0,
    Duration folderPosition = Duration.zero,
  }) async {
    if (_pendingDispose != null) {
      AppLogger.log(
        'Sonarpad audio: waiting for previous player to dispose in setUrl...',
      );
      await _pendingDispose;
      AppLogger.log(
        'Sonarpad audio: previous player dispose completed in setUrl',
      );
    }
    String itemTitle = title ?? 'Sonarpad';

    await saveCurrentBookmark();
    _bookmarkSourceReady = false;
    await _folderIndexSubscription?.cancel();
    _folderIndexSubscription = null;
    _manualFolderTransition = null;
    _folderId = folderId;
    _folderTracks = folderTracks;
    _folderFinished = false;
    _lastSavedBookmarkSecond = -1;
    _yieldedToAnotherPlayer = false;
    _stopRequested = false;
    _currentMediaId = mediaId;
    _lastPodcastBookmarkPosition = null;
    _currentTitle = itemTitle;
    _queuedTrackMetadata.clear();
    final stopwatch = Stopwatch()..start();
    AppLogger.log(
      'Sonarpad audio: setUrl start url=$url, mediaId=$mediaId, '
      'sessionType=$sessionType, title="$itemTitle"',
    );
    await _prepareAudioSession(sessionType);
    AppLogger.log(
      'Sonarpad audio: setUrl session prepared after '
      '${stopwatch.elapsedMilliseconds}ms title="$itemTitle"',
    );

    final source = AudioSource.uri(
      Uri.parse(url),
      headers: headers,
      tag: MediaItem(id: mediaId ?? url, album: 'Sonarpad', title: itemTitle),
    );
    AppLogger.log(
      'Sonarpad audio: setAudioSource start title="$itemTitle" '
      'state=$_playerDebugState',
    );
    final duration = folderId == null ? await _loadSource(source) : await _loadSources([
      for (final track in folderTracks)
        AudioSource.uri(Uri.parse(track.audioUrl),
          tag: MediaItem(id: track.id!, album: 'Sonarpad', title: track.title)),
    ], initialIndex: folderIndex, initialPosition: folderPosition);

    if (_disposed || _stopRequested) return;
    AppLogger.log(
      'Sonarpad audio: setAudioSource completed after '
      '${stopwatch.elapsedMilliseconds}ms title="$itemTitle" '
      'duration=$duration state=$_playerDebugState',
    );

    if (folderId != null) {
      _bookmarkSourceReady = true;
      int lastIndex = folderIndex;
      _folderIndexSubscription = _player.currentIndexStream.listen((index) {
        if (index == null || index == lastIndex || index >= folderTracks.length) return;
        final manual = _manualFolderTransition == (lastIndex, index);
        _manualFolderTransition = null;
        if (manual) _folderFinished = false;
        final previous = folderTracks[lastIndex];
        lastIndex = index;
        _currentMediaId = folderTracks[index].id;
        _currentTitle = folderTracks[index].title;
        _lastSavedBookmarkSecond = -1;
        if (!manual && _player.position.inSeconds < 1 && index > 0 && previous == folderTracks[index - 1]) {
          unawaited(_clearFinishedFolderTrack(previous.id!));
        }
        unawaited(saveCurrentBookmark());
      });
      await saveCurrentBookmark();
      return;
    }
    if (!isLive && sessionType == AudioSessionType.playback &&
        _currentMediaId != null &&
        await _settings.isAutoBookmarkEnabled()) {
      AppLogger.log(
        'Sonarpad audio: bookmark lookup start mediaId=$_currentMediaId title="$itemTitle"',
      );
      final savedPos = await _settings.getMediaBookmark(_currentMediaId!);
      if (_currentMediaId!.startsWith('podcast:')) _lastPodcastBookmarkPosition = savedPos;
      AppLogger.log(
        'Sonarpad audio: bookmark lookup completed savedPos=$savedPos title="$itemTitle"',
      );
      if (savedPos != null && savedPos >= 3) {
        bool shouldSeek = true;
        if (duration != null && duration.inSeconds > 0) {
          if (savedPos >= (duration.inSeconds - 30)) {
            shouldSeek = false;
          }
        }

        if (shouldSeek) {
          try {
            AppLogger.log(
              'Sonarpad audio: bookmark seek start seconds=$savedPos',
            );
            await _player.seek(Duration(seconds: savedPos));
            AppLogger.log(
              'Sonarpad audio: bookmark seek completed state=$_playerDebugState',
            );
          } catch (e) {
            AppLogger.log('Sonarpad audio: seek error: $e');
          }
        }
      }
    }
    if (!_disposed && !_stopRequested) {
      _bookmarkSourceReady = !isLive;
    }
  }

  Future<void> _clearFinishedFolderTrack(String id) async {
    if (await _settings.isAutoBookmarkEnabled()) await _settings.saveMediaBookmark(id, 0);
  }

  Future<void> play() async {
    if (_yieldedToAnotherPlayer && !_disposed) {
      _yieldedToAnotherPlayer = false;
      _stopRequested = false;
      await _prepareAudioSession(_currentSessionType);
    }
    if (!_stopRequested) {
      final stopwatch = Stopwatch()..start();
      AppLogger.log('Sonarpad audio: play start state=$_playerDebugState');
      await _enableWakelock();
      AppLogger.log('Sonarpad audio: player.play() await start');
      await _playOwned();
      AppLogger.log(
        'Sonarpad audio: play completed after ${stopwatch.elapsedMilliseconds}ms state=$_playerDebugState',
      );
    } else {
      AppLogger.log(
        'Sonarpad audio: play skipped because stop requested state=$_playerDebugState',
      );
    }
  }

  Future<void> startSilentPlaybackSession({String title = 'Sonarpad'}) async {
    _yieldedToAnotherPlayer = false;
    _stopRequested = false;
    await _prepareAudioSession(AudioSessionType.speech);
    await _enableWakelock();
    final file = await _silentWavFile();
    await _player.setVolume(0);
    await _player.setLoopMode(LoopMode.one);
    await _loadSource(
      AudioSource.uri(
        Uri.file(file.path),
        tag: MediaItem(id: file.path, album: 'Sonarpad', title: title),
      ),
    );
    if (!_stopRequested) {
      await _playOwned();
    }
  }

  Future<void> pause() async {
    if (_voicePreviewCancelled != null) {
      await stop();
      return;
    }
    AppLogger.log('Sonarpad audio: pause');
    await _player.pause();
    await _disableWakelock();
    await saveCurrentBookmark();
  }

  Future<void> togglePlayPause() async {
    if (_player.playing) {
      await pause();
    } else {
      await play();
    }
  }

  Future<void> resumeSequentialPlayback() async {
    if (_player.processingState == ProcessingState.completed &&
        _player.hasNext) {
      AppLogger.log(
        'Sonarpad audio: resume sequential playback seeking to next item',
      );
      await _player.seekToNext();
    }
    await play();
  }

  void _cancelVoicePreview() {
    final cancelled = _voicePreviewCancelled;
    _voicePreviewCancelled = null;
    _voicePreviewPauseControl = null;
    if (cancelled != null && !cancelled.isCompleted) cancelled.complete();
  }

  /// Pause only the mixed-volume preview, retaining its loaded sample/position.
  /// Ordinary voice tests keep their existing pause/stop behavior.
  Future<void> pauseVoicePreview() =>
      _voicePreviewPauseControl?.call(true) ?? Future<void>.value();

  Future<void> resumeVoicePreview() =>
      _voicePreviewPauseControl?.call(false) ?? Future<void>.value();

  /// Android previews must stop at EOF: just_audio otherwise remains playing,
  /// and an audio-focus interruption can replay the completed sample.
  Future<void> playVoicePreview(
    File file, {
    AudioSessionType sessionType = AudioSessionType.speech,
    VoidCallback? onPlaybackStarted,
  }) async {
    if (!_isAndroid && sessionType == AudioSessionType.speech) {
      return playFile(file);
    }
    _cancelVoicePreview();
    final cancelled = Completer<void>();
    _voicePreviewCancelled = cancelled;
    bool isCurrent() => identical(_voicePreviewCancelled, cancelled);
    final completed = Completer<void>();
    void fail(Object error, StackTrace stack) {
      if (isCurrent() && !completed.isCompleted) {
        completed.completeError(error, stack);
      }
    }

    var previewReady = false;
    var playbackStartReported = false;
    var previewPaused = false;
    var controlRevision = 0;
    Future<void> setPaused(bool paused) {
      // Record intent synchronously, including while setAudioSource is loading.
      previewPaused = paused;
      final revision = ++controlRevision;
      bool isLatest() =>
          isCurrent() &&
          revision == controlRevision &&
          !completed.isCompleted &&
          _player.processingState != ProcessingState.completed;
      _voicePreviewControls = _voicePreviewControls
          .then((_) async {
            if (!isLatest() || !previewReady) return;
            if (paused) {
              await _player.pause();
              if (isLatest()) await _disableWakelock();
            } else {
              await _enableWakelock();
              if (!isLatest() || previewPaused) return;
              // play() completes at a subsequent pause/EOF; resuming must return
              // immediately so the same button can pause the sample again.
              await _withActivePlayer<void>(() async {
                if (!isCurrent() || previewPaused || _stopRequested) return;
                unawaited(_player.play().catchError(fail));
              });
            }
          })
          .catchError((Object error, StackTrace stack) {
            fail(error, stack);
          });
      return _voicePreviewControls;
    }

    if (sessionType == AudioSessionType.playback) {
      _voicePreviewPauseControl = setPaused;
    }
    StreamSubscription<PlayerState>? subscription;
    _yieldedToAnotherPlayer = false;
    _stopRequested = false;
    try {
      await _voicePreviewControls;
      if (!isCurrent()) return;
      await _player.stop();
      if (!isCurrent()) return;
      await _prepareAudioSession(sessionType);
      if (!isCurrent()) return;
      await _player.setLoopMode(LoopMode.off);
      if (!isCurrent()) return;
      await _loadSource(
        AudioSource.uri(
          Uri.file(file.path),
          tag: MediaItem(id: file.path, album: 'Sonarpad', title: 'Sonarpad'),
        ),
      );
      if (!isCurrent()) return;
      if (sessionType != AudioSessionType.playback) {
        await _enableWakelock();
        if (!isCurrent()) return;
      }
      // Attach the error handler before playback starts. A temporary focus
      // pause resolves play(), but must not finish the preview before EOF.
      final finished = Future.any([completed.future, cancelled.future]);
      subscription = _player.playerStateStream.listen((state) {
        // A loaded source is not yet audible. Expose the mix controls only
        // after the player reports actual playback, never during setAudioSource.
        if (sessionType == AudioSessionType.playback &&
            isCurrent() &&
            !previewPaused &&
            !playbackStartReported &&
            state.playing &&
            state.processingState == ProcessingState.ready) {
          playbackStartReported = true;
          onPlaybackStarted?.call();
        }
        if (state.processingState == ProcessingState.completed) {
          if (!completed.isCompleted) completed.complete();
        } else if (sessionType == AudioSessionType.playback &&
            previewPaused &&
            state.playing &&
            isCurrent()) {
          // just_audio may auto-resume after an audio-focus interruption even
          // if Pausa was pressed while already interrupted. Honor that intent.
          unawaited(setPaused(true));
        }
      }, onError: fail);
      if (sessionType == AudioSessionType.playback) {
        previewReady = true;
        unawaited(setPaused(previewPaused));
      } else {
        unawaited(_playOwned().catchError(fail));
      }
      await finished;
    } finally {
      previewReady = false;
      // Cancel before cleanup so idle/error events from stop cannot complete
      // an abandoned preview or leave a listener attached after a stop error.
      await subscription?.cancel();
      await _voicePreviewControls;
      if (isCurrent()) {
        _stopRequested = true;
        try {
          // stop also clears just_audio's automatic interruption-resume flag,
          // including when an interruption already changed playing to false.
          await _player.stop();
        } finally {
          if (isCurrent()) {
            await _disableWakelock();
            if (isCurrent()) _cancelVoicePreview();
          }
        }
      }
    }
  }

  Future<void> playFile(File file) async {
    _yieldedToAnotherPlayer = false;
    _stopRequested = false;
    await _prepareAudioSession(AudioSessionType.speech);
    final exists = await file.exists();
    final size = exists ? await file.length() : 0;
    AppLogger.log(
      'Sonarpad audio: playFile path=${file.path} exists=$exists size=$size',
    );
    final duration = await _loadSource(
      AudioSource.uri(
        Uri.file(file.path),
        tag: MediaItem(id: file.path, album: 'Sonarpad', title: 'Sonarpad'),
      ),
    );
    AppLogger.log('Sonarpad audio: playFile duration=$duration');
    if (!_stopRequested) {
      AppLogger.log('Sonarpad audio: playFile play');
      await _enableWakelock();
      await _playOwned();
    }
  }

  /// Riproduce più file in una coda unica, senza fermare il player tra i chunk.
  Future<void> playFilesSequentially(
    List<File> files, {
    void Function(int index, File file)? onChunkStarted,
    AudioSessionType sessionType = AudioSessionType.speech,
    String title = 'Sonarpad',
    bool resetAfterCompletion = true,
  }) async {
    _yieldedToAnotherPlayer = false;
    _stopRequested = false;
    if (files.isEmpty) return;
    await _prepareAudioSession(sessionType);
    await _enableWakelock();
    try {
      final sources = <AudioSource>[];
      for (var i = 0; i < files.length; i++) {
        final file = files[i];
        final exists = await file.exists();
        final size = exists ? await file.length() : 0;
        AppLogger.log(
          'Sonarpad audio: chunk ${i + 1}/${files.length} path=${file.path} '
          'exists=$exists size=$size',
        );
        sources.add(
          AudioSource.uri(
            Uri.file(file.path),
            tag: MediaItem(id: file.path, album: 'Sonarpad', title: title),
          ),
        );
      }

      var lastNotifiedIndex = -1;
      final indexSub = _player.currentIndexStream.listen((index) {
        if (index == null || index < 0 || index >= files.length) return;
        if (index == lastNotifiedIndex) return;
        lastNotifiedIndex = index;
        onChunkStarted?.call(index, files[index]);
      });
      try {
        final duration = await _loadSources(
          sources,
          initialIndex: 0,
          initialPosition: Duration.zero,
        );
        AppLogger.log(
          'Sonarpad audio: playlist duration=$duration chunks=${files.length} '
          'sessionType=$sessionType resetAfterCompletion=$resetAfterCompletion',
        );
        if (_stopRequested || _disposed) return;
        if (lastNotifiedIndex != 0) {
          lastNotifiedIndex = 0;
          onChunkStarted?.call(0, files[0]);
        }
        final completedFuture = _player.playerStateStream.firstWhere(
          (state) =>
              state.processingState == ProcessingState.completed ||
              _stopRequested,
        );
        if (!_stopRequested) {
          AppLogger.log('Sonarpad audio: playlist play');
          await _playOwned();
        }
        final completedState = await completedFuture;
        AppLogger.log(
          'Sonarpad audio: playlist finished playing=${completedState.playing} '
          'processingState=${completedState.processingState}',
        );
      } finally {
        await indexSub.cancel();
        if (!_stopRequested && resetAfterCompletion) {
          try {
            // just_audio keeps `playing == true` when a source reaches the
            // completed state. Seeking a completed-but-still-playing playlist
            // back to zero therefore starts it again immediately. Pause first
            // so resetting the cursor cannot replay the whole TTS a second time.
            if (_player.playing) {
              await _player.pause();
            }
            await _player.seek(Duration.zero, index: 0);
          } catch (e) {
            AppLogger.log('Sonarpad audio: playlist reset error: $e');
          }
        } else if (!resetAfterCompletion) {
          AppLogger.log(
            'Sonarpad audio: playlist reset skipped after completion',
          );
        }
      }
    } finally {
      await _disableWakelock();
    }
  }

  Future<void> playFileStreamSequentially(
    Stream<File> files, {
    void Function(int index, File file)? onChunkStarted,
    AudioSessionType sessionType = AudioSessionType.speech,
    String title = 'Sonarpad',
    int initialBufferCount = 1,
    bool Function()? isPaused,
    bool appendWhilePlaying = false,
  }) async {
    _yieldedToAnotherPlayer = false;
    _stopRequested = false;
    await _prepareAudioSession(sessionType);
    await _enableWakelock();
    final queuedFiles = <File>[];
    StreamSubscription<int?>? indexSub;
    try {
      var lastNotifiedIndex = -1;
      indexSub = _player.currentIndexStream.listen((index) {
        if (index == null || index < 0 || index >= queuedFiles.length) return;
        if (index == lastNotifiedIndex) return;
        lastNotifiedIndex = index;
        onChunkStarted?.call(index, queuedFiles[index]);
      });

      final playbackError = Completer<Never>();
      playbackError.future.ignore();
      Future<void> play() async {
        if (!appendWhilePlaying) {
          await _playOwned();
          return;
        }
        // play() completes only when playback pauses or finishes. Keep filling
        // the same queue while the native player is playing the previous WAV.
        unawaited(_playOwned().catchError((Object error, StackTrace stack) {
          if (!playbackError.isCompleted) playbackError.completeError(error, stack);
        }));
      }

      var started = false;
      final pendingSources = <AudioSource>[];
      Future<void> startPlayback(List<AudioSource> sources) async {
        final safeSources = List<AudioSource>.of(sources);
        if (safeSources.isEmpty) return;

        // Just Audio può conservare per pochi istanti il currentIndex della playlist
        // precedente. Se la nuova playlist è più corta, su iOS può comparire:
        // RangeError: Invalid value: Not in inclusive range 0..1: 2.
        // Prima di caricare la nuova sequenza riportiamo quindi il player a un
        // indice sicuramente valido; se il reset non è possibile, proseguiamo e
        // usiamo comunque il fallback sotto.
        try {
          await _player.stop();
          if (_player.sequence.isNotEmpty) {
            await _player.seek(Duration.zero, index: 0);
          }
        } catch (e) {
          AppLogger.log(
            'Sonarpad audio: stream playlist pre-reset ignored: $e',
          );
        }

        Duration? duration;
        try {
          duration = await _loadSources(
            safeSources,
            initialIndex: 0,
            initialPosition: Duration.zero,
          );
        } catch (e) {
          AppLogger.log(
            'Sonarpad audio: stream playlist setAudioSources failed, '
            'fallback to single source + append. error=$e sources=${safeSources.length}',
          );
          await _loadSource(safeSources.first, initialPosition: Duration.zero);
          for (final extraSource in safeSources.skip(1)) {
            await _withActivePlayer(() => _player.addAudioSource(extraSource));
          }
          duration = _player.duration;
        }

        AppLogger.log(
          'Sonarpad audio: stream playlist start duration=$duration '
          'initialSources=${safeSources.length} sessionType=$sessionType',
        );
        if (_stopRequested || _disposed) return;
        if (lastNotifiedIndex != 0) {
          lastNotifiedIndex = 0;
          onChunkStarted?.call(0, queuedFiles[0]);
        }
        started = true;
        if (!_stopRequested && !(isPaused?.call() ?? false)) {
          AppLogger.log('Sonarpad audio: stream playlist play');
          await play();
        }
      }

      await for (final file in files) {
        if (appendWhilePlaying && started &&
            queuedFiles.length - (_player.currentIndex ?? 0) > 3) {
          await Future.any([
            _player.playbackEventStream.firstWhere((event) =>
                queuedFiles.length - (event.currentIndex ?? 0) <= 3 ||
                event.processingState == ProcessingState.completed || _stopRequested),
            playbackError.future,
          ]);
        }
        if (playbackError.isCompleted) await playbackError.future;
        if (_stopRequested) break;
        final exists = await file.exists();
        final size = exists ? await file.length() : 0;
        queuedFiles.add(file);
        final index = queuedFiles.length - 1;
        AppLogger.log(
          'Sonarpad audio: stream chunk ${index + 1} path=${file.path} '
          'exists=$exists size=$size',
        );
        final source = AudioSource.uri(
          Uri.file(file.path),
          tag: MediaItem(id: file.path, album: 'Sonarpad', title: title),
        );

        if (!started) {
          pendingSources.add(source);
          if (pendingSources.length >= initialBufferCount) {
            await startPlayback(pendingSources);
          }
        } else {
          await _withActivePlayer(() => _player.addAudioSource(source));
          AppLogger.log(
            'Sonarpad audio: stream playlist appended chunk ${index + 1}',
          );
          if (_player.processingState == ProcessingState.completed &&
              !(isPaused?.call() ?? false) &&
              !_stopRequested) {
            AppLogger.log(
              'Sonarpad audio: stream playlist resumed after late append',
            );
            await _player.seek(Duration.zero, index: index);
            await play();
          }
        }
      }

      if (!started && pendingSources.isNotEmpty && !_stopRequested) {
        await startPlayback(pendingSources);
      }

      if (started &&
          !_stopRequested &&
          _player.processingState != ProcessingState.completed) {
        final completedState = await Future.any([
          _player.playerStateStream.firstWhere(
          (state) =>
              state.processingState == ProcessingState.completed ||
              _stopRequested,
          ),
          playbackError.future,
        ]);
        AppLogger.log(
          'Sonarpad audio: stream playlist finished '
          'playing=${completedState.playing} '
          'processingState=${completedState.processingState}',
        );
      } else if (started) {
        AppLogger.log(
          'Sonarpad audio: stream playlist ended state=$_playerDebugState',
        );
      }
    } catch (error) {
      await AppLogger.log('Sonarpad audio: stream playlist failed '
          'queued=${queuedFiles.length} state=$_playerDebugState error=$error');
      rethrow;
    } finally {
      await indexSub?.cancel();
      await _disableWakelock();
    }
  }

  Future<void> seekBackward([
    Duration duration = const Duration(seconds: 15),
  ]) async {
    final current = _player.position;
    final newPosition = current - duration;
    await seek(newPosition < Duration.zero ? Duration.zero : newPosition);
  }

  Future<void> seekForward([
    Duration duration = const Duration(seconds: 15),
  ]) async {
    final current = _player.position;
    final newPosition = current + duration;
    final max = _player.duration;

    if (max != null && max > Duration.zero) {
      await seek(newPosition > max ? max : newPosition);
    } else {
      await seek(newPosition);
    }
  }

  Future<void> stop() async {
    _yieldedToAnotherPlayer = false;
    _cancelVoicePreview();
    _stopRequested = true;
    AppLogger.log('Sonarpad audio: stop requested');
    await saveCurrentBookmark();
    if (_folderId != null) _bookmarkSourceReady = false;
    _queuedTrackMetadata.clear();
    await _voicePreviewControls;
    await _player.stop();
    await _player.setLoopMode(LoopMode.off);
    await _player.setVolume(1);
    await _disableWakelock();
  }

  Future<void> stopAndDispose() async {
    if (_disposed) return;
    _disposed = true;
    await _nativeErrorSubscription?.cancel();
    _nativeErrorSubscription = null;
    if (identical(_activeService, this)) _activeService = null;
    _cancelVoicePreview();
    unawaited(_folderIndexSubscription?.cancel() ?? Future<void>.value());
    unawaited(_queuedTrackIndexSubscription?.cancel() ?? Future<void>.value());
    final completer = Completer<void>();
    _pendingDispose = completer.future;

    try {
      _stopRequested = true;
      AppLogger.log('Sonarpad audio: stopAndDispose requested');
      await saveCurrentBookmark();
      if (_folderId != null) _bookmarkSourceReady = false;
      await _voicePreviewControls;
      await _player.stop();
      await _disableWakelock();
      await _player.dispose();
      AppLogger.log('Sonarpad audio: dispose complete');
    } catch (e) {
      AppLogger.log('Sonarpad audio: stopAndDispose error: $e');
    }

    if (!_disposeFinished.isCompleted) _disposeFinished.complete();
    completer.complete();
    if (_pendingDispose == completer.future) {
      _pendingDispose = null;
    }
  }

  Future<void> seek(Duration position) async {
    if (position.inSeconds < 10 && _currentMediaId != null) {
      await _settings.saveMediaBookmark(
        _currentMediaId!,
        0,
      ); // Cancella bookmark
    }
    await _player.seek(position);
  }

  Future<void> dispose() async {
    if (_disposed) return;
    _disposed = true;
    await _nativeErrorSubscription?.cancel();
    _nativeErrorSubscription = null;
    if (identical(_activeService, this)) _activeService = null;
    _cancelVoicePreview();
    unawaited(_folderIndexSubscription?.cancel() ?? Future<void>.value());
    unawaited(_queuedTrackIndexSubscription?.cancel() ?? Future<void>.value());
    final completer = Completer<void>();
    _pendingDispose = completer.future;

    await saveCurrentBookmark();
    if (_folderId != null) _bookmarkSourceReady = false;
    await _voicePreviewControls;
    await _disableWakelock();
    try {
      await _player.dispose();
      AppLogger.log('Sonarpad audio: dispose complete');
    } catch (e) {
      AppLogger.log('Sonarpad audio: dispose error: $e');
    }

    if (!_disposeFinished.isCompleted) _disposeFinished.complete();
    completer.complete();
    if (_pendingDispose == completer.future) {
      _pendingDispose = null;
    }
  }

  Future<File> _silentWavFile() async {
    final dir = await getTemporaryDirectory();
    final file = File(
      '${dir.path}${Platform.pathSeparator}sonarpad_silence.wav',
    );
    if (!await file.exists()) {
      await file.writeAsBytes(_silentWavBytes(), flush: true);
    }
    return file;
  }

  Uint8List _silentWavBytes() {
    const sampleRate = 8000;
    const seconds = 1;
    const channels = 1;
    const bitsPerSample = 16;
    const bytesPerSample = bitsPerSample ~/ 8;
    const dataSize = sampleRate * seconds * channels * bytesPerSample;
    const fileSize = 36 + dataSize;
    final bytes = Uint8List(44 + dataSize);
    final data = ByteData.view(bytes.buffer);

    void writeAscii(int offset, String value) {
      for (var i = 0; i < value.length; i += 1) {
        bytes[offset + i] = value.codeUnitAt(i);
      }
    }

    writeAscii(0, 'RIFF');
    data.setUint32(4, fileSize, Endian.little);
    writeAscii(8, 'WAVE');
    writeAscii(12, 'fmt ');
    data.setUint32(16, 16, Endian.little);
    data.setUint16(20, 1, Endian.little);
    data.setUint16(22, channels, Endian.little);
    data.setUint32(24, sampleRate, Endian.little);
    data.setUint32(28, sampleRate * channels * bytesPerSample, Endian.little);
    data.setUint16(32, channels * bytesPerSample, Endian.little);
    data.setUint16(34, bitsPerSample, Endian.little);
    writeAscii(36, 'data');
    data.setUint32(40, dataSize, Endian.little);

    return bytes;
  }
}
