import 'dart:async';
import 'dart:io';
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'protected_wakelock.dart';

import 'package:flutter/foundation.dart';

import '../utils/app_logger.dart';
import 'app_settings_service.dart';
import '../media_build.dart';
import 'radio_recording_service.dart';
import 'tv_service.dart';

/// Describes a radio/TV stream that can be recorded independently from the
/// player screen that created the request.
class GlobalRecordingTarget {
  const GlobalRecordingTarget({
    required this.id,
    required this.stationName,
    required this.streamUrl,
    required this.includeVideo,
    this.tvChannel,
  });

  final String id;
  final String stationName;
  final String streamUrl;
  final bool includeVideo;
  final TvChannel? tvChannel;
}

enum GlobalRecordingOutputState {
  none,
  scheduledPending,
  recording,
  scheduledRecording,
}

/// App-session recording coordinator.
///
/// Timers and FFmpeg sessions live here instead of inside RadioPlayerScreen,
/// so navigating to another Sonarpad screen does not cancel a scheduled or
/// already-running recording. This intentionally does not promise execution
/// after the operating system suspends or terminates the app.
class GlobalRecordingService extends ChangeNotifier {
  GlobalRecordingService._();

  @visibleForTesting
  GlobalRecordingService.forTesting({
    required this.wakeLock,
    this.startRecording,
  });
  WakeLockCoordinator wakeLock = WakelockPlus.coordinator;
  Future<File> Function(GlobalRecordingTarget, String?, VoidCallback)? startRecording;
  VoidCallback? onScheduledRecordingStarted;
  static const scheduleStorageKey = 'sonarpad_pending_recording';
  Future<void> _storageWork = Future.value();
  Future<String?>? _restoreWork;
  int _scheduleGeneration = 0;

  Future<void> _storeSchedule(String? value) {
    final next = _storageWork.then((_) async {
      final prefs = await SharedPreferences.getInstance();
      final saved = value == null
          ? await prefs.remove(scheduleStorageKey)
          : await prefs.setString(scheduleStorageKey, value);
      if (!saved) throw StateError('recording_schedule_save_failed');
    });
    _storageWork = next.catchError((Object error) {
      AppLogger.log(
        'Global recording: schedule storage failed ${error.runtimeType}',
      );
    });
    return next;
  }

  Future<String?> restoreSchedule() => _restoreWork ??= _restoreSchedule();

  Future<String?> _restoreSchedule() async {
    final generation = _scheduleGeneration;
    try {
      final prefs = await SharedPreferences.getInstance();
      if (generation != _scheduleGeneration || hasAnySchedule) return null;
      final raw = prefs.getString(scheduleStorageKey);
      if (raw == null) return null;
      final data = jsonDecode(raw) as Map<String, dynamic>;
      final title = (data['title'] ?? data['stationName']) as String;
      final start = DateTime.parse(data['start'] as String);
      final end = DateTime.parse(data['end'] as String);
      if (!end.isAfter(DateTime.now())) {
        await _storeSchedule(null);
        return title;
      }
      await schedule(
        target: GlobalRecordingTarget(
          id: data['id'] as String,
          stationName: data['stationName'] as String,
          streamUrl: data['streamUrl'] as String,
          includeVideo: data['includeVideo'] as bool,
          tvChannel: data['tvChannel'] == null
              ? null
              : TvChannel.fromJson(data['tvChannel'] as Map<String, dynamic>),
        ),
        start: start,
        end: end,
        title: data['title'] as String?,
      );
      await AppLogger.log(
        'Global recording: restored schedule start=$start end=$end',
      );
    } catch (error) {
      await AppLogger.log(
        'Global recording: restore failed ${error.runtimeType}',
      );
    }
    return null;
  }

  static final GlobalRecordingService instance = GlobalRecordingService._();

  RadioRecordingService? _recordingService;
  GlobalRecordingTarget? _activeTarget;
  GlobalRecordingTarget? _scheduledTarget;
  DateTime? _scheduledStart;
  DateTime? _scheduledEnd;
  String? _scheduledTitle;
  Timer? _scheduledStartTimer;
  Timer? _scheduledStopTimer;
  bool _starting = false;
  File? _activeOutput;
  final Map<String, File> _lastOutputByTarget = <String, File>{};

  bool get isRecording => _recordingService?.isRecording ?? false;
  bool get isPaused => _recordingService?.isPaused ?? false;
  bool get isRecordingTransitioning =>
      _recordingService?.isTransitioning ?? false;
  Future<void> toggleRecordingPause() async {
    final service = _recordingService;
    if (service == null || service.isTransitioning) return;
    if (service.isPaused) {
      await service.resume();
    } else {
      await service.pause();
    }
  }

  bool get isStarting => _starting;
  bool hasRecordingIssueFor(String id) =>
      _activeTarget?.id == id &&
      (_recordingService?.stalled == true ||
          _recordingService?.stoppedUnexpectedly == true);
  void _onRecordingChanged() {
    notifyListeners();
  }

  bool get hasAnyActiveRecording => isRecording || _starting;
  bool get hasAnySchedule => _scheduledTarget != null;

  bool isRecordingFor(String targetId) =>
      _activeTarget?.id == targetId && hasAnyActiveRecording;

  bool hasScheduleFor(String targetId) => _scheduledTarget?.id == targetId;

  bool hasPendingScheduleFor(String targetId) =>
      _scheduledTarget?.id == targetId &&
      (_scheduledStartTimer?.isActive ?? false);

  GlobalRecordingOutputState outputStateFor(File file) {
    final pendingOutputPath = _pendingScheduledOutputPath;
    if (pendingOutputPath != null && file.path == pendingOutputPath) {
      return GlobalRecordingOutputState.scheduledPending;
    }

    final activeOutput = _activeOutput;
    final activeTarget = _activeTarget;
    if (activeOutput == null ||
        activeTarget == null ||
        !hasAnyActiveRecording ||
        activeOutput.path != file.path) {
      return GlobalRecordingOutputState.none;
    }
    if (_scheduledTarget?.id == activeTarget.id) {
      return GlobalRecordingOutputState.scheduledRecording;
    }
    return GlobalRecordingOutputState.recording;
  }

  File? pendingScheduledOutput({required bool includeVideo}) {
    final target = _scheduledTarget;
    final path = _pendingScheduledOutputPath;
    if (target == null || target.includeVideo != includeVideo || path == null) {
      return null;
    }
    return File(path);
  }

  DateTime? scheduledStartForOutput(File file) {
    final path = _pendingScheduledOutputPath;
    if (path == null || file.path != path) return null;
    return _scheduledStart;
  }

  String? get _pendingScheduledOutputPath {
    final target = _scheduledTarget;
    final start = _scheduledStart;
    if (target == null || start == null || _activeOutput != null) return null;

    final rawName = (_scheduledTitle ?? target.stationName).trim();
    final safeName = rawName
        .replaceAll(RegExp(r'[\\/:*?"<>|]'), '_')
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();
    final extension = target.includeVideo ? '.mp4' : '.mp3';
    final displayName = safeName.isEmpty
        ? target.id.hashCode.toString()
        : safeName;
    final kind = target.includeVideo ? 'tv' : 'radio';
    return '/__sonarpad_scheduled__/$kind/${start.millisecondsSinceEpoch}/$displayName$extension';
  }

  DateTime? scheduledStartFor(String targetId) =>
      _scheduledTarget?.id == targetId ? _scheduledStart : null;

  DateTime? scheduledEndFor(String targetId) =>
      _scheduledTarget?.id == targetId ? _scheduledEnd : null;

  String? scheduledTitleFor(String targetId) =>
      _scheduledTarget?.id == targetId ? _scheduledTitle : null;

  File? outputFor(String targetId) {
    if (_activeTarget?.id == targetId && _activeOutput != null) {
      return _activeOutput;
    }
    return _lastOutputByTarget[targetId];
  }

  Future<void> schedule({
    required GlobalRecordingTarget target,
    required DateTime start,
    required DateTime end,
    String? title,
  }) async {
    if (!mediaEnabled) throw UnsupportedError('Stream recording disabled');
    if (hasAnyActiveRecording) {
      throw StateError('A recording is already active.');
    }
    if (!end.isAfter(start)) {
      throw ArgumentError.value(end, 'end', 'Must be after start.');
    }

    _cancelScheduleInternal();
    _scheduledTarget = target;
    _scheduledStart = start;
    _scheduledEnd = end;
    final trimmedTitle = title?.trim();
    _scheduledTitle = trimmedTitle == null || trimmedTitle.isEmpty
        ? null
        : trimmedTitle;

    final generation = _scheduleGeneration;
    try {
      await wakeLock.acquire(this);
      if (generation != _scheduleGeneration) return;
      await _storeSchedule(
        jsonEncode({
          'id': target.id,
          'stationName': target.stationName,
          'streamUrl': target.streamUrl,
          'includeVideo': target.includeVideo,
          'tvChannel': target.tvChannel?.toJson(),
          'start': start.toIso8601String(),
          'end': end.toIso8601String(),
          'title': _scheduledTitle,
        }),
      );
    } catch (_) {
      if (generation == _scheduleGeneration) _cancelScheduleInternal();
      rethrow;
    }
    if (generation != _scheduleGeneration) return;
    final delay = start.difference(DateTime.now());
    _scheduledStartTimer = Timer(
      delay <= Duration.zero ? Duration.zero : delay,
      () => unawaited(_startScheduledRecording()),
    );
    notifyListeners();
    unawaited(
      AppLogger.log(
        'Global recording: schedule set target="${target.stationName}" '
        'start=$start end=$end title=${_scheduledTitle ?? ''} '
        'tv=${target.includeVideo}',
      ),
    );
  }

  bool cancelPendingScheduleForOutput(File file) {
    // A row can outlive its timer or be replaced by a newer schedule.
    if (_scheduledStartTimer?.isActive != true ||
        file.path != _pendingScheduledOutputPath) {
      return false;
    }
    return cancelSchedule();
  }

  bool cancelSchedule({String? targetId}) {
    if (_scheduledTarget == null) return false;
    if (targetId != null && _scheduledTarget?.id != targetId) return false;
    final targetName = _scheduledTarget?.stationName;
    _cancelScheduleInternal();
    notifyListeners();
    unawaited(
      AppLogger.log(
        'Global recording: schedule cancelled target="${targetName ?? ''}"',
      ),
    );
    return true;
  }

  Future<File> startNow(
    GlobalRecordingTarget target, {
    String? titleOverride,
    VoidCallback? onFirstMedia,
  }) async {
    if (!mediaEnabled) throw UnsupportedError('Stream recording disabled');
    if (hasAnyActiveRecording) {
      throw StateError('A recording is already active.');
    }

    _recordingService?.removeListener(_onRecordingChanged);
    _starting = true;
    _activeTarget = target;
    notifyListeners();
    try {
      final recordingService = RadioRecordingService(
        directoryName: target.includeVideo
            ? 'TV Registrazioni'
            : 'Radio Registrazioni',
        includeVideo: target.includeVideo,
      );

      _recordingService = recordingService;
      recordingService.addListener(_onRecordingChanged);
      String? recordingVideoUrl;
      String? recordingAudioUrl;
      final originalTvChannel = target.tvChannel;
      var effectiveTvChannel = originalTvChannel;
      var effectiveStreamUrl = target.streamUrl;
      if (originalTvChannel != null) {
        final refreshedTvChannel = await _refreshScheduledTvChannel(
          originalTvChannel,
          target.stationName,
        );
        effectiveTvChannel = refreshedTvChannel;
        try {
          effectiveStreamUrl = await TvService().resolveStreamUrl(
            refreshedTvChannel,
          );
          await AppLogger.log(
            'Global recording: refreshed TV stream target="${target.stationName}" '
            'channel="${refreshedTvChannel.name}"',
          );
        } catch (error) {
          await AppLogger.log(
            'Global recording: TV stream refresh failed; using scheduled/player URL '
            'target="${target.stationName}" error=$error',
          );
        }
      }
      if (effectiveTvChannel != null &&
          TvService().isRaiAudioDescriptionChannel(effectiveTvChannel) &&
          !TvService.isDashStreamUrl(effectiveStreamUrl)) {
        final streams = await TvService().resolveAudioDescriptionStreams(
          effectiveTvChannel,
        );
        if (streams.hasAudioDescription &&
            streams.videoUrl != streams.audioUrl) {
          recordingVideoUrl = streams.videoUrl;
          recordingAudioUrl = streams.audioUrl;
          await AppLogger.log(
            'Global recording: RAI AD recording requested '
            'videoUrl=$recordingVideoUrl audioUrl=$recordingAudioUrl',
          );
        } else {
          await AppLogger.log(
            'Global recording: RAI AD fallback to normal stream '
            'hasAD=${streams.hasAudioDescription}',
          );
        }
      }

      final trimmedTitle = titleOverride?.trim();
      final file = await recordingService.start(
        onFirstMedia: onFirstMedia,
        stationName: trimmedTitle == null || trimmedTitle.isEmpty
            ? target.stationName
            : trimmedTitle,
        streamUrl: effectiveStreamUrl,
        videoStreamUrl: recordingVideoUrl,
        audioStreamUrl: recordingAudioUrl,
        httpUserAgent: effectiveTvChannel?.httpUserAgent,
      );
      _recordingService = recordingService;
      _activeOutput = file;
      _lastOutputByTarget[target.id] = file;
      await AppLogger.log(
        'Global recording: started target="${target.stationName}" '
        'output="${file.path}"',
      );
      return file;
    } catch (error) {
      _recordingService?.removeListener(_onRecordingChanged);
      _recordingService = null;
      _activeTarget = null;
      _activeOutput = null;
      await AppLogger.log(
        'Global recording: start failed target="${target.stationName}" '
        'error=$error',
      );
      rethrow;
    } finally {
      _starting = false;
      notifyListeners();
    }
  }

  Future<TvChannel> _refreshScheduledTvChannel(
    TvChannel scheduledChannel,
    String stationName,
  ) async {
    final tvService = TvService();
    try {
      final secretCode = await AppSettingsService().getTvSecretCode();
      final result = await tvService.loadChannelsWithCache(secretCode);
      if (result.channels.isEmpty) {
        await AppLogger.log(
          'Global recording: TV channel list unavailable; using scheduled channel '
          'target="$stationName"',
        );
        return scheduledChannel;
      }

      for (final channel in result.channels) {
        if (tvService.isSameFavoriteChannel(channel, scheduledChannel)) {
          await AppLogger.log(
            'Global recording: TV channel refreshed from '
            '${result.fromCache ? "cached" : "current"} list '
            'target="$stationName" channel="${channel.name}" '
            'tvgId="${channel.tvgId}" resolverId="${channel.resolverChannelId ?? ''}"',
          );
          return channel;
        }
      }

      await AppLogger.log(
        'Global recording: scheduled TV channel not found in '
        '${result.fromCache ? "cached" : "current"} list; using scheduled channel '
        'target="$stationName" channel="${scheduledChannel.name}"',
      );
    } catch (error) {
      await AppLogger.log(
        'Global recording: TV channel-list refresh failed; using scheduled channel '
        'target="$stationName" error=$error',
      );
    }
    return scheduledChannel;
  }

  Future<File?> stopActive({bool cancelLinkedSchedule = true}) async {
    final service = _recordingService;
    final target = _activeTarget;
    if (service == null) return _activeOutput;

    try {
      final file = await service.stop();
      if (target != null && file != null) {
        _lastOutputByTarget[target.id] = file;
      }
      await AppLogger.log(
        'Global recording: stopped target="${target?.stationName ?? ''}" '
        'output="${file?.path ?? ''}"',
      );
      return file;
    } finally {
      if (!service.isRecording) {
        service.removeListener(_onRecordingChanged);
        _recordingService = null;
        _activeTarget = null;
        _activeOutput = null;
        if (cancelLinkedSchedule &&
            target != null &&
            _scheduledTarget?.id == target.id &&
            _scheduledStopTimer != null) {
          _cancelScheduleInternal();
        }
      }
      notifyListeners();
    }
  }

  Future<void> _startScheduledRecording() async {
    final target = _scheduledTarget;
    final end = _scheduledEnd;
    final title = _scheduledTitle;
    _scheduledStartTimer?.cancel();
    _scheduledStartTimer = null;
    notifyListeners();
    if (target == null) return;
    // A delayed callback must not record a different, later programme.
    if (end != null && !end.isAfter(DateTime.now())) {
      _cancelScheduleInternal();
      notifyListeners();
      return;
    }

    try {
      if (hasAnyActiveRecording) {
        await AppLogger.log(
          'Global recording: scheduled start skipped because another '
          'recording is active target="${target.stationName}"',
        );
        _cancelScheduleInternal();
        notifyListeners();
        return;
      }

      await AppLogger.log(
        'Global recording: scheduled start target="${target.stationName}" '
        'title=${title ?? ''} end=$end',
      );
      final starter = startRecording;
      final generation = _scheduleGeneration;
      void onFirstMedia() {
        if (generation == _scheduleGeneration) onScheduledRecordingStarted?.call();
      }
      if (starter == null) {
        await startNow(target, titleOverride: title, onFirstMedia: onFirstMedia);
      } else {
        await starter(target, title, onFirstMedia);
      }

      if (end == null) {
        _cancelScheduleInternal();
        notifyListeners();
        return;
      }
      final delay = end.difference(DateTime.now());
      if (delay <= Duration.zero) {
        await _stopScheduledRecording();
      } else {
        _scheduledStopTimer = Timer(
          delay,
          () => unawaited(_stopScheduledRecording()),
        );
        notifyListeners();
      }
    } catch (error) {
      await AppLogger.log(
        'Global recording: scheduled start failed '
        'target="${target.stationName}" error=$error',
      );
      _cancelScheduleInternal();
      notifyListeners();
    }
  }

  Future<void> _stopScheduledRecording() async {
    final target = _scheduledTarget;
    try {
      await AppLogger.log(
        'Global recording: scheduled stop target="${target?.stationName ?? ''}"',
      );
      if (target != null && _activeTarget?.id == target.id && isRecording) {
        await stopActive(cancelLinkedSchedule: false);
      }
    } catch (error) {
      await AppLogger.log(
        'Global recording: scheduled stop failed '
        'target="${target?.stationName ?? ''}" error=$error',
      );
    } finally {
      _cancelScheduleInternal();
      notifyListeners();
    }
  }

  void _cancelScheduleInternal() {
    _scheduleGeneration++;
    unawaited(_storeSchedule(null).catchError((Object _) {}));
    unawaited(
      wakeLock.release(this).catchError((Object error) {
        AppLogger.log(
          'Global recording: schedule screen release failed ${error.runtimeType}',
        );
      }),
    );
    _scheduledStartTimer?.cancel();
    _scheduledStopTimer?.cancel();
    _scheduledStartTimer = null;
    _scheduledStopTimer = null;
    _scheduledTarget = null;
    _scheduledStart = null;
    _scheduledEnd = null;
    _scheduledTitle = null;
  }
}
