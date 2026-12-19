import 'dart:async';
import 'dart:io';

import 'package:bonsoir/bonsoir.dart';
import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../l10n/localized_dynamic_labels.dart';
import '../models/chromecast_media.dart';
import '../services/chromecast_session.dart';
import '../services/dlna_session.dart';
import '../services/protected_wakelock.dart';
import '../services/sonartube_media_export_service.dart';
import '../utils/app_logger.dart';
import '../widgets/universal_accessible_view.dart';

class ChromecastReturn {
  const ChromecastReturn(this.position, this.resume);
  final Duration position;
  final bool resume;
}

class ChromecastQueueItem {
  const ChromecastQueueItem({required this.media, required this.title, this.live = false});
  final ChromecastMedia media;
  final String title;
  final bool live;
}

class ChromecastScreen extends StatefulWidget {
  const ChromecastScreen({
    super.key,
    required this.media,
    required this.title,
    required this.position,
    required this.onStarted,
    required this.onPosition,
    this.live = false,
    this.extraFeaturesUnlocked = false,
    this.initialSpeed = 1,
    this.onStartFailed,
    this.discoveryOverride,
    this.sessionFactory,
    this.wakeLockCoordinator,
    this.nextMedia,
  });
  final Stream<List<ChromecastDevice>> Function()? discoveryOverride;
  final ChromecastSession Function()? sessionFactory;
  final WakeLockCoordinator? wakeLockCoordinator;
  final Future<ChromecastQueueItem?> Function(bool Function() isActive)? nextMedia;
  final ChromecastMedia media;
  final String title;
  final Duration Function() position;
  final Future<void> Function() onStarted;
  final Future<void> Function(Duration) onPosition;
  final bool live;
  final bool extraFeaturesUnlocked;
  final double initialSpeed;
  final Future<void> Function()? onStartFailed;

  @override
  State<ChromecastScreen> createState() => _ChromecastScreenState();
}

class _ChromecastScreenState extends State<ChromecastScreen>
    with WidgetsBindingObserver {
  late String _title;
  late bool _live;
  bool _completionHandled = false;
  final _wakeLockOwner = Object();
  bool _keepAwake = false;
  WakeLockCoordinator get _wakeLock =>
      widget.wakeLockCoordinator ?? WakelockPlus.coordinator;

  Future<void> _setKeepAwake(bool enabled) async {
    _keepAwake = enabled;
    try {
      if (enabled) {
        await _wakeLock.acquire(_wakeLockOwner);
      } else {
        await _wakeLock.release(_wakeLockOwner);
      }
    } catch (error) {
      AppLogger.log(
        'Cast: screen protection enabled=$enabled failed: ${error.runtimeType}',
      );
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed && _keepAwake) {
      unawaited(_wakeLock.refresh().catchError((Object error) {
        AppLogger.log('Cast: screen protection refresh failed: ${error.runtimeType}');
      }));
    }
  }
  BonsoirDiscovery? _discovery;
  StreamSubscription<BonsoirDiscoveryEvent>? _discoverySubscription;
  StreamSubscription<List<ChromecastDevice>>? _testDiscoverySubscription;
  StreamSubscription<ChromecastStatus>? _statusSubscription;
  final _devices = <String, ChromecastDevice>{};
  RemoteMediaSession? _session;
  DlnaDiscovery? _dlna;
  bool _formatRejected = false;
  bool get _hasVolume => _device is! DlnaDevice || (_device as DlnaDevice).rendering != null;

  Future<void> _airPlay() async {
    if (!widget.extraFeaturesUnlocked || !isIosPlatform) return;
    await Navigator.of(context).push<void>(
      MaterialPageRoute<void>(
        builder: (context) => Scaffold(
          appBar: SonarpadAppBar(
            leading: const SonarpadBackButton(),
            title: Text(AppLocalizations.of(context).castAirPlay),
          ),
          body: const SafeArea(
            child: Center(
              child: SizedBox.square(
                dimension: 64,
                child: UiKitView(viewType: 'sonarpad/airplay'),
              ),
            ),
          ),
        ),
      ),
    );
  }

  ChromecastDevice? _device;
  Timer? _searchTimer;
  bool _searching = true, _busy = false, _failed = false, _started = false;
  bool _leaving = false;
  Future<void>? _localPause;
  bool _localPaused = false;
  bool _speedFailed = false;
  double? _speedTarget;
  int _searchGeneration = 0;
  int _savedSecond = -1;
  Duration? _lastPosition;
  Timer? _volumeDebounce, _seekDebounce;
  double? _volumeTarget, _seekTarget;
  Future<void> _adjustments = Future<void>.value();

  @override
  void initState() {
    super.initState();
    _title = widget.title;
    _live = widget.live;
    WidgetsBinding.instance.addObserver(this);
    unawaited(_search());
  }

  Future<void> _stopSearch() async {
    _searchTimer?.cancel();
    _dlna?.close();
    _dlna = null;
    final discovery = _discovery;
    _discovery = null;
    await _discoverySubscription?.cancel();
    _discoverySubscription = null;
    await _testDiscoverySubscription?.cancel();
    _testDiscoverySubscription = null;
    if (discovery != null) {
      try {
        await discovery.stop();
      } catch (_) {
        /* Already stopped. */
      }
    }
  }

  Future<void> _search() async {
    final generation = ++_searchGeneration;
    await _stopSearch();
    if (!mounted || generation != _searchGeneration) return;
    setState(() {
      _searching = true;
      _failed = false;
      _formatRejected = false;
      _devices.clear();
    });
    if (widget.discoveryOverride != null) {
      _testDiscoverySubscription = widget.discoveryOverride!().listen(
        (devices) {
          if (!mounted || _leaving) return;
          setState(() {
            _devices.clear();
            for (final device in devices) {
              _devices[device.id] = device;
            }
            _searching = false;
          });
        },
        onError: (Object _) {
          if (mounted) {
            setState(() {
              _failed = true;
              _searching = false;
            });
          }
        },
      );
      return;
    }
    // SSDP requires the multicast entitlement on iOS.
    if (widget.extraFeaturesUnlocked && !isIosPlatform) {
      final dlna = _dlna = DlnaDiscovery();
      unawaited(dlna.start((device) {
        if (mounted && !_leaving && generation == _searchGeneration) {
          setState(() => _devices[device.id] = device);
        }
      }).catchError((Object error) {
        AppLogger.log('DLNA discovery: ${error.runtimeType}');
      }));
    }
    _searchTimer = Timer(const Duration(seconds: 15), () {
      if (!mounted || generation != _searchGeneration) return;
      setState(() => _searching = false);
      unawaited(_stopSearch());
    });
    final discovery = BonsoirDiscovery(type: '_googlecast._tcp');
    _discovery = discovery;
    try {
      await discovery.initialize();
      if (!mounted || generation != _searchGeneration || !identical(_discovery, discovery)) {
        await discovery.stop();
        return;
      }
      _discoverySubscription = discovery.eventStream!.listen(
        (event) {
          if (!mounted || generation != _searchGeneration) return;
          if (event is BonsoirDiscoveryServiceFoundEvent) {
            unawaited(
              event.service.resolve(discovery.serviceResolver).catchError((
                Object e,
              ) {
                AppLogger.log(
                  'Cast: service resolution failed: ${e.runtimeType}',
                );
              }),
            );
          } else if (event is BonsoirDiscoveryServiceResolvedEvent ||
              event is BonsoirDiscoveryServiceUpdatedEvent) {
            final service = event.service;
            if (service == null ||
                service.hostAddresses.isEmpty ||
                service.port <= 0) {
              return;
            }
            final hosts = service.hostAddresses;
            final host = hosts.firstWhere(
              (h) => !h.contains(':'),
              orElse: () => hosts.first,
            );
            setState(
              () => _devices[service.name] = ChromecastDevice(
                service.attributes['id'] ?? service.name,
                service.attributes['fn'] ?? service.name,
                host,
                service.port,
              ),
            );
          } else if (event is BonsoirDiscoveryServiceLostEvent) {
            setState(() => _devices.remove(event.service.name));
          }
        },
        onError: (Object e) => AppLogger.log('Cast discovery: ${e.runtimeType}'),
      );
      await discovery.start();
    } catch (e) {
      AppLogger.log('Cast: discovery failed: ${e.runtimeType}');
    }
  }

  final _exporter = SonarTubeMediaExportService();
  SonarTubeMediaExportController? _preparing;
  String? _preparedFile;

  Future<void> _releasePreparedMedia() async {
    final controller = _preparing;
    final path = _preparedFile;
    _preparing = null;
    _preparedFile = null;
    await controller?.cancel();
    if (path != null) await _exporter.cleanup(path);
  }

  Future<ChromecastMedia> _prepareMedia(ChromecastMedia media) async {
    await _releasePreparedMedia();
    final audio = media.externalAudioUrl;
    if (audio == null || !mounted || _leaving) return media;
    final controller = _preparing = SonarTubeMediaExportController();
    final path = await _exporter.prepareCast(
      videoUrl: media.url, audioUrl: audio,
      hls: media.mime == 'application/x-mpegURL', controller: controller,
    );
    if (!mounted || _leaving || controller.isCancelled) {
      await _exporter.cleanup(path);
      throw const SonarTubeMediaExportCancelledException();
    }
    _preparing = null;
    _preparedFile = path;
    return ChromecastMedia(File(path).uri.toString(), media.mime);
  }

  Future<void> _connect(ChromecastDevice device) async {
    if (_busy || _leaving) return;
    setState(() {
      _busy = true;
      _failed = false;
      _formatRejected = false;
    });
    ++_searchGeneration;
    await _stopSearch();
    if (!mounted || _leaving) return;
    final session = widget.sessionFactory?.call() ?? (device is DlnaDevice ? DlnaSession() : ChromecastSession());
    _session = session;
    try {
      // Own a hold before pausing locally: the local player releases its lock.
      await _setKeepAwake(true);
      if (!mounted || _leaving) return;
      final media = await _prepareMedia(widget.media);
      if (!mounted || _leaving) return;
      await session.connect(device);
      if (!mounted || _leaving) return;
      // Pause locally before LOAD: some receivers ignore paused preloads.
      // Recovery below restores the phone if loading fails.
      final handoffPosition = widget.position();
      AppLogger.log(
        'Cast: pausing local playback positionMs=${handoffPosition.inMilliseconds}',
      );
      _localPaused = true;
      _localPause = widget.onStarted();
      await _localPause;
      if (!mounted || _leaving) return;
      await session.load(
        url: media.url,
        mime: media.mime,
        title: _title,
        position: handoffPosition,
        live: _live,
      );
      if (!mounted || _leaving) return;
      _started = true;
      _lastPosition = session.status.position;
      if (!mounted || _leaving) return;
      _statusSubscription = session.updates.listen((status) {
        if (!mounted || _leaving) return;
        if (status.completed && !_live && !_completionHandled && !_busy) {
          AppLogger.log('Cast: completion state=${status.state} '
              'positionMs=${status.position.inMilliseconds} '
              'durationMs=${status.duration.inMilliseconds}');
          unawaited(_advanceAfterCompletion());
        }
        if (!status.completed && status.state != 'IDLE' && !status.disconnected) {
          _lastPosition = status.position;
          if (!_live &&
              (status.position.inSeconds - _savedSecond).abs() >= 5) {
            _savedSecond = status.position.inSeconds;
            unawaited(_savePosition(status.position));
          }
        }
        setState(() {
          if (status.disconnected) _failed = true;
        });
      });
      setState(() {
        _device = device;
        _busy = false;
        // A position warning does not mean the remote playback failed.
        _failed = false;
        _formatRejected = false;
      });
      if (!_live &&
          session.status.supportsPlaybackRate &&
          widget.initialSpeed != 1) {
        _adjustSpeed(widget.initialSpeed.clamp(0.5, 2));
      }
      AppLogger.log('Cast: remote playback started mime=${widget.media.mime}');
    } catch (e) {
      AppLogger.log('Cast: connect/load failed: ${e.runtimeType}');
      await _setKeepAwake(false);
      await session.close();
      await _releasePreparedMedia();
      if (_localPaused && mounted && !_leaving) {
        _localPaused = false;
        try {
          await widget.onStartFailed?.call();
          AppLogger.log('Cast: failed handoff restored local playback');
        } catch (error) {
          AppLogger.log('Cast: local recovery failed: ${error.runtimeType}');
        }
      }
      if (mounted) {
        setState(() {
          _session = null;
          _formatRejected = e is DlnaFormatException;
          _failed = true;
        });
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _advanceAfterCompletion() async {
    _completionHandled = true;
    _lastPosition = Duration.zero;
    final session = _session;
    if (session == null) return;
    setState(() => _busy = true);
    bool active() => mounted && !_leaving && identical(_session, session);
    try {
      await _savePosition(Duration.zero);
      if (!active()) return;
      final next = await widget.nextMedia?.call(active);
      if (!active() || next == null) return;
      _seekDebounce?.cancel();
      _seekTarget = null;
      _savedSecond = -1;
      setState(() {
        _title = next.title;
        _live = next.live;
        _lastPosition = Duration.zero;
        _failed = false;
        _formatRejected = false;
      });
      // Reuse the connected receiver; never hand playback back to the phone.
      final media = await _prepareMedia(next.media);
      if (!active()) return;
      await session.load(url: media.url, mime: media.mime,
        title: next.title, position: Duration.zero, live: next.live);
      if (!active()) return;
      _completionHandled = false;
      _lastPosition = session.status.position;
      if (!_live && session.status.supportsPlaybackRate && widget.initialSpeed != 1) {
        _adjustSpeed(widget.initialSpeed.clamp(0.5, 2));
      }
      AppLogger.log('Cast: autoplay loaded next item on the same receiver');
    } catch (error) {
      await _releasePreparedMedia();
      AppLogger.log('Cast: autoplay failed: ${error.runtimeType}');
      if (active()) {
        setState(() {
          _failed = true;
          _formatRejected = error is DlnaFormatException;
        });
      }
    } finally {
      if (active()) setState(() => _busy = false);
    }
  }

  Future<void> _command(Future<void> Function() action) async {
    if (_busy || _leaving) return;
    setState(() => _busy = true);
    try {
      await action();
    } catch (e) {
      AppLogger.log('Cast: control failed: ${e.runtimeType}');
      if (mounted) setState(() => _failed = true);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  // Keep the adjustable nodes enabled and stable during network round trips.
  // Coalesce rapid gestures and serialize them without changing focus.
  void _adjust(double value, {required bool volume}) {
    setState(() {
      if (volume) {
        _volumeTarget = value;
      } else {
        _seekTarget = value;
      }
    });
    if (volume) {
      _volumeDebounce?.cancel();
    } else {
      _seekDebounce?.cancel();
    }
    final timer = Timer(const Duration(milliseconds: 250), () {
      _adjustments = _adjustments.then((_) async {
        if (!mounted || _leaving || _session == null) return;
        try {
          if (volume) {
            await _session!.setVolume(value);
          } else {
            await _session!.seek(Duration(milliseconds: value.round()));
          }
        } catch (_) {
          if (mounted) setState(() => _failed = true);
        } finally {
          if (mounted) {
            setState(() {
              if (volume && _volumeTarget == value) _volumeTarget = null;
              if (!volume && _seekTarget == value) _seekTarget = null;
            });
          }
        }
      });
    });
    if (volume) {
      _volumeDebounce = timer;
    } else {
      _seekDebounce = timer;
    }
  }

  void _adjustSpeed(double rate) {
    setState(() {
      _speedTarget = rate;
      _speedFailed = false;
    });
    _adjustments = _adjustments.then((_) async {
      if (!mounted || _leaving || _session == null) return;
      try {
        await _session!.setPlaybackRate(rate);
        AppLogger.log('Cast: playback speed confirmed rate=$rate');
      } catch (error) {
        AppLogger.log('Cast: playback speed rejected: ${error.runtimeType}');
        if (mounted) setState(() => _speedFailed = true);
      } finally {
        if (mounted && _speedTarget == rate) {
          setState(() => _speedTarget = null);
        }
      }
    });
  }

  Widget _speedSlider(AppLocalizations l10n, bool enabled) => Semantics(
    label: l10n.mediaPlaybackSpeed,
    child: Slider(
      key: const ValueKey('cast_speed'),
      value: (_speedTarget ?? _session?.status.playbackRate ?? 1).clamp(0.5, 2),
      min: 0.5,
      max: 2,
      divisions: 6,
      semanticFormatterCallback: (value) => '${value}x',
      onChanged: enabled ? _adjustSpeed : null,
    ),
  );

  Future<void> _leave(bool resume) async {
    if (_leaving) return;
    _leaving = true;
    unawaited(_setKeepAwake(false));
    AppLogger.log(
      'Cast: exit requested started=$_started busy=$_busy resume=$resume',
    );
    setState(() => _busy = true);
    _volumeDebounce?.cancel();
    _seekDebounce?.cancel();
    // The latest status is already polled. Do not wait for another network
    // request (or a queued slider request) to let the user leave.
    final position = _lastPosition ?? widget.position();
    AppLogger.log(
      'Cast: leaving resume=$resume positionMs=${position.inMilliseconds}',
    );
    await _statusSubscription?.cancel();
    await _session?.close();
    await _releasePreparedMedia();
    if (!_started && _localPaused) {
      _localPaused = false;
      try {
        await _localPause;
        await widget.onStartFailed?.call();
      } catch (error) {
        AppLogger.log(
          'Cast: cancelled handoff recovery failed: ${error.runtimeType}',
        );
      }
    }
    if (_started && !_live) await _savePosition(position);
    if (mounted) {
      Navigator.pop(
        context,
        _started ? ChromecastReturn(position, resume) : null,
      );
    }
  }

  Future<void> _savePosition(Duration position) async {
    try {
      await widget.onPosition(position);
    } catch (e) {
      AppLogger.log('Cast: bookmark save failed: ${e.runtimeType}');
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    unawaited(_setKeepAwake(false));
    ++_searchGeneration;
    _volumeDebounce?.cancel();
    _seekDebounce?.cancel();
    unawaited(_stopSearch());
    unawaited(_statusSubscription?.cancel());
    unawaited(_session?.close());
    unawaited(_releasePreparedMedia());
    super.dispose();
  }

  Widget _accessibleBody(
    AppLocalizations l10n,
    ChromecastStatus? status,
    bool remote,
    bool canControl,
  ) {
    final volume = (_volumeTarget ?? status?.volume ?? 1).clamp(0.0, 1.0);
    final duration = status?.duration.inMilliseconds.toDouble() ?? 0;
    final position =
        (_seekTarget ?? status?.position.inMilliseconds.toDouble() ?? 0).clamp(
          0.0,
          duration,
        );
    String spoken(double value) => l10n.formatPlaybackSpokenDuration(
      Duration(milliseconds: value.round()),
    );
    return UniversalAccessibleList(
      debugTag: 'chromecast',
      sections: [
        AccessibleListSection(
          rows: [
            AccessibleListRow(
              id: 'title',
              title: _title,
              kind: 'header',
              accessibilityButtonTrait: false,
            ),
            if (_failed)
              AccessibleListRow(
                id: 'error',
                title: (_formatRejected ? l10n.castFormatRejected : l10n.castFailure),
                kind: 'text',
              ),
            if (_speedFailed)
              AccessibleListRow(
                id: 'speed_error',
                title: l10n.mediaPlaybackSpeedUnavailable,
                kind: 'text',
              ),
            if (_busy || (_searching && !remote))
              AccessibleListRow(
                id: 'loading',
                title: l10n.loading,
                kind: 'text',
              ),
            if (!remote && !_busy) ...[
              if (!_searching && _devices.isEmpty)
                AccessibleListRow(
                  id: 'empty',
                  title: l10n.castNoDevices,
                  kind: 'text',
                ),
              for (final entry in _devices.entries)
                AccessibleListRow(
                  id: 'device_${entry.key}',
                  title: entry.value.name,
                ),
              if (widget.extraFeaturesUnlocked && isIosPlatform) AccessibleListRow(id: 'airplay', title: l10n.castAirPlay),
              AccessibleListRow(id: 'retry', title: l10n.retry),
            ],
            if (remote) ...[
              AccessibleListRow(
                id: 'resume_here',
                title: l10n.castResumeHere,
                enabled: !_leaving,
              ),
              AccessibleListRow(
                id: 'device_name',
                title: _device!.name,
                kind: 'text',
              ),
              AccessibleListRow(
                id: 'play_pause',
                title: status?.playing == true ? l10n.pause : l10n.play,
                enabled: canControl,
              ),
              if (!_live && duration > 0)
                AccessibleListRow(
                  id: 'cast_position',
                  title: l10n.playbackPosition,
                  kind: 'slider',
                  enabled: canControl,
                  accessibilityButtonTrait: false,
                  nativeSliderAccessibilityElement: true,
                  sliderValue: position,
                  sliderMin: 0,
                  sliderMax: duration,
                  sliderStep: 15000,
                  valueLabel: spoken(position),
                  sliderIncreasedValueLabel: spoken(
                    (position + 15000).clamp(0, duration),
                  ),
                  sliderDecreasedValueLabel: spoken(
                    (position - 15000).clamp(0, duration),
                  ),
                  flutterChild: Semantics(
                    label: l10n.playbackPosition,
                    child: Slider(
                      key: const ValueKey('cast_position'),
                      value: position,
                      max: duration,
                      divisions: (duration / 15000).ceil().clamp(1, 10000),
                      semanticFormatterCallback: spoken,
                      onChanged: canControl
                          ? (v) => _adjust(v, volume: false)
                          : null,
                    ),
                  ),
                ),
              if (!_live)
                AccessibleListRow(
                  id: 'cast_speed',
                  title: l10n.mediaPlaybackSpeed,
                  kind: 'slider',
                  enabled: canControl && status!.supportsPlaybackRate,
                  accessibilityButtonTrait: false,
                  nativeSliderAccessibilityElement: true,
                  sliderValue: (_speedTarget ?? status?.playbackRate ?? 1)
                      .clamp(0.5, 2),
                  sliderMin: 0.5,
                  sliderMax: 2,
                  sliderStep: 0.25,
                  valueLabel: '${_speedTarget ?? status?.playbackRate ?? 1}x',
                  flutterChild: _speedSlider(
                    l10n,
                    canControl && status!.supportsPlaybackRate,
                  ),
                ),
              if (_hasVolume) AccessibleListRow(
                id: 'cast_volume',
                title: l10n.adjustVolume,
                kind: 'slider',
                enabled: canControl,
                accessibilityButtonTrait: false,
                nativeSliderAccessibilityElement: true,
                sliderValue: volume,
                sliderMin: 0,
                sliderMax: 1,
                sliderStep: 0.05,
                valueLabel: '${(volume * 100).round()}%',
                sliderIncreasedValueLabel:
                    '${((volume + 0.05).clamp(0, 1) * 100).round()}%',
                sliderDecreasedValueLabel:
                    '${((volume - 0.05).clamp(0, 1) * 100).round()}%',
                flutterChild: Semantics(
                  label: l10n.adjustVolume,
                  child: Slider(
                    key: const ValueKey('cast_volume'),
                    value: volume,
                    divisions: 20,
                    semanticFormatterCallback: (v) => '${(v * 100).round()}%',
                    onChanged: canControl
                        ? (v) => _adjust(v, volume: true)
                        : null,
                  ),
                ),
              ),
              AccessibleListRow(
                id: 'stop_cast',
                title: l10n.castStop,
                enabled: !_leaving,
              ),
            ],
          ],
        ),
      ],
      onEvent: (event) async {
        if (event.type == 'slider' && canControl && event.value is num) {
          if (event.id == 'cast_speed' && status!.supportsPlaybackRate) {
            _adjustSpeed((event.value as num).toDouble());
            return;
          }
          if (event.id == 'cast_volume' || event.id == 'cast_position') {
            _adjust(
              (event.value as num).toDouble(),
              volume: event.id == 'cast_volume',
            );
          }
          return;
        }
        if (event.type != 'activate') return;
        if (event.id == 'airplay') {
          await _airPlay();
        } else if (event.id == 'retry' && !_busy) {
          await _search();
        } else if (event.id == 'resume_here') {
          await _leave(true);
        } else if (event.id == 'stop_cast') {
          await _leave(false);
        } else if (event.id == 'play_pause' && canControl) {
          await _command(
            () => _session!.command(status!.playing ? 'PAUSE' : 'PLAY'),
          );
        } else if (event.id?.startsWith('device_') == true && !_busy) {
          final device = _devices[event.id!.substring(7)];
          if (device != null) await _connect(device);
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final status = _session?.status;
    final remote = _device != null;
    final canControl = !_busy && status != null && !status.disconnected;
    return PopScope(
      canPop: _leaving,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop) unawaited(_leave(false));
      },
      child: Scaffold(
        appBar: SonarpadAppBar(
          title: Text(l10n.castToDevice),
          leading: SonarpadBackButton(onPressed: () => _leave(false)),
        ),
        body: useSharedAccessibleViewModel
            ? _accessibleBody(l10n, status, remote, canControl)
            : ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  Semantics(header: true, child: Text(_title)),
                  if (_failed)
                    Semantics(liveRegion: true, child: Text((_formatRejected ? l10n.castFormatRejected : l10n.castFailure))),
                  if (_speedFailed) Text(l10n.mediaPlaybackSpeedUnavailable),
                  if (_busy || (_searching && !remote)) Text(l10n.loading),
                  if (!remote && !_busy) ...[
                    if (!_searching && _devices.isEmpty)
                      Text(l10n.castNoDevices),
                    for (final device in _devices.values)
                      ListTile(
                        key: ValueKey(device.id),
                        title: Text(device.name),
                        onTap: () => _connect(device),
                      ),
                    if (widget.extraFeaturesUnlocked && isIosPlatform) ListTile(title: Text(l10n.castAirPlay), onTap: _airPlay),
                    OutlinedButton(onPressed: _search, child: Text(l10n.retry)),
                  ],
                  if (remote) ...[
                    OutlinedButton(
                      onPressed: _leaving ? null : () => _leave(true),
                      child: Text(l10n.castResumeHere),
                    ),
                    Text(_device!.name),
                    FilledButton(
                      onPressed: canControl
                          ? () => _command(
                              () => _session!.command(
                                status.playing ? 'PAUSE' : 'PLAY',
                              ),
                            )
                          : null,
                      child: Text(
                        status?.playing == true ? l10n.pause : l10n.play,
                      ),
                    ),
                    if (!_live &&
                        status != null &&
                        status.duration > Duration.zero) ...[
                      Text(l10n.playbackPosition),
                      Semantics(
                        label: l10n.playbackPosition,
                        child: Slider(
                          key: const ValueKey('cast_position'),
                          value:
                              (_seekTarget ??
                                      status.position.inMilliseconds.toDouble())
                                  .clamp(
                                    0,
                                    status.duration.inMilliseconds.toDouble(),
                                  ),
                          max: status.duration.inMilliseconds.toDouble(),
                          divisions: (status.duration.inSeconds / 15)
                              .ceil()
                              .clamp(1, 10000),
                          semanticFormatterCallback: (v) =>
                              l10n.formatPlaybackSpokenDuration(
                                Duration(milliseconds: v.round()),
                              ),
                          onChanged: canControl
                              ? (v) => _adjust(v, volume: false)
                              : null,
                        ),
                      ),
                    ],
                    if (!_live) ...[
                      Text(l10n.mediaPlaybackSpeed),
                      _speedSlider(
                        l10n,
                        canControl && status.supportsPlaybackRate,
                      ),
                    ],
                    if (_hasVolume) ...[
                    Text(l10n.adjustVolume),
                    Semantics(
                      label: l10n.adjustVolume,
                      child: Slider(
                        key: const ValueKey('cast_volume'),
                        value: (_volumeTarget ?? status?.volume ?? 1).clamp(
                          0,
                          1,
                        ),
                        divisions: 20,
                        semanticFormatterCallback: (v) =>
                            '${(v * 100).round()}%',
                        onChanged: canControl
                            ? (v) => _adjust(v, volume: true)
                            : null,
                      ),
                    ),
                    ],
                    OutlinedButton(
                      onPressed: _leaving ? null : () => _leave(false),
                      child: Text(l10n.castStop),
                    ),
                  ],
                ],
              ),
      ),
    );
  }
}
