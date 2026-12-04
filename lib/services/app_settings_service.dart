import 'dart:async';
import 'dart:io';
import 'dart:math' as math;
import '../tts/libra_native.dart' show LibraCpuTest;
import '../tts/gemini_tts_bridge.dart';
import '../tts/libra_model.dart';
import 'podcast_bookmarks_service.dart';
import 'collection_storage.dart';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/media_playback_speed.dart';

class TtsVoiceLanguage {
  final String code;
  final String label;

  const TtsVoiceLanguage(this.code, this.label);
}

class TtsVoiceOption {
  final String languageCode;
  final String voice;
  final String label;
  final String? languageLabel;

  const TtsVoiceOption({
    required this.languageCode,
    required this.voice,
    required this.label,
    this.languageLabel,
  });
}

enum SonarpadThemeMode {
  system('system'),
  light('light'),
  dark('dark');

  const SonarpadThemeMode(this.value);

  final String value;
}


enum WeatherTemperatureUnit {
  celsius('celsius'),
  fahrenheit('fahrenheit');

  const WeatherTemperatureUnit(this.value);

  final String value;
}

class AppSettingsService {
  static const _supportedAppLanguages = {'it', 'en', 'es', 'fr', 'pt', 'pt_BR', 'pl', 'cs', 'de', 'nl', 'zh_CN', 'uk', 'ro', 'tr'};
  static const _ttsLanguageKey = 'sonarpad_tts_language';
  static const _ttsVoiceKey = 'sonarpad_tts_voice';
  static const _tvSecretCodeKey = 'tvSecretCode';
  static const _bdciechiUsernameKey = 'bdciechiUsername';
  static const _bdciechiPasswordKey = 'bdciechiPassword';
  static const _weatherCityKey = 'sonarpad_weather_city';
  static const _weatherTemperatureUnitKey = 'sonarpad_weather_temperature_unit';
  static const _newsLocalCityKey = 'sonarpad_news_local_city';
  static const _themeModeKey = 'sonarpad_theme_mode';
  static const _radioLanguageKey = 'sonarpad_radio_language';
  static const _radioCountryKey = 'sonarpad_radio_country';
  static const _radioGenreKey = 'sonarpad_radio_genre';
  static const _includeEpubFootnotesInTextKey =
      'sonarpad_include_epub_footnotes_in_text';
  static const _multipleDocumentBookmarksKey =
      'sonarpad_multiple_document_bookmarks';
  static const _documentSliderStepPercentKey =
      'sonarpad_document_slider_step_percent';
  static const _documentReadingSleepTimerMinutesKey =
      'sonarpad_document_reading_sleep_timer_minutes';
  static const _developerModeKey = 'sonarpad_developer_mode';
  static const _iosFlutterAccessibleRendererKey =
      'sonarpad_ios_flutter_accessible_renderer';
  static const _sonarTubePlayerActionsKey =
      'sonarpad_sonartube_player_actions';
  static const _sonarTubeAutoplayKey = 'sonarpad_sonartube_autoplay';
  static const _sonarTubeChannelSortKey = 'sonarpad_sonartube_channel_sort';
  static const _preferRaiAudioDescriptionKey =
      'sonarpad_prefer_rai_audio_description';

  static const sonarTubePlayerActionPrevious = 'previous';
  static const sonarTubePlayerActionNext = 'next';
  static const sonarTubePlayerActionShare = 'share';
  static const sonarTubePlayerActionFavorite = 'favorite';
  static const sonarTubePlayerActionChannel = 'channel';
  static const sonarTubePlayerActionComments = 'comments';
  static const sonarTubePlayerActionTranscript = 'transcript';
  static const sonarTubePlayerActionDescription = 'description';

  static const sonarTubePlayerActionIds = <String>{
    sonarTubePlayerActionPrevious,
    sonarTubePlayerActionNext,
    sonarTubePlayerActionShare,
    sonarTubePlayerActionFavorite,
    sonarTubePlayerActionChannel,
    sonarTubePlayerActionComments,
    sonarTubePlayerActionTranscript,
    sonarTubePlayerActionDescription,
  };

  static const defaultSonarTubePlayerActions = <String>{
    sonarTubePlayerActionPrevious,
    sonarTubePlayerActionNext,
  };

  static const documentSliderStepPercentOptions = <int>[
    1, 2, 3, 4, 5, 6, 7, 8, 9, 10,
    11, 12, 13, 14, 15, 16, 17, 18, 19, 20,
    21, 22, 23, 24, 25, 26, 27, 28, 29, 30,
  ];
  static const defaultDocumentSliderStepPercent = 10;
  static const documentReadingSleepTimerMinutesOptions = <int>[
    0,
    10,
    20,
    30,
    40,
    50,
    60,
    70,
    80,
    90,
    100,
    110,
    120,
  ];
  static const defaultDocumentReadingSleepTimerMinutes = 0;

  static const ttsLanguages = [
    TtsVoiceLanguage('it', 'Italiano'),
    TtsVoiceLanguage('en', 'English'),
    TtsVoiceLanguage('es', 'Spagnolo'),
    TtsVoiceLanguage('fr', 'Francese'),
    TtsVoiceLanguage('pt', 'Portoghese'),
    TtsVoiceLanguage('pl', 'Polski'),
    TtsVoiceLanguage('cs', 'Čeština'),
    TtsVoiceLanguage('de', 'Deutsch'),
    TtsVoiceLanguage('nl', 'Nederlands'),
    TtsVoiceLanguage('ro', 'Română'),
    TtsVoiceLanguage('tr', 'tr'),
    TtsVoiceLanguage('zh-CN', '简体中文'),
  ];

  static const ttsVoices = [
    TtsVoiceOption(
      languageCode: 'it',
      voice: 'it-IT-IsabellaNeural',
      label: 'Isabella',
    ),
    TtsVoiceOption(
      languageCode: 'it',
      voice: 'it-IT-ElsaNeural',
      label: 'Elsa',
    ),
    TtsVoiceOption(
      languageCode: 'it',
      voice: 'it-IT-DiegoNeural',
      label: 'Diego',
    ),
    TtsVoiceOption(
      languageCode: 'en',
      voice: 'en-US-JennyNeural',
      label: 'Jenny',
    ),
    TtsVoiceOption(
      languageCode: 'en',
      voice: 'en-US-GuyNeural',
      label: 'Guy',
    ),
    TtsVoiceOption(
      languageCode: 'en',
      voice: 'en-GB-SoniaNeural',
      label: 'Sonia',
    ),
    TtsVoiceOption(
      languageCode: 'es',
      voice: 'es-ES-ElviraNeural',
      label: 'Elvira',
    ),
    TtsVoiceOption(
      languageCode: 'es',
      voice: 'es-ES-AlvaroNeural',
      label: 'Alvaro',
    ),
    TtsVoiceOption(
      languageCode: 'fr',
      voice: 'fr-FR-DeniseNeural',
      label: 'Denise',
    ),
    TtsVoiceOption(
      languageCode: 'fr',
      voice: 'fr-FR-HenriNeural',
      label: 'Henri',
    ),
    TtsVoiceOption(
      languageCode: 'pt',
      voice: 'pt-PT-RaquelNeural',
      label: 'Raquel',
    ),
    TtsVoiceOption(
      languageCode: 'pt',
      voice: 'pt-BR-FranciscaNeural',
      label: 'Francisca',
    ),
    TtsVoiceOption(
      languageCode: 'pl',
      voice: 'pl-PL-ZofiaNeural',
      label: 'Zofia',
    ),
    TtsVoiceOption(
      languageCode: 'pl',
      voice: 'pl-PL-MarekNeural',
      label: 'Marek',
    ),
    TtsVoiceOption(
      languageCode: 'cs',
      voice: 'cs-CZ-VlastaNeural',
      label: 'Vlasta',
    ),
    TtsVoiceOption(
      languageCode: 'cs',
      voice: 'cs-CZ-AntoninNeural',
      label: 'Antonín',
    ),
    TtsVoiceOption(
      languageCode: 'de',
      voice: 'de-DE-KatjaNeural',
      label: 'Katja',
    ),
    TtsVoiceOption(
      languageCode: 'de',
      voice: 'de-DE-ConradNeural',
      label: 'Conrad',
    ),
    TtsVoiceOption(
      languageCode: 'nl',
      voice: 'nl-NL-ColetteNeural',
      label: 'Colette',
    ),
    TtsVoiceOption(
      languageCode: 'nl',
      voice: 'nl-NL-MaartenNeural',
      label: 'Maarten',
    ),
    TtsVoiceOption(
      languageCode: 'tr',
      voice: 'tr-TR-EmelNeural',
      label: 'Emel',
    ),
    TtsVoiceOption(
      languageCode: 'tr',
      voice: 'tr-TR-AhmetNeural',
      label: 'Ahmet',
    ),
    TtsVoiceOption(
      languageCode: 'ro',
      voice: 'ro-RO-AlinaNeural',
      label: 'Alina',
    ),
    TtsVoiceOption(
      languageCode: 'ro',
      voice: 'ro-RO-EmilNeural',
      label: 'Emil',
    ),
    TtsVoiceOption(
      languageCode: 'zh-CN',
      voice: 'zh-CN-XiaoxiaoNeural',
      label: 'Xiaoxiao',
    ),
    TtsVoiceOption(
      languageCode: 'zh-CN',
      voice: 'zh-CN-YunxiNeural',
      label: 'Yunxi',
    ),
  ];

  Future<String> loadAppLanguage() async {
    final prefs = await SharedPreferences.getInstance();
    final savedLanguage = prefs.getString('sonarpad_app_language');
    if (savedLanguage != null &&
        _supportedAppLanguages.contains(savedLanguage)) {
      return savedLanguage;
    }

    for (final locale in PlatformDispatcher.instance.locales) {
      final deviceLanguage = locale.languageCode;
      if (deviceLanguage == 'pt' && locale.countryCode?.toUpperCase() == 'BR') {
        return 'pt_BR';
      }
      if (deviceLanguage == 'zh') {
        return 'zh_CN';
      }
      if (_supportedAppLanguages.contains(deviceLanguage)) {
        return deviceLanguage;
      }
    }
    return 'en';
  }

  Future<void> saveAppLanguage(String languageCode) => CollectionStorage.run(() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('sonarpad_app_language', languageCode);
  });

  Future<String?> loadPodcastCountry() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('sonarpad_podcast_country');
  }

  Future<void> savePodcastCountry(String country) => CollectionStorage.run(() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('sonarpad_podcast_country', country);
  });

  Future<int?> loadPodcastCategoryGenreId() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getInt('sonarpad_podcast_category_genre_id');
    return saved == null || saved <= 0 ? null : saved;
  }

  Future<void> savePodcastCategoryGenreId(int? genreId) => CollectionStorage.run(() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('sonarpad_podcast_category_genre_id', genreId ?? 0);
  });

  Future<String?> loadRadioLanguage() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_radioLanguageKey);
  }

  Future<void> saveRadioLanguage(String languageCode) => CollectionStorage.run(() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_radioLanguageKey, languageCode);
  });

  Future<String?> loadRadioCountry() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_radioCountryKey);
  }

  Future<void> saveRadioCountry(String countryCode) => CollectionStorage.run(() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_radioCountryKey, countryCode);
  });

  Future<String?> loadRadioGenre() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_radioGenreKey);
  }

  Future<void> saveRadioGenre(String genreValue) => CollectionStorage.run(() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_radioGenreKey, genreValue);
  });


  Future<bool> includeEpubFootnotesInText() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_includeEpubFootnotesInTextKey) ?? false;
  }

  Future<void> setIncludeEpubFootnotesInText(bool enabled) => CollectionStorage.run(() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_includeEpubFootnotesInTextKey, enabled);
  });

  Future<SonarpadThemeMode> loadThemeMode() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString(_themeModeKey);
    return SonarpadThemeMode.values.firstWhere(
      (mode) => mode.value == saved,
      orElse: () => SonarpadThemeMode.system,
    );
  }

  Future<void> saveThemeMode(SonarpadThemeMode mode) => CollectionStorage.run(() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_themeModeKey, mode.value);
  });

  Future<bool> isDeveloperModeEnabled() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_developerModeKey) ?? false;
  }

  Future<void> setDeveloperModeEnabled(bool enabled) => CollectionStorage.run(() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_developerModeKey, enabled);
  });

  Future<bool> useFlutterAccessibleRendererOnIos() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_iosFlutterAccessibleRendererKey) ?? false;
  }

  Future<void> setFlutterAccessibleRendererOnIos(bool enabled) => CollectionStorage.run(() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_iosFlutterAccessibleRendererKey, enabled);
  });


  Future<Set<String>> loadSonarTubePlayerActions() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getStringList(_sonarTubePlayerActionsKey);
    if (saved == null) {
      return Set<String>.from(defaultSonarTubePlayerActions);
    }
    return saved.where(sonarTubePlayerActionIds.contains).toSet();
  }

  Future<void> saveSonarTubePlayerActions(Set<String> actions) => CollectionStorage.run(() async {
    final prefs = await SharedPreferences.getInstance();
    final normalized = actions.where(sonarTubePlayerActionIds.contains).toList()
      ..sort();
    await prefs.setStringList(_sonarTubePlayerActionsKey, normalized);
  });

  Future<bool> isSonarTubeAutoplayEnabled() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_sonarTubeAutoplayKey) ?? false;
  }

  Future<void> setSonarTubeAutoplayEnabled(bool enabled) => CollectionStorage.run(() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_sonarTubeAutoplayKey, enabled);
  });

  Future<String?> loadSonarTubeChannelSort() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_sonarTubeChannelSortKey);
  }

  Future<void> saveSonarTubeChannelSort(String sortName) => CollectionStorage.run(() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_sonarTubeChannelSortKey, sortName);
  });

  Future<String> loadTtsLanguage() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString(_ttsLanguageKey);
    if (saved != null) return saved;
    return await loadAppLanguage() == 'tr' ? 'tr-TR' : 'it';
  }

  /// A content-language fallback applies only when neither Edge preference
  /// is stored. Explicit values, including an empty value, keep their priority.
  Future<String> loadGeminiTtsLanguage() async =>
      (await SharedPreferences.getInstance()).getString(GeminiTtsBridge.languagePreference) ?? '';

  Future<void> saveGeminiTtsLanguage(String language) => CollectionStorage.run(() async {
    await (await SharedPreferences.getInstance()).setString(GeminiTtsBridge.languagePreference, language);
  });

  Future<String> loadGeminiTtsVoice() async =>
      (await SharedPreferences.getInstance()).getString('sonarpad_gemini_tts_voice') ?? 'Kore';

  Future<void> saveGeminiTtsVoice(String voice) => CollectionStorage.run(() async {
    await (await SharedPreferences.getInstance()).setString('sonarpad_gemini_tts_voice', voice);
  });

  Future<String> loadLibraVoice() async {
    final saved = (await SharedPreferences.getInstance()).getString('sonarpad_libra_voice');
    return LibraModel.voices.contains(saved) ? saved! : 'Nina';
  }

  Future<String> loadLibraLanguage() async {
    final saved = (await SharedPreferences.getInstance()).getString('sonarpad_libra_language');
    if (LibraModel.languages.contains(saved)) return saved!;
    final appLanguage = (await loadAppLanguage()).split('_').first;
    return LibraModel.languages.contains(appLanguage) ? appLanguage : 'en';
  }

  Future<int> loadLibraThreads() async {
    final processors = Platform.numberOfProcessors;
    final saved = (await SharedPreferences.getInstance()).getInt('sonarpad_libra_threads');
    return saved != null && LibraCpuTest.threadCounts(processors).contains(saved)
        ? saved : math.min(4, processors);
  }

  Future<void> saveLibraThreads(int threads) async {
    if (!LibraCpuTest.threadCounts(Platform.numberOfProcessors).contains(threads)) {
      throw ArgumentError.value(threads, 'threads');
    }
    if (!await (await SharedPreferences.getInstance()).setInt('sonarpad_libra_threads', threads)) {
      throw StateError('Could not save Libra thread count');
    }
  }

  Future<void> saveLibraSettings(String voice, String language) => CollectionStorage.run(() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('sonarpad_libra_voice', voice);
    await prefs.setString('sonarpad_libra_language', language);
  });

  Future<String> loadTtsVoice({String? fallbackLanguageCode}) async {
    final engine = await loadTtsEngine();
    if (engine == 'libra') return 'libra:${await loadLibraVoice()}';
    if (engine == 'gemini') return loadGeminiTtsVoice();
    return loadEdgeTtsVoice(fallbackLanguageCode: fallbackLanguageCode);
  }

  Future<String> loadEdgeTtsVoice({String? fallbackLanguageCode}) async {
    final prefs = await SharedPreferences.getInstance();
    if (fallbackLanguageCode != null &&
        !prefs.containsKey(_ttsVoiceKey) &&
        !prefs.containsKey(_ttsLanguageKey)) {
      return defaultVoiceForLanguage(fallbackLanguageCode);
    }
    final language = await loadTtsLanguage();
    return prefs.getString(_ttsVoiceKey) ?? defaultVoiceForLanguage(language);
  }

  Future<String> getTvSecretCode() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_tvSecretCodeKey) ?? '';
  }

  Future<void> setTvSecretCode(String value) => CollectionStorage.run(() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = await prefs.setString(_tvSecretCodeKey, value);
    // Read back the persistent store, not the optimistic preferences cache.
    await prefs.reload();
    if (!saved || prefs.getString(_tvSecretCodeKey) != value) {
      throw StateError('activation_storage_failed');
    }
  });

  Future<String> getBdCiechiUsername() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_bdciechiUsernameKey) ?? '';
  }

  Future<void> setBdCiechiUsername(String value) => CollectionStorage.run(() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_bdciechiUsernameKey, value);
  });

  Future<String> getBdCiechiPassword() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_bdciechiPasswordKey) ?? '';
  }

  Future<void> setBdCiechiPassword(String value) => CollectionStorage.run(() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_bdciechiPasswordKey, value);
  });

  Future<String> getWeatherCity() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_weatherCityKey) ?? '';
  }

  Future<void> setWeatherCity(String value) => CollectionStorage.run(() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_weatherCityKey, value);
  });

  Future<WeatherTemperatureUnit> loadWeatherTemperatureUnit() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString(_weatherTemperatureUnitKey);
    return WeatherTemperatureUnit.values.firstWhere(
      (unit) => unit.value == saved,
      orElse: () => WeatherTemperatureUnit.celsius,
    );
  }

  Future<void> saveWeatherTemperatureUnit(WeatherTemperatureUnit unit) => CollectionStorage.run(() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_weatherTemperatureUnitKey, unit.value);
  });

  static const _weatherRecentCitiesKey = 'sonarpad_weather_recent_cities';

  Future<List<String>> getWeatherRecentCities() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(_weatherRecentCitiesKey) ?? [];
  }

  Future<void> addWeatherRecentCity(String city) => CollectionStorage.run(() async {
    final prefs = await SharedPreferences.getInstance();
    var current = await getWeatherRecentCities();
    current.removeWhere((c) => c.toLowerCase() == city.toLowerCase());
    current.insert(0, city);
    if (current.length > 50) {
      current = current.take(50).toList();
    }
    await prefs.setStringList(_weatherRecentCitiesKey, current);
  });


  Future<void> removeWeatherRecentCity(String city) => CollectionStorage.run(() async {
    final prefs = await SharedPreferences.getInstance();
    final current = await getWeatherRecentCities();
    current.removeWhere((c) => c.toLowerCase() == city.toLowerCase());
    await prefs.setStringList(_weatherRecentCitiesKey, current);
  });

  Future<void> clearWeatherRecentCities() => CollectionStorage.run(() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_weatherRecentCitiesKey);
  });

  Future<String> getNewsLocalCity() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_newsLocalCityKey) ?? '';
  }

  Future<void> setNewsLocalCity(String value) => CollectionStorage.run(() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_newsLocalCityKey, value);
  });

  static const _ttsSpeedKey = 'sonarpad_tts_speed';
  static const _ttsPitchKey = 'sonarpad_tts_pitch';

  Future<double> loadTtsSpeed() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getDouble(_ttsSpeedKey) ?? 1.0;
  }

  Future<void> saveTtsSpeed(double value) => CollectionStorage.run(() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble(_ttsSpeedKey, value);
  });

  Future<double> loadTtsPitch() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getDouble(_ttsPitchKey) ?? 1.0;
  }

  Future<void> saveTtsPitch(double value) => CollectionStorage.run(() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble(_ttsPitchKey, value);
  });

  Future<void> saveTtsSettings({
    required String languageCode,
    required String voice,
  }) => CollectionStorage.run(() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_ttsLanguageKey, languageCode);
    await prefs.setString(_ttsVoiceKey, voice);
  });

  static const _ttsEngineKey = 'sonarpad_tts_engine';
  static const _systemTtsLanguageKey = 'sonarpad_system_tts_language';
  static const _systemTtsVoiceKey = 'sonarpad_system_tts_voice';

  Future<String> loadTtsEngine() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_ttsEngineKey) ?? 'edge';
  }

  Future<void> saveTtsEngine(String engine) => CollectionStorage.run(() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_ttsEngineKey, engine);
  });

  /// A content-language fallback must not replace either saved system TTS
  /// preference, including a voice saved without a language.
  Future<String> loadSystemTtsLanguage({String? fallbackLanguageCode}) async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString(_systemTtsLanguageKey);
    if (saved != null) return saved;
    if (fallbackLanguageCode != null &&
        !prefs.containsKey(_systemTtsLanguageKey) &&
        !prefs.containsKey(_systemTtsVoiceKey)) {
      return fallbackLanguageCode;
    }
    return await loadAppLanguage() == 'tr' ? 'tr-TR' : 'it-IT';
  }

  Future<void> saveSystemTtsLanguage(String language) => CollectionStorage.run(() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_systemTtsLanguageKey, language);
  });

  Future<String?> loadSystemTtsVoice() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_systemTtsVoiceKey);
  }

  Future<void> saveSystemTtsVoice(String? voice) => CollectionStorage.run(() async {
    final prefs = await SharedPreferences.getInstance();
    if (voice == null) {
      await prefs.remove(_systemTtsVoiceKey);
    } else {
      await prefs.setString(_systemTtsVoiceKey, voice);
    }
  });

  static Future<List<TtsVoiceOption>> loadEdgeVoices() async {
    try {
      final raw = await rootBundle.loadString('assets/data/edge_voices.json');
      final decoded = jsonDecode(raw);
      if (decoded is! List) {
        debugPrint('Catalogo voci Edge non valido: formato inatteso.');
        return ttsVoices;
      }

      final voices = <TtsVoiceOption>[];
      for (final item in decoded) {
        if (item is! Map) continue;
        final shortName = item['ShortName']?.toString() ?? '';
        final locale = item['Locale']?.toString() ?? '';
        final friendlyName = item['FriendlyName']?.toString() ?? '';
        if (shortName.isEmpty || locale.isEmpty) continue;

        voices.add(
          TtsVoiceOption(
            languageCode: locale,
            voice: shortName,
            label: _edgeVoiceLabel(shortName, locale),
            languageLabel: _edgeLanguageLabel(locale, friendlyName),
          ),
        );
      }
      if (voices.isEmpty) {
        debugPrint('Catalogo voci Edge vuoto: uso le voci predefinite.');
        return ttsVoices;
      }
      return voices;
    } catch (error) {
      debugPrint('Errore caricamento catalogo voci Edge: $error');
      return ttsVoices;
    }
  }

  static List<TtsVoiceLanguage> languagesForVoices(
    List<TtsVoiceOption> voices,
  ) {
    final languages = <TtsVoiceLanguage>[];
    final seen = <String>{};
    for (final voice in voices) {
      if (!seen.add(voice.languageCode)) continue;
      languages.add(
        TtsVoiceLanguage(
          voice.languageCode,
          voice.languageLabel ?? voice.languageCode,
        ),
      );
    }
    return languages;
  }

  static bool isMultilingualEdgeVoice(TtsVoiceOption voice) =>
      voice.voice.toLowerCase().contains('multilingual');

  static List<TtsVoiceOption> multilingualEdgeVoicesFrom(
    List<TtsVoiceOption> voices,
  ) =>
      voices.where((voice) => isMultilingualEdgeVoice(voice)).toList();

  static List<TtsVoiceOption> voicesForLanguage(String languageCode) =>
      voicesForLanguageFrom(ttsVoices, languageCode);

  static List<TtsVoiceOption> voicesForLanguageFrom(
    List<TtsVoiceOption> voices,
    String languageCode,
  ) {
    if (languageCode == 'tr_TR') languageCode = 'tr-TR';
    final exactMatches =
        voices.where((voice) => voice.languageCode == languageCode).toList();
    if (exactMatches.isNotEmpty) return exactMatches;

    final baseLanguage = languageCode.split('-').first;
    return voices
        .where((voice) => voice.languageCode.split('-').first == baseLanguage)
        .toList();
  }

  static String defaultVoiceForLanguage(String languageCode) =>
      defaultVoiceForLanguageFrom(ttsVoices, languageCode);

  static String defaultVoiceForLanguageFrom(
    List<TtsVoiceOption> voices,
    String languageCode,
  ) {
    final preferredVoice = _preferredEdgeVoice(languageCode);
    final availableVoices = voicesForLanguageFrom(voices, languageCode);
    if (availableVoices.any((voice) => voice.voice == preferredVoice)) {
      return preferredVoice;
    }
    return availableVoices.firstOrNull?.voice ?? 'it-IT-IsabellaNeural';
  }

  static String normalizedTtsLanguageCodeFor(
    List<TtsVoiceLanguage> languages,
    List<TtsVoiceOption> voices,
    String languageCode,
    String voice,
  ) {
    if (languageCode == 'tr_TR') languageCode = 'tr-TR';
    if (languages.any((language) => language.code == languageCode)) {
      return languageCode;
    }

    final voiceLanguage = voices
        .where((option) => option.voice == voice)
        .firstOrNull
        ?.languageCode;
    if (voiceLanguage != null) return voiceLanguage;

    final baseLanguage = languageCode.split('-').first;
    return languages
            .where(
              (language) => language.code.split('-').first == baseLanguage,
            )
            .firstOrNull
            ?.code ??
        'it-IT';
  }

  static String _preferredEdgeVoice(String languageCode) {
    return switch (languageCode) {
      'it' || 'it-IT' => 'it-IT-IsabellaNeural',
      'en' || 'en-US' => 'en-US-JennyNeural',
      'es' || 'es-ES' => 'es-ES-ElviraNeural',
      'fr' || 'fr-FR' => 'fr-FR-DeniseNeural',
      'pt' || 'pt-PT' => 'pt-PT-RaquelNeural',
      'pt-BR' => 'pt-BR-FranciscaNeural',
      'pl' || 'pl-PL' => 'pl-PL-ZofiaNeural',
      'cs' || 'cs-CZ' => 'cs-CZ-VlastaNeural',
      'de' || 'de-DE' => 'de-DE-KatjaNeural',
      'nl' || 'nl-NL' => 'nl-NL-ColetteNeural',
      'zh' || 'zh-CN' || 'zh_CN' => 'zh-CN-XiaoxiaoNeural',
      'uk' || 'uk-UA' => 'uk-UA-PolinaNeural',
      'ro' || 'ro-RO' => 'ro-RO-AlinaNeural',
      'tr' || 'tr-TR' || 'tr_TR' => 'tr-TR-EmelNeural',
      _ => '',
    };
  }

  static String _edgeVoiceLabel(String shortName, String locale) {
    var name = shortName;
    final localePrefix = '$locale-';
    if (name.startsWith(localePrefix)) {
      name = name.substring(localePrefix.length);
    }
    if (name.endsWith('Neural')) {
      name = name.substring(0, name.length - 'Neural'.length);
    }
    name = name.replaceAll('Multilingual', ' Multilingual');
    return name.trim();
  }

  static String _edgeLanguageLabel(String locale, String friendlyName) {
    final labelFromLocale = _edgeLocaleDisplayName(locale);
    if (labelFromLocale != null) return labelFromLocale;

    final separatorIndex = friendlyName.lastIndexOf(' - ');
    if (separatorIndex == -1) return locale;

    final label = friendlyName.substring(separatorIndex + 3).trim();
    return label.isEmpty ? locale : label;
  }

  static String? _edgeLocaleDisplayName(String locale) {
    return switch (locale) {
      'es-ES' => 'Spanish (Spain)',
      'es-AR' => 'Spanish (Argentina)',
      'es-BO' => 'Spanish (Bolivia)',
      'es-CL' => 'Spanish (Chile)',
      'es-CO' => 'Spanish (Colombia)',
      'es-CR' => 'Spanish (Costa Rica)',
      'es-CU' => 'Spanish (Cuba)',
      'es-DO' => 'Spanish (Dominican Republic)',
      'es-EC' => 'Spanish (Ecuador)',
      'es-SV' => 'Spanish (El Salvador)',
      'es-GQ' => 'Spanish (Equatorial Guinea)',
      'es-GT' => 'Spanish (Guatemala)',
      'es-HN' => 'Spanish (Honduras)',
      'es-MX' => 'Spanish (Mexico)',
      'es-NI' => 'Spanish (Nicaragua)',
      'es-PA' => 'Spanish (Panama)',
      'es-PY' => 'Spanish (Paraguay)',
      'es-PE' => 'Spanish (Peru)',
      'es-PR' => 'Spanish (Puerto Rico)',
      'es-US' => 'Spanish (United States)',
      'es-UY' => 'Spanish (Uruguay)',
      'es-VE' => 'Spanish (Venezuela)',
      _ => null,
    };
  }

  // --- Segnalibro Automatico Media ---

  static const _autoBookmarkKey = 'sonarpad_auto_bookmark';

  Future<bool> isAutoBookmarkEnabled() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_autoBookmarkKey) ?? true;
  }

  Future<void> setAutoBookmarkEnabled(bool value) => CollectionStorage.run(() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_autoBookmarkKey, value);
  });

  /// Enumerate the existing positions, including legacy and unavailable media.
  /// Titles are optional: older versions stored only an ID and a position.
  Future<List<({String id, String title, int seconds})>> mediaBookmarks() async {
    final prefs = await SharedPreferences.getInstance();
    final result = <({String id, String title, int seconds})>[];
    for (final key in prefs.getKeys()) {
      if (!key.startsWith('bookmark_')) continue;
      final value = prefs.get(key);
      if (value is! int || value <= 0) continue;
      final id = key.substring('bookmark_'.length);
      if (id.isEmpty) continue;
      result.add((id: id, title: prefs.getString('media_bookmark_title_$id') ?? id, seconds: value));
    }
    result.sort((a, b) => a.title.toLowerCase().compareTo(b.title.toLowerCase()));
    return result;
  }

  static const _folderBookmarkPrefix = 'document_folder_bookmark_';
  static final _folderBookmarkRemoved = StreamController<String>.broadcast();
  Stream<String> get folderBookmarkRemoved => _folderBookmarkRemoved.stream;

  Future<void> removeFolderBookmark(String id) => CollectionStorage.run(() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('$_folderBookmarkPrefix$id');
    _folderBookmarkRemoved.add(id);
  });

  Future<Map<String, ({String mediaId, Duration position})>> folderBookmarks({
    bool includeDisabled = false,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final result = <String, ({String mediaId, Duration position})>{};
    if (!includeDisabled && !(prefs.getBool(_autoBookmarkKey) ?? true)) return result;
    for (final key in prefs.getKeys().where((key) => key.startsWith(_folderBookmarkPrefix))) {
      final value = prefs.getStringList(key);
      if (value == null || value.length != 2) continue;
      final ms = int.tryParse(value[1]);
      if (ms != null && ms >= 0) {
        result[key.substring(_folderBookmarkPrefix.length)] = (mediaId: value.first, position: Duration(milliseconds: ms));
      }
    }
    return result;
  }

  Future<void> saveFolderPlayback(String folderId, String mediaId, String title,
      Duration position, {required bool finished}) => CollectionStorage.run(() async {
    final prefs = await SharedPreferences.getInstance();
    if (!(prefs.getBool(_autoBookmarkKey) ?? true)) return;
    final key = '$_folderBookmarkPrefix$folderId';
    if (finished) {
      await prefs.remove(key);
    } else {
      await prefs.setStringList(key, [mediaId, position.inMilliseconds.toString()]);
    }
    await saveMediaBookmark(mediaId, finished ? 0 : position.inSeconds, title: title);
  });

  Future<int?> getMediaBookmark(String id) async {
    if (id.startsWith(PodcastBookmarksService.prefix)) {
      return PodcastBookmarksService().position(id.substring(PodcastBookmarksService.prefix.length));
    }
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt('bookmark_$id');
  }

  Future<void> saveMediaBookmark(String id, int positionInSeconds, {String? title}) => CollectionStorage.run(() async {
    if (id.startsWith(PodcastBookmarksService.prefix)) {
      await PodcastBookmarksService().save(id.substring(PodcastBookmarksService.prefix.length), positionInSeconds);
      return;
    }
    final prefs = await SharedPreferences.getInstance();
    if (positionInSeconds <= 0) {
      await prefs.remove('bookmark_$id');
      await prefs.remove('media_bookmark_title_$id');
    } else {
      await prefs.setInt('bookmark_$id', positionInSeconds);
      if (title != null && title.trim().isNotEmpty && prefs.getString('media_bookmark_title_$id') != title) {
        await prefs.setString('media_bookmark_title_$id', title);
      }
    }
  });

  Future<void> removeMediaBookmark(String id) => CollectionStorage.run(() async {
    if (id.startsWith(PodcastBookmarksService.prefix)) {
      await PodcastBookmarksService().save(id.substring(PodcastBookmarksService.prefix.length), 0, reset: true);
      return;
    }
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('bookmark_$id');
      await prefs.remove('media_bookmark_title_$id');
  });

  // --- Slider di Riproduzione ---

  static const _seekSliderStepKey = 'sonarpad_seek_slider_step';

  Future<int> loadSeekSliderStep() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_seekSliderStepKey) ?? 60;
  }

  Future<void> saveSeekSliderStep(int value) => CollectionStorage.run(() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_seekSliderStepKey, value);
  });


  Future<bool> multipleDocumentBookmarksEnabled() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_multipleDocumentBookmarksKey) ?? false;
  }

  Future<void> setMultipleDocumentBookmarksEnabled(bool value) => CollectionStorage.run(() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_multipleDocumentBookmarksKey, value);
  });

  int _normalizeDocumentSliderStepPercent(int value) {
    if (documentSliderStepPercentOptions.contains(value)) return value;
    var best = documentSliderStepPercentOptions.first;
    var bestDistance = (value - best).abs();
    for (final option in documentSliderStepPercentOptions.skip(1)) {
      final distance = (value - option).abs();
      if (distance < bestDistance) {
        best = option;
        bestDistance = distance;
      }
    }
    return best;
  }

  Future<int> loadDocumentSliderStepPercent() async {
    final prefs = await SharedPreferences.getInstance();
    final value = prefs.getInt(_documentSliderStepPercentKey) ??
        defaultDocumentSliderStepPercent;
    return _normalizeDocumentSliderStepPercent(value);
  }

  Future<void> saveDocumentSliderStepPercent(int value) => CollectionStorage.run(() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(
      _documentSliderStepPercentKey,
      _normalizeDocumentSliderStepPercent(value),
    );
  });

  int _normalizeDocumentReadingSleepTimerMinutes(int value) {
    if (documentReadingSleepTimerMinutesOptions.contains(value)) return value;
    var best = documentReadingSleepTimerMinutesOptions.first;
    var bestDistance = (value - best).abs();
    for (final option in documentReadingSleepTimerMinutesOptions.skip(1)) {
      final distance = (value - option).abs();
      if (distance < bestDistance) {
        best = option;
        bestDistance = distance;
      }
    }
    return best;
  }

  Future<int> loadDocumentReadingSleepTimerMinutes() async {
    final prefs = await SharedPreferences.getInstance();
    final value = prefs.getInt(_documentReadingSleepTimerMinutesKey) ??
        defaultDocumentReadingSleepTimerMinutes;
    return _normalizeDocumentReadingSleepTimerMinutes(value);
  }

  Future<void> saveDocumentReadingSleepTimerMinutes(int value) => CollectionStorage.run(() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(
      _documentReadingSleepTimerMinutesKey,
      _normalizeDocumentReadingSleepTimerMinutes(value),
    );
  });

  // --- Recorded-media playback speed (enabled by default) ---

  static const _mediaSpeedControlKey = 'sonarpad_media_speed_control';
  static const _mediaPlaybackSpeedPrefix = 'sonarpad_media_playback_speed_';

  Future<String?> loadSonarSearchType({required bool music}) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(music ? 'sonarpad_sonarmusic_search_type' : 'sonarpad_sonartube_search_type');
  }

  Future<void> saveSonarSearchType(String type, {required bool music}) => CollectionStorage.run(() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(music ? 'sonarpad_sonarmusic_search_type' : 'sonarpad_sonartube_search_type', type);
  });

  Future<bool> isCalendarSaintsHidden() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool('sonarpad_calendar_hide_saints') ?? false;
  }

  Future<void> setCalendarSaintsHidden(bool hidden) => CollectionStorage.run(() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('sonarpad_calendar_hide_saints', hidden);
  });

  Future<bool> isChromecastButtonEnabled() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool('sonarpad_chromecast_button') ?? true;
  }

  Future<void> setChromecastButtonEnabled(bool enabled) => CollectionStorage.run(() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('sonarpad_chromecast_button', enabled);
  });

  Future<bool> isMediaSpeedControlEnabled() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_mediaSpeedControlKey) ?? true;
  }

  Future<void> setMediaSpeedControlEnabled(bool enabled) => CollectionStorage.run(() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_mediaSpeedControlKey, enabled);
  });

  Future<bool> preferRaiAudioDescription() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_preferRaiAudioDescriptionKey) ?? true;
  }

  Future<void> setPreferRaiAudioDescription(bool enabled) => CollectionStorage.run(() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_preferRaiAudioDescriptionKey, enabled);
  });

  Future<double> loadMediaPlaybackSpeed(MediaPlaybackSpeedCategory category) async {
    final prefs = await SharedPreferences.getInstance();
    final stored = prefs.get('$_mediaPlaybackSpeedPrefix${category.name}');
    return normalizeMediaPlaybackSpeed(stored is num ? stored.toDouble() : null);
  }

  Future<void> saveMediaPlaybackSpeed(
    MediaPlaybackSpeedCategory category,
    double speed,
  ) => CollectionStorage.run(() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble(
      '$_mediaPlaybackSpeedPrefix${category.name}',
      normalizeMediaPlaybackSpeed(speed),
    );
  });

  // --- Media Volume ---

  static const _mediaVolumeKey = 'sonarpad_media_volume';

  Future<double> loadMediaVolume() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getDouble(_mediaVolumeKey) ?? 1.0;
  }

  Future<void> saveMediaVolume(double value) => CollectionStorage.run(() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble(_mediaVolumeKey, value);
  });

  // --- Video ---

  static const _videoEnabledKey = 'sonarpad_video_enabled';
  static const _displayVideoInPortraitKey =
      'sonarpad_display_video_in_portrait';

  Future<bool> isVideoEnabled() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_videoEnabledKey) ?? false;
  }

  Future<void> setVideoEnabled(bool value) => CollectionStorage.run(() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_videoEnabledKey, value);
  });

  Future<bool> displayVideoInPortrait() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_displayVideoInPortraitKey) ?? false;
  }

  Future<void> setDisplayVideoInPortrait(bool value) => CollectionStorage.run(() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_displayVideoInPortraitKey, value);
  });
  // --- Grouping Home ---

  static const _homeGroupingEnabledKey = 'sonarpad_home_grouping_enabled';

  Future<bool> isHomeGroupingEnabled() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_homeGroupingEnabledKey) ?? true;
  }

  Future<void> setHomeGroupingEnabled(bool value) => CollectionStorage.run(() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_homeGroupingEnabledKey, value);
  });
}

extension _FirstOrNull<T> on Iterable<T> {
  T? get firstOrNull => isEmpty ? null : first;
}
