import 'dart:async';

import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../services/audio_player_service.dart';
import '../tts/edge_tts_bridge.dart';
import '../tts/libra_native.dart';
import '../tts/libra_reading.dart';
import '../tts/libra_reading_probe.dart';
import '../utils/app_logger.dart';
import '../utils/status_message.dart';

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

  void _showResult(String message) {
    setState(() => _result = message);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && ModalRoute.of(context)?.isCurrent == true) {
        announceStatusMessage(context, message);
      }
    });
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
        if (mounted) _showResult(l10n.libraModelBusy);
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
      if (mounted && _active) _showResult(l10n.libraCpuTestDone);
    } catch (error, stack) {
      if (mounted && _active) {
        await AppLogger.log('[Libra] readingTest failed: $error\n$stack');
        if (mounted) _showResult(l10n.technicalErrorGeneric);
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
      content: Text(
        _result ??
            (_started
                ? (_pass == 0
                      ? l10n.loading
                      : '${l10n.settingsTestingVoice} $_pass / 2')
                : l10n.libraReadingTestInfo),
      ),
      actions: [
        if (!_started) TextButton(onPressed: _start, child: Text(l10n.ok)),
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
