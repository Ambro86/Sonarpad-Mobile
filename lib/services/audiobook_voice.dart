import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import 'app_settings_service.dart';
import 'collection_storage.dart';

/// The confirmed export choice is shared by MP3 and M4B.
class AudiobookVoice {
  const AudiobookVoice({
    required this.engine,
    required this.language,
    required this.voice,
    required this.pitch,
    required this.volume,
  });

  final String engine, language, voice;
  final double pitch, volume;
  static const _key = 'sonarpad_audiobook_voice_v1';
  static const engines = ['edge', 'system', 'gemini', 'libra'];

  static Future<AudiobookVoice> defaults(
    AppSettingsService settings,
    String engine,
  ) async {
    final (language, voice) = switch (engine) {
      'system' => (
        await settings.loadSystemTtsLanguage(),
        await settings.loadSystemTtsVoice() ?? '',
      ),
      'gemini' => (
        await settings.loadGeminiTtsLanguage(),
        await settings.loadGeminiTtsVoice(),
      ),
      'libra' => (
        await settings.loadLibraLanguage(),
        'libra:${await settings.loadLibraVoice()}',
      ),
      _ => (
        await settings.loadTtsLanguage(),
        await settings.loadEdgeTtsVoice(),
      ),
    };
    return AudiobookVoice(
      engine: engine,
      language: language,
      voice: voice,
      pitch: await settings.loadTtsPitch(),
      volume: 1,
    );
  }

  static Future<AudiobookVoice> load(AppSettingsService settings) async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString(_key);
    if (saved != null) {
      try {
        if (jsonDecode(saved) case {
          'engine': String engine,
          'language': String language,
          'voice': String voice,
          'pitch': num pitch,
          'volume': num volume,
        } when engines.contains(engine)) {
          return AudiobookVoice(
            engine: engine,
            language: language,
            voice: voice,
            pitch: pitch.clamp(0.5, 2).toDouble(),
            volume: volume.clamp(0, 1).toDouble(),
          );
        }
      } on FormatException {
        /* Use the existing reading preference on first export. */
      }
    }
    return defaults(settings, await settings.loadTtsEngine());
  }

  Future<void> save() => CollectionStorage.run(() async {
    final prefs = await SharedPreferences.getInstance();
    if (!await prefs.setString(
      _key,
      jsonEncode({
        'engine': engine,
        'language': language,
        'voice': voice,
        'pitch': pitch,
        'volume': volume,
      }),
    )) {
      throw StateError('Could not save audiobook voice');
    }
  });
}
