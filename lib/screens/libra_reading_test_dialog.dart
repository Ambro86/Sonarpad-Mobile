import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../l10n/app_localizations.dart';
import '../services/audio_player_service.dart';
import '../tts/edge_tts_bridge.dart';
import '../tts/libra_native.dart';
import '../tts/libra_model.dart';
import '../tts/libra_metal_reading.dart';
import '../tts/libra_reading.dart';
import '../tts/libra_reading_probe.dart';
import '../utils/app_logger.dart';

class LibraReadingTestDialog extends StatefulWidget {
  const LibraReadingTestDialog({super.key});
  @override
  State<LibraReadingTestDialog> createState() => _LibraReadingTestDialogState();
}

class _LibraReadingTestDialogState extends State<LibraReadingTestDialog> {
  final _tts = EdgeTtsBridge();
  AudioPlayerService? _audio;
  Future<void>? _stopping;
  bool _active = false, _started = false;
  int _pass = 0;
  String? _result;

  bool _gpuTested = false, _gpuEnabled = false, _savingGpu = false;

  @override
  void initState() {
    super.initState();
    if (defaultTargetPlatform == TargetPlatform.iOS) _loadGpuChoice();
  }

  Future<void> _loadGpuChoice() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() {
      _gpuTested = prefs.getBool(LibraMetalReading.testedKey) ?? false;
      _gpuEnabled = prefs.getBool(LibraMetalReading.enabledKey) ?? false;
    });
  }

  Future<void> _setGpu(bool enabled) async {
    setState(() => _savingGpu = true);
    try {
      final prefs = await SharedPreferences.getInstance();
      if (!await prefs.setBool(LibraMetalReading.enabledKey, enabled)) {
        throw StateError('Could not save Libra reading preference');
      }
      if (mounted) setState(() => _gpuEnabled = enabled);
    } catch (e) {
      await AppLogger.log('[Libra] saving Metal preference failed: $e');
      if (mounted) {
        setState(
          () => _result = AppLocalizations.of(context).technicalErrorGeneric,
        );
      }
    } finally {
      if (mounted) setState(() => _savingGpu = false);
    }
  }

  Future<void> _compareGpu() async {
    if (_started) return;
    final l10n = AppLocalizations.of(context);
    setState(() {
      _started = true;
      _active = true;
    });
    try {
      if (!await LibraModel.ready() &&
          !(await LibraModel.requestInstallation?.call() ?? false)) {
        if (mounted && _active) setState(() => _started = false);
        return;
      }
      if (!mounted || !_active) return;
      if (!await LibraWorker.unloadForReadingTest()) {
        if (mounted && _active) setState(() => _result = l10n.libraModelBusy);
        return;
      }
      final directory = await LibraModel.directory();
      if (!mounted || !_active) return;
      final metrics = await LibraMetalReading.channel
          .invokeMapMethod<String, dynamic>(
            'compare',
            '${directory.path}/predictor.weights',
          );
      final cpu = (metrics!['cpuMs'] as num).toStringAsFixed(3);
      final gpu = (metrics['gpuMs'] as num).toStringAsFixed(3);
      await AppLogger.log(
        '[Libra] Predictor FFN FP32 Accelerate/Metal: $metrics',
      );
      if (mounted && _active) {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setBool(LibraMetalReading.testedKey, true);
        if (!mounted || !_active) return;
        _gpuTested = true;
        setState(
          () => _result = '${l10n.libraGpuProbe}\nCPU $cpu ms\nGPU $gpu ms',
        );
      }
    } catch (error) {
      await AppLogger.log('[Libra] Metal comparison failed: $error');
      if (mounted && _active) {
        setState(() => _result = l10n.technicalErrorGeneric);
      }
    } finally {
      _active = false;
    }
  }

  Future<void> _start() async {
    if (_started) return;
    final l10n = AppLocalizations.of(context);
    setState(() {
      _started = true;
      _active = true;
    });
    try {
      if (!await LibraWorker.unloadForReadingTest()) {
        if (mounted) setState(() => _result = l10n.libraModelBusy);
        return;
      }
      if (!mounted || !_active) return;
      final audio = _audio = AudioPlayerService();
      for (final pass in ['cold', 'warm']) {
        if (!mounted || !_active) return;
        setState(() => _pass++);
        final probe = LibraReadingProbe(audio);
        var completed = false;
        try {
          await playLibraReading(
            sentences: libraTestArticle.indexed,
            tts: _tts,
            audio: audio,
            voice: 'libra:Nina',
            title: l10n.libraReadingTest,
            probe: probe,
            playlist: true,
            active: () => mounted && _active,
            paused: () => false,
          );
          completed = mounted && _active;
        } finally {
          await probe.finish(pass, completed: completed);
        }
      }
      if (mounted && _active) setState(() => _result = l10n.libraCpuTestDone);
    } catch (error, stack) {
      if (mounted && _active) {
        await AppLogger.log('[Libra] readingTest failed: $error\n$stack');
        if (mounted) setState(() => _result = l10n.technicalErrorGeneric);
      }
    } finally {
      _active = false;
      final audio = _audio;
      _audio = null;
      try {
        await _stopping;
      } finally {
        if (audio != null) await audio.stopAndDispose();
      }
    }
  }

  void _stop() {
    if (!_active) return;
    _active = false;
    _tts.cancel();
    final audio = _audio;
    if (audio != null) _stopping = audio.stop();
  }

  @override
  void dispose() {
    _stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AlertDialog(
      title: Text(l10n.libraReadingTest),
      scrollable: true,
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Semantics(
            liveRegion: _result != null,
            child: Text(
              _result ??
                  (_started
                      ? (_pass == 0
                            ? l10n.loading
                            : '${l10n.settingsTestingVoice} $_pass / 2')
                      : l10n.libraReadingTestInfo),
            ),
          ),
          if (_gpuTested && defaultTargetPlatform == TargetPlatform.iOS)
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(l10n.libraUseGpuReading),
              value: _gpuEnabled,
              onChanged: _savingGpu || (_started && _result == null)
                  ? null
                  : _setGpu,
            ),
        ],
      ),
      actions: [
        if (!_started) TextButton(onPressed: _start, child: Text(l10n.ok)),
        if (!_started && defaultTargetPlatform == TargetPlatform.iOS)
          TextButton(onPressed: _compareGpu, child: Text(l10n.libraGpuProbe)),
        TextButton(
          onPressed: () {
            _stop();
            Navigator.pop(context);
          },
          child: Text(
            _result != null
                ? l10n.ok
                : _started
                ? l10n.stop
                : l10n.cancel,
          ),
        ),
      ],
    );
  }
}
