import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:just_audio/just_audio.dart';
import 'package:just_audio_background/just_audio_background.dart';

import '../l10n/app_localizations.dart';
import '../l10n/localized_dynamic_labels.dart';
import '../services/app_settings_service.dart';
import '../services/audiobook_export_service.dart';
import '../services/audiobook_voice.dart';
import '../tts/edge_tts_bridge.dart';
import '../tts/gemini_tts_bridge.dart';
import '../tts/libra_model.dart';
import '../utils/app_logger.dart';
import '../utils/edge_language_label.dart';
import '../utils/status_message.dart';
import 'gemini_tts_key_navigation.dart';
import 'libra_download_dialog.dart';

class AudiobookVoiceDialog extends StatefulWidget {
  const AudiobookVoiceDialog({super.key});
  @override
  State<AudiobookVoiceDialog> createState() => _AudiobookVoiceDialogState();
}

class _AudiobookVoiceDialogState extends State<AudiobookVoiceDialog> {
  final _settings = AppSettingsService();
  final _bridge = EdgeTtsBridge();
  final _system = FlutterTts();
  AudioPlayer? _player;
  List<TtsVoiceOption> _edge = [];
  final _systemVoices = <String, Set<String>>{};
  bool _ready = false, _busy = false, _testing = false, _failed = false;
  late String _engine, _language, _voice;
  late double _pitch, _volume;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final saved = await AudiobookVoice.load(_settings);
      _edge = await AppSettingsService.loadEdgeVoices();
      try {
        final voices = await _system.getVoices;
        if (voices is List) {
          for (final item in voices) {
            if (item case {
              'locale': String locale,
              'name': String name,
            } when locale.isNotEmpty && name.isNotEmpty) {
              (_systemVoices[locale] ??= {}).add(name);
            }
          }
        }
      } catch (e) {
        await AppLogger.log('Audiobook system voice list unavailable: $e');
      }
      if (!mounted) return;
      _apply(saved);
      _pitch = saved.pitch;
      _volume = saved.volume;
      setState(() => _ready = true);
    } catch (e) {
      await AppLogger.log('Audiobook voice settings unavailable: $e');
      if (mounted) setState(() => _failed = true);
    }
  }

  void _apply(AudiobookVoice selected) {
    _engine = selected.engine;
    _language = selected.language;
    _voice = selected.voice;
    if (_engine == 'edge') {
      final savedVoice = _edge.where((v) => v.voice == _voice).firstOrNull;
      if (savedVoice != null) _language = savedVoice.languageCode;
    }
    if (_engine == 'system' && _systemVoices.isEmpty && _voice.isNotEmpty) {
      _systemVoices[_language] = {_voice};
    }
    final languages = _languages(AppLocalizations.of(context));
    if (!languages.containsKey(_language)) _language = languages.keys.first;
    _validateVoice();
  }

  Map<String, String> _languages(AppLocalizations l) => switch (_engine) {
    'edge' => {
      for (final item in AppSettingsService.languagesForVoices(_edge))
        item.code: localizedEdgeLanguageLabel(item, l),
    },
    'system' => {
      for (final lang in {_language, ..._systemVoices.keys}) lang: lang,
    },
    'gemini' => {
      '': l.translationDetectLanguage,
      for (final lang in GeminiTtsBridge.languageInstructions.keys)
        lang: l.languageLabel(lang),
    },
    _ => {
      for (final lang in LibraModel.languages)
        lang: switch (lang) {
          'ja' => '日本語',
          'ko' => '한국어',
          'pa' => 'ਪੰਜਾਬੀ',
          'ar' => 'العربية',
          'id' => 'Bahasa Indonesia',
          'bn' => 'বাংলা',
          'ur' => 'اردو',
          _ => l.languageLabel(lang),
        },
    },
  };

  Map<String, String> _voices(AppLocalizations l) => switch (_engine) {
    'edge' => {
      for (final item in AppSettingsService.voicesForLanguageFrom(
        _edge,
        _language,
      ))
        item.voice: item.label,
    },
    'libra' => {for (final name in LibraModel.voices) 'libra:$name': name},
    'gemini' => {for (final name in GeminiTtsBridge.voices) name: name},
    _ => {
      '': l.settingsDefaultVoice,
      for (final name in _systemVoices[_language] ?? <String>{}) name: name,
    },
  };

  void _validateVoice() {
    final voices = _voices(AppLocalizations.of(context));
    if (!voices.containsKey(_voice)) _voice = voices.keys.first;
  }

  Future<bool> _available(String engine) => switch (engine) {
    'libra' => ensureLibraVoices(context),
    'gemini' => ensureGeminiTtsKey(context),
    _ => Future.value(true),
  };

  Future<void> _changeEngine(String engine) async {
    if (_busy || engine == _engine) return;
    setState(() => _busy = true);
    try {
      // The adjustable selector passes through Gemini on the way to Libra.
      // Ask for a Gemini key only when the chosen voice is actually used.
      if (engine == 'libra' && !await _available(engine)) return;
      if (!mounted) return;
      final defaults = await AudiobookVoice.defaults(_settings, engine);
      if (mounted) setState(() => _apply(defaults));
    } catch (e) {
      await _error(e);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  AudiobookVoice get _selection => AudiobookVoice(
    engine: _engine,
    language: _language,
    voice: _voice,
    pitch: _pitch,
    volume: _volume,
  );

  Future<void> _error(Object error) async {
    await AppLogger.log('Audiobook voice selection failed: $error');
    if (mounted) {
      showStatusMessage(
        context,
        AppLocalizations.of(context).technicalErrorGeneric,
      );
    }
  }

  Future<void> _submit({required bool preview}) async {
    if (_busy) return;
    final selection = _selection;
    final l10n = AppLocalizations.of(context);
    final sample = l10n.settingsVoiceTestText;
    setState(() {
      _busy = true;
      _testing = preview;
    });
    File? file;
    try {
      if (!await _available(selection.engine) || !mounted) return;
      if (!preview) {
        await selection.save();
        if (mounted && ModalRoute.of(context)?.isCurrent == true) {
          Navigator.pop(context, selection);
        }
        return;
      }
      file = await AudiobookExportService(
        edgeTts: _bridge,
        flutterTts: _system,
      ).preview(selection, sample);
      if (!mounted) return;
      final player = _player ??= AudioPlayer();
      await player.setVolume(selection.volume);
      if (!mounted) return;
      await player.setFilePath(
        file.path,
        tag: MediaItem(id: file.path, title: l10n.settingsTestVoice),
      );
      if (mounted) {
        await player.play();
        if (mounted && player.processingState == ProcessingState.completed) {
          await AppLogger.log(
            'Audiobook voice preview completed engine=${selection.engine}',
          );
        }
      }
    } catch (e) {
      if (mounted) await _error(e);
    } finally {
      if (mounted) {
        setState(() {
          _busy = false;
          _testing = false;
        });
      }
      if (file != null && await file.exists()) await file.delete();
    }
  }

  @override
  void dispose() {
    _bridge.cancel();
    if (_testing && _engine == 'system') {
      unawaited(_system.stop().then<void>((_) {}));
    }
    unawaited(_player?.dispose());
    super.dispose();
  }

  Widget _picker<T>(
    String label,
    T value,
    Map<T, String> values,
    ValueChanged<T> change,
  ) {
    final keys = values.keys.toList();
    final index = keys.indexOf(value);
    final enabled = !_busy && keys.length > 1;
    return Semantics(
      container: true,
      slider: true,
      enabled: enabled,
      label: label,
      value: values[value],
      increasedValue: index + 1 < keys.length ? values[keys[index + 1]] : null,
      decreasedValue: index > 0 ? values[keys[index - 1]] : null,
      onIncrease: enabled && index + 1 < keys.length
          ? () => change(keys[index + 1])
          : null,
      onDecrease: enabled && index > 0 ? () => change(keys[index - 1]) : null,
      child: ExcludeSemantics(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(label),
            Text(values[value]!),
            Slider(
              value: index.toDouble(),
              max: (keys.length - 1).toDouble(),
              divisions: keys.length > 1 ? keys.length - 1 : null,
              onChanged: enabled ? (v) => change(keys[v.round()]) : null,
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return AlertDialog(
      scrollable: true,
      title: Text(l.audiobookExportProgressTitle),
      content: !_ready
          ? Text(_failed ? l.technicalErrorGeneric : l.loading)
          : Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _picker(l.settingsReadingEngine, _engine, {
                  'edge': l.settingsEdgeTtsQuality,
                  'system': l.settingsSystemVoices,
                  'gemini': 'Gemini',
                  'libra': l.libraExportEngine,
                }, _changeEngine),
                _picker(
                  l.ttsVoiceLanguage,
                  _language,
                  _languages(l),
                  (v) => setState(() {
                    _language = v;
                    _validateVoice();
                  }),
                ),
                _picker(
                  l.ttsVoice,
                  _voice,
                  _voices(l),
                  (v) => setState(() => _voice = v),
                ),
                _picker(l.settingsVoicePitchLabel, _pitch, {
                  for (final v in {
                    for (var i = 5; i <= 20; i++) i / 10,
                    _pitch,
                  }.toList()..sort())
                    v: '${v.toStringAsFixed(1)}×',
                }, (v) => setState(() => _pitch = v)),
                _picker(l.adjustVolume, _volume, {
                  for (final v in {
                    for (var i = 0; i <= 10; i++) i / 10,
                    _volume,
                  }.toList()..sort())
                    v: '${(100 * v).round()}%',
                }, (v) => setState(() => _volume = v)),
                TextButton(
                  onPressed: _busy ? null : () => _submit(preview: true),
                  child: Text(
                    _testing ? l.settingsTestingVoice : l.settingsTestVoice,
                  ),
                ),
              ],
            ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l.cancel),
        ),
        TextButton(
          onPressed: !_ready || _busy ? null : () => _submit(preview: false),
          child: Text(l.ok),
        ),
      ],
    );
  }
}
