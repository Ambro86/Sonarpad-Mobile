import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import 'app_settings_service.dart';
import 'collection_storage.dart';

enum AudiobookPartAnnouncement {
  none,
  title,
  titlePartNumber,
  fileName,
  fileNamePartNumber,
}

/// The confirmed export choice is shared by MP3 and M4B.
class AudiobookVoice {
  const AudiobookVoice({
    required this.engine,
    required this.language,
    required this.voice,
    required this.pitch,
    required this.volume,
    this.parts = 0,
    this.announcement = AudiobookPartAnnouncement.none,
  });

  final String engine, language, voice;
  final double pitch, volume;
  // Zero keeps the original unnumbered file name.
  final int parts;
  final AudiobookPartAnnouncement announcement;
  static const partCounts = [0, 1, 2, 4, 8];
  static const _key = 'sonarpad_audiobook_voice_v1';
  static const engines = ['edge', 'system', 'gemini'];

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

  static AudiobookVoice? fromJson(Object? decoded) {
    if (decoded case {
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
        announcement:
            AudiobookPartAnnouncement.values
                .where((mode) => mode.name == decoded['announcement'])
                .firstOrNull ??
            AudiobookPartAnnouncement.none,
        parts: switch (decoded['parts']) {
          int value when partCounts.contains(value) => value,
          _ => 0,
        },
      );
    }
    return null;
  }

  Map<String, dynamic> toJson() => {
    'engine': engine,
    'language': language,
    'voice': voice,
    'pitch': pitch,
    'volume': volume,
    'parts': parts,
    'announcement': announcement.name,
  };

  static Future<AudiobookVoice> load(AppSettingsService settings) async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString(_key);
    if (saved != null) {
      try {
        final decoded = jsonDecode(saved);
        final choice = fromJson(decoded);
        if (choice != null) return choice;
      } on FormatException {
        /* Use the existing reading preference on first export. */
      }
    }
    return defaults(settings, await settings.loadTtsEngine());
  }

  Future<void> save() => CollectionStorage.run(() async {
    final prefs = await SharedPreferences.getInstance();
    if (!await prefs.setString(_key, jsonEncode(toJson()))) {
      throw StateError('audiobook_voice_save_failed');
    }
  });
}
