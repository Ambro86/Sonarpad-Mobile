import '../tts/libra_model.dart';
import 'anilist_character_service.dart';
import 'tmdb_character_service.dart';
import '../tts/gemini_tts_bridge.dart';
import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;

import 'package:crypto/crypto.dart';
import 'package:ffmpeg_kit_flutter_new/ffmpeg_kit.dart';
import 'package:ffmpeg_kit_flutter_new/ffmpeg_session.dart';
import 'package:ffmpeg_kit_flutter_new/ffprobe_kit.dart';
import 'package:ffmpeg_kit_flutter_new/return_code.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:http/http.dart' as http;
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';
import 'protected_wakelock.dart';

import '../tts/edge_tts_bridge.dart';
import '../utils/app_logger.dart';
import 'app_cache_service.dart';
import 'app_settings_service.dart';
import 'audio_description_fallbacks.dart';
import 'audio_description_mix.dart';
import 'document_library_service.dart';
import 'media_export_destination_service.dart';
import 'pyannote_mobile_service.dart';
import 'voice_dictionary_service.dart';

/// Absolute stream indices, matching FFprobe and desktop AD projects.
class AudioDescriptionSourceTrack {
  const AudioDescriptionSourceTrack(this.index, this.label, {this.isDefault = false});
  final int index;
  final String label;
  final bool isDefault;
}

class AiAudioDescriptionSettings {
  const AiAudioDescriptionSettings({
    required this.provider,
    required this.geminiApiKey,
    required this.sonarpadCode,
    required this.geminiModel,
    required this.languageCode,
    required this.verbosity,
    this.customInstructions = '',
    required this.allowExtendedPauses,
    this.allowNonverbalVocals = false,
    this.allowDialogueOverlap = false,
    required this.recognizeCharacters,
    required this.recognizeScreenText,
    required this.keepCharacterCatalog,
    required this.characterCatalogName,
    required this.saveProject,
    this.createVideoOutput = false,
    this.audioStreamIndex,
    int bitrateKbps = audioDescriptionDefaultBitrateKbps,
    double sourceVolume = audioDescriptionDefaultSourceVolume,
    required this.ttsEngine,
    required this.edgeLanguage,
    required this.edgeVoice,
    required this.systemLanguage,
    required this.systemVoice,
    this.ttsPitch,
  }) : _bitrateKbps = bitrateKbps,
       _sourceVolume = sourceVolume;

  final String provider;
  final String geminiApiKey;
  final String sonarpadCode;
  final String geminiModel;
  final String languageCode;
  final String verbosity;
  final String customInstructions;
  final bool allowExtendedPauses;
  final bool allowNonverbalVocals;
  final bool allowDialogueOverlap;
  final bool recognizeCharacters;
  final bool recognizeScreenText;
  final bool keepCharacterCatalog;
  final String? characterCatalogName;
  final bool saveProject;
  final bool createVideoOutput;
  final int? audioStreamIndex;
  final int _bitrateKbps;
  final double _sourceVolume;
  int get bitrateKbps => normalizeAudioDescriptionBitrate(_bitrateKbps);
  double get sourceVolume => normalizeAudioDescriptionSourceVolume(_sourceVolume);
  final String ttsEngine;
  final String edgeLanguage;
  final String edgeVoice;
  final String systemLanguage;
  final String? systemVoice;
  /// null preserves the pre-existing global voice-pitch preference.
  /// Crea audiodescrizione supplies its own persisted value.
  final double? ttsPitch;

  String applyCustomInstructions(String prompt) {
    final instructions = customInstructions.trim();
    return instructions.isEmpty
        ? prompt
        : "$prompt\n*   **User's Specific Focus:** $instructions";
  }

  AiAudioDescriptionSettings copyWith({
    String? provider,
    String? geminiApiKey,
    String? sonarpadCode,
    int? audioStreamIndex,
    String? verbosity,
    String? customInstructions,
    String? geminiModel,
    bool? keepCharacterCatalog,
    String? characterCatalogName,
    int? bitrateKbps,
    double? sourceVolume,
    double? ttsPitch,
  }) =>
      AiAudioDescriptionSettings(
        provider: provider ?? this.provider,
        geminiApiKey: geminiApiKey ?? this.geminiApiKey,
        sonarpadCode: sonarpadCode ?? this.sonarpadCode,
        geminiModel: geminiModel ?? this.geminiModel,
        languageCode: languageCode,
        verbosity: verbosity ?? this.verbosity,
        customInstructions: customInstructions ?? this.customInstructions,
        allowExtendedPauses: allowExtendedPauses,
        allowNonverbalVocals: allowNonverbalVocals,
        allowDialogueOverlap: allowDialogueOverlap,
        recognizeCharacters: recognizeCharacters,
        recognizeScreenText: recognizeScreenText,
        keepCharacterCatalog: keepCharacterCatalog ?? this.keepCharacterCatalog,
        characterCatalogName: characterCatalogName ?? this.characterCatalogName,
        saveProject: saveProject,
        createVideoOutput: createVideoOutput,
        audioStreamIndex: audioStreamIndex ?? this.audioStreamIndex,
        bitrateKbps: bitrateKbps ?? this.bitrateKbps,
        sourceVolume: sourceVolume ?? this.sourceVolume,
        ttsEngine: ttsEngine,
        edgeLanguage: edgeLanguage,
        edgeVoice: edgeVoice,
        systemLanguage: systemLanguage,
        systemVoice: systemVoice,
        ttsPitch: ttsPitch ?? this.ttsPitch,
      );
}

class AiAudioDescriptionProgress {
  const AiAudioDescriptionProgress(this.stage, this.value, {this.detail});
  final String stage;
  final double value;
  final String? detail;
}

class SonarpadAiDeviceLimitReachedException implements Exception {
  const SonarpadAiDeviceLimitReachedException();

  @override
  String toString() => 'SONARPAD_AI_DEVICE_LIMIT_REACHED';
}

class SonarpadAiInsufficientCreditException implements Exception {
  const SonarpadAiInsufficientCreditException();

  @override
  String toString() => 'SONARPAD_AI_INSUFFICIENT_CREDIT';
}

class AiAudioDescriptionResult {
  const AiAudioDescriptionResult({
    required this.mp3Path,
    this.projectPath,
    required this.generatedDescriptions,
    required this.insertedDescriptions,
    required this.excludedDescriptions,
    this.characterCatalogWarning,
  });

  final String mp3Path;
  final String? projectPath;
  final int generatedDescriptions;
  final int insertedDescriptions;
  final int excludedDescriptions;
  final String? characterCatalogWarning;

  List<String> get outputPaths => [
        mp3Path,
        ?projectPath,
      ];
}


class AudioDescriptionProjectInterval {
  const AudioDescriptionProjectInterval({required this.startSec, required this.endSec});
  final double startSec;
  final double endSec;

  Map<String, Object?> toJson() => <String, Object?>{
        'start_sec': startSec,
        'end_sec': endSec,
      };
}

class AudioDescriptionProjectItem {
  const AudioDescriptionProjectItem({
    this.ttsSpeedOverride,
    required this.id,
    required this.text,
    required this.originalText,
    required this.renderedText,
    required this.modified,
    required this.geminiStartSec,
    required this.visualEvidenceTimeSec,
    required this.sourceStartSec,
    required this.outputStartSec,
    required this.outputEndSec,
    required this.ttsDurationSec,
    required this.extendedPause,
    required this.extendedPauseDurationSec,
    required this.duckStartSec,
    required this.duckEndSec,
  });

  final double? ttsSpeedOverride;
  final int id;
  final String text;
  final String originalText;
  final String renderedText;
  final bool modified;
  final double geminiStartSec;
  final double? visualEvidenceTimeSec;
  final double sourceStartSec;
  final double outputStartSec;
  final double outputEndSec;
  final double ttsDurationSec;
  final bool extendedPause;
  final double extendedPauseDurationSec;
  final double? duckStartSec;
  final double? duckEndSec;

  AudioDescriptionProjectItem copyWith({
    bool clearTtsSpeedOverride = false,
    double? ttsSpeedOverride,
    String? text,
    String? renderedText,
    bool? modified,
    double? outputStartSec,
    double? outputEndSec,
    double? ttsDurationSec,
    double? extendedPauseDurationSec,
    double? duckStartSec,
    double? duckEndSec,
    bool clearDuck = false,
  }) =>
      AudioDescriptionProjectItem(
        ttsSpeedOverride: clearTtsSpeedOverride ? null : (ttsSpeedOverride ?? this.ttsSpeedOverride),
        id: id,
        text: text ?? this.text,
        originalText: originalText,
        renderedText: renderedText ?? this.renderedText,
        modified: modified ?? this.modified,
        geminiStartSec: geminiStartSec,
        visualEvidenceTimeSec: visualEvidenceTimeSec,
        sourceStartSec: sourceStartSec,
        outputStartSec: outputStartSec ?? this.outputStartSec,
        outputEndSec: outputEndSec ?? this.outputEndSec,
        ttsDurationSec: ttsDurationSec ?? this.ttsDurationSec,
        extendedPause: extendedPause,
        extendedPauseDurationSec:
            extendedPauseDurationSec ?? this.extendedPauseDurationSec,
        duckStartSec: clearDuck ? null : (duckStartSec ?? this.duckStartSec),
        duckEndSec: clearDuck ? null : (duckEndSec ?? this.duckEndSec),
      );

  Map<String, Object?> toJson() => <String, Object?>{
        if (ttsSpeedOverride != null) 'mobile_tts_speed_override': ttsSpeedOverride,
        'id': id,
        'text': text,
        'original_text': originalText,
        'rendered_text': renderedText,
        'modified': modified,
        'gemini_start_sec': geminiStartSec,
        if (visualEvidenceTimeSec != null)
          'visual_evidence_time_sec': visualEvidenceTimeSec,
        'source_start_sec': sourceStartSec,
        'output_start_sec': outputStartSec,
        'output_end_sec': outputEndSec,
        'tts_duration_sec': ttsDurationSec,
        'extended_pause': extendedPause,
        'extended_pause_duration_sec': extendedPauseDurationSec,
        'duck_start_sec': duckStartSec,
        'duck_end_sec': duckEndSec,
      };
}

class AudioDescriptionEditableProject {
  const AudioDescriptionEditableProject({
    required this.projectPath,
    required this.createdAtUtc,
    required this.updatedAtUtc,
    required this.sourcePath,
    required this.outputMp3Path,
    this.outputIsVideo = false,
    this.audioStreamIndex,
    required this.sourceDurationSec,
    required this.outputDurationSec,
    required this.languageCode,
    required this.verbosity,
    this.customInstructions = '',
    required this.allowExtendedPauses,
    this.allowNonverbalVocals = false,
    this.allowDialogueOverlap = false,
    required this.recognizeCharacters,
    required this.recognizeScreenText,
    required this.geminiModel,
    required this.ttsEngine,
    required this.ttsVoice,
    required this.edgeLanguage,
    required this.systemLanguage,
    required this.systemVoice,
    required this.ttsSpeed,
    required this.ttsPitch,
    int bitrateKbps = audioDescriptionDefaultBitrateKbps,
    double sourceVolume = audioDescriptionDefaultSourceVolume,
    required this.duckingDb,
    required this.fadeMs,
    required this.protectedIntervals,
    required this.descriptions,
    required this.excludedDescriptions,
    this.characterGlossary = const [],
  }) : _bitrateKbps = bitrateKbps,
       _sourceVolume = sourceVolume;

  final String projectPath;
  final String createdAtUtc;
  final String updatedAtUtc;
  final String sourcePath;
  final String outputMp3Path;
  final bool outputIsVideo;
  final int? audioStreamIndex;
  final double sourceDurationSec;
  final double outputDurationSec;
  final String languageCode;
  final String verbosity;
  final String customInstructions;
  final bool allowExtendedPauses;
  final bool allowNonverbalVocals;
  final bool allowDialogueOverlap;
  final bool recognizeCharacters;
  final bool recognizeScreenText;
  final String geminiModel;
  final String ttsEngine;
  final String ttsVoice;
  final String edgeLanguage;
  final String systemLanguage;
  final String? systemVoice;
  final double ttsSpeed;
  final double ttsPitch;
  final int _bitrateKbps;
  final double _sourceVolume;
  int get bitrateKbps => normalizeAudioDescriptionBitrate(_bitrateKbps);
  double get sourceVolume => normalizeAudioDescriptionSourceVolume(_sourceVolume);
  final double duckingDb;
  final int fadeMs;
  final List<AudioDescriptionProjectInterval> protectedIntervals;
  List<AudioDescriptionProjectInterval> get effectiveProtectedIntervals =>
      allowDialogueOverlap ? const [] : protectedIntervals;
  final List<AudioDescriptionProjectItem> descriptions;
  final List<Map<String, Object?>> excludedDescriptions;
  final List<Map<String, Object?>> characterGlossary;

  AudioDescriptionEditableProject copyWith({
    String? projectPath,
    String? updatedAtUtc,
    String? sourcePath,
    String? outputMp3Path,
    bool? outputIsVideo,
    double? outputDurationSec,
    String? ttsEngine,
    String? ttsVoice,
    String? edgeLanguage,
    String? systemLanguage,
    String? systemVoice,
    bool clearSystemVoice = false,
    double? ttsSpeed,
    double? ttsPitch,
    int? bitrateKbps,
    double? sourceVolume,
    double? duckingDb,
    int? fadeMs,
    List<AudioDescriptionProjectItem>? descriptions,
    List<Map<String, Object?>>? excludedDescriptions,
  }) =>
      AudioDescriptionEditableProject(
        projectPath: projectPath ?? this.projectPath,
        createdAtUtc: createdAtUtc,
        updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
        sourcePath: sourcePath ?? this.sourcePath,
        outputMp3Path: outputMp3Path ?? this.outputMp3Path,
        outputIsVideo: outputIsVideo ?? this.outputIsVideo,
        audioStreamIndex: audioStreamIndex,
        sourceDurationSec: sourceDurationSec,
        outputDurationSec: outputDurationSec ?? this.outputDurationSec,
        languageCode: languageCode,
        verbosity: verbosity,
        customInstructions: customInstructions,
        allowExtendedPauses: allowExtendedPauses,
        allowNonverbalVocals: allowNonverbalVocals,
        allowDialogueOverlap: allowDialogueOverlap,
        recognizeCharacters: recognizeCharacters,
        recognizeScreenText: recognizeScreenText,
        geminiModel: geminiModel,
        ttsEngine: ttsEngine ?? this.ttsEngine,
        ttsVoice: ttsVoice ?? this.ttsVoice,
        edgeLanguage: edgeLanguage ?? this.edgeLanguage,
        systemLanguage: systemLanguage ?? this.systemLanguage,
        systemVoice:
            clearSystemVoice ? null : (systemVoice ?? this.systemVoice),
        ttsSpeed: ttsSpeed ?? this.ttsSpeed,
        ttsPitch: ttsPitch ?? this.ttsPitch,
        bitrateKbps: bitrateKbps ?? this.bitrateKbps,
        sourceVolume: sourceVolume ?? this.sourceVolume,
        duckingDb: duckingDb ?? this.duckingDb,
        fadeMs: fadeMs ?? this.fadeMs,
        protectedIntervals: protectedIntervals,
        descriptions: descriptions ?? this.descriptions,
        excludedDescriptions: excludedDescriptions ?? this.excludedDescriptions,
        characterGlossary: characterGlossary,
      );

  String get windowsLanguageCode {
    final value = languageCode.replaceAll('_', '-');
    if (value.toLowerCase() == 'pt-br') return 'pt-BR';
    if (value.toLowerCase().startsWith('zh')) return 'zh';
    return value.split('-').first.toLowerCase();
  }

  Map<String, Object?> toJson() {
    final windowsEngine = switch (ttsEngine) {
      'system' => 'edge',
      'edge' => 'edge',
      _ => ttsEngine,
    };
    final windowsVoice = ttsEngine == 'libra' && LibraModel.isVoice(ttsVoice) ? ttsVoice.substring(6) : ttsEngine == 'system' ? '' : ttsVoice;
    return <String, Object?>{
      'format': 'sonarpad-audio-description-project',
      'version': 1,
      'created_at_utc': createdAtUtc,
      'updated_at_utc': updatedAtUtc,
      'source_path': sourcePath,
      'output_mp3_path': outputMp3Path,
      'output_is_video': outputIsVideo,
      'audio_stream_index': audioStreamIndex,
      'source_duration_sec': sourceDurationSec,
      'output_duration_sec': outputDurationSec,
      'language': windowsLanguageCode,
      'language_code': windowsLanguageCode,
      'verbosity': verbosity,
      if (customInstructions.isNotEmpty) 'custom_instructions': customInstructions,
      'allow_extended_pauses': allowExtendedPauses,
      'allow_nonverbal_vocals': allowNonverbalVocals,
      'allow_dialogue_overlap': allowDialogueOverlap,
      'recognize_characters': recognizeCharacters,
      'recognize_screen_text': recognizeScreenText,
      'gemini_model': geminiModel,
      'tts_engine': windowsEngine,
      'tts_voice': windowsVoice,
      'tts_rate': 0,
      'tts_pitch': 0,
      'tts_volume': 100,
      'dictionary': const <Object?>[],
      'bitrate_kbps': bitrateKbps,
      'source_volume': sourceVolume,
      'ducking_db': duckingDb,
      'fade_ms': fadeMs,
      'protected_intervals': effectiveProtectedIntervals.map((e) => e.toJson()).toList(),
      'descriptions': descriptions.map((e) => e.toJson()).toList(),
      'excluded_descriptions': excludedDescriptions,
      'character_glossary': characterGlossary,
      // Mobile-only metadata. Serde on Windows ignores unknown fields, while
      // keeping system voices fully reconstructable on iOS/Android.
      'mobile_tts_engine': ttsEngine,
      'mobile_tts_voice': ttsVoice,
      'mobile_edge_language': edgeLanguage,
      'mobile_system_language': systemLanguage,
      'mobile_system_voice': systemVoice,
      'mobile_tts_speed': ttsSpeed,
      'mobile_tts_pitch': ttsPitch,
    };
  }
}

class AudioDescriptionProjectPreview {
  const AudioDescriptionProjectPreview({
    required this.path,
    required this.durationSec,
    required this.availableSec,
    this.ttsSpeedOverride,
  });
  final String path;
  final double durationSec;
  final double? availableSec;
  final double? ttsSpeedOverride;
}

/// A temporary sample rendered by the same mixer as the exported film.
///
/// [path] belongs to the service and stays valid until its next mix preview or
/// [AiAudioDescriptionService.cleanupMixPreviewCache]. Stop playback before
/// either operation; the source excerpt and narration are reusable internally.
class AudioDescriptionMixPreview {
  const AudioDescriptionMixPreview({
    required this.path,
    required this.durationSec,
    required this.sourceStartSec,
    required this.narrationStartSec,
    required this.narrationDurationSec,
  });

  final String path;
  final double durationSec;
  final double sourceStartSec;
  final double narrationStartSec;
  final double narrationDurationSec;
}

class AudioDescriptionProjectExportResult {
  const AudioDescriptionProjectExportResult({
    required this.mp3Path,
    required this.projectPath,
    required this.project,
  });
  final String mp3Path;
  final String projectPath;
  final AudioDescriptionEditableProject project;
  List<String> get outputPaths => <String>[mp3Path, projectPath];
}

class AudioDescriptionProjectTooLongException implements Exception {
  const AudioDescriptionProjectTooLongException({
    required this.index,
    required this.availableSec,
    required this.actualSec,
  });
  final int index;
  final double availableSec;
  final double actualSec;

  @override
  String toString() =>
      'AUDIO_DESCRIPTION_PROJECT_TOO_LONG index=$index actual=$actualSec available=$availableSec';
}

class AiAudioDescriptionPreferences {
  AiAudioDescriptionPreferences._();

  static const _providerKey = 'ad_mobile_provider';
  static const _apiKeyKey = GeminiTtsBridge.apiKeyPreference;
  static const _sonarpadCodeKey = 'ad_mobile_sonarpad_access_code';
  static const _modelKey = 'ad_mobile_gemini_model';
  static const _languageKey = 'ad_mobile_language';
  static const _verbosityKey = 'ad_mobile_verbosity';
  static const _customInstructionsKey = 'ad_mobile_custom_instructions';
  static const _extendedKey = 'ad_mobile_extended_v2';
  static const _dialogueOverlapKey = 'ad_mobile_dialogue_overlap';
  static const _nonverbalKey = 'ad_mobile_nonverbal_vocals';
  static const _charactersKey = 'ad_mobile_characters';
  static const _screenTextKey = 'ad_mobile_screen_text';
  static const _keepCatalogKey = 'ad_mobile_keep_character_catalog';
  static const _catalogNameKey = 'ad_mobile_character_catalog_name';
  static const _projectKey = 'ad_mobile_project';
  static const _createVideoKey = 'ad_mobile_create_video';
  static const _bitrateKey = 'ad_mobile_bitrate_kbps';
  static const _sourceVolumeKey = 'ad_mobile_source_volume';
  static const _creationPitchKey = 'ad_mobile_creation_voice_pitch';
  static const _ttsEngineKey = 'ad_mobile_tts_engine';
  static const _edgeLanguageKey = 'ad_mobile_edge_language';
  static const _edgeVoiceKey = 'ad_mobile_edge_voice';
  static const _systemLanguageKey = 'ad_mobile_system_language';
  static const _systemVoiceKey = 'ad_mobile_system_voice';
  static const _tokenKey = 'ad_mobile_sonarpad_token';
  static const _deviceIdKey = 'ad_mobile_sonarpad_device_id';

  static Future<Map<String, Object?>> load({String defaultLanguage = 'it'}) async {
    final prefs = await SharedPreferences.getInstance();
    return <String, Object?>{
      'provider': prefs.getString(_providerKey) ?? 'gemini',
      'apiKey': prefs.getString(_apiKeyKey) ?? '',
      'sonarpadCode': prefs.getString(_sonarpadCodeKey) ?? '',
      'model': prefs.getString(_modelKey) ?? 'gemini-3.5-flash-lite',
      'language': prefs.getString(_languageKey) ?? defaultLanguage,
      'verbosity': prefs.getString(_verbosityKey) ?? 'detailed',
      'customInstructions': prefs.getString(_customInstructionsKey) ?? '',
      'extended': prefs.getBool(_extendedKey) ?? false,
      'nonverbal': prefs.getBool(_nonverbalKey) ?? true,
      'dialogueOverlap': prefs.getBool(_dialogueOverlapKey) ?? false,
      'characters': prefs.getBool(_charactersKey) ?? true,
      'screenText': prefs.getBool(_screenTextKey) ?? true,
      'keepCatalog': prefs.getBool(_keepCatalogKey) ?? false,
      'catalogName': prefs.getString(_catalogNameKey),
      'project': prefs.getBool(_projectKey) ?? false,
      'createVideo': prefs.getBool(_createVideoKey) ?? false,
      'bitrateKbps': normalizeAudioDescriptionBitrate(prefs.get(_bitrateKey)),
      'sourceVolume': normalizeAudioDescriptionSourceVolume(prefs.get(_sourceVolumeKey)),
      'voicePitch': _normalizeCreationVoicePitch(prefs.get(_creationPitchKey)),
      'ttsEngine': prefs.getString(_ttsEngineKey),
      'edgeLanguage': prefs.getString(_edgeLanguageKey),
      'edgeVoice': prefs.getString(_edgeVoiceKey),
      'libraVoice': prefs.getString('ad_mobile_libra_voice'),
      'geminiVoice': prefs.getString('ad_mobile_gemini_voice'),
      'systemLanguage': prefs.getString(_systemLanguageKey),
      'systemVoice': prefs.getString(_systemVoiceKey),
    };
  }

  static double? _normalizeCreationVoicePitch(Object? value) {
    if (value is! num || !value.isFinite) return null;
    return (value.toDouble().clamp(0.5, 2.0) * 10).round() / 10;
  }

  /// Persist immediately on slider change, including between app launches.
  static Future<void> saveCreationVoicePitch(double pitch) async {
    final normalized = _normalizeCreationVoicePitch(pitch);
    if (normalized == null) return;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble(_creationPitchKey, normalized);
  }

  static Future<void> saveCustomInstructions(String text) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_customInstructionsKey, text);
  }

  static Future<void> saveDialogueOverlap(bool enabled) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_dialogueOverlapKey, enabled);
  }

  static Future<void> saveNonverbalVocals(bool enabled) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_nonverbalKey, enabled);
  }

  static Future<void> save(AiAudioDescriptionSettings settings) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_providerKey, settings.provider);
    if (settings.geminiApiKey.trim().isNotEmpty) {
      await prefs.setString(_apiKeyKey, settings.geminiApiKey.trim());
    }
    if (settings.sonarpadCode.trim().isNotEmpty) {
      await prefs.setString(_sonarpadCodeKey, settings.sonarpadCode.trim());
    }
    await prefs.setString(_modelKey, settings.geminiModel.trim());
    await prefs.setString(_languageKey, settings.languageCode);
    await prefs.setString(_verbosityKey, settings.verbosity);
    await prefs.setBool(_extendedKey, settings.allowExtendedPauses);
    await prefs.setBool(_nonverbalKey, settings.allowNonverbalVocals);
    await prefs.setBool(_dialogueOverlapKey, settings.allowDialogueOverlap);
    await prefs.setBool(_charactersKey, settings.recognizeCharacters);
    await prefs.setBool(_screenTextKey, settings.recognizeScreenText);
    await prefs.setBool(
      _keepCatalogKey,
      settings.recognizeCharacters && settings.keepCharacterCatalog,
    );
    if (settings.characterCatalogName == null ||
        settings.characterCatalogName!.trim().isEmpty) {
      await prefs.remove(_catalogNameKey);
    } else {
      await prefs.setString(_catalogNameKey, settings.characterCatalogName!.trim());
    }
    await prefs.setBool(_projectKey, settings.saveProject);
    await prefs.setBool(_createVideoKey, settings.createVideoOutput);
    await prefs.setInt(_bitrateKey, settings.bitrateKbps);
    await prefs.setDouble(_sourceVolumeKey, settings.sourceVolume);
    if (settings.ttsPitch != null) {
      await saveCreationVoicePitch(settings.ttsPitch!);
    }
    await prefs.setString(_ttsEngineKey, settings.ttsEngine);
    await prefs.setString(_edgeLanguageKey, settings.edgeLanguage);
    await prefs.setString(settings.ttsEngine == 'libra' ? 'ad_mobile_libra_voice' : settings.ttsEngine == 'gemini' ? 'ad_mobile_gemini_voice' : _edgeVoiceKey, settings.edgeVoice);
    await prefs.setString(_systemLanguageKey, settings.systemLanguage);
    if (settings.systemVoice == null || settings.systemVoice!.trim().isEmpty) {
      await prefs.remove(_systemVoiceKey);
    } else {
      await prefs.setString(_systemVoiceKey, settings.systemVoice!);
    }
  }

  static Future<void> saveCharacterCatalogPreference({
    required bool recognizeCharacters,
    required bool keepCatalog,
    String? catalogName,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_charactersKey, recognizeCharacters);
    await prefs.setBool(_keepCatalogKey, recognizeCharacters && keepCatalog);
    final trimmed = catalogName?.trim() ?? '';
    if (trimmed.isEmpty) {
      await prefs.remove(_catalogNameKey);
    } else {
      await prefs.setString(_catalogNameKey, trimmed);
    }
  }

  static Future<void> saveProvider(String value) async {
    final provider = value == 'sonarpad' ? 'sonarpad' : 'gemini';
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_providerKey, provider);
  }

  static Future<void> saveGeminiApiKey(String value) async {
    final trimmed = value.trim();
    final prefs = await SharedPreferences.getInstance();
    if (trimmed.isEmpty) {
      await prefs.remove(_apiKeyKey);
    } else {
      await prefs.setString(_apiKeyKey, trimmed);
    }
  }

  static Future<String?> loadSonarpadCode() async {
    final prefs = await SharedPreferences.getInstance();
    final value = prefs.getString(_sonarpadCodeKey)?.trim();
    return value == null || value.isEmpty ? null : value;
  }

  static Future<void> saveSonarpadCode(String value) async {
    final trimmed = value.trim();
    if (trimmed.isEmpty) return;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_sonarpadCodeKey, trimmed);
  }

  static Future<String?> loadSonarpadToken() async {
    final prefs = await SharedPreferences.getInstance();
    final value = prefs.getString(_tokenKey)?.trim();
    return value == null || value.isEmpty ? null : value;
  }

  static Future<void> saveGeminiModel(String value) async {
    final model = AudioDescriptionFallbacks.normalizeGeminiModelId(value);
    if (model.isEmpty) return;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_modelKey, model);
  }

  static Future<void> saveSonarpadToken(String value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_tokenKey, value);
  }

  static Future<void> clearSonarpadToken() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_tokenKey);
  }

  static Future<String> deviceId() async {
    final prefs = await SharedPreferences.getInstance();
    var value = prefs.getString(_deviceIdKey)?.trim() ?? '';
    if (value.isEmpty) {
      value = const Uuid().v4();
      await prefs.setString(_deviceIdKey, value);
    }
    return value;
  }
}


enum AiAudioDescriptionWaitDecision { continueWaiting, stop }

enum AiAudioDescriptionQuotaAction { switchModel, continueWaiting, stop }

class AiAudioDescriptionQuotaDecision {
  const AiAudioDescriptionQuotaDecision(this.action, {this.model});
  final AiAudioDescriptionQuotaAction action;
  final String? model;
}

typedef AiAudioDescriptionHighDemandCallback = Future<AiAudioDescriptionWaitDecision> Function();
typedef AiAudioDescriptionQuotaCallback = Future<AiAudioDescriptionQuotaDecision> Function(
  String currentModel,
  Set<String> exhaustedModels,
);
typedef AiAudioDescriptionBriefRetryCallback = Future<bool> Function();
typedef AiAudioDescriptionOverlapConsentCallback = Future<bool> Function();
typedef AiAudioDescriptionResumeCallback = Future<bool> Function(String checkpointPath);

class AiAudioDescriptionService {
  static const _subjectClarityRule = 'SUBJECT CLARITY FOR LISTENERS: Always make it clear who performs each action. Use the recognized character name, or a concise identifying visual description when the identity is unknown. A pronoun or omitted subject is allowed only when the referent is immediately and unambiguously clear from the spoken descriptions alone, without seeing the video. Repeat the explicit subject after a scene change, a change of acting character, an intervening description of someone else, or a pause that makes the reference unclear. When several people are present, name or identify the acting person whenever a pronoun could refer to more than one of them. Clarity takes priority over avoiding repetition: repeating a name is preferable to an ambiguous subject. Do not mechanically omit a name just because it appeared in the previous description. Do not invent an identity or add words that violate the available timing budget.';

  final List<Object?> _tmdbParts = [];
  final List<Map<String, Object?>> _tmdbCandidates = [];
  final List<String> _tmdbUploadIds = [];

  String get _referenceRule => _tmdbCandidates.any((item) => item['anilist'] is Map)
      ? 'AniList illustrations depict characters, not scenes. Use the character name only when supported by a confident visual match in the video. Account for transformations, costumes and art styles. Use a neutral description when uncertain. Earlier guesses are provisional. Ignore plot information in metadata.'
      : TmdbCharacterService.identityRule;

  Future<void> _prepareTmdbReferences(List<Map<String, Object?>> glossary,
      AiAudioDescriptionSettings settings, String? token) async {
    _tmdbCandidates.addAll(glossary.where((item) => AudioDescriptionFallbacks.hasCharacterReference(item)).take(96));
    if (_tmdbCandidates.isEmpty) return;
    final anime = _tmdbCandidates.any((item) => item['anilist'] is Map);
    if (anime) _tmdbCandidates.removeWhere((item) => item['anilist'] is! Map);
    if (!anime) _tmdbParts.add({'text': '$_referenceRule Target language: ${settings.languageCode}.\nCAST CANDIDATES (not verified identities in the video):\n${jsonEncode(_tmdbCandidates)}'});
    final seen = <String>{};
    for (final item in _tmdbCandidates) {
      _checkCancel();
      final metadata = (anime ? item['anilist'] : item['tmdb']) as Map;
      final urls = anime ? (metadata['image_urls'] as List? ?? []).whereType<String>() : [metadata['profile_image_url']?.toString() ?? ''];
      for (final url in urls) {
        final valid = anime ? AniListCharacterService.validImageUrl(url) : TmdbCharacterService.validImageUrl(url);
        if (metadata['animation'] == true || !valid || !seen.add(url)) continue;
        try {
          final file = await TmdbCharacterService.downloadImage(url);
          _checkCancel();
          final mime = AudioDescriptionFallbacks.mimeTypeForPath(file.path);
          Map<String, Object?> image;
          if (settings.provider == 'sonarpad') {
            final activeToken = await AiAudioDescriptionPreferences.loadSonarpadToken() ?? token;
            if (activeToken == null) throw StateError('SONARPAD_AI_TOKEN_MISSING');
            final uploaded = await _uploadViaSonarpadAi(chunkPath: file.path,
                activeToken: activeToken, trace: _nextSonarpadAiTrace('tmdb'), optionalReference: true);
            image = {'fileData': {'mimeType': mime, 'fileUri': uploaded.fileUri}};
          } else {
            image = {'inlineData': {'mimeType': mime, 'data': base64Encode(await file.readAsBytes())}};
          }
          _tmdbParts.add({'text': anime ? jsonEncode(item) : 'Reference portrait of actor ${metadata['actor_name']}; candidate role: ${item['name']}. Not a video frame or a confirmed match.'});
          _tmdbParts.add(image);
        } catch (error) {
          _checkCancel();
          await AppLogger.log('Optional TMDB portrait unavailable (${error.runtimeType}); continuing with text.');
        }
      }
    }
    if (anime && _tmdbParts.isEmpty) _tmdbCandidates.clear();
    await AppLogger.log('Character references: ${_tmdbCandidates.length} candidates, ${_tmdbParts.whereType<Map>().where((part) => !part.containsKey('text')).length} images attached.');
  }

  Future<void> _cleanupTmdbReferences() async {
    final ids = List<String>.from(_tmdbUploadIds);
    _tmdbUploadIds.clear(); _tmdbParts.clear(); _tmdbCandidates.clear();
    if (ids.isEmpty) return;
    final cleanupClient = http.Client();
    try {
      final token = await AiAudioDescriptionPreferences.loadSonarpadToken();
      for (final id in ids) {
        try {
          await cleanupClient.post(Uri.parse('$_sonarpadAiBase/upload/delete'),
            headers: {'Authorization': 'Bearer $token', 'Content-Type': _sonarpadAiJsonContentType,
              'User-Agent': _sonarpadAiUserAgent}, body: jsonEncode({'upload_id': id}))
              .timeout(const Duration(seconds: 15));
        } catch (_) { await AppLogger.log('Optional TMDB remote portrait cleanup failed.'); }
      }
    } catch (_) {
      await AppLogger.log('Optional TMDB remote portrait cleanup unavailable.');
    } finally { cleanupClient.close(); }
  }

  static const _dialogueOverlapInstruction =
      'EXPLICIT USER OPTION: Narration during dialogue and commentary is permitted. '
      'This overrides only instructions to avoid or omit descriptions during speech. '
      'The supplied authorized windows intentionally include spoken audio. Describe '
      'visible action even during continuous commentary. Keep visual evidence, timing, '
      'word budgets, spacing between descriptions and all other rules unchanged.';

  AiAudioDescriptionService({http.Client? httpClient})
      : _http = httpClient ?? http.Client();

  static const _sonarpadAiBase = 'https://sonarpad.com/sonarpad-ai/v1';
  static const _sonarpadAiUserAgent = 'Sonarpad-AI/0.9.5';
  static const _sonarpadAiJsonContentType = 'application/json; charset=utf-8';
  static const _geminiBase = 'https://generativelanguage.googleapis.com/v1beta';
  static const _geminiUploadBase =
      'https://generativelanguage.googleapis.com/upload/v1beta';
  static const _visualChunkSeconds = 180.0;
  // Professional ducking envelope kept in parity with Sonarpad Windows:
  // -12 dB, 280 ms cosine attack, 180 ms pre-duck and 600 ms cosine release.
  static const _duckVolume = 0.251188643150958;
  static const _duckAttackSec = 0.280;
  static const _duckPreDuckSec = 0.180;
  static const _duckReleaseSec = 0.600;
  static const _maxDuckingIntervalsPerFilter = 12;
  static const _extendedTailPadding = 0.12;
  static const _windowsAudioContextOnlyRule =
      'The soundtrack and dialogue are context only. You may use spoken names, titles, '
      'relationships, and other dialogue privately to identify or disambiguate visible '
      'characters and understand the scene. Never put spoken content itself into '
      '`description_text`: do not transcribe, quote, translate, paraphrase, summarize, '
      'complete, echo, answer, or restate any spoken line, even partially. A spoken name '
      'or title may be used only as an identity label when it is confidently linked to the '
      'visible person. Do not narrate facts learned only from speech as though they were '
      'visible. Never describe that someone talks, asks, answers, shouts, whispers, or says '
      'something; describe only new visual information. ';
  static const _soundAlreadyObviousRule =
      'Do not describe actions, events, or consequences that are already obvious from '
      'the soundtrack itself. If a door slam, crash, explosion, gunshot, ringing phone, '
      'applause, footsteps, engine, animal sound, or other clearly identifiable sound '
      'already communicates what happened, do not redundantly narrate that same audible '
      'event. Describe only additional visual information that a listener cannot infer '
      'from the sound alone.';

  http.Client _http;
  bool _httpClosed = false;
  final _activeEdgeTts = <EdgeTtsBridge>{};
  FlutterTts? _activeSystemTts;
  final Set<String> _validatedGeminiModels = <String>{};
  bool _cancelRequested = false;
  Completer<void> _cancelSignal = Completer<void>();
  Completer<void>? _mixPreviewCompletion;
  Future<void>? _mixPreviewTtsStop;
  _AudioDescriptionMixPreviewCache? _mixPreviewCache;
  int _sonarpadAiTraceSequence = 0;

  String _nextSonarpadAiTrace(String action) {
    _sonarpadAiTraceSequence++;
    return 'SAI-${_sonarpadAiTraceSequence.toString().padLeft(4, '0')}-$action';
  }

  String _secretFingerprint(String value) {
    if (value.isEmpty) return 'empty';
    return sha256.convert(utf8.encode(value)).toString().substring(0, 16);
  }

  String _sonarpadCodeDiagnostics(String raw) {
    final trimmed = raw.trim();
    var whitespace = 0;
    var nonAscii = 0;
    var digits = 0;
    var letters = 0;
    var upper = 0;
    var lower = 0;
    var hyphens = 0;
    var underscores = 0;
    var other = 0;
    final suspicious = <String>{};
    for (final rune in raw.runes) {
      final char = String.fromCharCode(rune);
      if (RegExp(r'\s', unicode: true).hasMatch(char)) whitespace++;
      if (rune > 0x7f) nonAscii++;
      if (rune >= 0x30 && rune <= 0x39) {
        digits++;
      } else if ((rune >= 0x41 && rune <= 0x5a) ||
          (rune >= 0x61 && rune <= 0x7a)) {
        letters++;
        if (rune >= 0x41 && rune <= 0x5a) upper++;
        if (rune >= 0x61 && rune <= 0x7a) lower++;
      } else if (rune == 0x2d) {
        hyphens++;
      } else if (rune == 0x5f) {
        underscores++;
      } else {
        other++;
      }
      if (rune == 0x200b ||
          rune == 0x200c ||
          rune == 0x200d ||
          rune == 0x2060 ||
          rune == 0xfeff ||
          (rune < 0x20 && rune != 0x09 && rune != 0x0a && rune != 0x0d)) {
        suspicious.add('U+${rune.toRadixString(16).toUpperCase().padLeft(4, '0')}');
      }
    }
    return 'rawChars=${raw.runes.length} trimmedChars=${trimmed.runes.length} '
        'rawUtf8=${utf8.encode(raw).length} trimmedUtf8=${utf8.encode(trimmed).length} '
        'trimChanged=${raw != trimmed} whitespace=$whitespace nonAscii=$nonAscii '
        'letters=$letters upper=$upper lower=$lower digits=$digits hyphens=$hyphens '
        'underscores=$underscores other=$other suspicious=${suspicious.isEmpty ? 'none' : suspicious.join(',')} '
        'fingerprint=${_secretFingerprint(trimmed)}';
  }

  String _tokenDiagnostics(String token) =>
      'chars=${token.length} utf8=${utf8.encode(token).length} startsSst=${token.startsWith('sst_')} '
      'fingerprint=${_secretFingerprint(token)}';

  String _safeUriForLog(Uri uri) {
    final port = uri.hasPort ? ':${uri.port}' : '';
    final queryKeys = uri.queryParametersAll.keys.toList()..sort();
    return '${uri.scheme}://${uri.host}$port${uri.path}'
        '${queryKeys.isEmpty ? '' : ' queryKeys=${queryKeys.join(',')}'}';
  }

  String _safeHeadersForLog(Map<String, String> headers) {
    final parts = <String>[];
    final keys = headers.keys.toList()..sort();
    for (final key in keys) {
      final value = headers[key] ?? '';
      final lowerKey = key.toLowerCase();
      if (lowerKey == 'authorization') {
        final bearer = value.toLowerCase().startsWith('bearer ')
            ? value.substring(7).trim()
            : value.trim();
        parts.add('$key=<redacted ${_tokenDiagnostics(bearer)}>');
      } else if (lowerKey.contains('api-key') || lowerKey == 'x-goog-api-key') {
        parts.add('$key=<redacted fingerprint=${_secretFingerprint(value)}>');
      } else {
        parts.add('$key=${value.length > 180 ? '${value.substring(0, 180)}…' : value}');
      }
    }
    return parts.join('; ');
  }

  Object? _redactSonarpadAiLogValue(Object? value, {String? key}) {
    final lower = key?.toLowerCase() ?? '';
    if (lower == 'code' ||
        lower.contains('token') ||
        lower == 'authorization' ||
        lower == 'upload_url' ||
        lower == 'uploadurl' ||
        lower == 'file_uri' ||
        lower == 'fileuri') {
      final text = value?.toString() ?? '';
      return '<redacted chars=${text.length} fingerprint=${_secretFingerprint(text)}>';
    }
    if (value is Map) {
      return <String, Object?>{
        for (final entry in value.entries)
          entry.key.toString(): _redactSonarpadAiLogValue(
            entry.value,
            key: entry.key.toString(),
          ),
      };
    }
    if (value is List) {
      return value
          .map((item) => _redactSonarpadAiLogValue(item))
          .toList(growable: false);
    }
    return value;
  }

  String _safeResponsePreview(String body, {int maxChars = 1200}) {
    if (body.isEmpty) return '<empty>';
    String safe;
    try {
      safe = jsonEncode(_redactSonarpadAiLogValue(jsonDecode(body)));
    } catch (_) {
      safe = body;
    }
    return safe.length <= maxChars ? safe : '${safe.substring(0, maxChars)}…';
  }

  String _sonarpadBodySummary(Map<String, Object?> body) {
    final keys = body.keys.toList()..sort();
    final parts = <String>['keys=${keys.join(',')}'];
    if (body.containsKey('mime_type')) parts.add('mime_type=${body['mime_type']}');
    if (body.containsKey('bytes')) parts.add('bytes=${body['bytes']}');
    if (body.containsKey('display_name')) {
      final name = body['display_name']?.toString() ?? '';
      parts.add('display_nameChars=${name.length} display_name=${p.basename(name)}');
    }
    if (body.containsKey('upload_id')) {
      final uploadId = body['upload_id']?.toString() ?? '';
      parts.add('uploadIdFingerprint=${_secretFingerprint(uploadId)}');
    }
    if (body.containsKey('file_name')) {
      final fileName = body['file_name']?.toString() ?? '';
      parts.add('fileNameChars=${fileName.length} fileNameFingerprint=${_secretFingerprint(fileName)}');
    }
    final systemInstruction = body['systemInstruction'];
    if (systemInstruction != null) {
      final text = systemInstruction.toString();
      parts.add('systemInstructionChars=${text.length} systemInstructionFingerprint=${_secretFingerprint(text)}');
    }
    final contents = body['contents'];
    if (contents is List) {
      var textChars = 0;
      var fileDataCount = 0;
      final fileHosts = <String>{};
      for (final item in contents) {
        if (item is! Map) continue;
        final rawParts = item['parts'];
        if (rawParts is! List) continue;
        for (final part in rawParts) {
          if (part is! Map) continue;
          if (part['text'] != null) textChars += part['text'].toString().length;
          final fileData = part['fileData'];
          if (fileData is Map) {
            fileDataCount++;
            final rawUri = fileData['fileUri']?.toString() ?? '';
            final parsed = Uri.tryParse(rawUri);
            if (parsed != null && parsed.host.isNotEmpty) fileHosts.add(parsed.host);
          }
        }
      }
      parts.add('contents=${contents.length} textChars=$textChars fileData=$fileDataCount fileHosts=${fileHosts.isEmpty ? 'none' : fileHosts.join(',')}');
    }
    final generationConfig = body['generationConfig'];
    if (generationConfig is Map) {
      parts.add('generationConfig=${jsonEncode(generationConfig)}');
    }
    final safety = body['safetySettings'];
    if (safety is List) parts.add('safetySettings=${safety.length}');
    return parts.join(' ');
  }

  String _responseHeaderDiagnostics(Map<String, String> headers) {
    const interesting = <String>{
      'content-type',
      'content-length',
      'date',
      'server',
      'x-request-id',
      'x-correlation-id',
      'x-trace-id',
      'cf-ray',
      'retry-after',
    };
    final parts = <String>[];
    for (final entry in headers.entries) {
      if (interesting.contains(entry.key.toLowerCase())) {
        parts.add('${entry.key}=${entry.value}');
      }
    }
    return parts.isEmpty ? '<none>' : parts.join('; ');
  }

  Future<void> _logSonarpadAi(String message) =>
      AppLogger.log('SONARPAD_AI_DIAG $message');

  void cancel() {
    if (_mixPreviewCompletion != null) {
      unawaited(cancelPreview());
      return;
    }
    if (_cancelRequested) return;
    _cancelRequested = true;
    _cancelSignal.complete();
    unawaited(AppLogger.log('Audio description mobile: cancellation requested'));
    _http.close();
    _httpClosed = true;
    for (final bridge in _activeEdgeTts) { bridge.cancel(); }
    final tts = _activeSystemTts;
    if (tts != null) {
      unawaited(tts.stop().catchError((Object error) {
        return AppLogger.log('Audio description mobile: TTS stop failed $error');
      }));
    }
    unawaited(FFmpegKit.cancel().catchError((Object error) {
      return AppLogger.log('Audio description mobile: FFmpeg cancel failed $error');
    }));
  }

  /// Cancels only this instance's mix preview and waits for its native work.
  /// Unlike [cancel], this never requests a global FFmpeg cancellation.
  Future<void> cancelPreview() async {
    final completion = _mixPreviewCompletion;
    if (completion == null) return;
    if (!_cancelRequested) {
      _cancelRequested = true;
      _cancelSignal.complete();
      for (final bridge in _activeEdgeTts) { bridge.cancel(); }
      final tts = _activeSystemTts;
      if (tts != null) {
        _mixPreviewTtsStop = tts
            .stop()
            .then<void>((_) {})
            .catchError(
              (Object error) => AppLogger.log(
                'Audio description mobile: preview TTS stop failed $error',
              ),
            );
      }
    }
    await completion.future;
  }

  /// Releases the single cached sample after stopping any active render.
  /// The caller must stop its player before invoking this method.
  Future<void> cleanupMixPreviewCache() async {
    await cancelPreview();
    final cache = _mixPreviewCache;
    _mixPreviewCache = null;
    if (cache != null && await cache.directory.exists()) {
      await cache.directory.delete(recursive: true);
    }
  }

  void _ensureHttpClient() {
    if (_httpClosed) {
      _http = http.Client();
      _httpClosed = false;
    }
  }

  void _resetCancellation() {
    _ensureHttpClient();
    _cancelRequested = false;
    _cancelSignal = Completer<void>();
  }

  void dispose() {
    _http.close();
  }

  Future<List<String>> fetchGeminiModels(String apiKey) async {
    _ensureHttpClient();
    final key = apiKey.trim();
    if (key.isEmpty) throw StateError('GEMINI_API_KEY_REQUIRED');
    final uri = Uri.parse('$_geminiBase/models').replace(
      queryParameters: <String, String>{'key': key},
    );
    final response = await _http.get(uri).timeout(const Duration(seconds: 45));
    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw HttpException(
        'Gemini models HTTP ${response.statusCode}: ${_short(response.body)}',
      );
    }
    final decoded = jsonDecode(response.body);
    final models = <String>[];
    if (decoded is Map && decoded['models'] is List) {
      for (final raw in decoded['models'] as List) {
        if (raw is! Map) continue;
        final methods = raw['supportedGenerationMethods'];
        if (methods is List && !methods.map((e) => '$e').contains('generateContent')) {
          continue;
        }
        final name = AudioDescriptionFallbacks.normalizeGeminiModelId(
          raw['name']?.toString() ?? '',
        );
        final lower = name.toLowerCase();
        if (name.isNotEmpty &&
            AudioDescriptionFallbacks.modelSupportsGenerateContent(raw) &&
            lower.contains('gemini') &&
            !lower.contains('embedding')) {
          models.add(name);
        }
      }
    }
    models.sort();
    return models.toSet().toList();
  }

  Future<String> activateSonarpadAi(String code) async {
    _ensureHttpClient();
    final trace = _nextSonarpadAiTrace('activate');
    final trimmed = code.trim();
    final savedCode = await AiAudioDescriptionPreferences.loadSonarpadCode();
    final deviceId = await AiAudioDescriptionPreferences.deviceId();
    final deviceName = '${Platform.operatingSystem} Sonarpad Mobile';
    await _logSonarpadAi(
      '$trace START endpoint=$_sonarpadAiBase/activate platform=${Platform.operatingSystem} '
      'osVersion=${Platform.operatingSystemVersion.replaceAll(RegExp(r'\s+'), ' ')} '
      'deviceName="$deviceName" code={${_sonarpadCodeDiagnostics(code)}} '
      'savedCodePresent=${savedCode != null && savedCode.isNotEmpty} '
      'savedCodeFingerprint=${savedCode == null ? 'none' : _secretFingerprint(savedCode)} '
      'inputMatchesSaved=${savedCode != null && trimmed == savedCode} '
      'deviceIdChars=${deviceId.length} deviceIdFingerprint=${_secretFingerprint(deviceId)}',
    );
    if (trimmed.isEmpty) {
      await _logSonarpadAi('$trace ABORT code empty after trim');
      throw StateError('SONARPAD_AI_CODE_REQUIRED');
    }
    final uri = Uri.parse('$_sonarpadAiBase/activate');
    final headers = const {
      'Content-Type': _sonarpadAiJsonContentType,
      'Accept': 'application/json',
      'User-Agent': _sonarpadAiUserAgent,
    };
    final body = <String, Object?>{
      'code': trimmed,
      'device_id': deviceId,
      'device_name': deviceName,
    };
    await _logSonarpadAi(
      '$trace REQUEST method=POST uri=${_safeUriForLog(uri)} timeout=60s '
      'headers={${_safeHeadersForLog(headers)}} '
      'jsonBytes=${utf8.encode(jsonEncode(body)).length} '
      'bodyKeys=${body.keys.join(',')} codeFingerprint=${_secretFingerprint(trimmed)} '
      'deviceIdFingerprint=${_secretFingerprint(deviceId)}',
    );
    final stopwatch = Stopwatch()..start();
    try {
      final response = await _http
          .post(
            uri,
            headers: headers,
            body: jsonEncode(body),
          )
          .timeout(const Duration(seconds: 60));
      stopwatch.stop();
      final errorCode = _sonarpadErrorCode(response.body);
      await _logSonarpadAi(
        '$trace RESPONSE status=${response.statusCode} elapsedMs=${stopwatch.elapsedMilliseconds} '
        'bodyBytes=${utf8.encode(response.body).length} errorCode=${errorCode ?? 'none'} '
        'headers={${_responseHeaderDiagnostics(response.headers)}} '
        'body=${_safeResponsePreview(response.body)}',
      );
      if (response.statusCode < 200 || response.statusCode >= 300) {
        await AppLogger.log(
          'Sonarpad AI activation failed HTTP ${response.statusCode}: ${_short(response.body)}',
        );
        await _logSonarpadAi(
          '$trace FAILURE classifiedHttp=${AudioDescriptionFallbacks.classifyHttp(statusCode: response.statusCode, body: response.body).name} '
          'errorCode=${errorCode ?? 'none'} codeFingerprint=${_secretFingerprint(trimmed)} '
          'deviceIdFingerprint=${_secretFingerprint(deviceId)}',
        );
        if (response.statusCode == 403 &&
            errorCode == 'device_limit_reached') {
          throw const SonarpadAiDeviceLimitReachedException();
        }
        throw HttpException(
          'Sonarpad AI HTTP ${response.statusCode}: ${_short(response.body)}',
        );
      }
      final decoded = jsonDecode(response.body);
      final token = _findString(decoded, const ['session_token', 'token']);
      await _logSonarpadAi(
        '$trace PARSE decodedType=${decoded.runtimeType} '
        'topKeys=${decoded is Map ? decoded.keys.map((e) => e.toString()).join(',') : 'n/a'} '
        'tokenPresent=${token != null} tokenDiag=${token == null ? 'none' : _tokenDiagnostics(token)}',
      );
      if (token == null || !token.startsWith('sst_')) {
        await AppLogger.log('Sonarpad AI activation returned an invalid session token');
        await _logSonarpadAi('$trace FAILURE invalid session token');
        throw StateError('SONARPAD_AI_TOKEN_MISSING');
      }
      await AiAudioDescriptionPreferences.saveSonarpadToken(token);
      await AiAudioDescriptionPreferences.saveSonarpadCode(trimmed);
      final verifyToken = await AiAudioDescriptionPreferences.loadSonarpadToken();
      final verifyCode = await AiAudioDescriptionPreferences.loadSonarpadCode();
      await _logSonarpadAi(
        '$trace PERSIST tokenSaved=${verifyToken == token} '
        'tokenFingerprint=${_secretFingerprint(token)} codeSaved=${verifyCode == trimmed} '
        'codeFingerprint=${_secretFingerprint(trimmed)}',
      );
      await AppLogger.log('Sonarpad AI activation succeeded');
      await _logSonarpadAi('$trace SUCCESS');
      return token;
    } catch (error, stackTrace) {
      if (stopwatch.isRunning) stopwatch.stop();
      await AppLogger.log('Sonarpad AI activation exception: $error');
      await _logSonarpadAi(
        '$trace EXCEPTION elapsedMs=${stopwatch.elapsedMilliseconds} '
        'type=${error.runtimeType} error=$error\n$stackTrace',
      );
      rethrow;
    }
  }

  Future<double> fetchSonarpadBalance({String? token, String? code}) async {
    _ensureHttpClient();
    final trace = _nextSonarpadAiTrace('account');
    var activeToken = token?.trim() ?? '';
    final savedCode = await AiAudioDescriptionPreferences.loadSonarpadCode();
    final requestedCode = code?.trim() ?? '';
    final accessCode = requestedCode.isNotEmpty ? requestedCode : savedCode ?? '';
    final savedToken = await AiAudioDescriptionPreferences.loadSonarpadToken() ?? '';
    await _logSonarpadAi(
      '$trace START explicitToken=${activeToken.isNotEmpty} '
      'explicitTokenDiag=${activeToken.isEmpty ? 'none' : _tokenDiagnostics(activeToken)} '
      'savedTokenPresent=${savedToken.isNotEmpty} '
      'savedTokenDiag=${savedToken.isEmpty ? 'none' : _tokenDiagnostics(savedToken)} '
      'requestedCodePresent=${requestedCode.isNotEmpty} '
      'requestedCodeFingerprint=${requestedCode.isEmpty ? 'none' : _secretFingerprint(requestedCode)} '
      'savedCodePresent=${savedCode != null && savedCode.isNotEmpty} '
      'savedCodeFingerprint=${savedCode == null ? 'none' : _secretFingerprint(savedCode)} '
      'selectedCodeSource=${requestedCode.isNotEmpty ? 'argument' : (savedCode != null ? 'saved' : 'none')}',
    );
    if (activeToken.isEmpty) {
      activeToken = savedToken;
      await _logSonarpadAi(
        '$trace TOKEN source=${activeToken.isEmpty ? 'none' : 'saved'} '
        'diag=${activeToken.isEmpty ? 'none' : _tokenDiagnostics(activeToken)}',
      );
    }
    if (activeToken.isEmpty) {
      if (accessCode.isEmpty) {
        await _logSonarpadAi('$trace ABORT no token and no access code');
        throw StateError('SONARPAD_AI_CODE_REQUIRED');
      }
      await _logSonarpadAi('$trace TOKEN activating because no token is available');
      activeToken = await activateSonarpadAi(accessCode);
    }

    Future<http.Response> requestAccount(String bearer, int attempt) async {
      final uri = Uri.parse('$_sonarpadAiBase/account');
      final headers = <String, String>{
        'Accept': 'application/json',
        'User-Agent': _sonarpadAiUserAgent,
        'Authorization': 'Bearer $bearer',
      };
      await _logSonarpadAi(
        '$trace REQUEST attempt=$attempt method=GET uri=${_safeUriForLog(uri)} '
        'headers={${_safeHeadersForLog(headers)}}',
      );
      final stopwatch = Stopwatch()..start();
      try {
        final response = await _http
            .get(uri, headers: headers)
            .timeout(const Duration(seconds: 60));
        stopwatch.stop();
        await _logSonarpadAi(
          '$trace RESPONSE attempt=$attempt status=${response.statusCode} '
          'elapsedMs=${stopwatch.elapsedMilliseconds} bodyBytes=${utf8.encode(response.body).length} '
          'headers={${_responseHeaderDiagnostics(response.headers)}} '
          'body=${_safeResponsePreview(response.body)}',
        );
        return response;
      } catch (error, stackTrace) {
        stopwatch.stop();
        await _logSonarpadAi(
          '$trace REQUEST_EXCEPTION attempt=$attempt elapsedMs=${stopwatch.elapsedMilliseconds} '
          'type=${error.runtimeType} error=$error\n$stackTrace',
        );
        rethrow;
      }
    }

    var response = await requestAccount(activeToken, 1);
    if (response.statusCode == 401 && accessCode.isNotEmpty) {
      await _logSonarpadAi(
        '$trace REAUTH account returned 401; clearing token and activating again '
        'codeFingerprint=${_secretFingerprint(accessCode)}',
      );
      await AiAudioDescriptionPreferences.clearSonarpadToken();
      activeToken = await activateSonarpadAi(accessCode);
      response = await requestAccount(activeToken, 2);
    }
    if (response.statusCode < 200 || response.statusCode >= 300) {
      await AppLogger.log(
        'Sonarpad AI account failed HTTP ${response.statusCode}: ${_short(response.body)}',
      );
      await _logSonarpadAi(
        '$trace FAILURE status=${response.statusCode} '
        'classification=${AudioDescriptionFallbacks.classifyHttp(statusCode: response.statusCode, body: response.body).name} '
        'errorCode=${_sonarpadErrorCode(response.body) ?? 'none'}',
      );
      throw HttpException(
        'Sonarpad AI account HTTP ${response.statusCode}: ${_short(response.body)}',
      );
    }
    final decoded = jsonDecode(response.body);
    if (decoded is! Map) {
      await _logSonarpadAi('$trace PARSE_FAILURE decodedType=${decoded.runtimeType}');
      throw const FormatException('Invalid Sonarpad AI account response');
    }
    final rawBalance = decoded['balance_eur'];
    final balance = rawBalance is num
        ? rawBalance.toDouble()
        : double.tryParse(rawBalance?.toString() ?? '');
    await _logSonarpadAi(
      '$trace PARSE topKeys=${decoded.keys.map((e) => e.toString()).join(',')} '
      'balancePresent=${rawBalance != null} balanceType=${rawBalance.runtimeType} '
      'balanceParsed=${balance != null}',
    );
    if (balance == null) {
      throw const FormatException('Missing Sonarpad AI balance');
    }
    await _logSonarpadAi('$trace SUCCESS account parsed');
    return balance;
  }

  Future<Directory> _characterCatalogDirectory() async {
    final documents = await getApplicationDocumentsDirectory();
    final directory = Directory(
      p.join(documents.path, 'Audiodescriptions', 'Catalogs'),
    );
    await directory.create(recursive: true);
    return directory;
  }

  String _catalogFileStem(String name) {
    var value = name
        .replaceAll(RegExp(r'[\\/:*?"<>|]+'), '_')
        .trim();
    value = value.replaceAll(RegExp(r'[. ]+$'), '').trim();
    if (value.isEmpty) value = 'characters';
    if (value.length > 120) value = value.substring(0, 120);
    return value;
  }

  Future<List<String>> listCharacterCatalogs() async {
    final visible = await _syncCatalogsFromSonarpadDocuments();
    final directory = await _characterCatalogDirectory();
    final catalogs = <String>[];
    await for (final entity in directory.list(followLinks: false)) {
      if (entity is! File || p.extension(entity.path).toLowerCase() != '.json') {
        continue;
      }
      if (visible != null && !visible.contains(p.basenameWithoutExtension(entity.path))) {
        continue;
      }
      try {
        final decoded = jsonDecode(await entity.readAsString());
        if (decoded is Map &&
            decoded['format']?.toString() == 'sonarpad-character-catalog' &&
            (decoded['version'] is num) &&
            (decoded['version'] as num).toInt() > 0) {
          final name = decoded['name']?.toString().trim() ?? '';
          catalogs.add(name.isEmpty ? p.basenameWithoutExtension(entity.path) : name);
        }
      } catch (_) {
        // Ignore invalid files; they must not break the creation screen.
      }
    }
    catalogs.sort((a, b) => a.toLowerCase().compareTo(b.toLowerCase()));
    return catalogs.toSet().toList();
  }

  Future<List<Map<String, Object?>>> loadCharacterCatalog(String name) async {
    final visible = await _syncCatalogsFromSonarpadDocuments();
    if (visible != null && !visible.contains(_catalogFileStem(name))) {
      return <Map<String, Object?>>[];
    }
    final directory = await _characterCatalogDirectory();
    final file = File(p.join(directory.path, '${_catalogFileStem(name)}.json'));
    if (!await file.exists()) return <Map<String, Object?>>[];
    final decoded = jsonDecode(await file.readAsString());
    if (decoded is! Map ||
        decoded['format']?.toString() != 'sonarpad-character-catalog' ||
        decoded['characters'] is! List) {
      throw const FormatException('Unsupported Sonarpad character catalog');
    }
    return _normalizeCatalogCharacters(decoded['characters'] as List);
  }

  Future<void> saveCharacterCatalog(
    String name,
    List<Map<String, Object?>> characters,
  ) async {
    final directory = await _characterCatalogDirectory();
    final file = File(p.join(directory.path, '${_catalogFileStem(name)}.json'));
    final visible = await _syncCatalogsFromSonarpadDocuments();
    String? createdAt;
    List<Map<String, Object?>> established = <Map<String, Object?>>[];
    if ((visible == null || visible.contains(_catalogFileStem(name))) &&
        await file.exists()) {
      try {
        final old = jsonDecode(await file.readAsString());
        if (old is Map) {
          createdAt = old['created_at_utc']?.toString();
          if (old['characters'] is List) {
            established = _normalizeCatalogCharacters(old['characters'] as List);
          }
        }
      } catch (_) {}
    }
    final merged = _mergeCatalogForPersistence(established, characters);
    final now = DateTime.now().toUtc().toIso8601String();
    final payload = <String, Object?>{
      'format': 'sonarpad-character-catalog',
      'version': 1,
      'name': name.trim(),
      'created_at_utc': createdAt?.trim().isNotEmpty == true ? createdAt : now,
      'updated_at_utc': now,
      'characters': merged,
    };
    final temporary = File('${file.path}.new');
    await temporary.writeAsString(
      const JsonEncoder.withIndent('  ').convert(payload),
      flush: true,
    );
    if (await file.exists()) await file.delete();
    await temporary.rename(file.path);
    try {
      await MediaExportDestinationService()
          .saveInSonarpadAudiodescriptionCatalogs(
        file.path,
        originalName: p.basename(file.path),
      );
    } catch (error, stackTrace) {
      await AppLogger.log(
        'Audio description mobile: catalog Documents mirror warning '
        'name="${name.trim()}" error=$error\n$stackTrace',
      );
    }
    await AppLogger.log(
      'Audio description mobile: character catalog saved '
      'name="${name.trim()}" entries=${merged.length}',
    );
  }

  // Documents is authoritative. Private copies are retained for recovery, but
  // must not resurrect catalogs that the user removed from the library.
  // null means the library could not be read, not that every catalog was deleted.
  Future<Set<String>?> _syncCatalogsFromSonarpadDocuments() async {
    try {
      final library = DocumentLibraryService();
      await library.load();
      final audioFolder = library.documents.where(
        (item) =>
            item.isFolder &&
            item.parentId == null &&
            item.displayName.trim().toLowerCase() == 'audiodescriptions',
      ).toList(growable: false);
      if (audioFolder.isEmpty) return <String>{};
      final catalogsFolder = library.documents.where(
        (item) =>
            item.isFolder &&
            item.parentId == audioFolder.first.id &&
            item.displayName.trim().toLowerCase() == 'catalogs',
      ).toList(growable: false);
      if (catalogsFolder.isEmpty) return <String>{};
      final directory = await _characterCatalogDirectory();
      final visible = <String>{};
      for (final item in library.documents.where(
        (item) =>
            !item.isFolder &&
            item.parentId == catalogsFolder.first.id &&
            item.extension.toLowerCase() == 'json',
      )) {
        try {
          final path = await library.resolveFilePath(item);
          final source = File(path);
          if (!await source.exists()) continue;
          final decoded = jsonDecode(await source.readAsString());
          if (decoded is! Map ||
              decoded['format']?.toString() != 'sonarpad-character-catalog' ||
              decoded['characters'] is! List) {
            continue;
          }
          final name = decoded['name']?.toString().trim();
          final stem = _catalogFileStem(
            name?.isNotEmpty == true ? name! : p.basenameWithoutExtension(path),
          );
          await source.copy(p.join(directory.path, '$stem.json'));
          visible.add(stem);
        } on FormatException {
          // Invalid JSON is not a catalog.
        }
      }
      return visible;
    } catch (error, stackTrace) {
      await AppLogger.log(
        'Audio description mobile: catalog Documents sync warning '
        'error=$error\n$stackTrace',
      );
      return null;
    }
  }

  Future<String> importCharacterCatalog(String filePath) async {
    final source = File(filePath);
    if (!await source.exists()) {
      throw FileSystemException('Character catalog not found', filePath);
    }
    final decoded = jsonDecode(await source.readAsString());
    if (decoded is! Map ||
        decoded['format']?.toString() != 'sonarpad-character-catalog' ||
        decoded['characters'] is! List) {
      throw const FormatException('Unsupported Sonarpad character catalog');
    }
    final suggestedName = decoded['name']?.toString().trim();
    final name = suggestedName?.isNotEmpty == true
        ? suggestedName!
        : p.basenameWithoutExtension(filePath);
    final characters = _normalizeCatalogCharacters(decoded['characters'] as List);
    if (characters.isEmpty) {
      throw const FormatException('Empty Sonarpad character catalog');
    }
    await saveCharacterCatalog(name, characters);
    return name;
  }

  List<Map<String, Object?>> _normalizeCatalogCharacters(List<dynamic> input) {
    final normalized = <Map<String, Object?>>[];
    for (final raw in input) {
      if (raw is! Map) continue;
      final name = raw['name']?.toString().replaceAll(RegExp(r'\s+'), ' ').trim() ?? '';
      final description =
          raw['description']?.toString().replaceAll(RegExp(r'\s+'), ' ').trim() ?? '';
      if (name.isEmpty || description.isEmpty) continue;
      normalized.add(<String, Object?>{
        'id': raw['id']?.toString().trim() ?? '',
        'name': name,
        'description': description,
        if (raw['anilist'] is Map) 'anilist': Map<String, Object?>.from(raw['anilist'] as Map),
        if (raw['tmdb'] is Map) 'tmdb': Map<String, Object?>.from(raw['tmdb'] as Map),
        if (raw['provisional'] == true) 'provisional': true,
      });
    }
    return AudioDescriptionFallbacks.mergeCharacterCatalog(
      const <Map<String, Object?>>[],
      normalized,
      maxCharacters: 96,
    );
  }

  List<Map<String, Object?>> _mergeCatalogForPersistence(
    List<Map<String, Object?>> established,
    List<Map<String, Object?>> incoming,
  ) {
    return AudioDescriptionFallbacks.mergeCharacterCatalog(
      _normalizeCatalogCharacters(incoming.any((item) => AudioDescriptionFallbacks.hasCharacterReference(item))
          ? established.where((item) => !AudioDescriptionFallbacks.hasCharacterReference(item)).toList() : established),
      _normalizeCatalogCharacters(incoming),
      maxCharacters: 96,
    );
  }

  String _safeCharacterId(String name) => name
      .toLowerCase()
      .replaceAll(RegExp(r'[^a-z0-9]+'), '_')
      .replaceAll(RegExp(r'^_+|_+$'), '');

  Future<AiAudioDescriptionResult> create({
    required String sourcePath,
    required AiAudioDescriptionSettings settings,
    required void Function(AiAudioDescriptionProgress progress) onProgress,
    AiAudioDescriptionHighDemandCallback? onHighDemand,
    AiAudioDescriptionQuotaCallback? onQuota,
    AiAudioDescriptionBriefRetryCallback? onBriefRetry,
    AiAudioDescriptionOverlapConsentCallback? onOverlapConsent,
    AiAudioDescriptionResumeCallback? onResumeCheckpoint,
    bool requireCheckpoint = false,
    List<Map<String, Object?>>? tmdbCharacters,
  }) async {
    _resetCancellation();
    _tmdbParts.clear();
    _tmdbCandidates.clear();
    _tmdbUploadIds.clear();
    final source = File(sourcePath);
    if (!await source.exists()) throw StateError('AUDIO_DESCRIPTION_SOURCE_MISSING');
    if (settings.provider == 'sonarpad') {
      final sourceLength = await source.length();
      final savedCode = await AiAudioDescriptionPreferences.loadSonarpadCode();
      final savedToken = await AiAudioDescriptionPreferences.loadSonarpadToken();
      await _logSonarpadAi(
        'CREATE START source=${p.basename(sourcePath)} bytes=$sourceLength '
        'language=${settings.languageCode} verbosity=${settings.verbosity} '
        'extended=${settings.allowExtendedPauses} nonverbal=${settings.allowNonverbalVocals} characters=${settings.recognizeCharacters} '
        'screenText=${settings.recognizeScreenText} keepCatalog=${settings.keepCharacterCatalog} '
        'saveProject=${settings.saveProject} createVideo=${settings.createVideoOutput} '
        'ttsEngine=${settings.ttsEngine} modelHint=${settings.geminiModel} '
        'inputCode={${_sonarpadCodeDiagnostics(settings.sonarpadCode)}} '
        'savedCodePresent=${savedCode != null} '
        'savedCodeFingerprint=${savedCode == null ? 'none' : _secretFingerprint(savedCode)} '
        'savedTokenPresent=${savedToken != null} '
        'savedTokenDiag=${savedToken == null ? 'none' : _tokenDiagnostics(savedToken)}',
      );
    }
    await AiAudioDescriptionPreferences.save(settings);
    if (settings.provider == 'sonarpad') {
      final persistedCode = await AiAudioDescriptionPreferences.loadSonarpadCode();
      await _logSonarpadAi(
        'CREATE preferences saved provider=sonarpad codePresent=${persistedCode != null} '
        'codeFingerprint=${persistedCode == null ? 'none' : _secretFingerprint(persistedCode)} '
        'matchesInput=${persistedCode == settings.sonarpadCode.trim()}',
      );
    }

    final operationDir = await _createOperationDirectory();
    final canonicalWav = p.join(operationDir.path, 'analysis.wav');
    final ttsDir = Directory(p.join(operationDir.path, 'tts'));
    final chunksDir = Directory(p.join(operationDir.path, 'visual_chunks'));
    await ttsDir.create(recursive: true);
    await chunksDir.create(recursive: true);

    bool? oldWakelock;
    try {
      oldWakelock = await WakelockPlus.enabled;
      await WakelockPlus.enable();
      await AppLogger.log(
        'Audio description mobile: wakelock enabled previous=$oldWakelock',
      );
    } catch (error, stackTrace) {
      oldWakelock = null;
      await AppLogger.log(
        'Audio description mobile: wakelock enable failed error=$error\n$stackTrace',
      );
    }

    try {
      _emit(onProgress, 'preparing', 0.01);
      final probe = await _probe(sourcePath, audioStreamIndex: settings.audioStreamIndex);
      _checkCancel();
      await _prepareCanonicalWav(
        sourcePath: sourcePath,
        outputPath: canonicalWav,
        durationSec: probe.durationSec,
        hasAudio: probe.hasAudio,
        audioStreamIndex: settings.audioStreamIndex,
      );

      _emit(onProgress, 'pyannote', 0.06);
      final pyannote = await PyannoteMobileService.instance.analyzeCanonicalWav(
        canonicalWav,
        paddingSec: PyannoteMobileService.defaultPaddingSec,
        collectNonverbalCandidates: settings.allowNonverbalVocals,
        checkCancelled: _checkCancel,
        onProgress: (value) {
          _emit(onProgress, 'pyannote', 0.06 + value * 0.16);
        },
      );
      _checkCancel();

      final dialogueProtectedIntervals = settings.allowDialogueOverlap
          ? const <PyannoteInterval>[] : pyannote.protectedIntervals;
      var slots = _safeSlots(pyannote.durationSec, dialogueProtectedIntervals);
      final nonverbalCandidates = settings.allowNonverbalVocals && !settings.allowDialogueOverlap
          ? pyannote.nonverbalCandidates
          : const <PyannoteNonverbalCandidate>[];
      final approvedNonverbalIds = <String>{};
      await AppLogger.log(
        'Audio description mobile: pyannote complete duration=${pyannote.durationSec.toStringAsFixed(3)} '
        'protected=${dialogueProtectedIntervals.length} slots=${slots.length} '
        'dialogueOverlap=${settings.allowDialogueOverlap}',
      );

      final token = settings.provider == 'sonarpad'
          ? await _ensureSonarpadToken(settings.sonarpadCode)
          : null;
      if (settings.provider == 'sonarpad') {
        await _logSonarpadAi(
          'CREATE token ready ${token == null ? 'none' : _tokenDiagnostics(token)} '
          'duration=${pyannote.durationSec.toStringAsFixed(3)} slots=${slots.length}',
        );
      }
      final chunkCount = math.max(
        1,
        (pyannote.durationSec / _visualChunkSeconds).ceil(),
      );
      final descriptions = <_GeneratedDescription>[];
      var effectiveCharacterCatalogName = settings.characterCatalogName?.trim();
      final loadedGlossary = settings.recognizeCharacters &&
              settings.keepCharacterCatalog &&
              effectiveCharacterCatalogName != null &&
              effectiveCharacterCatalogName.isNotEmpty
          ? await loadCharacterCatalog(effectiveCharacterCatalogName)
          : <Map<String, Object?>>[];
      if (tmdbCharacters != null && settings.recognizeCharacters) {
        loadedGlossary.removeWhere((item) => AudioDescriptionFallbacks.hasCharacterReference(item));
        loadedGlossary.addAll(tmdbCharacters);
      }
      // Windows parity: the established character continuity collection stays
      // mutable for the whole generation. A catalog loaded from JSON must not
      // become a fixed-length Dart list, because every accepted chunk can add
      // or merge newly observed character information.
      final glossary = List<Map<String, Object?>>.of(
        loadedGlossary,
        growable: true,
      );
      var activeGeminiModel = AudioDescriptionFallbacks.normalizeGeminiModelId(
        settings.geminiModel,
      );
      var startChunk = 0;

      final checkpoint = await _loadCheckpoint(
        sourcePath: sourcePath,
        customInstructions: settings.customInstructions.trim(),
        audioStreamIndex: settings.audioStreamIndex,
        durationSec: pyannote.durationSec,
        chunkCount: chunkCount,
        allowNonverbalVocals: settings.allowNonverbalVocals,
        allowDialogueOverlap: settings.allowDialogueOverlap,
      );
      if (requireCheckpoint && checkpoint == null) {
        throw const AudioDescriptionResumeUnavailableException();
      }
      if (checkpoint != null) {
        final resume = requireCheckpoint || onResumeCheckpoint == null
            ? true
            : await onResumeCheckpoint(checkpoint.path);
        if (resume) {
          // Bitrate and source gain are export-only settings. Keep the current
          // UI choices when resuming; accepted AI chunks are independent of them.
          if (checkpoint.customInstructions.isNotEmpty) {
            settings = settings.copyWith(customInstructions: checkpoint.customInstructions);
          }
          startChunk = checkpoint.completedChunks.clamp(0, chunkCount);
          descriptions.addAll(checkpoint.descriptions);
          if (settings.allowNonverbalVocals) approvedNonverbalIds.addAll(checkpoint.approvedNonverbalIds);
          final checkpointCatalogName = checkpoint.characterCatalogName?.trim() ?? '';
          if (settings.recognizeCharacters &&
              checkpoint.keepCharacterCatalog &&
              checkpointCatalogName.isNotEmpty) {
            effectiveCharacterCatalogName = checkpointCatalogName;
            glossary
              ..clear()
              ..addAll(await loadCharacterCatalog(checkpointCatalogName));
            await AiAudioDescriptionPreferences.saveCharacterCatalogPreference(
              recognizeCharacters: true,
              keepCatalog: true,
              catalogName: checkpointCatalogName,
            );
          }
          _mergeGlossary(glossary, checkpoint.glossary);
          if (checkpoint.model.trim().isNotEmpty && settings.provider == 'gemini') {
            activeGeminiModel = AudioDescriptionFallbacks.normalizeGeminiModelId(
              checkpoint.model,
            );
          }
          await AppLogger.log(
            'Audio description mobile: resumed checkpoint chunks=$startChunk/$chunkCount '
            'descriptions=${descriptions.length}',
          );
        } else {
          await _deleteCheckpoint(sourcePath);
        }
      }

      if (glossary.isNotEmpty) {
        await AppLogger.log(
          'Audio description mobile: loaded/merged character catalog '
          'name="$effectiveCharacterCatalogName" entries=${glossary.length}',
        );
      }

      if (settings.recognizeCharacters) {
        await _prepareTmdbReferences(glossary, settings, token);
      }
      for (var chunkIndex = startChunk; chunkIndex < chunkCount; chunkIndex++) {
        _checkCancel();
        final chunkStart = chunkIndex * _visualChunkSeconds;
        final chunkEnd = math.min(
          pyannote.durationSec,
          chunkStart + _visualChunkSeconds,
        );
        final chunkSlots = slots.where((slot) {
          final midpoint = (slot.start + slot.end) / 2.0;
          return midpoint >= chunkStart && midpoint < chunkEnd;
        }).toList();

        final chunkNonverbal = <PyannoteNonverbalCandidate>[
          for (final candidate in nonverbalCandidates)
            // Reject candidates spanning chunk boundaries: Gemini must hear
            // the *entire* sound before it can authorize any overlap.
            if (candidate.start >= chunkStart && candidate.end <= chunkEnd)
              candidate,
        ];
        if (chunkSlots.isNotEmpty || chunkNonverbal.isNotEmpty) {
          _emit(
            onProgress,
            'preparing_chunk',
            0.23 + (chunkIndex / chunkCount) * 0.30,
            detail: '${chunkIndex + 1}/$chunkCount',
          );
          _emit(
            onProgress,
            'gemini',
            0.25 + (chunkIndex / chunkCount) * 0.34,
            detail: '${chunkIndex + 1}/$chunkCount',
          );
          final processed = await _processChunkWithFallbacks(
            restartRanges: AudioDescriptionFallbacks.narrationRestartRanges(
              slots.where((slot) => slot.mandatory)
                  .map((slot) => AdTimeRange(slot.start, slot.end)),
              chunkStart, chunkEnd,
            ),
            sourcePath: sourcePath,
            chunksDir: chunksDir,
            chunkIndex: chunkIndex,
            chunkStart: chunkStart,
            chunkEnd: chunkEnd,
            hasAudio: probe.hasAudio,
            settings: settings,
            sonarpadToken: token,
            activeGeminiModel: activeGeminiModel,
            chunkSlots: chunkSlots,
            nonverbalCandidates: chunkNonverbal,
            glossary: glossary,
            recentDescriptions: descriptions,
            onHighDemand: onHighDemand,
            onQuota: onQuota,
          );
          if (settings.provider == 'gemini' &&
              processed.model.trim().isNotEmpty &&
              processed.model != activeGeminiModel) {
            activeGeminiModel = processed.model;
            await AiAudioDescriptionPreferences.saveGeminiModel(activeGeminiModel);
          } else {
            activeGeminiModel = processed.model;
          }
          descriptions.addAll(processed.parsed.descriptions);
          if (settings.allowNonverbalVocals) {
            approvedNonverbalIds.addAll(processed.parsed.verifiedNonverbalIds);
            await AppLogger.log('Audio description mobile: optional nonverbal chunk '
                '${chunkIndex + 1}/$chunkCount candidates=${chunkNonverbal.length} '
                'Gemini-approved=${processed.parsed.verifiedNonverbalIds.length}');
          }
          if (settings.recognizeCharacters) {
            _mergeGlossary(glossary, processed.parsed.glossary);
          }
          await AppLogger.log(
            'Audio description mobile: chunk ${chunkIndex + 1}/$chunkCount '
            'parsed=${processed.parsed.descriptions.length} glossary=${glossary.length} '
            'model=$activeGeminiModel',
          );
        }

        // Checkpoint only after the chunk is fully accepted. Cancellation or
        // later failures therefore resume from the last known-good boundary.
        await _saveCheckpoint(
          sourcePath: sourcePath,
          audioStreamIndex: settings.audioStreamIndex,
          durationSec: pyannote.durationSec,
          chunkCount: chunkCount,
          completedChunks: chunkIndex + 1,
          customInstructions: settings.customInstructions.trim(),
          geminiModel: activeGeminiModel,
          keepCharacterCatalog: settings.recognizeCharacters && settings.keepCharacterCatalog,
          characterCatalogName: effectiveCharacterCatalogName,
          bitrateKbps: settings.bitrateKbps,
          sourceVolume: settings.sourceVolume,
          descriptions: descriptions,
          glossary: glossary,
          allowNonverbalVocals: settings.allowNonverbalVocals,
          allowDialogueOverlap: settings.allowDialogueOverlap,
          approvedNonverbalIds: approvedNonverbalIds,
        );
      }

      _checkCancel();
      var normalized = _dedupeDescriptions(descriptions);
      if (settings.recognizeCharacters) {
        normalized = _suppressRepeatedLeadingCharacterNames(
          normalized, glossary, languageCode: settings.languageCode,
        );
      }
      if (normalized.isEmpty) {
        throw StateError('AUDIO_DESCRIPTION_NO_DESCRIPTIONS');
      }

      final effectiveProtectedIntervals = settings.allowDialogueOverlap
          ? const <PyannoteInterval>[]
          : settings.allowNonverbalVocals
          ? protectedIntervalsAfterVerifiedNonverbal(
              original: pyannote.protectedIntervals,
              candidates: nonverbalCandidates,
              approvedIds: approvedNonverbalIds,
              durationSec: pyannote.durationSec,
            )
          : pyannote.protectedIntervals;
      if (settings.allowNonverbalVocals) {
        slots = _safeSlots(pyannote.durationSec, effectiveProtectedIntervals);
        await AppLogger.log('Audio description mobile: optional nonverbal '
            'approved=${approvedNonverbalIds.length} '
            'protectedIntervals=${effectiveProtectedIntervals.length} '
            'safeSlots=${slots.length}; unapproved speech remains protected');
      }

      _emit(onProgress, 'tts', 0.61);
      var placementSettings = settings.copyWith(
        keepCharacterCatalog: settings.recognizeCharacters && settings.keepCharacterCatalog,
        characterCatalogName: effectiveCharacterCatalogName,
      );
      var placements = await _synthesizeAndPlace(
        settings: placementSettings,
        descriptions: normalized,
        slots: slots,
        ttsDir: ttsDir,
        mediaDurationSec: pyannote.durationSec,
        onProgress: onProgress,
      );
      _checkCancel();

      var inserted = placements.where((item) => item.included).toList();
      var excluded = placements.where((item) => !item.included).toList();
      var safeSpaceExhausted = AudioDescriptionFallbacks.shouldEscalateNoSafeSpace(
        excluded.map((item) => item.reason),
      );
      var mayOfferOverlap = settings.verbosity == 'short' && safeSpaceExhausted;

      // Windows parity: when the normal analysis generated usable visual
      // descriptions but none fit safely, offer one isolated Brief retry
      // BEFORE ever asking permission to narrate over dialogue. Declining the
      // Brief retry ends safely; it must not silently escalate to overlap.
      if (inserted.isEmpty &&
          safeSpaceExhausted &&
          settings.verbosity != 'short' &&
          onBriefRetry != null) {
        final retryBrief = await onBriefRetry();
        _checkCancel();
        if (retryBrief) {
          _emit(onProgress, 'brief_retry', 0.55);
          final briefSettings = settings.copyWith(verbosity: 'short');
          final brief = await _runBriefVisualRetry(
            sourcePath: sourcePath,
            probe: probe,
            settings: briefSettings,
            slots: slots,
            chunksDir: chunksDir,
            sonarpadToken: token,
            initialGeminiModel: activeGeminiModel,
            initialGlossary: glossary,
            onProgress: onProgress,
            onHighDemand: onHighDemand,
            onQuota: onQuota,
          );
          normalized = brief.descriptions;
          activeGeminiModel = brief.model;
          if (settings.provider == 'gemini' && activeGeminiModel.isNotEmpty) {
            await AiAudioDescriptionPreferences.saveGeminiModel(activeGeminiModel);
          }
          if (settings.recognizeCharacters) {
            glossary
              ..clear()
              ..addAll(brief.glossary);
          }
          if (normalized.isNotEmpty) {
            placementSettings = briefSettings;
            placements = await _synthesizeAndPlace(
              settings: placementSettings,
              descriptions: normalized,
              slots: slots,
              ttsDir: ttsDir,
              mediaDurationSec: pyannote.durationSec,
              onProgress: onProgress,
            );
            inserted = placements.where((item) => item.included).toList();
            excluded = placements.where((item) => !item.included).toList();
            safeSpaceExhausted =
                AudioDescriptionFallbacks.shouldEscalateNoSafeSpace(
              excluded.map((item) => item.reason),
            );
            mayOfferOverlap = inserted.isEmpty && safeSpaceExhausted;
          } else {
            mayOfferOverlap = false;
          }
          await AppLogger.log(
            'Audio description mobile: isolated Brief retry completed '
            'generated=${normalized.length} inserted=${inserted.length}',
          );
        } else {
          await AppLogger.log(
            'Audio description mobile: isolated Brief retry declined; '
            'dialogue-overlap fallback will not be offered',
          );
          mayOfferOverlap = false;
        }
      }

      if (inserted.isEmpty && mayOfferOverlap && onOverlapConsent != null) {
        final consent = await onOverlapConsent();
        _checkCancel();
        if (consent) {
          placements = await _synthesizeAndPlace(
            settings: placementSettings,
            descriptions: normalized,
            slots: slots,
            ttsDir: ttsDir,
            mediaDurationSec: pyannote.durationSec,
            onProgress: onProgress,
            allowDialogueOverlap: true,
          );
          inserted = placements.where((item) => item.included).toList();
          excluded = placements.where((item) => !item.included).toList();
          await AppLogger.log(
            'Audio description mobile: explicit dialogue-overlap fallback '
            'accepted inserted=${inserted.length}',
          );
        }
      }
      if (inserted.isEmpty) {
        final unexpectedPlacementFailure = excluded.any(
          (item) => item.reason != 'no_safe_space_after_exact_tts' &&
              item.reason != 'dialogue_overlap_shift_exceeded',
        );
        if (unexpectedPlacementFailure) {
          throw StateError('AUDIO_DESCRIPTION_TTS_OR_PLACEMENT_FAILED');
        }
        throw StateError('AUDIO_DESCRIPTION_NO_FITTING_DESCRIPTIONS');
      }

      _emit(onProgress, 'mixing', 0.88);
      final cleanBase = _safeBaseName(p.basenameWithoutExtension(sourcePath));
      final mixedMp3Path =
          p.join(operationDir.path, '${cleanBase}_audiodescritto.mp3');
      await _renderFinalMp3(
        sourcePath: sourcePath,
        audioStreamIndex: settings.audioStreamIndex,
        outputPath: mixedMp3Path,
        sourceDurationSec: probe.durationSec,
        hasAudio: probe.hasAudio,
        placements: inserted,
        bitrateKbps: placementSettings.bitrateKbps,
        sourceVolume: placementSettings.sourceVolume,
        onProgress: (value) => _emit(onProgress, 'mixing', 0.88 + value * 0.08),
      );
      final mixedMp3 = File(mixedMp3Path);
      if (!await mixedMp3.exists() || await mixedMp3.length() < 1024) {
        throw StateError('AUDIO_DESCRIPTION_OUTPUT_INVALID');
      }

      var outputPath = mixedMp3Path;
      if (settings.createVideoOutput) {
        if (settings.allowExtendedPauses) {
          throw StateError('AUDIO_DESCRIPTION_VIDEO_EXTENDED_PAUSES_UNSUPPORTED');
        }
        _emit(onProgress, 'mixing', 0.97);
        outputPath = await _muxAudioDescriptionIntoVideo(
          sourcePath: sourcePath,
          audioPath: mixedMp3Path,
          outputBasePath: p.join(
            operationDir.path,
            '${cleanBase}_audiodescritto',
          ),
          durationSec: probe.durationSec,
        );
        if (outputPath != mixedMp3Path) {
          try {
            if (await mixedMp3.exists()) await mixedMp3.delete();
          } catch (_) {}
        }
      }
      final output = File(outputPath);
      if (!await output.exists() || await output.length() < 1024) {
        throw StateError('AUDIO_DESCRIPTION_OUTPUT_INVALID');
      }

      String? characterCatalogWarning;
      if (settings.recognizeCharacters &&
          settings.keepCharacterCatalog &&
          effectiveCharacterCatalogName != null &&
          effectiveCharacterCatalogName.isNotEmpty) {
        try {
          await saveCharacterCatalog(effectiveCharacterCatalogName, glossary);
        } catch (error, stackTrace) {
          characterCatalogWarning = error.toString();
          await AppLogger.log(
            'Audio description mobile: character catalog save warning '
            'name="$effectiveCharacterCatalogName" error=$error\n$stackTrace',
          );
        }
      }

      String? projectPath;
      if (settings.saveProject) {
        projectPath = p.join(
          operationDir.path,
          '${cleanBase}_audiodescritto.sonarpad-ad.json',
        );
        await _writeProject(
          projectPath: projectPath,
          sourcePath: sourcePath,
          outputMp3Path: outputPath,
          outputIsVideo: settings.createVideoOutput,
          settings: placementSettings,
          effectiveGeminiModel: activeGeminiModel,
          pyannote: pyannote,
          effectiveProtectedIntervals: effectiveProtectedIntervals,
          glossary: glossary,
          placements: placements,
        );
      }

      try {
        if (await File(canonicalWav).exists()) await File(canonicalWav).delete();
        if (await ttsDir.exists()) await ttsDir.delete(recursive: true);
        if (await chunksDir.exists()) await chunksDir.delete(recursive: true);
      } catch (_) {}

      await _deleteCheckpoint(sourcePath);
      _checkCancel();
      await AppLogger.log(
        'Audio description mobile: result ready path="$outputPath" '
        'bytes=${await output.length()} project="$projectPath" storage=persistent',
      );
      _emit(onProgress, 'completed', 1.0);
      return AiAudioDescriptionResult(
        mp3Path: outputPath,
        projectPath: projectPath,
        generatedDescriptions: normalized.length,
        insertedDescriptions: inserted.length,
        excludedDescriptions: excluded.length,
        characterCatalogWarning: characterCatalogWarning,
      );
    } catch (error, stackTrace) {
      await AppLogger.log(_cancelRequested
          ? 'Audio description mobile: cancellation cleanup started'
          : 'Audio description mobile: FAILED $error\n$stackTrace');
      try {
        if (await operationDir.exists()) await operationDir.delete(recursive: true);
      } catch (_) {}
      if (_cancelRequested) {
        await AppLogger.log('Audio description mobile: cancellation completed');
      }
      _checkCancel();
      rethrow;
    } finally {
      await _cleanupTmdbReferences();
      _activeEdgeTts.clear();
      _activeSystemTts = null;
      if (oldWakelock != null) {
        try {
          if (oldWakelock) {
            await WakelockPlus.enable();
          } else {
            await WakelockPlus.disable();
          }
          await AppLogger.log(
            'Audio description mobile: wakelock restored enabled=$oldWakelock',
          );
        } catch (error, stackTrace) {
          await AppLogger.log(
            'Audio description mobile: wakelock restore failed error=$error\n$stackTrace',
          );
        }
      }
    }
  }

  Future<List<AudioDescriptionSourceTrack>> sourceAudioTracks(String path) async {
    final session = await FFprobeKit.getMediaInformation(path);
    final info = session.getMediaInformation();
    if (!ReturnCode.isSuccess(await session.getReturnCode()) || info == null) {
      throw StateError('AUDIO_DESCRIPTION_PROBE_FAILED');
    }
    return [
      for (final stream in info.getStreams())
        if (stream.getType() == 'audio' && stream.getIndex() != null)
          sourceAudioTrackFromProperties(stream.getAllProperties() ?? {}),
    ];
  }

  static AudioDescriptionSourceTrack sourceAudioTrackFromProperties(Map<dynamic, dynamic> data) {
    final tags = data['tags'] is Map ? data['tags'] as Map : const {};
    final disposition = data['disposition'] is Map ? data['disposition'] as Map : const {};
    final index = (data['index'] as num).toInt();
    final details = [tags['language'], tags['title'], data['codec_name'], data['channel_layout']]
        .where((value) => value != null && value.toString().trim().isNotEmpty)
        .map((value) => value.toString()).join(' · ');
    return AudioDescriptionSourceTrack(index, '${index + 1}${details.isEmpty ? '' : ' · $details'}',
        isDefault: disposition['default'] == 1);
  }

  Future<_ProbeInfo> _probe(String path, {int? audioStreamIndex}) async {
    _checkCancel();
    final session = await FFprobeKit.getMediaInformation(path);
    _checkCancel();
    final code = await session.getReturnCode();
    final info = session.getMediaInformation();
    if (!ReturnCode.isSuccess(code) || info == null) {
      throw StateError('AUDIO_DESCRIPTION_PROBE_FAILED');
    }
    final measuredDuration = double.tryParse(info.getDuration() ?? '') ?? 0.0;
    final formatStart = double.tryParse(info.getStartTime() ?? '') ?? 0.0;
    final duration = AudioDescriptionFallbacks.normalizeSourceDuration(
      path: path,
      measuredDurationSec: measuredDuration,
      formatStartSec: formatStart,
      chunkSeconds: _visualChunkSeconds,
    );
    if (duration <= 0) throw StateError('AUDIO_DESCRIPTION_DURATION_INVALID');
    if ((duration - measuredDuration).abs() > 0.001) {
      await AppLogger.log(
        'Audio description mobile: normalized Matroska/WebM duration '
        'measured=$measuredDuration start=$formatStart local=$duration',
      );
    }
    if (audioStreamIndex != null && !info.getStreams().any((stream) =>
        stream.getType() == 'audio' && stream.getIndex() == audioStreamIndex)) {
      throw StateError('AUDIO_DESCRIPTION_AUDIO_TRACK_MISSING');
    }
    final hasAudio = info.getStreams().any((stream) => stream.getType() == 'audio');
    final hasVideo = info.getStreams().any((stream) => stream.getType() == 'video');
    if (!hasVideo) throw StateError('AUDIO_DESCRIPTION_VIDEO_REQUIRED');
    return _ProbeInfo(durationSec: duration, hasAudio: hasAudio);
  }

  Future<void> _prepareCanonicalWav({
    required String sourcePath,
    required String outputPath,
    required double durationSec,
    required bool hasAudio,
    int? audioStreamIndex,
  }) async {
    final args = hasAudio
        ? <String>[
            '-y', '-hide_banner', '-loglevel', 'error', '-i', sourcePath,
            if (audioStreamIndex != null) ...['-map', '0:$audioStreamIndex'],
            '-vn', '-map_metadata', '-1', '-ac', '1', '-ar', '16000',
            '-c:a', 'pcm_s16le', '-f', 'wav', outputPath,
          ]
        : <String>[
            '-y', '-hide_banner', '-loglevel', 'error', '-f', 'lavfi',
            '-i', 'anullsrc=r=16000:cl=mono', '-t', durationSec.toStringAsFixed(3),
            '-c:a', 'pcm_s16le', '-f', 'wav', outputPath,
          ];
    await _runFfmpeg(args, 'canonical wav');
  }

  Future<void> _prepareVisualChunk({
    required String sourcePath,
    required String outputPath,
    required double startSec,
    required double durationSec,
    required bool hasAudio,
    int? audioStreamIndex,
    AdMediaFallbackStage stage = AdMediaFallbackStage.normal,
    bool allowOriginalReuse = true,
  }) async {
    _checkCancel();

    // Fast path for the common SonarTube/mobile case: a short MP4 is already
    // a provider-compatible visual chunk. Re-encoding it with the software
    // MPEG-4 encoder can be much slower than the video itself on iOS. Keep
    // the compatibility ladder intact: if the provider rejects this original
    // MP4, _processChunkWithFallbacks will move to compact/compatibility and
    // perform the normal transcode.
    if (allowOriginalReuse && audioStreamIndex == null && stage == AdMediaFallbackStage.normal) {
      final source = File(sourcePath);
      final sourceBytes = await source.length();
      if (AudioDescriptionFallbacks.canReuseOriginalShortMp4(
        sourcePath: sourcePath,
        startSec: startSec,
        durationSec: durationSec,
        sourceBytes: sourceBytes,
        chunkSeconds: _visualChunkSeconds,
      )) {
        await AppLogger.log(
          'Audio description mobile: visual chunk normal fast-copy '
          'duration=${durationSec.toStringAsFixed(3)} bytes=$sourceBytes',
        );
        _checkCancel();
        await source.copy(outputPath);
        _checkCancel();
        return;
      }
    }

    final isCompact = stage == AdMediaFallbackStage.compact;
    final isNormalized = stage == AdMediaFallbackStage.normalized;
    final isCompatibility =
        stage == AdMediaFallbackStage.compatibility || isNormalized;
    final includeAudio = hasAudio && (!isCompatibility || isNormalized);
    final scale = isCompatibility ? 'scale=480:-2,fps=3' :
        isCompact ? 'scale=480:-2,fps=4' : 'scale=640:-2,fps=5';
    final videoBitrate = isCompatibility ? '170k' : isCompact ? '210k' : '300k';
    final maxrate = isCompatibility ? '210k' : isCompact ? '250k' : '360k';
    final bufsize = isCompatibility ? '420k' : isCompact ? '500k' : '720k';

    List<String> command({required bool audio}) => <String>[
      '-y', '-hide_banner', '-loglevel', 'error',
      // Same intent as the native Windows packet-timestamp repair: generate
      // timestamps when AVI/MKV inputs are missing them and discard corrupt
      // packets instead of poisoning the whole chunk.
      '-fflags', '+genpts+discardcorrupt',
      '-ss', startSec.toStringAsFixed(3), '-i', sourcePath,
      '-t', durationSec.toStringAsFixed(3),
      '-map', '0:v:0',
      if (audio) ...['-map', audioStreamIndex == null ? '0:a:0?' : '0:$audioStreamIndex'],
      '-vf', scale,
      // Final fallback only: the bundled full-GPL FFmpeg includes libx264.
      // Earlier stages retain their existing codec and preparation behavior.
      '-c:v', isNormalized ? 'libx264' : 'mpeg4',
      if (isNormalized) ...['-preset', 'superfast', '-pix_fmt', 'yuv420p'],
      '-b:v', videoBitrate,
      '-maxrate', maxrate, '-bufsize', bufsize,
      if (audio) ...['-c:a', 'aac', '-b:a', isCompact ? '48k' : '64k'] else ...['-an'],
      '-avoid_negative_ts', 'make_zero',
      if (!outputPath.toLowerCase().endsWith('.mkv')) ...['-movflags', '+faststart'],
      outputPath,
    ];

    try {
      await _runFfmpeg(command(audio: includeAudio), 'visual chunk ${stage.name}');
    } catch (error) {
      _checkCancel();
      // Windows retries chunk muxing without audio when the visual stream is
      // valid but the source audio header/timestamps break the temporary mux.
      if (!includeAudio) {
        throw _AdProviderException(
          AdFailureKind.fileProcessingFailed,
          'Prepared Gemini video failed: $error',
        );
      }
      await AppLogger.log(
        'Audio description mobile: visual chunk mux with audio failed; '
        'retrying video-only stage=${stage.name} error=$error',
      );
      try {
        if (await File(outputPath).exists()) await File(outputPath).delete();
      } catch (_) {}
      try {
        await _runFfmpeg(
          command(audio: false),
          'visual chunk ${stage.name} video only',
        );
      } catch (videoOnlyError) {
        _checkCancel();
        throw _AdProviderException(
          AdFailureKind.fileProcessingFailed,
          'Prepared Gemini video-only fallback failed: $videoOnlyError',
        );
      }
    }

    final file = File(outputPath);
    if (!await file.exists() || await file.length() <= 0) {
      throw _AdProviderException(
        AdFailureKind.fileProcessingFailed,
        'Prepared Gemini chunk is missing or empty',
      );
    }
    final size = await file.length();
    final limit = stage == AdMediaFallbackStage.normal
        ? AudioDescriptionFallbacks.preferredPreparedChunkBytes
        : AudioDescriptionFallbacks.compatibilityPreparedChunkBytes;
    if (size > limit && !isCompatibility) {
      throw _AdProviderException(
        AdFailureKind.fileProcessingFailed,
        'Prepared Gemini chunk exceeds target size: $size > $limit',
      );
    }
  }

  List<_SafeSlot> _safeSlots(double duration, List<PyannoteInterval> protected) {
    final sorted = List<PyannoteInterval>.of(protected)
      ..sort((a, b) => a.start.compareTo(b.start));
    final result = <_SafeSlot>[];
    var cursor = 0.0;
    var baseIndex = 1;

    void appendGap(double start, double end) {
      final fallbackSlots = AudioDescriptionFallbacks.splitSafeInterval(
        start: start,
        end: end,
        baseIndex: baseIndex,
      );
      if (fallbackSlots.isEmpty) return;
      for (final slot in fallbackSlots) {
        result.add(_SafeSlot(
          id: slot.id,
          start: slot.start,
          end: slot.end,
          mandatory: slot.mandatory,
          maxWords: slot.maxWords,
          partitionIndex: slot.partitionIndex,
          partitionCount: slot.partitionCount,
        ));
      }
      baseIndex++;
    }

    for (final interval in sorted) {
      final start = interval.start.clamp(0.0, duration).toDouble();
      final end = interval.end.clamp(0.0, duration).toDouble();
      if (start > cursor) appendGap(cursor, start);
      if (end > cursor) cursor = end;
    }
    if (duration > cursor) appendGap(cursor, duration);
    return result;
  }

  Future<String?> resumeCharacterCatalogName(String sourcePath) async {
    try {
      final file = await _checkpointFile(sourcePath);
      if (!await file.exists()) return null;
      final data = jsonDecode(await file.readAsString());
      if (data is! Map ||
          data['schema'] != 'sonarpad-mobile-ad-checkpoint-v1' ||
          data['keep_character_catalog'] != true) {
        return null;
      }
      final name = data['character_catalog_name']?.toString().trim() ?? '';
      if (name.isEmpty) return null;
      await _syncCatalogsFromSonarpadDocuments();
      return name;
    } catch (_) {
      return null;
    }
  }

  Future<bool> hasResumeCheckpoint(String sourcePath) async {
    try {
      final file = await _checkpointFile(sourcePath);
      if (!await file.exists()) return false;
      final data = jsonDecode(await file.readAsString());
      return data is Map &&
          data['schema'] == 'sonarpad-mobile-ad-checkpoint-v1' &&
          data['completed_chunks'] is num &&
          (data['completed_chunks'] as num) > 0 &&
          data['descriptions'] is List;
    } on FileSystemException {
      return false;
    } on FormatException {
      return false;
    }
  }

  Future<File> _checkpointFile(String sourcePath) async {
    final documents = await getApplicationDocumentsDirectory();
    final directory = Directory(
      p.join(documents.path, 'Sonarpad', 'AudioDescription', 'Checkpoints'),
    );
    await directory.create(recursive: true);
    final source = File(sourcePath);
    final size = await source.length();
    final key = base64Url
        .encode(utf8.encode('${p.basename(sourcePath)}|$size'))
        .replaceAll('=', '');
    final safe = key.length > 80 ? key.substring(0, 80) : key;
    return File(p.join(directory.path, '$safe.partial.json'));
  }

  Future<_AdCheckpoint?> _loadCheckpoint({
    required String sourcePath,
    required String customInstructions,
    required double durationSec,
    required int chunkCount,
    bool allowNonverbalVocals = false,
    bool allowDialogueOverlap = false,
    int? audioStreamIndex,
  }) async {
    final file = await _checkpointFile(sourcePath);
    if (!await file.exists()) return null;
    try {
      final decoded = jsonDecode(await file.readAsString());
      if (decoded is! Map || decoded['schema'] != 'sonarpad-mobile-ad-checkpoint-v1') {
        return null;
      }
      final savedInstructions = decoded['custom_instructions']?.toString() ?? '';
      if (customInstructions.isNotEmpty && customInstructions != savedInstructions) return null;
      // An old checkpoint or one from a different mode must not be reused:
      // the verified IDs and prompt behavior would no longer correspond.
      if ((decoded['allow_nonverbal_vocals'] == true) != allowNonverbalVocals ||
          (decoded['allow_dialogue_overlap'] == true) != allowDialogueOverlap) {
        await AppLogger.log('Audio description mobile: checkpoint mode mismatch; ignoring');
        return null;
      }
      if (decoded['audio_stream_index'] != audioStreamIndex) return null;
      final savedDuration = _asDouble(decoded['duration_sec']) ?? -1;
      final savedChunkCount = (decoded['chunk_count'] as num?)?.toInt() ?? -1;
      if (!AudioDescriptionFallbacks.checkpointCompatible(
        savedDurationSec: savedDuration,
        currentDurationSec: durationSec,
        savedChunkCount: savedChunkCount,
        currentChunkCount: chunkCount,
      )) {
        await AppLogger.log(
          'Audio description mobile: checkpoint ignored because media/chunk layout changed',
        );
        try {
          await file.delete();
        } catch (_) {}
        return null;
      }
      final descriptions = <_GeneratedDescription>[];
      final rawDescriptions = decoded['descriptions'];
      if (rawDescriptions is List) {
        for (final item in rawDescriptions) {
          if (item is! Map) continue;
          final parsed = _GeneratedDescription.fromCheckpoint(item);
          if (parsed != null) descriptions.add(parsed);
        }
      }
      final glossary = <Map<String, Object?>>[];
      final rawGlossary = decoded['glossary'];
      if (rawGlossary is List) {
        for (final item in rawGlossary) {
          if (item is Map) glossary.add(Map<String, Object?>.from(item));
        }
      }
      return _AdCheckpoint(
        path: file.path,
        customInstructions: savedInstructions,
        completedChunks: (decoded['completed_chunks'] as num?)?.toInt() ?? 0,
        model: decoded['gemini_model']?.toString() ?? '',
        keepCharacterCatalog: decoded['keep_character_catalog'] == true,
        characterCatalogName: decoded['character_catalog_name']?.toString(),
        descriptions: descriptions,
        glossary: glossary,
        approvedNonverbalIds: <String>{
          if (decoded['approved_nonverbal_ids'] is List)
            for (final id in decoded['approved_nonverbal_ids'])
              if (id is String) id,
        },
      );
    } catch (error, stackTrace) {
      await AppLogger.log(
        'Audio description mobile: invalid checkpoint ignored error=$error\n$stackTrace',
      );
      return null;
    }
  }

  Future<void> _saveCheckpoint({
    required String sourcePath,
    required double durationSec,
    required int chunkCount,
    required int completedChunks,
    required String customInstructions,
    required String geminiModel,
    required bool keepCharacterCatalog,
    required String? characterCatalogName,
    required int bitrateKbps,
    required double sourceVolume,
    required List<_GeneratedDescription> descriptions,
    required List<Map<String, Object?>> glossary,
    bool allowNonverbalVocals = false,
    bool allowDialogueOverlap = false,
    int? audioStreamIndex,
    Set<String> approvedNonverbalIds = const <String>{},
  }) async {
    final file = await _checkpointFile(sourcePath);
    final temp = File('${file.path}.new');
    await temp.writeAsString(
      const JsonEncoder.withIndent('  ').convert(<String, Object?>{
        'schema': 'sonarpad-mobile-ad-checkpoint-v1',
        'audio_stream_index': audioStreamIndex,
        'updated_at_utc': DateTime.now().toUtc().toIso8601String(),
        'source_file': p.basename(sourcePath),
        'duration_sec': durationSec,
        'chunk_count': chunkCount,
        'completed_chunks': completedChunks,
        if (customInstructions.isNotEmpty) 'custom_instructions': customInstructions,
        'gemini_model': geminiModel,
        'allow_nonverbal_vocals': allowNonverbalVocals,
        'allow_dialogue_overlap': allowDialogueOverlap,
        'approved_nonverbal_ids': approvedNonverbalIds.toList(),
        'keep_character_catalog': keepCharacterCatalog,
        'character_catalog_name': characterCatalogName,
        'bitrate_kbps': normalizeAudioDescriptionBitrate(bitrateKbps),
        'source_volume': normalizeAudioDescriptionSourceVolume(sourceVolume),
        'descriptions': descriptions.map((e) => e.toCheckpoint()).toList(),
        'glossary': glossary,
      }),
      flush: true,
    );
    if (await file.exists()) await file.delete();
    await temp.rename(file.path);
  }

  Future<void> _deleteCheckpoint(String sourcePath) async {
    try {
      final file = await _checkpointFile(sourcePath);
      if (await file.exists()) await file.delete();
    } catch (_) {}
  }

  _GeminiPromptBundle _buildPrompt({
    required AiAudioDescriptionSettings settings,
    required double chunkStart,
    required double chunkEnd,
    required List<_SafeSlot> slots,
    List<PyannoteNonverbalCandidate> nonverbalCandidates = const <PyannoteNonverbalCandidate>[],
    required List<Map<String, Object?>> glossary,
    List<_GeneratedDescription> recentDescriptions = const <_GeneratedDescription>[],
    bool fallbackClipTimeline = false,
  }) {
    final language = _windowsPromptLanguageDetails(settings.languageCode);
    final targetLanguageName = language.name;
    final enableGlossary = settings.recognizeCharacters;
    final mandatorySlots = slots.where((slot) => slot.mandatory).toList();
    final extendedAnchors = slots
        .where((slot) => !slot.mandatory && slot.end - slot.start >= 1.0)
        .where((slot) => chunkEnd - slot.end >= 0.5)
        .toList();
    final dialogueFreeWindows = _formatWindowsDialogueFreeWindows(
      slots,
      originSec: chunkStart,
    );
    final intensiveSlotsText = _formatWindowsIntensiveSlots(
      mandatorySlots,
      originSec: chunkStart,
    );
    final extendedAnchorsText = _formatWindowsExtendedAnchors(
      extendedAnchors,
      originSec: chunkStart,
      localChunkDurationSec: chunkEnd - chunkStart,
    );
    final characterContinuityText = enableGlossary && glossary.isNotEmpty
        ? jsonEncode(glossary.where((item) => !AudioDescriptionFallbacks.hasCharacterReference(item)).toList())
        : '';
    final recentDescriptionsText = _formatWindowsRecentDescriptions(
      recentDescriptions,
      chunkStart,
    );

    final String characterNameDirective;
    final String subjectRepetitionDirective;
    final String systemMission;
    final String glossarySchema;
    final String exampleGlossaryJson;
    if (enableGlossary) {
      characterNameDirective =
          '3.  **USE NAMES AND ESTABLISHED IDENTITIES ACCURATELY:** A saved series '
          'catalog is authoritative. Reuse an established catalog name and ID when the '
          'person is confidently recognized, even if that name is not spoken again in this '
          'clip. For a genuinely new character, use a proper name only after it is clearly '
          'revealed in dialogue and clearly linked to that person. A name merely mentioned '
          'in dialogue does not identify the person on screen. If the link between a name '
          'and a person is uncertain, use a concise visual label rather than forcing a name. '
          'Do not invent names or duplicate an established identity.';
      subjectRepetitionDirective = '7.  **MAKE THE ACTING SUBJECT CLEAR:** $_subjectClarityRule';
      systemMission =
          'You are an expert Audio Describer. Analyze the provided video and generate '
          'a character glossary plus timed audio descriptions in one JSON object.';
      glossarySchema = '''1.  **"character_glossary":** An array of objects, where each object represents a distinct character. Each character object must contain:
    *   `"id"`: The permanent identity key. If the character matches an established saved-catalog entry, return EXACTLY that existing ID, character-for-character. Never shorten it, regenerate it from the visible/spoken name, or create an alias ID. Only a genuinely new character may receive a new unique descriptive ID (e.g., "man_in_red_shirt").
    *   `"description"`: For a genuinely new character, provide a definitive physical description in $targetLanguageName. For an ESTABLISHED catalog character, do NOT rewrite, summarize, correct, or paraphrase the saved biography. Return only genuinely NEW visual appearance information observed in this clip (for example a new outfit, hat, bandage, glasses, injury, or other distinguishing visible detail). If there is no genuinely new visual fact, repeat the established description exactly rather than inventing a variation. Never add or alter relationships, names, ages, roles, backstory, or other non-visual facts for an established character.
    *   `"name"`: For an established character, keep the established catalog name. For a genuinely new character, use a proper name only if it is spoken clearly in the video and unambiguously linked to that person; a mere mention is not enough. Otherwise use a concise visual label.''';
      exampleGlossaryJson = jsonEncode(<Map<String, Object?>>[
        <String, Object?>{
          'id': 'man_in_suit',
          'description': language.glossaryExample,
          'name': 'David',
        },
      ]);
    } else {
      characterNameDirective =
          '3.  **DO NOT IDENTIFY CHARACTERS BY NAME:** Do not build a character glossary, '
          'do not infer identity across clips, and use concise generic visual references '
          'such as the man, the woman, the child, or the driver.';
      subjectRepetitionDirective =
          '7.  **MAKE THE ACTING SUBJECT CLEAR:** $_subjectClarityRule '
          'Do not introduce a name or infer identity across clips; use clear generic visual references.';
      systemMission =
          'You are an expert Audio Describer. Analyze the provided video and generate '
          'timed audio descriptions only. Character recognition and glossary creation are disabled.';
      glossarySchema =
          '1.  **"character_glossary":** Always return an empty array. Do not identify, '
          'catalogue, or name characters.';
      exampleGlossaryJson = '[]';
    }

    final verbosityInstruction = switch (settings.verbosity) {
      'short' =>
        'Keep descriptions extremely brief (1-3 words maximum). Only describe the most critical visual elements that are essential for understanding the scene.',
      'standard' =>
        'Provide balanced descriptions (3-6 words). Focus on important visual information without overwhelming detail. This is the recommended setting.',
      _ =>
        'Provide rich, detailed descriptions (6-12 words). Include important visual context, emotions, scene details, and atmospheric elements that enhance understanding.',
    };

    final selectionDirective =
        '2.  **FILL EVERY USABLE SILENCE:** This is intensive mode. Produce at least one '
        'description for every numbered mandatory slot supplied by the user. Temporal grounding '
        'has absolute priority over choosing an interesting action. Do not omit a slot, even if '
        'the view is static. If no action can be confirmed inside that exact slot, describe only '
        'what is visibly present there: a logo, title card, setting, framing, stationary character '
        'or object, or the current resulting state. A static or mundane description that is correct '
        'for the slot is always preferable to an interesting action seen even a few seconds before '
        'or after it. A mandatory slot is a container, not a license to shift an action in time: '
        'choose the exact sub-range where the described action, pose, or state is actually visible. '
        'If an action has already ended earlier in the same slot, do not describe it later in that '
        'slot; describe what is visible at the chosen timestamp instead. You may add more descriptions '
        'inside the same slot when distinct, useful visual changes occur and there is enough time. '
        'Keep entries chronological, non-overlapping, and keep their combined words within the slot\'s '
        'word budget.';

    final groundingDirective = extendedAnchorsText.isNotEmpty
        ? '8.  **GROUND EVERY DESCRIPTION IN THE CORRECT VISUAL MOMENT:** For normal and mandatory '
          'descriptions, re-inspect only the frames inside the chosen start/end interval and describe '
          'only what is actually visible there. For a mandatory slot, the returned start/end must '
          'coincide with the moment the described visual fact is visible; never place an already-finished '
          'action later in the same slot merely because there is more narration room there. For an '
          'OPTIONAL INTENSIVE SHORT-GAP anchor, the '
          'timestamp marks the PAUSE point, so use the anchor\'s explicitly listed IMMEDIATE_SCENE '
          'window instead: describe only the scene that begins directly after that pause. Never use '
          'an extended pause as storage for an action from farther ahead in the clip. Earlier or later '
          'scenes are context only, not evidence for the current description.'
        : '8.  **GROUND EVERY DESCRIPTION IN ITS EXACT TIME RANGE:** Before writing each entry, '
          're-inspect the frames inside its chosen start/end interval. Every described character, '
          'object, pose, and action must actually be visible during that same interval. When the entry '
          'belongs to a mandatory slot, the returned start/end must coincide with the moment the visual '
          'fact is visible; the slot boundaries do not make earlier and later moments interchangeable. '
          'Never borrow, move, or repeat an action seen earlier or later in the clip just to fill an available '
          'silence. Earlier descriptions are context, not evidence for the current image. If nothing '
          'changes, describe the current visible character, pose, setting, or resulting state instead '
          'of recalling a previous action.';

    var coreDirectives = '''
**CORE DIRECTIVES (Apply to `audio_descriptions`):**
1.  **DO NOT OVERLAP DIALOGUE:** The most critical rule. Never describe over spoken dialogue. Omit the visual information if there is no sufficiently long dialogue-free window.
$selectionDirective
$characterNameDirective
4.  **USE AUDIO ONLY AS PRIVATE CONTEXT — NEVER AS DESCRIPTION CONTENT:** $_windowsAudioContextOnlyRule
5.  **DO NOT REDUNDANTLY DESCRIBE AUDIBLE EVENTS:** $_soundAlreadyObviousRule
6.  **NEVER REPEAT AN ACTION:** Before returning the timeline, compare every description with all
    earlier descriptions in this response. Do not narrate the same continuing action twice by using
    synonyms, character aliases, or extra details. For example, after describing someone placing a
    crown, do not later say that the person sets the crown on the ruler's head. Describe only a truly
    new visual development or the resulting state.
$subjectRepetitionDirective
$groundingDirective
9.  **REPORT THE EXACT VISUAL-EVIDENCE INSTANT:** For every description, set
    `visual_evidence_time_seconds` to the precise video second at which the described visual fact
    is directly visible. Re-inspect that exact instant before returning it. This is not a guessed
    narration time and not the start of the silence: it is the evidence frame for the sentence.
    It MUST use the same local/absolute timeline requested for the description and MUST fall inside
    that description's returned start/end interval. If the event is already over at the candidate
    time, do not reuse it; choose a fact that is actually visible there instead.
''';

    var outputKeys = 'two top-level keys: "character_glossary" and "audio_descriptions"';
    var screenTextSchema = '';
    var screenTextExample = '';
    if (settings.recognizeScreenText) {
      outputKeys = 'three top-level keys: "character_glossary", "audio_descriptions", and "on_screen_text"';
      screenTextSchema = '''
3.  **"on_screen_text":** A compact array recording distinct legible text in the current video
    chunk, including text visible during dialogue. Each object must contain "text" (the actual
    visible words in their original language), "visual_evidence_time_seconds" (the exact visible
    instant, using the same local/absolute timeline requested for descriptions), and
    "narratively_relevant" (a JSON boolean). Exclude decorative text, persistent watermarks,
    unselected routine credits, and subtitles that only repeat speech. Never guess unreadable words.
    Return [] if no qualifying text is legible. This array is evidence metadata, not narration.
    For each relevant entry, include its readable content in audio_descriptions when it is
    visible inside an authorized dialogue-free window and fits that window's word budget.
    Otherwise keep it only in on_screen_text. Never move it to a later silence, overlap dialogue,
    or change any existing timing, visual-grounding, or mandatory-slot rules to accommodate it.
''';
      screenTextExample = ',\n  "on_screen_text": []';
      coreDirectives += '''10.  **READ NARRATIVELY IMPORTANT ON-SCREEN TEXT WHEN IT IS VISUALLY PRESENT:** Treat visible text
    as visual information when it adds story or scene information that the soundtrack does not
    already provide. Prioritize time jumps (for example "Three years later"), dates, locations,
    title cards, letters or messages, signs, labels, and a logo or brand only when it is relevant
    to understanding the scene. Render the meaning naturally in the target language when useful.
    When describing important, legible text, include what it says rather than merely saying
    that a title, sign, or message is visible. Never guess words that you cannot read.
    Do NOT read decorative text, persistent channel logos/watermarks, unselected routine credits, or subtitles/
    closed captions that merely repeat audible dialogue. This rule NEVER overrides dialogue
    protection: the resulting description must still fit completely inside an authorized
    dialogue-free window, and if no such window is available, omit the text rather than speaking
    over dialogue. The text must be visible at the reported `visual_evidence_time_seconds`.
11. **READ SELECTED END CREDITS:** During visible end credits, include a useful selection of
    legible roles and names in audio_descriptions, not just in on_screen_text or a generic
    "credits roll" description. This is an exception to the plot-critical selection rule:
    prioritize direction, writing/source, cast (with roles when printed), music and production.
    Translate role labels naturally; preserve the printed names. Reading printed credits is
    allowed even without a character glossary: it does not identify characters in the story.
    Never infer missing credits from knowledge of the film, the soundtrack or earlier scenes.
    Select complete role/name pairs that fit naturally at two words per second while visible;
    use separate short entries for successive cards or scrolling groups. Continue inspecting
    the credits through the end of the clip: do not stop after the first production credit
    when further legible cast or creative credits can fit. Do not rush through
    every crew member, repeat credits, or read legal boilerplate and technical company lists.
    Include selected credits in on_screen_text as relevant. Instrumental music alone is not
    dialogue. All dialogue protection, authorized-window, word-budget and visual-grounding
    rules still apply. Do not move a credit into a later silence or extend its visible range.
    Report the actual evidence instant in seconds, not MMSS digits (01:36 means 96 seconds,
    not 136). If no complete credit can fit safely, omit it rather than guessing or rushing.
''';
    }

    if (settings.allowNonverbalVocals) {
      outputKeys = settings.recognizeScreenText
          ? 'four top-level keys: "character_glossary", "audio_descriptions", "on_screen_text", and "verified_nonverbal_ids"'
          : 'three top-level keys: "character_glossary", "audio_descriptions", and "verified_nonverbal_ids"';
    }
    final nonverbalExample = settings.allowNonverbalVocals ? ',\n  "verified_nonverbal_ids": []' : '';
    final nonverbalInstruction = settings.allowNonverbalVocals
        ? '\nOPTIONAL NONVERBAL VOICE MODE: The Pyannote candidates listed by ID are '
            'uncertain vocal activity, NOT verified safe silence. Listen to each '
            'candidate within this exact video clip. Return a top-level JSON '
            'array verified_nonverbal_ids containing ONLY IDs for intervals '
            'with no intelligible words, whispered words, overlapping speech '
            'or important story dialogue. Reject all uncertain intervals. '
            'Only your explicitly approved candidates may be considered '
            'exceptions to normal dialogue protection; the others MUST remain '
            'protected. Never invent an ID. Prefer ordinary silence whenever possible.'
        : '';
    var systemInstruction = '''
$systemMission

**OUTPUT FORMAT (Strict JSON):**
Your entire output MUST be a single JSON object with $outputKeys.

$glossarySchema

2.  **"audio_descriptions":** An array of objects, where each object represents a timed description. Each description object must contain:
    *   `"start_time_mmss"`: The start time of the description in "MM:SS" or "MM:SS.ms" format. Use a dot before milliseconds; never write `MM:SS:ms`.
    *   `"end_time_mmss"`: The end time of the description in "MM:SS" or "MM:SS.ms" format. Use a dot before milliseconds; never write `MM:SS:ms`.
    *   `"visual_evidence_time_seconds"`: A JSON number giving the exact second, on the same timeline as the timestamps above, where the described visual fact is directly visible. It must fall between this object's start and end times.
    *   `"description_text"`: The concise description text, written entirely in $targetLanguageName and following all core directives.

$screenTextSchema$coreDirectives

**EXAMPLE OUTPUT:**
{
  "character_glossary": $exampleGlossaryJson,
  "audio_descriptions": [
    {"start_time_mmss": "00:10.500", "end_time_mmss": "00:12.000", "visual_evidence_time_seconds": 11.2, "description_text": ${jsonEncode(language.descriptionExample)}}
  ]$screenTextExample$nonverbalExample
}
$nonverbalInstruction''';

    final userPromptParts = <String>[
      'Analyze the provided video and generate a unified JSON object containing '
          '${enableGlossary ? 'the character glossary and ' : ''}'
          'the timed audio descriptions. '
          '${enableGlossary ? 'Follow all instructions.' : 'Set character_glossary to an empty array and do not use character names.'}',
      if (settings.recognizeScreenText)
        'Printed end-credit names may still be read under the selected-credits rule.',
      '\n**Current Task Specifications:**',
      '*   **Target language for every natural-language output field (`description_text` and `character_glossary[].description`):** $targetLanguageName. IDs and JSON keys must remain unchanged; character names follow the TMDB localization rule when supplied, otherwise remain unchanged.',
      '*   **Verbosity Level:** $verbosityInstruction',
    ];
    if (settings.allowNonverbalVocals && nonverbalCandidates.isNotEmpty) {
      final candidatesForPrompt = <String>[
        for (final c in nonverbalCandidates)
          '${c.id}: ${(c.start - chunkStart).toStringAsFixed(3)}-'
          '${(c.end - chunkStart).toStringAsFixed(3)}s '
          '(p50=${c.p50.toStringAsFixed(4)},p90=${c.p90.toStringAsFixed(4)})',
      ];
      userPromptParts.add('*   **OPTIONAL NONVERBAL VOICE CANDIDATES (LOCAL CLIP TIMES; NOT AUTOMATICALLY SAFE):** '
          '${candidatesForPrompt.join('; ')}. Confirm only genuinely nonverbal sounds '
          'by returning their exact ID in verified_nonverbal_ids.');
    }
    if (dialogueFreeWindows.isNotEmpty) {
      userPromptParts.addAll(<String>[
        '*   **Authoritative dialogue-free windows (seconds):** $dialogueFreeWindows',
        if (settings.allowNonverbalVocals)
          '*   Every audio description MUST fit inside an ordinary dialogue-free window, OR entirely inside a candidate region that YOU independently approve in verified_nonverbal_ids. Never narrate over an unapproved candidate or any spoken words. An approved candidate is optional and should be used only if long enough to fit a useful description.'
        else
          '*   Every audio description MUST fit completely inside one of these windows. These windows were measured from the soundtrack with pyannote; never place a description outside them or across a window boundary.',
      ]);
    }
    if (intensiveSlotsText.isNotEmpty) {
      userPromptParts.addAll(<String>[
          '*   **INTENSIVE MODE — mandatory numbered slots:** $intensiveSlotsText',
          '*   Return at least one `audio_descriptions` entry for every mandatory slot. You may add further entries inside a slot when separate important visual changes occur and the available time can accommodate them. Keep every entry in chronological order, do not overlap entries, place each start/end completely inside one listed slot, and keep the combined word count of all entries in a slot within that slot\'s maximum. Do not invent timestamps outside the listed slots. A mandatory slot does not permit repeating or paraphrasing an action already described in an earlier slot: use a different useful visual fact or the newly reached state instead. For EACH slot, inspect only the frames inside that slot before choosing the text. Every character, object, and action named in the entry must be visible inside that exact slot; never pull an action from a preceding or following scene. The slot boundaries are only the allowed container: choose start/end around the exact frames that show the fact you describe. Also report `visual_evidence_time_seconds` for the exact evidence frame inside that returned interval; do not merely copy the silence start unless that frame really shows the described fact. Never delay an action to a later part of the same slot after that action has ended, and never anticipate an action that has not started yet. If those frames are static, describe their current visible state or setting, including a logo or title card when that is what is actually visible. Temporal correctness is more important than visual interest: a plain but correct description is always preferable to an action seen outside the slot.',
      ]);
      if (intensiveSlotsText.contains('LONG_SILENCE_PART')) {
        userPromptParts.add(
          '*   **LONG-SILENCE PARTITIONS:** Any slot marked `LONG_SILENCE_PART n/N` is an artificial balanced subdivision of one longer dialogue-free window, NOT a scene boundary or narrative beat. Treat each marked part as an independent visual checkpoint. Re-inspect only frames inside that exact part and describe what is visibly true there now. Never carry an action, pose, reaction, movement, or setting forward from the preceding part merely for narrative continuity; if it ended before this part starts, it is invalid here. Likewise, never borrow an action from a later part. Temporal correctness has absolute priority over preserving a story sequence.',
        );
      }
    } else {
      userPromptParts.add(
        settings.allowNonverbalVocals && nonverbalCandidates.isNotEmpty
            ? '*   **INTENSIVE MODE:** There is no mandatory silent slot in this chunk. Only if you confirm a nonverbal candidate by ID and it is long enough for a useful description may you return one inside that verified candidate; otherwise do not invent timestamps.'
            : '*   **INTENSIVE MODE:** This chunk has no dialogue-free interval long enough. Use only an optional intensive short-gap anchor listed below, if one exists; otherwise return an empty `audio_descriptions` array and do not invent timestamps.',
      );
    }
    if (extendedAnchorsText.isNotEmpty) {
      final shortGapInstruction = settings.allowExtendedPauses
          ? 'The player may pause the original media only if the synthesized narration still cannot fit naturally. '
          : 'The original media will NOT be paused: after synthesis, any narration that cannot fit naturally between dialogue will be discarded. ';
      userPromptParts.addAll(<String>[
        '*   **OPTIONAL INTENSIVE SHORT-GAP ANCHORS (1+ second speech-free gaps):** $extendedAnchorsText',
        '*   Each item has a `PAUSE` range and a bounded `IMMEDIATE_SCENE` range. The description timestamp MUST stay entirely inside that item\'s PAUSE range, but the `description_text` MUST describe ONLY visual information visible in that same item\'s IMMEDIATE_SCENE range — the scene beginning directly after the pause. This mapping is strict: NEVER use E0001 to describe E0002, a later shot, a later scene, or anything outside E0001\'s IMMEDIATE_SCENE window, even if it is more important or visually interesting. Before returning each extended-anchor entry, re-inspect that exact IMMEDIATE_SCENE window and discard the entry if its action, object, character, or setting is not visibly present there.',
        '*   These anchors are OPTIONAL, not mandatory. Use one only for important, plot-relevant visual information from its immediate following scene that cannot be placed in a normal mandatory slot. Keep it as concise as possible. Use at most one description per anchor. Do not fill minor pauses, breaths, or every available anchor. $shortGapInstruction',
      ]);
    } else {
      userPromptParts.add(
        '*   **INTENSIVE SHORT GAPS:** No optional short speech-free anchor is available in this clip; do not invent one.',
      );
    }
    if (characterContinuityText.isNotEmpty) {
      userPromptParts.addAll(<String>[
        '*   **ESTABLISHED CHARACTER CONTINUITY FROM EARLIER CLIPS OR A SAVED SERIES CATALOG:** $characterContinuityText',
        '*   This catalog is AUTHORITATIVE for character identity. These names and IDs were established earlier in the same video or in a prior episode and may be reused without being spoken again. Match a person by stable physical appearance and identity, not merely by clothing. When a match is confident, copy EXACTLY the established `id` into `character_glossary`; do not derive a shorter ID from the name used in narration. Keep the established catalog name in the glossary. A first name, surname, title, nickname, abbreviation, or different outfit does NOT create a new character. Never transfer an identity to a different person; when uncertain, use a generic label in narration rather than inventing a duplicate catalog entry. For an established character\'s glossary description, never restate or rewrite stable biography/relationships. Supply only a genuinely new visible appearance fact from this clip; otherwise copy the established description exactly. Do not \'correct\' the catalog from visual guesswork.',
      ]);
    }
    if (recentDescriptionsText.isNotEmpty) {
      userPromptParts.addAll(<String>[
        '*   **RECENT DESCRIPTIONS IMMEDIATELY BEFORE THIS CLIP:** $recentDescriptionsText',
        '*   These entries are context only and must not be returned again. Prioritize subject clarity for listeners over avoiding repeated names. Repeat the explicit subject whenever the acting person could be ambiguous, including after a scene change or a pause.',
      ]);
    }
    if (fallbackClipTimeline) {
      userPromptParts.add(
        '*   **Attached fallback clip timeline:** 0.000-${(chunkEnd - chunkStart).toStringAsFixed(3)} seconds. All windows and slots above are relative to this one-minute clip. Return local timestamps only.',
      );
    }

    if (settings.allowDialogueOverlap) {
      systemInstruction += '\n$_dialogueOverlapInstruction';
      userPromptParts.add(_dialogueOverlapInstruction);
    }
    if (_tmdbCandidates.isNotEmpty && settings.recognizeCharacters) {
      systemInstruction += '\n$_referenceRule Target language: ${settings.languageCode}.';
    }
    if (characterContinuityText.contains('"provisional":true')) {
      userPromptParts.add('Entries marked provisional are hypotheses, not authoritative identities. Reassess and correct them using the current video.');
    }
    return _GeminiPromptBundle(
      characterReferences: _tmdbCandidates.isNotEmpty && settings.recognizeCharacters,
      systemInstruction: systemInstruction,
      userPrompt: settings.applyCustomInstructions(userPromptParts.join('\n')),
    );
  }

  _WindowsPromptLanguage _windowsPromptLanguageDetails(String rawCode) {
    final canonical = rawCode.trim().toLowerCase().replaceAll('_', '-');
    final code = canonical == 'pt-br' || canonical == 'zh-cn'
        ? (canonical == 'zh-cn' ? 'zh' : canonical)
        : canonical.split('-').first;
    return switch (code) {
      'ar' => const _WindowsPromptLanguage('Arabic', 'A car speeds down the street.', 'A tall man in a dark suit.'),
      'cs' => const _WindowsPromptLanguage('Czech', 'Po ulici se řítí auto.', 'Vysoký muž v tmavém obleku.'),
      'de' => const _WindowsPromptLanguage('German', 'Ein Auto rast die Straße entlang.', 'Ein großer Mann in einem dunklen Anzug.'),
      'nl' => const _WindowsPromptLanguage('Dutch', 'Een auto rijdt snel door de straat.', 'Een lange man in een donker pak.'),
      'es' => const _WindowsPromptLanguage('Spanish', 'Un coche avanza a toda velocidad por la calle.', 'Un hombre alto con traje oscuro.'),
      'fr' => const _WindowsPromptLanguage('French', 'Une voiture file dans la rue.', 'Un homme grand en costume sombre.'),
      'hi' => const _WindowsPromptLanguage('Hindi', 'एक कार सड़क पर तेज़ी से दौड़ती है।', 'गहरे सूट में एक लंबा आदमी।'),
      'it' => const _WindowsPromptLanguage('Italian', "Un'auto sfreccia lungo la strada.", 'Un uomo alto con un abito scuro.'),
      'lt' => const _WindowsPromptLanguage('Lithuanian', 'Automobilis lekia gatve.', 'Aukštas vyras su tamsiu kostiumu.'),
      'pl' => const _WindowsPromptLanguage('Polish', 'Samochód pędzi ulicą.', 'Wysoki mężczyzna w ciemnym garniturze.'),
      'pt-br' => const _WindowsPromptLanguage('Brazilian Portuguese', 'Um carro corre pela rua.', 'Um homem alto de terno escuro.'),
      'pt' => const _WindowsPromptLanguage('Portuguese', 'Um carro avança em alta velocidade pela rua.', 'Um homem alto de fato escuro.'),
      'ru' => const _WindowsPromptLanguage('Russian', 'Машина мчится по улице.', 'Высокий мужчина в тёмном костюме.'),
      'ro' => const _WindowsPromptLanguage('Romanian', 'O mașină gonește pe stradă.', 'Un bărbat înalt, îmbrăcat într-un costum închis la culoare.'),
      'sr' => const _WindowsPromptLanguage('Serbian', 'Аутомобил јури улицом.', 'Висок мушкарац у тамном оделу.'),
      'sv' => const _WindowsPromptLanguage('Swedish', 'En bil rusar längs gatan.', 'En lång man i mörk kostym.'),
      'tr' => const _WindowsPromptLanguage('Turkish', 'Bir araba caddede hızla ilerliyor.', 'Koyu renk takım elbiseli, uzun boylu bir adam.'),
      'uk' => const _WindowsPromptLanguage('Ukrainian', 'Автомобіль мчить вулицею.', 'Високий чоловік у темному костюмі.'),
      'vi' => const _WindowsPromptLanguage('Vietnamese', 'Một chiếc ô tô lao nhanh trên phố.', 'Một người đàn ông cao mặc bộ vest tối màu.'),
      'zh' => const _WindowsPromptLanguage('Chinese', '一辆汽车沿街疾驰。', '一名身穿深色西装的高个男子。'),
      _ => const _WindowsPromptLanguage('English', 'A car speeds down the street.', 'A tall man in a dark suit.'),
    };
  }

  String _formatWindowsDialogueFreeWindows(
    List<_SafeSlot> slots, {
    required double originSec,
  }) {
    if (slots.isEmpty) return '';
    final ordered = List<_SafeSlot>.of(slots)
      ..sort((a, b) => a.start.compareTo(b.start));
    final merged = <(double, double)>[];
    for (final slot in ordered) {
      final start = slot.start - originSec;
      final end = slot.end - originSec;
      if (end - start < 0.5) continue;
      if (merged.isNotEmpty && start <= merged.last.$2 + 0.001) {
        final previous = merged.removeLast();
        merged.add((previous.$1, math.max(previous.$2, end)));
      } else {
        merged.add((start, end));
      }
    }
    var result = merged
        .map((item) => '${item.$1.toStringAsFixed(3)}-${item.$2.toStringAsFixed(3)}')
        .join(', ');
    if (result.length > 12000) {
      final cut = result.substring(0, 12000);
      final comma = cut.lastIndexOf(',');
      result = '${comma > 0 ? cut.substring(0, comma) : cut}, ...';
    }
    return result;
  }

  String _formatWindowsIntensiveSlots(
    List<_SafeSlot> slots, {
    required double originSec,
  }) {
    return slots.map((slot) {
      final partitionNote = slot.partitionCount > 1
          ? '; LONG_SILENCE_PART ${slot.partitionIndex}/${slot.partitionCount}; inspect this part independently'
          : '';
      return '${slot.id}=${(slot.start - originSec).toStringAsFixed(3)}-${(slot.end - originSec).toStringAsFixed(3)} '
          '(max ${slot.maxWords} words$partitionNote)';
    }).join(', ');
  }

  String _formatWindowsExtendedAnchors(
    List<_SafeSlot> slots, {
    required double originSec,
    required double localChunkDurationSec,
  }) {
    return slots.map((slot) {
      final start = slot.start - originSec;
      final end = slot.end - originSec;
      final sceneStart = end;
      final sceneEnd = math.min(localChunkDurationSec, sceneStart + 4.0);
      return '${slot.id}=PAUSE ${start.toStringAsFixed(3)}-${end.toStringAsFixed(3)} '
          '-> IMMEDIATE_SCENE ${sceneStart.toStringAsFixed(3)}-${sceneEnd.toStringAsFixed(3)}';
    }).join(', ');
  }

  String _formatWindowsRecentDescriptions(
    List<_GeneratedDescription> descriptions,
    double nextChunkStart,
  ) {
    if (descriptions.isEmpty) return '';
    final tail = descriptions.length <= 6
        ? descriptions
        : descriptions.sublist(descriptions.length - 6);
    final context = <Map<String, Object?>>[];
    for (final item in tail) {
      final text = item.text.replaceAll(RegExp(r'\s+'), ' ').trim();
      if (text.isEmpty) continue;
      context.add(<String, Object?>{
        'seconds_before_clip': double.parse(
          math.max(0.0, nextChunkStart - item.requestedEnd).toStringAsFixed(3),
        ),
        'description_text': text.length <= 240 ? text : text.substring(0, 240),
      });
    }
    return context.isEmpty ? '' : jsonEncode(context);
  }

  _GeminiPromptBundle _buildWindowsRecoveryPrompt({
    required AiAudioDescriptionSettings settings,
    required double chunkStart,
    required double chunkEnd,
    required List<_SafeSlot> allChunkSlots,
    required List<_SafeSlot> recoverySlots,
    required List<_GeneratedDescription> existingDescriptions,
    required List<Map<String, Object?>> glossary,
  }) {
    final enableGlossary = settings.recognizeCharacters;
    final recoverySubjectRule = enableGlossary
        ? '$_subjectClarityRule '
        : '$_subjectClarityRule Do not identify or name characters and do not infer identity across clips; use clear generic visual references. ';
    var systemInstruction =
        'You recover missing coverage in long-form audio description. Inspect only the explicitly '
        'listed missing ranges in the attached video. Describe the important visible actions and '
        'scene changes that the prior pass omitted. Before writing each entry, re-inspect the frames '
        'inside that exact missing range. Every subject, object, and action in the description must '
        'be visibly present during the returned start/end interval. Never move or reuse an action '
        'seen earlier or later in the clip merely because it is more interesting. If the range is '
        'static, describe the current visible character, pose, setting, or resulting state. '
        'Never describe the same ongoing action more than '
        'once, even with synonyms, a character alias, or different visual details. Compare every new '
        'entry both with the existing descriptions and with every other entry you are about to return. '
        'For example, after describing someone placing a crown, do not describe that person placing '
        'or setting the crown again. Use only a genuinely new visible development or the resulting '
        'state. $recoverySubjectRule$_windowsAudioContextOnlyRule $_soundAlreadyObviousRule'
        'Return only valid JSON with keys character_glossary (an empty array) '
        'and audio_descriptions. Each audio description must contain start_time_mmss, end_time_mmss, '
        'visual_evidence_time_seconds and description_text, using the attached video\'s timeline. '
        'The visual evidence value is a JSON number for the exact second where the fact is directly visible '
        'and must fall inside that entry\'s start/end interval. Use a dot before milliseconds (MM:SS.ms), never a third colon.';
    systemInstruction +=
        ' INTENSIVE MODE: return exactly one concise visual description for EACH listed '
        'missing range, even when the image is static. Use at most two words per available '
        'second and fit fully within that range. Do not omit a range. When an action was already '
        'described in an earlier range, describe a different useful visual fact or its new result; '
        'never merely rephrase the same action to fill the next range.';

    final gapText = recoverySlots
        .map((slot) =>
            '${(slot.start - chunkStart).toStringAsFixed(3)}-${(slot.end - chunkStart).toStringAsFixed(3)}')
        .join(', ');
    final existing = existingDescriptions
        .map((item) => <String, Object?>{
              'start_time_seconds': double.parse(
                (item.requestedStart - chunkStart).toStringAsFixed(3),
              ),
              'end_time_seconds': double.parse(
                (item.requestedEnd - chunkStart).toStringAsFixed(3),
              ),
              'description_text': item.text,
            })
        .toList();
    final promptParts = <String>[
      'Attached video timeline: 0.000-${(chunkEnd - chunkStart).toStringAsFixed(3)} seconds.',
      'Missing ranges requiring another visual pass: $gapText.',
      'Existing descriptions (do not repeat): ${jsonEncode(existing)}',
    ];
    final dialogueFreeWindows = _formatWindowsDialogueFreeWindows(
      allChunkSlots,
      originSec: chunkStart,
    );
    if (dialogueFreeWindows.isNotEmpty) {
      promptParts.add('Authoritative dialogue-free windows: $dialogueFreeWindows');
      promptParts.add(
        'Every returned description must fit fully inside one of those dialogue-free windows.',
      );
    }
    if (enableGlossary && glossary.isNotEmpty) {
      promptParts.add(
        'Character observations from earlier clips (provisional identities may be corrected): ${jsonEncode(glossary.where((item) => !AudioDescriptionFallbacks.hasCharacterReference(item)).toList())}',
      );
      promptParts.add(
        'Reuse an established name only when the visible person\'s identity and stable physical appearance match; otherwise use a generic label.',
      );
    }
    promptParts.add(
      'Return {"character_glossary":[],"audio_descriptions":[...]} and nothing else.',
    );
    if (settings.allowDialogueOverlap) {
      systemInstruction += '\n$_dialogueOverlapInstruction';
      promptParts.add(_dialogueOverlapInstruction);
    }
    return _GeminiPromptBundle(
      characterReferences: _tmdbCandidates.isNotEmpty && enableGlossary,
      systemInstruction: _tmdbCandidates.isNotEmpty && enableGlossary
          ? '$systemInstruction\n$_referenceRule Target language: ${settings.languageCode}.'
          : systemInstruction,
      userPrompt: settings.applyCustomInstructions(promptParts.join('\n')),
    );
  }

  Future<_BriefVisualRetryResult> _runBriefVisualRetry({
    required String sourcePath,
    required _ProbeInfo probe,
    required AiAudioDescriptionSettings settings,
    required List<_SafeSlot> slots,
    required Directory chunksDir,
    required String? sonarpadToken,
    required String initialGeminiModel,
    required List<Map<String, Object?>> initialGlossary,
    required void Function(AiAudioDescriptionProgress progress) onProgress,
    AiAudioDescriptionHighDemandCallback? onHighDemand,
    AiAudioDescriptionQuotaCallback? onQuota,
  }) async {
    final descriptions = <_GeneratedDescription>[];
    final glossary = initialGlossary
        .map((item) => Map<String, Object?>.from(item))
        .toList();
    var model = AudioDescriptionFallbacks.normalizeGeminiModelId(
      initialGeminiModel,
    );
    final chunkCount = math.max(
      1,
      (probe.durationSec / _visualChunkSeconds).ceil(),
    );
    for (var chunkIndex = 0; chunkIndex < chunkCount; chunkIndex++) {
      _checkCancel();
      final chunkStart = chunkIndex * _visualChunkSeconds;
      final chunkEnd = math.min(
        probe.durationSec,
        chunkStart + _visualChunkSeconds,
      );
      final chunkSlots = slots.where((slot) {
        final midpoint = (slot.start + slot.end) / 2.0;
        return midpoint >= chunkStart && midpoint < chunkEnd;
      }).toList();
      if (chunkSlots.isEmpty) continue;
      _emit(
        onProgress,
        'brief_retry',
        0.55 + (chunkIndex / chunkCount) * 0.25,
        detail: '${chunkIndex + 1}/$chunkCount',
      );
      final processed = await _processChunkWithFallbacks(
        sourcePath: sourcePath,
        chunksDir: chunksDir,
        chunkIndex: chunkIndex,
        chunkStart: chunkStart,
        chunkEnd: chunkEnd,
        hasAudio: probe.hasAudio,
        settings: settings,
        sonarpadToken: sonarpadToken,
        activeGeminiModel: model,
        chunkSlots: chunkSlots,
        glossary: glossary,
        onHighDemand: onHighDemand,
        onQuota: onQuota,
      );
      model = AudioDescriptionFallbacks.normalizeGeminiModelId(
        processed.model,
      );
      descriptions.addAll(processed.parsed.descriptions);
      if (settings.recognizeCharacters) {
        _mergeGlossary(glossary, processed.parsed.glossary);
      }
    }
    return _BriefVisualRetryResult(
      descriptions: _dedupeDescriptions(descriptions),
      glossary: glossary,
      model: model,
    );
  }

  Future<_ChunkProcessResult> _processChunkWithFallbacks({
    bool allowOriginalReuse = true,
    List<AdTimeRange> restartRanges = const <AdTimeRange>[],
    required String sourcePath,
    required Directory chunksDir,
    required int chunkIndex,
    required double chunkStart,
    required double chunkEnd,
    required bool hasAudio,
    required AiAudioDescriptionSettings settings,
    required String? sonarpadToken,
    required String activeGeminiModel,
    required List<_SafeSlot> chunkSlots,
    List<PyannoteNonverbalCandidate> nonverbalCandidates = const <PyannoteNonverbalCandidate>[],
    required List<Map<String, Object?>> glossary,
    List<_GeneratedDescription> recentDescriptions = const <_GeneratedDescription>[],
    AiAudioDescriptionHighDemandCallback? onHighDemand,
    AiAudioDescriptionQuotaCallback? onQuota,
  }) async {
    if (restartRanges.isNotEmpty) {
      await AppLogger.log(
        'Audio description mobile: chunk ${chunkIndex + 1} uses existing '
        'interval fallback after a long narration gap',
      );
      return _blockedChunkMinuteFallback(
        sourcePath: sourcePath,
        chunksDir: chunksDir,
        parentChunkIndex: chunkIndex,
        chunkStart: chunkStart,
        chunkEnd: chunkEnd,
        hasAudio: hasAudio,
        settings: settings,
        sonarpadToken: sonarpadToken,
        activeGeminiModel: activeGeminiModel,
        chunkSlots: chunkSlots,
        glossary: glossary,
        priorDescriptions: recentDescriptions,
        clipRanges: restartRanges,
        nonverbalCandidates: nonverbalCandidates,
        onHighDemand: onHighDemand,
        onQuota: onQuota,
      );
    }
    var stage = AdMediaFallbackStage.normal;
    _AdProviderException? lastMediaError;
    while (stage != AdMediaFallbackStage.none) {
      _checkCancel();
      final extension = stage == AdMediaFallbackStage.compact ? 'mkv' : 'mp4';
      final chunkPath = p.join(
        chunksDir.path,
        'chunk_${chunkIndex.toString().padLeft(4, '0')}_${stage.name}.$extension',
      );
      try {
        await _prepareVisualChunk(
          sourcePath: sourcePath,
          outputPath: chunkPath,
          startSec: chunkStart,
          durationSec: chunkEnd - chunkStart,
          hasAudio: hasAudio,
          audioStreamIndex: settings.audioStreamIndex,
          stage: stage,
          allowOriginalReuse: allowOriginalReuse,
        );
        final prompt = _buildPrompt(
          settings: settings,
          chunkStart: chunkStart,
          chunkEnd: chunkEnd,
          slots: chunkSlots,
          nonverbalCandidates: nonverbalCandidates,
          glossary: glossary,
          recentDescriptions: recentDescriptions,
        );
        final generated = await _generatePreparedChunk(
          chunkPath: chunkPath,
          settings: settings,
          sonarpadToken: sonarpadToken,
          activeGeminiModel: activeGeminiModel,
          prompt: prompt,
          idempotencyKey: 'ad-${const Uuid().v4()}-$chunkIndex-${stage.name}',
          onHighDemand: onHighDemand,
          onQuota: onQuota,
        );
        var parsed = await _parseWithOptionalJsonRepair(
          generated: generated,
          chunkPath: chunkPath,
          settings: settings,
          sonarpadToken: sonarpadToken,
          activeGeminiModel: generated.model,
          chunkStart: chunkStart,
          chunkEnd: chunkEnd,
          slots: chunkSlots,
          nonverbalCandidates: nonverbalCandidates,
          onHighDemand: onHighDemand,
          onQuota: onQuota,
        );
        parsed = await _correctGeneratedLanguageBestEffort(
          parsed,
          settings: settings,
          sonarpadToken: sonarpadToken,
          activeGeminiModel: generated.model,
          onHighDemand: onHighDemand,
          onQuota: onQuota,
        );
        parsed = await _recoverCoverage(
          parsed: parsed,
          chunkPath: chunkPath,
          settings: settings,
          sonarpadToken: sonarpadToken,
          activeGeminiModel: generated.model,
          chunkStart: chunkStart,
          chunkEnd: chunkEnd,
          chunkSlots: chunkSlots,
          glossary: <Map<String, Object?>>[...glossary, ...parsed.glossary],
          chunkIndex: chunkIndex,
          onHighDemand: onHighDemand,
          onQuota: onQuota,
        );
        return _ChunkProcessResult(parsed: parsed, model: generated.model);
      } on _AdProviderException catch (error) {
        if (error.kind == AdFailureKind.prohibitedContent) {
          await AppLogger.log(
            'Audio description mobile: chunk ${chunkIndex + 1} remains '
            'PROHIBITED_CONTENT; activating 60-second fallback',
          );
          return _blockedChunkMinuteFallback(
            sourcePath: sourcePath,
            chunksDir: chunksDir,
            parentChunkIndex: chunkIndex,
            chunkStart: chunkStart,
            chunkEnd: chunkEnd,
            hasAudio: hasAudio,
            settings: settings,
            sonarpadToken: sonarpadToken,
            activeGeminiModel: activeGeminiModel,
            chunkSlots: chunkSlots,
            glossary: glossary,
            priorDescriptions: recentDescriptions,
            onHighDemand: onHighDemand,
            onQuota: onQuota,
          );
        }
        if (!_isMediaCompatibilityFailure(error)) rethrow;
        lastMediaError = error;
        final next = AudioDescriptionFallbacks.nextMediaStage(
          current: stage,
          failure: error.kind,
        );
        if (next == AdMediaFallbackStage.none) rethrow;
        await AppLogger.log(
          'Audio description mobile: media compatibility fallback '
          '${stage.name} -> ${next.name} after ${error.kind.name}',
        );
        stage = next;
      } finally {
        try {
          if (await File(chunkPath).exists()) await File(chunkPath).delete();
        } catch (_) {}
      }
    }
    throw lastMediaError ?? StateError('AUDIO_DESCRIPTION_MEDIA_FALLBACK_EXHAUSTED');
  }

  bool _isMediaCompatibilityFailure(_AdProviderException error) {
    if (error.kind == AdFailureKind.fileProcessingFailed ||
        error.kind == AdFailureKind.fileVerificationFailed) {
      return true;
    }
    if (error.kind != AdFailureKind.invalidArgument) return false;
    return AudioDescriptionFallbacks.isMediaCompatibilityInvalidArgument(
      error.message,
    );
  }

  Future<_AiGenerationResult> _generatePreparedChunk({
    required String chunkPath,
    required AiAudioDescriptionSettings settings,
    required String? sonarpadToken,
    required String activeGeminiModel,
    required _GeminiPromptBundle prompt,
    required String idempotencyKey,
    bool enableThinking = true,
    AiAudioDescriptionHighDemandCallback? onHighDemand,
    AiAudioDescriptionQuotaCallback? onQuota,
    int prohibitedAttempts = AudioDescriptionFallbacks.prohibitedContentMaxAttempts,
    bool allowSafetyResponse = false,
  }) {
    if (settings.provider == 'sonarpad') {
      if (sonarpadToken == null) throw StateError('SONARPAD_AI_TOKEN_REQUIRED');
      return _generateViaSonarpadAi(
        chunkPath: chunkPath,
        token: sonarpadToken,
        sonarpadCode: settings.sonarpadCode,
        modelHint: activeGeminiModel,
        prompt: prompt,
        idempotencyKey: idempotencyKey,
        enableThinking: enableThinking,
        onHighDemand: onHighDemand,
        prohibitedAttempts: prohibitedAttempts,
        allowSafetyResponse: allowSafetyResponse,
      );
    }
    return _generateViaGemini(
      chunkPath: chunkPath,
      apiKey: settings.geminiApiKey,
      model: activeGeminiModel,
      prompt: prompt,
      enableThinking: enableThinking,
      onHighDemand: onHighDemand,
      onQuota: onQuota,
      prohibitedAttempts: prohibitedAttempts,
      allowSafetyResponse: allowSafetyResponse,
    );
  }

  Future<_ParsedGemini> _parseWithOptionalJsonRepair({
    required _AiGenerationResult generated,
    required String chunkPath,
    required AiAudioDescriptionSettings settings,
    required String? sonarpadToken,
    required String activeGeminiModel,
    required double chunkStart,
    required double chunkEnd,
    required List<_SafeSlot> slots,
    List<PyannoteNonverbalCandidate> nonverbalCandidates = const <PyannoteNonverbalCandidate>[],
    double? blockedParentChunkStart,
    AiAudioDescriptionHighDemandCallback? onHighDemand,
    AiAudioDescriptionQuotaCallback? onQuota,
  }) async {
    _ParsedGemini? initial;
    try {
      initial = _parseGeminiJson(
        generated.text,
        chunkStart: chunkStart,
        chunkEnd: chunkEnd,
        slots: slots,
        nonverbalCandidates: nonverbalCandidates,
        blockedParentChunkStart: blockedParentChunkStart,
      );
    } catch (_) {
      initial = null;
    }
    final shouldRepair = AudioDescriptionFallbacks.shouldAttemptJsonRepair(
      parseOk: initial?.parseOk ?? false,
      salvaged: initial?.salvaged ?? false,
      parsedDescriptionCount: initial?.descriptions.length ?? 0,
      rawText: generated.text,
      finishReason: _finishReason(generated.rawResponse),
    );
    if (!shouldRepair) return initial!;

    await AppLogger.log(
      'Audio description mobile: invalid/truncated Gemini JSON; performing one format-repair request',
    );
    try {
      final repairedText = await _repairJsonText(
        chunkPath: chunkPath,
        broken: AudioDescriptionFallbacks.brokenJsonForRepair(generated.text),
        parseErrorHint:
            'finish_reason=${_finishReason(generated.rawResponse).isEmpty ? 'n/a' : _finishReason(generated.rawResponse)}; parse_ok=${initial?.parseOk ?? false}',
        settings: settings,
        sonarpadToken: sonarpadToken,
        model: activeGeminiModel,
        onHighDemand: onHighDemand,
        onQuota: onQuota,
      );
      final repaired = _parseGeminiJson(
        repairedText,
        chunkStart: chunkStart,
        chunkEnd: chunkEnd,
        slots: slots,
        nonverbalCandidates: nonverbalCandidates,
        blockedParentChunkStart: blockedParentChunkStart,
      );
      if (initial == null || repaired.descriptions.length >= initial.descriptions.length) {
        return repaired;
      }
    } catch (error, stackTrace) {
      await AppLogger.log(
        'Audio description mobile: JSON repair failed; preserving salvage error=$error\n$stackTrace',
      );
    }
    if (initial != null) return initial;
    throw const FormatException('Gemini JSON repair failed and no salvage exists');
  }

  String _finishReason(Object? decoded) {
    String? walk(Object? value) {
      if (value is Map) {
        for (final key in const ['finishReason', 'finish_reason']) {
          final raw = value[key];
          if (raw != null && '$raw'.trim().isNotEmpty) return '$raw'.trim();
        }
        for (final child in value.values) {
          final found = walk(child);
          if (found != null) return found;
        }
      } else if (value is List) {
        for (final child in value) {
          final found = walk(child);
          if (found != null) return found;
        }
      }
      return null;
    }
    return walk(decoded) ?? '';
  }

  Future<String> _repairJsonText({
    required String chunkPath,
    required String broken,
    required String parseErrorHint,
    required AiAudioDescriptionSettings settings,
    required String? sonarpadToken,
    required String model,
    AiAudioDescriptionHighDemandCallback? onHighDemand,
    AiAudioDescriptionQuotaCallback? onQuota,
  }) async {
    var fragment = broken;
    if (fragment.length > 40000) {
      fragment = '${fragment.substring(0, 40000)}\n…[truncated for repair prompt]…';
    }
    final glossaryRepairRule = settings.recognizeCharacters
        ? '1. "character_glossary": array of objects { "id", "description", "name" } (name may be null).\n'
        : '1. "character_glossary": an empty array. Do not identify or name characters.\n';
    final screenTextRepairRule = settings.recognizeScreenText
        ? '3. "on_screen_text": array of objects { "text", "visual_evidence_time_seconds", "narratively_relevant" }. Preserve complete entries from the fragment, or use [] if unavailable. This is metadata only; do not turn it into extra narration.\n'
        : '';
    final systemInstruction =
        'You are a JSON repair assistant for an audio-description app.\n'
        'Output ONLY one valid JSON object (no markdown fences, no commentary) with exactly these keys:\n'
        '$glossaryRepairRule'
        '2. "audio_descriptions": array of objects { "start_time_mmss", "end_time_mmss", "visual_evidence_time_seconds", "description_text" } using MM:SS or MM:SS.ms times. Preserve the exact numeric visual_evidence_time_seconds value for every recovered description.\n'
        '$screenTextRepairRule'
        'Rules:\n'
        '- The JSON MUST parse with a standard JSON parser (closed braces/brackets, escaped quotes).\n'
        '- If the previous output was truncated, keep every complete description you can recover and close the document cleanly.\n'
        '- You may use the attached video to fill gaps or continue from the last good timestamp.\n'
        '- Prefer fewer valid entries over inventing broken structure.\n'
        '- $_windowsAudioContextOnlyRule\n- $_soundAlreadyObviousRule\n'
        '- Do not wrap the answer in ``` fences.';
    final userPrompt =
        'The previous model output was invalid or truncated and could not be parsed.\n'
        'Parser note: ${parseErrorHint.trim().isEmpty ? 'malformed or incomplete JSON' : parseErrorHint}\n\n'
        'Broken output to repair:\n'
        '----- BEGIN BROKEN OUTPUT -----\n'
        '$fragment\n'
        '----- END BROKEN OUTPUT -----\n\n'
        'Re-emit ONE complete, valid JSON object following the schema. Use the video if you need to complete missing later timestamps.';
    final result = await _generatePreparedChunk(
      chunkPath: chunkPath,
      settings: settings,
      sonarpadToken: sonarpadToken,
      activeGeminiModel: model,
      prompt: _GeminiPromptBundle(
        characterReferences: _tmdbCandidates.isNotEmpty && settings.recognizeCharacters,
        systemInstruction: _tmdbCandidates.isNotEmpty && settings.recognizeCharacters
            ? '$systemInstruction\n$_referenceRule Target language: ${settings.languageCode}.'
            : systemInstruction,
        userPrompt: settings.applyCustomInstructions(userPrompt),
      ),
      idempotencyKey: 'ad-repair-${const Uuid().v4()}',
      enableThinking: false,
      onHighDemand: onHighDemand,
      onQuota: onQuota,
    );
    return result.text;
  }

  Future<String> _generateTextOnly({
    required AiAudioDescriptionSettings settings,
    required String? sonarpadToken,
    required String model,
    required String prompt,
    String? systemInstruction,
    required String idempotencyKey,
    bool enableThinking = false,
    double temperature = 0.3,
    AiAudioDescriptionHighDemandCallback? onHighDemand,
    AiAudioDescriptionQuotaCallback? onQuota,
    bool allowSessionReactivation = true,
  }) async {
    if (settings.provider == 'sonarpad') {
      final trace = _nextSonarpadAiTrace('text-only');
      final savedToken = await AiAudioDescriptionPreferences.loadSonarpadToken();
      var token = savedToken ?? sonarpadToken;
      await _logSonarpadAi(
        '$trace START model=$model enableThinking=$enableThinking temperature=$temperature '
        'idempotencyKey=$idempotencyKey allowSessionReactivation=$allowSessionReactivation '
        'promptChars=${prompt.length} promptFingerprint=${_secretFingerprint(prompt)} '
        'systemInstructionChars=${systemInstruction?.length ?? 0} '
        'systemInstructionFingerprint=${systemInstruction == null ? 'none' : _secretFingerprint(systemInstruction)} '
        'savedTokenPresent=${savedToken != null} argumentTokenPresent=${sonarpadToken != null && sonarpadToken.isNotEmpty} '
        'selectedTokenDiag=${token == null || token.isEmpty ? 'none' : _tokenDiagnostics(token)} '
        'code={${_sonarpadCodeDiagnostics(settings.sonarpadCode)}}',
      );
      if (token == null || token.isEmpty) {
        await _logSonarpadAi('$trace TOKEN missing; invoking ensure-token');
        token = await _ensureSonarpadToken(settings.sonarpadCode);
      }
      final response = await _postJsonWithRetry(
        Uri.parse('$_sonarpadAiBase/generate'),
        headers: <String, String>{
          'Authorization': 'Bearer $token',
          'Content-Type': _sonarpadAiJsonContentType,
          'Accept': 'application/json',
          'X-Idempotency-Key': idempotencyKey,
          'User-Agent': _sonarpadAiUserAgent,
        },
        body: <String, Object?>{
          if (systemInstruction != null && systemInstruction.trim().isNotEmpty)
            'systemInstruction': _windowsSystemInstruction(systemInstruction),
          'contents': <Object?>[
            <String, Object?>{
              'role': 'user',
              'parts': <Object?>[<String, Object?>{'text': prompt}],
            },
          ],
          'generationConfig': _windowsGenerationConfig(
            model,
            enableThinking: enableThinking,
            temperature: temperature,
          ),
          'safetySettings': _windowsSafetySettings(),
        },
        timeout: const Duration(minutes: 12),
        label: 'Sonarpad AI JSON/language repair',
        onHighDemand: onHighDemand,
      );
      if (response.statusCode == 401 || response.statusCode == 403) {
        await _logSonarpadAi(
          '$trace SESSION_DENIED status=${response.statusCode} allowReactivation=$allowSessionReactivation '
          'codePresent=${settings.sonarpadCode.trim().isNotEmpty}',
        );
        if (!allowSessionReactivation || settings.sonarpadCode.trim().isEmpty) {
          throw _AdProviderException(
            AdFailureKind.permissionDenied,
            'SONARPAD_AI_SESSION_EXPIRED',
            statusCode: response.statusCode,
          );
        }
        await _logSonarpadAi('$trace REACTIVATE clearing saved token');
        await AiAudioDescriptionPreferences.clearSonarpadToken();
        token = await activateSonarpadAi(settings.sonarpadCode);
        await _logSonarpadAi('$trace REACTIVATE success token=${_tokenDiagnostics(token)}');
        return _generateTextOnly(
          settings: settings,
          sonarpadToken: token,
          model: model,
          prompt: prompt,
          systemInstruction: systemInstruction,
          idempotencyKey: idempotencyKey,
          enableThinking: enableThinking,
          temperature: temperature,
          onHighDemand: onHighDemand,
          onQuota: onQuota,
          allowSessionReactivation: false,
        );
      }
      if (response.statusCode < 200 || response.statusCode >= 300) {
        if (_sonarpadErrorCode(response.body) == 'insufficient_credit') {
          throw const SonarpadAiInsufficientCreditException();
        }
        final kind = AudioDescriptionFallbacks.classifyHttp(
          statusCode: response.statusCode,
          body: response.body,
        );
        await _logSonarpadAi(
          '$trace FAILURE status=${response.statusCode} kind=${kind.name} '
          'errorCode=${_sonarpadErrorCode(response.body) ?? 'none'}',
        );
        throw _AdProviderException(
          kind,
          'Sonarpad AI text generation HTTP ${response.statusCode}',
          statusCode: response.statusCode,
        );
      }
      final decoded = jsonDecode(response.body);
      final text = _extractCandidateText(decoded);
      await _logSonarpadAi(
        '$trace SUCCESS decodedType=${decoded.runtimeType} textChars=${text.length} '
        'textFingerprint=${_secretFingerprint(text)}',
      );
      return text;
    }

    var activeModel = await _validateGeminiModel(
      apiKey: settings.geminiApiKey.trim(),
      model: model,
      onHighDemand: onHighDemand,
    );
    final exhausted = <String>{};
    while (true) {
      final response = await _postJsonWithRetry(
        Uri.parse(
          '$_geminiBase/models/${Uri.encodeComponent(activeModel)}:generateContent',
        ).replace(queryParameters: <String, String>{'key': settings.geminiApiKey.trim()}),
        headers: const {'Content-Type': 'application/json'},
        body: <String, Object?>{
          if (systemInstruction != null && systemInstruction.trim().isNotEmpty)
            'systemInstruction': _windowsSystemInstruction(systemInstruction),
          'contents': <Object?>[
            <String, Object?>{
              'role': 'user',
              'parts': <Object?>[<String, Object?>{'text': prompt}],
            },
          ],
          'generationConfig': _windowsGenerationConfig(
            activeModel,
            enableThinking: enableThinking,
            temperature: temperature,
          ),
          'safetySettings': _windowsSafetySettings(),
        },
        timeout: const Duration(minutes: 10),
        label: 'Gemini JSON/language repair',
        onHighDemand: onHighDemand,
      );
      final failure = AudioDescriptionFallbacks.classifyHttp(
        statusCode: response.statusCode,
        body: response.body,
      );
      if (failure == AdFailureKind.quotaExhausted && onQuota != null) {
        exhausted.add(activeModel);
        final decision = await onQuota(activeModel, Set<String>.unmodifiable(exhausted));
        if (decision.action == AiAudioDescriptionQuotaAction.stop) {
          throw const _AudioDescriptionCancelled();
        }
        if (decision.action == AiAudioDescriptionQuotaAction.switchModel &&
            decision.model != null) {
          final replacement = AudioDescriptionFallbacks.normalizeGeminiModelId(
            decision.model!,
          );
          if (replacement.isNotEmpty &&
              replacement != activeModel &&
              !exhausted.contains(replacement)) {
            activeModel = await _validateGeminiModel(
              apiKey: settings.geminiApiKey.trim(),
              model: replacement,
              onHighDemand: onHighDemand,
            );
            continue;
          }
        }
        await _cancelableDelay(AudioDescriptionFallbacks.transientRetryDelaySeconds);
        continue;
      }
      if (response.statusCode < 200 || response.statusCode >= 300) {
        throw _AdProviderException(
          failure,
          'Gemini text generation HTTP ${response.statusCode}',
          statusCode: response.statusCode,
        );
      }
      return _extractCandidateText(jsonDecode(response.body));
    }
  }

  Future<_ParsedGemini> _recoverCoverage({
    required _ParsedGemini parsed,
    required String chunkPath,
    required AiAudioDescriptionSettings settings,
    required String? sonarpadToken,
    required String activeGeminiModel,
    required double chunkStart,
    required double chunkEnd,
    required List<_SafeSlot> chunkSlots,
    required List<Map<String, Object?>> glossary,
    required int chunkIndex,
    AiAudioDescriptionHighDemandCallback? onHighDemand,
    AiAudioDescriptionQuotaCallback? onQuota,
  }) async {
    var current = parsed;
    for (var pass = 1; pass <= 3; pass++) {
      final mandatory = chunkSlots.where((slot) {
        if (!slot.mandatory) return false;
        return !current.descriptions.any((description) {
          final midpoint = (description.requestedStart + description.requestedEnd) / 2.0;
          return midpoint >= slot.start && midpoint <= slot.end;
        });
      }).toList();
      if (mandatory.isEmpty) break;
      try {
        final recoveryPrompt = _buildWindowsRecoveryPrompt(
          settings: settings,
          chunkStart: chunkStart,
          chunkEnd: chunkEnd,
          allChunkSlots: chunkSlots,
          recoverySlots: mandatory,
          existingDescriptions: current.descriptions,
          glossary: glossary,
        );
        final generated = await _generatePreparedChunk(
          chunkPath: chunkPath,
          settings: settings,
          sonarpadToken: sonarpadToken,
          activeGeminiModel: activeGeminiModel,
          prompt: recoveryPrompt,
          idempotencyKey: 'ad-recovery-${const Uuid().v4()}-$chunkIndex-$pass',
          onHighDemand: onHighDemand,
          onQuota: onQuota,
        );
        var recovered = await _parseWithOptionalJsonRepair(
          generated: generated,
          chunkPath: chunkPath,
          settings: settings,
          sonarpadToken: sonarpadToken,
          activeGeminiModel: generated.model,
          chunkStart: chunkStart,
          chunkEnd: chunkEnd,
          slots: mandatory,
          onHighDemand: onHighDemand,
          onQuota: onQuota,
        );
        recovered = await _correctGeneratedLanguageBestEffort(
          recovered,
          settings: settings,
          sonarpadToken: sonarpadToken,
          activeGeminiModel: generated.model,
          onHighDemand: onHighDemand,
          onQuota: onQuota,
        );
        final allowed = mandatory.map((e) => e.id).toSet();
        current = _ParsedGemini(
          descriptions: <_GeneratedDescription>[
            ...current.descriptions,
            ...recovered.descriptions.where((e) => allowed.contains(e.slotId)),
          ],
          glossary: <Map<String, Object?>>[...current.glossary, ...recovered.glossary],
          verifiedNonverbalIds: {...current.verifiedNonverbalIds, ...recovered.verifiedNonverbalIds},
        );
      } catch (error, stackTrace) {
        await AppLogger.log(
          'Audio description mobile: mandatory recovery pass $pass failed; '
          'keeping existing descriptions error=$error\n$stackTrace',
        );
        break;
      }
    }

    return current;
  }

  Future<_ChunkProcessResult> _blockedChunkMinuteFallback({
    List<AdTimeRange>? clipRanges,
    List<PyannoteNonverbalCandidate> nonverbalCandidates = const <PyannoteNonverbalCandidate>[],
    required String sourcePath,
    required Directory chunksDir,
    required int parentChunkIndex,
    required double chunkStart,
    required double chunkEnd,
    required bool hasAudio,
    required AiAudioDescriptionSettings settings,
    required String? sonarpadToken,
    required String activeGeminiModel,
    required List<_SafeSlot> chunkSlots,
    required List<Map<String, Object?>> glossary,
    List<_GeneratedDescription> priorDescriptions = const <_GeneratedDescription>[],
    AiAudioDescriptionHighDemandCallback? onHighDemand,
    AiAudioDescriptionQuotaCallback? onQuota,
  }) async {
    final allDescriptions = <_GeneratedDescription>[];
    final allGlossary = <Map<String, Object?>>[];
    final verifiedIds = <String>{};
    var model = activeGeminiModel;
    final minutes = List<AdTimeRange>.of(clipRanges ?? AudioDescriptionFallbacks.blockedMinuteRanges(chunkStart, chunkEnd));
    for (var minuteIndex = 0; minuteIndex < minutes.length; minuteIndex++) {
      _checkCancel();
      final minute = minutes[minuteIndex];
      final minuteSlots = chunkSlots.where((slot) {
        final midpoint = (slot.start + slot.end) / 2.0;
        return midpoint >= minute.start && midpoint < minute.end;
      }).toList();
      final minuteNonverbal = nonverbalCandidates.where(
        (candidate) => candidate.start >= minute.start && candidate.end <= minute.end,
      ).toList();
      if (minuteSlots.isEmpty && minuteNonverbal.isEmpty) continue;
      final path = p.join(
        chunksDir.path,
        'blocked_${parentChunkIndex.toString().padLeft(4, '0')}_${minuteIndex.toString().padLeft(2, '0')}.mp4',
      );
      var safetyBlocked = false;
      try {
        await _prepareVisualChunk(
          sourcePath: sourcePath,
          outputPath: path,
          startSec: minute.start,
          durationSec: minute.duration,
          // A requested subrange must not reuse the entire short source file.
          allowOriginalReuse: false,
          hasAudio: hasAudio,
          audioStreamIndex: settings.audioStreamIndex,
        );
        late _AiGenerationResult generated;
        for (var blockedAttempt = 0; blockedAttempt < 2; blockedAttempt++) {
          _checkCancel();
          safetyBlocked = false;
          try {
            generated = await _generatePreparedChunk(
              chunkPath: path,
              settings: settings,
              sonarpadToken: sonarpadToken,
              activeGeminiModel: model,
              prompt: _buildPrompt(
                settings: settings,
                chunkStart: minute.start,
                chunkEnd: minute.end,
                slots: minuteSlots,
                nonverbalCandidates: minuteNonverbal,
                glossary: <Map<String, Object?>>[...glossary, ...allGlossary],
                recentDescriptions: <_GeneratedDescription>[
                  ...priorDescriptions,
                  ...allDescriptions,
                ],
                fallbackClipTimeline: true,
              ),
              idempotencyKey: 'ad-minute-${const Uuid().v4()}-$parentChunkIndex-$minuteIndex',
              onHighDemand: onHighDemand,
              onQuota: onQuota,
              prohibitedAttempts: 1,
              allowSafetyResponse: true,
            );
            safetyBlocked = _finishReason(generated.rawResponse).toUpperCase() == 'SAFETY';
            if (safetyBlocked) {
              throw _AdProviderException(AdFailureKind.prohibitedContent, 'Gemini SAFETY');
            }
            break;
          } on _AdProviderException catch (error) {
            if (error.kind != AdFailureKind.prohibitedContent || blockedAttempt == 1 ||
                (!safetyBlocked && minute.duration > AudioDescriptionFallbacks.blockedMinuteSeconds)) {
              rethrow;
            }
            await AppLogger.log(
              'Audio description mobile: blocked minute ${minuteIndex + 1} retry 2/2',
            );
          }
        }
        model = generated.model;
        var parsed = await _parseWithOptionalJsonRepair(
          generated: generated,
          chunkPath: path,
          settings: settings,
          sonarpadToken: sonarpadToken,
          activeGeminiModel: model,
          chunkStart: minute.start,
          chunkEnd: minute.end,
          slots: minuteSlots,
          nonverbalCandidates: minuteNonverbal,
          blockedParentChunkStart: chunkStart,
          onHighDemand: onHighDemand,
          onQuota: onQuota,
        );
        parsed = await _correctGeneratedLanguageBestEffort(
          parsed,
          settings: settings,
          sonarpadToken: sonarpadToken,
          activeGeminiModel: model,
          onHighDemand: onHighDemand,
          onQuota: onQuota,
        );
        allDescriptions.addAll(parsed.descriptions);
        verifiedIds.addAll(parsed.verifiedNonverbalIds);
        if (settings.recognizeCharacters) {
          _mergeGlossary(allGlossary, parsed.glossary);
        }
      } on _AdProviderException catch (error) {
        if (error.kind == AdFailureKind.prohibitedContent) {
          if (!safetyBlocked && clipRanges != null && minute.duration > AudioDescriptionFallbacks.blockedMinuteSeconds) {
            final subranges = AudioDescriptionFallbacks.blockedMinuteRanges(minute.start, minute.end);
            minutes.insertAll(minuteIndex + 1, subranges);
            await AppLogger.log(
              'Audio description mobile: custom segment ${minute.start}-${minute.end} '
              'prohibited; retrying only this segment in ${subranges.length} one-minute clips',
            );
            continue;
          }
          await AppLogger.log(
            'Audio description mobile: blocked minute ${minuteIndex + 1}/${minutes.length} '
            'still prohibited; preserving original audio for '
            '${minute.start.toStringAsFixed(3)}-${minute.end.toStringAsFixed(3)}',
          );
          continue;
        }
        rethrow;
      } finally {
        try {
          if (await File(path).exists()) await File(path).delete();
        } catch (_) {}
      }
    }
    return _ChunkProcessResult(
      parsed: _ParsedGemini(descriptions: allDescriptions, glossary: allGlossary, verifiedNonverbalIds: verifiedIds),
      model: model,
    );
  }

  Future<_ParsedGemini> _correctGeneratedLanguageBestEffort(
    _ParsedGemini parsed, {
    required AiAudioDescriptionSettings settings,
    required String? sonarpadToken,
    required String activeGeminiModel,
    AiAudioDescriptionHighDemandCallback? onHighDemand,
    AiAudioDescriptionQuotaCallback? onQuota,
  }) async {
    final wrongDescriptions = <int, _GeneratedDescription>{};
    final wrongGlossary = <int, Map<String, Object?>>{};

    Future<bool> wrongLanguage(String text) async {
      try {
        final detection = await _detectLanguage(text, settings.languageCode);
        if (detection == null) return false;
        final confidence = detection.confidence;
        return !AudioDescriptionFallbacks.languagesMatch(
              detection.language,
              settings.languageCode,
            ) &&
            (confidence == null || confidence >= 0.75);
      } catch (error) {
        await AppLogger.log(
          'Audio description mobile: language detection unavailable; keeping original text error=$error',
        );
        return false;
      }
    }

    for (var i = 0; i < parsed.descriptions.length; i++) {
      final item = parsed.descriptions[i];
      if (await wrongLanguage(item.text)) wrongDescriptions[i] = item;
    }
    if (settings.recognizeCharacters) {
      for (var i = 0; i < parsed.glossary.length; i++) {
        final item = parsed.glossary[i];
        final description = item['description']?.toString().trim() ?? '';
        if (description.isNotEmpty && await wrongLanguage(description)) {
          wrongGlossary[i] = item;
        }
      }
    }
    if (wrongDescriptions.isEmpty && wrongGlossary.isEmpty) return parsed;

    final targetName = _windowsPromptLanguageDetails(settings.languageCode).name;
    final updatedDescriptions = List<_GeneratedDescription>.of(parsed.descriptions);
    final updatedGlossary = parsed.glossary
        .map((item) => Map<String, Object?>.from(item))
        .toList();

    if (wrongDescriptions.isNotEmpty) {
      final mappings = wrongDescriptions.entries.toList();
      final indexed = <Map<String, Object?>>[
        for (var correctionIndex = 0; correctionIndex < mappings.length; correctionIndex++)
          <String, Object?>{
            'index': correctionIndex,
            'text': mappings[correctionIndex].value.text,
          },
      ];
      final systemInstruction =
          'You correct the output language of audio descriptions. Return ONLY valid JSON with '
          'one top-level key, "descriptions". Its value must be an array containing exactly the '
          'same indexes as the input. Each item must be {"index": integer, "text": string}. '
          'Rewrite every text entirely in $targetName. Preserve meaning, names, brevity and '
          'audio-description style. Do not add, remove, merge, reorder or renumber entries.';
      final userPrompt =
          'The following individual descriptions were detected in the wrong language. '
          'The required output language is $targetName. Correct every supplied description:\n'
          '${jsonEncode(<String, Object?>{'descriptions': indexed})}';
      try {
        final correction = await _generateTextOnly(
          settings: settings,
          sonarpadToken: sonarpadToken,
          model: activeGeminiModel,
          systemInstruction: systemInstruction,
          prompt: userPrompt,
          enableThinking: false,
          temperature: 0.3,
          idempotencyKey: 'ad-language-description-${const Uuid().v4()}',
          onHighDemand: onHighDemand,
          onQuota: onQuota,
        );
        final root = _decodeJsonObjectBestEffort(correction);
        final rawDescriptions = root?['descriptions'];
        if (rawDescriptions is! List || rawDescriptions.length != mappings.length) {
          throw const FormatException('AD_LANGUAGE_CORRECTION_INVALID_JSON');
        }
        final corrected = <int, String>{};
        for (final raw in rawDescriptions) {
          if (raw is! Map || raw['index'] is! num) {
            throw const FormatException('AD_LANGUAGE_CORRECTION_INVALID_JSON');
          }
          final correctionIndex = (raw['index'] as num).toInt();
          final text = raw['text']?.toString().trim() ?? '';
          if (correctionIndex < 0 ||
              correctionIndex >= mappings.length ||
              text.isEmpty ||
              corrected.containsKey(correctionIndex)) {
            throw const FormatException('AD_LANGUAGE_CORRECTION_INVALID_JSON');
          }
          corrected[correctionIndex] = text;
        }
        if (corrected.length != mappings.length ||
            !List<int>.generate(mappings.length, (index) => index)
                .every(corrected.containsKey)) {
          throw const FormatException('AD_LANGUAGE_CORRECTION_INVALID_JSON');
        }
        for (var correctionIndex = 0; correctionIndex < mappings.length; correctionIndex++) {
          final originalIndex = mappings[correctionIndex].key;
          updatedDescriptions[originalIndex] = updatedDescriptions[originalIndex]
              .copyWith(text: corrected[correctionIndex]!);
        }
      } catch (error, stackTrace) {
        await AppLogger.log(
          'Audio description mobile: description language correction failed; keeping original descriptions error=$error\n$stackTrace',
        );
      }
    }

    if (wrongGlossary.isNotEmpty) {
      final mappings = wrongGlossary.entries.toList();
      final indexed = <Map<String, Object?>>[
        for (var correctionIndex = 0; correctionIndex < mappings.length; correctionIndex++)
          <String, Object?>{
            'index': correctionIndex,
            'description': mappings[correctionIndex].value['description'],
          },
      ];
      final systemInstruction =
          'You correct only the language of physical descriptions in a character glossary. '
          'Return ONLY valid JSON with one top-level key, "entries". Its value must '
          'contain exactly the same indexes as the input. Each item must be '
          '{"index": integer, "description": string}. '
          'Rewrite every description entirely in $targetName. Preserve physical meaning, '
          'brevity, IDs and character names. Do not add, remove, merge, reorder or rename entries.';
      final userPrompt =
          'The required output language is $targetName. Correct every supplied physical '
          'description while leaving character IDs and names untouched:\n'
          '${jsonEncode(<String, Object?>{'entries': indexed})}';
      try {
        final correction = await _generateTextOnly(
          settings: settings,
          sonarpadToken: sonarpadToken,
          model: activeGeminiModel,
          systemInstruction: systemInstruction,
          prompt: userPrompt,
          enableThinking: false,
          temperature: 0.3,
          idempotencyKey: 'ad-language-glossary-${const Uuid().v4()}',
          onHighDemand: onHighDemand,
          onQuota: onQuota,
        );
        final root = _decodeJsonObjectBestEffort(correction);
        final rawEntries = root?['entries'];
        if (rawEntries is! List || rawEntries.length != mappings.length) {
          throw const FormatException('AD_GLOSSARY_LANGUAGE_CORRECTION_INVALID_JSON');
        }
        final corrected = <int, String>{};
        for (final raw in rawEntries) {
          if (raw is! Map || raw['index'] is! num) {
            throw const FormatException('AD_GLOSSARY_LANGUAGE_CORRECTION_INVALID_JSON');
          }
          final correctionIndex = (raw['index'] as num).toInt();
          final description = raw['description']?.toString().trim() ?? '';
          if (correctionIndex < 0 ||
              correctionIndex >= mappings.length ||
              description.isEmpty ||
              corrected.containsKey(correctionIndex)) {
            throw const FormatException('AD_GLOSSARY_LANGUAGE_CORRECTION_INVALID_JSON');
          }
          corrected[correctionIndex] = description;
        }
        if (corrected.length != mappings.length ||
            !List<int>.generate(mappings.length, (index) => index)
                .every(corrected.containsKey)) {
          throw const FormatException('AD_GLOSSARY_LANGUAGE_CORRECTION_INVALID_JSON');
        }
        for (var correctionIndex = 0; correctionIndex < mappings.length; correctionIndex++) {
          final originalIndex = mappings[correctionIndex].key;
          // Windows corrects only the physical description. Identity fields
          // stay exactly as established by the catalog.
          updatedGlossary[originalIndex]['description'] = corrected[correctionIndex]!;
        }
      } catch (error, stackTrace) {
        await AppLogger.log(
          'Audio description mobile: glossary language correction failed; keeping original glossary descriptions error=$error\n$stackTrace',
        );
      }
    }

    return _ParsedGemini(
      descriptions: updatedDescriptions,
      glossary: updatedGlossary,
      verifiedNonverbalIds: parsed.verifiedNonverbalIds,
    );
  }

  Map<String, Object?>? _decodeJsonObjectBestEffort(String raw) {
    Object? root;
    try {
      root = jsonDecode(AudioDescriptionFallbacks.stripJsonFences(raw));
    } catch (_) {
      final object = AudioDescriptionFallbacks.extractJsonObject(raw);
      if (object != null) {
        try {
          root = jsonDecode(object);
        } catch (_) {}
      }
    }
    if (root is! Map) return null;
    return root.map((key, value) => MapEntry('$key', value));
  }

  Future<AdLanguageDetection?> _detectLanguage(String text, String targetLanguage) async {
    if (!AudioDescriptionFallbacks.sampleHasEnoughLetters(text)) return null;
    const translateKey = 'AIzaSyDLEeFI5OtFBwYBIoK_jj5m32rZK5CkCXA';
    final sample = text.replaceAll(RegExp(r'\s+'), ' ').trim();
    final bounded = sample.length <= 1500 ? sample : sample.substring(0, 1500);
    final target = AudioDescriptionFallbacks.normalizeLanguageCode(targetLanguage);
    final uri = Uri.parse('https://translate-pa.googleapis.com/v1/translate').replace(
      queryParameters: <String, String>{
        'params.client': 'gtx',
        'query.source_language': 'auto',
        'query.target_language': target.isEmpty ? 'en' : target,
        'query.display_language': target.isEmpty ? 'en' : target,
        'query.text': bounded,
        'key': translateKey,
        'data_types': 'TRANSLATION',
      },
    );
    final detectionUri = Uri.parse(
      '${uri.toString()}&data_types=SENTENCE_SPLITS',
    );
    final response = await _http.get(
      detectionUri,
      headers: const <String, String>{
        'Content-Type': 'application/json+protobuf',
        'User-Agent': 'Mozilla/5.0',
      },
    ).timeout(const Duration(seconds: 10));
    if (response.statusCode < 200 || response.statusCode >= 300) return null;
    return AudioDescriptionFallbacks.parseGoogleLanguageDetection(jsonDecode(response.body));
  }

  ({_SafeSlot slot, AdNormalizedTimes times})? _matchDescriptionToSlot({
    required Object? startValue,
    required Object? endValue,
    Object? evidenceValue,
    required double chunkStart,
    required double chunkEnd,
    required List<_SafeSlot> slots,
    double? blockedParentChunkStart,
    String? preferredSlotId,
  }) {
    if (slots.isEmpty) return null;

    if (preferredSlotId != null && preferredSlotId.trim().isNotEmpty) {
      _SafeSlot? preferred;
      for (final candidate in slots) {
        if (candidate.id == preferredSlotId) {
          preferred = candidate;
          break;
        }
      }
      if (preferred != null) {
        final fallbackSlot = AdFallbackSlot(
          id: preferred.id,
          start: preferred.start,
          end: preferred.end,
          mandatory: preferred.mandatory,
          partitionIndex: preferred.partitionIndex,
          partitionCount: preferred.partitionCount,
        );
        final preferredTimes = blockedParentChunkStart == null
            ? AudioDescriptionFallbacks.normalizeTimes(
                startValue: startValue,
                endValue: endValue,
                evidenceValue: null,
                chunkStart: chunkStart,
                chunkEnd: chunkEnd,
                slot: fallbackSlot,
              )
            : AudioDescriptionFallbacks.normalizeBlockedMinuteTimes(
                startValue: startValue,
                endValue: endValue,
                evidenceValue: null,
                minuteStart: chunkStart,
                minuteEnd: chunkEnd,
                parentChunkStart: blockedParentChunkStart,
                slot: fallbackSlot,
              );
        if (preferredTimes != null) {
          return (slot: preferred, times: preferredTimes);
        }
      }
    }

    if (blockedParentChunkStart != null) {
      ({_SafeSlot slot, AdNormalizedTimes times})? best;
      var bestScore = double.negativeInfinity;
      for (final slot in slots) {
        final fallbackSlot = AdFallbackSlot(
          id: slot.id,
          start: slot.start,
          end: slot.end,
          mandatory: slot.mandatory,
          partitionIndex: slot.partitionIndex,
          partitionCount: slot.partitionCount,
        );
        final times = AudioDescriptionFallbacks.normalizeBlockedMinuteTimes(
          startValue: startValue,
          endValue: endValue,
          evidenceValue: null,
          minuteStart: chunkStart,
          minuteEnd: chunkEnd,
          parentChunkStart: blockedParentChunkStart,
          slot: fallbackSlot,
        );
        if (times == null) continue;
        final score = (times.end - times.start) * 100.0;
        if (score > bestScore) {
          bestScore = score;
          best = (slot: slot, times: times);
        }
      }
      return best;
    }

    // The normal Windows path uploads a physical clip and explicitly asks
    // Gemini for a 0-based LOCAL clip timeline. Force that interpretation
    // here too, instead of guessing between absolute and local timestamps.
    final duration = chunkEnd - chunkStart;
    final localStart = AudioDescriptionFallbacks.parseTimeSecondsInWindow(
      startValue,
      windowStart: 0.0,
      windowEnd: duration,
    );
    final localEnd = AudioDescriptionFallbacks.parseTimeSecondsInWindow(
      endValue,
      windowStart: 0.0,
      windowEnd: duration,
    );
    // Windows parity: Evidence is requested to force Gemini to ground its
    // reasoning on an exact frame. Preserve it only as diagnostic/project
    // metadata; never use it to choose or position a slot. Missing evidence
    // remains valid, exactly like Windows.
    final localEvidence = AudioDescriptionFallbacks.parseTimeSecondsInWindow(
      evidenceValue,
      windowStart: 0.0,
      windowEnd: duration,
    );
    if (localStart == null || localEnd == null || localEnd <= localStart) {
      return null;
    }
    var absoluteStart = localStart + chunkStart;
    var absoluteEnd = localEnd + chunkStart;
    var absoluteEvidence = localEvidence == null ? null : localEvidence + chunkStart;
    if (absoluteStart < chunkStart - 2.0 ||
        absoluteEnd > chunkEnd + 2.0 ||
        absoluteEnd <= absoluteStart) {
      return null;
    }
    absoluteStart = absoluteStart.clamp(chunkStart, chunkEnd).toDouble();
    absoluteEnd = absoluteEnd.clamp(chunkStart, chunkEnd).toDouble();
    absoluteEvidence = absoluteEvidence?.clamp(absoluteStart, absoluteEnd).toDouble();

    _SafeSlot? bestSlot;
    var bestScore = double.negativeInfinity;
    final midpoint = (absoluteStart + absoluteEnd) / 2.0;
    for (final slot in slots) {
      final overlapStart = math.max(absoluteStart, slot.start);
      final overlapEnd = math.min(absoluteEnd, slot.end);
      final overlap = math.max(0.0, overlapEnd - overlapStart);
      if (overlap <= 0.0) continue;
      var score = overlap * 100.0;
      // Windows parity: Evidence is retained for diagnostics only. Slot
      // selection is driven by Gemini's returned start/end interval.
      if (midpoint >= slot.start && midpoint <= slot.end) score += 100.0;
      if (slot.mandatory) score += 1.0;
      if (score > bestScore) {
        bestScore = score;
        bestSlot = slot;
      }
    }
    if (bestSlot == null) return null;
    final start = math.max(absoluteStart, bestSlot.start);
    final end = math.min(absoluteEnd, bestSlot.end);
    if (end <= start) return null;
    final evidence = absoluteEvidence?.clamp(start, end).toDouble() ?? ((start + end) / 2.0);
    return (
      slot: bestSlot,
      times: AdNormalizedTimes(start: start, end: end, evidence: evidence),
    );
  }

  _ParsedGemini _parseGeminiJson(
    String raw, {
    required double chunkStart,
    required double chunkEnd,
    required List<_SafeSlot> slots,
    List<PyannoteNonverbalCandidate> nonverbalCandidates = const <PyannoteNonverbalCandidate>[],
    double? blockedParentChunkStart,
  }) {
    final recovery = AudioDescriptionFallbacks.parseOrSalvageUnifiedJson(raw);
    final decoded = recovery.data;
    if (decoded == null) {
      throw const FormatException('Gemini JSON could not be parsed or salvaged');
    }

    final allowedIds = nonverbalCandidates.map((e) => e.id).toSet();
    final rawVerifiedIds = decoded['verified_nonverbal_ids'];
    final verifiedIds = <String>{};
    if (rawVerifiedIds is List) {
      for (final id in rawVerifiedIds) {
        if (id is String && allowedIds.contains(id)) verifiedIds.add(id);
      }
    }
    final rawScreenText = decoded['on_screen_text'];
    if (rawScreenText is List) {
      unawaited(AppLogger.log(
        'Audio description mobile: Gemini on-screen text audit (response timeline): ${jsonEncode(rawScreenText)}',
      ));
    }
    // New candidate slots only exist after explicit, whitelisted Gemini
    // approval. No approval means the parser uses exactly the original slots.
    final checkedCandidateSlots = <_SafeSlot>[
      for (final c in nonverbalCandidates)
        if (verifiedIds.contains(c.id) && c.end - c.start > 0.10)
          _SafeSlot(
            id: c.id,
            start: c.start + 0.05,
            end: c.end - 0.05,
            mandatory: false,
            maxWords: 12,
            partitionIndex: 1,
            partitionCount: 1,
          ),
    ];
    final eligibleSlots = checkedCandidateSlots.isEmpty
        ? slots
        : <_SafeSlot>[...slots, ...checkedCandidateSlots];
    final descriptions = <_GeneratedDescription>[];
    final rawDescriptions = decoded['audio_descriptions'];
    if (rawDescriptions is List) {
      for (final item in rawDescriptions) {
        if (item is! Map) continue;
        final description = (item['description_text'] ?? item['description'])
                ?.toString()
                .trim() ??
            '';
        if (description.isEmpty) continue;
        final startValue =
            item['start_time_mmss'] ?? item['start_time_sec'] ?? item['start'];
        final endValue =
            item['end_time_mmss'] ?? item['end_time_sec'] ?? item['end'];
        final evidenceValue = item['visual_evidence_time_seconds'] ??
            item['evidence_time_sec'] ??
            item['visual_evidence_time_sec'];
        // Windows parity: visual evidence is diagnostic/cognitive grounding
        // for Gemini. A missing evidence value must not discard an otherwise
        // valid timed description or influence scheduling.
        final matched = _matchDescriptionToSlot(
          startValue: startValue,
          endValue: endValue,
          evidenceValue: evidenceValue,
          chunkStart: chunkStart,
          chunkEnd: chunkEnd,
          slots: eligibleSlots,
          blockedParentChunkStart: blockedParentChunkStart,
          preferredSlotId: item['slot_id']?.toString(),
        );
        if (matched == null) continue;
        final slot = matched.slot;
        final times = matched.times;
        double? diagnosticEvidence;
        final evidenceLocal = AudioDescriptionFallbacks.parseTimeSecondsInWindow(
          evidenceValue,
          windowStart: 0.0,
          windowEnd: chunkEnd - chunkStart,
        );
        if (evidenceLocal != null) {
          diagnosticEvidence = evidenceLocal + chunkStart;
        } else {
          diagnosticEvidence = AudioDescriptionFallbacks.parseTimeSecondsInWindow(
            evidenceValue,
            windowStart: chunkStart,
            windowEnd: chunkEnd,
          );
        }
        descriptions.add(_GeneratedDescription(
          slotId: slot.id,
          slotStart: slot.start,
          slotEnd: slot.end,
          requestedStart: times.start,
          requestedEnd: times.end,
          // Windows parity: evidence is diagnostic grounding only. If Gemini
          // omits it, keep the timed description and leave evidence absent.
          evidenceTime: diagnosticEvidence,
          text: description,
          mandatory: slot.mandatory,
        ));
      }
    }

    final glossary = <Map<String, Object?>>[];
    final rawGlossary = decoded['character_glossary'];
    if (rawGlossary is List) {
      for (final item in rawGlossary) {
        if (item is! Map) continue;
        final description = item['description']?.toString().trim() ?? '';
        final name = item['name']?.toString().trim() ?? '';
        if (description.isEmpty || name.isEmpty) continue;
        glossary.add(<String, Object?>{
          'id': item['id']?.toString().trim().isNotEmpty == true
              ? item['id'].toString().trim()
              : _safeCharacterId(name),
          'name': name,
          'description': description,
        });
      }
    }
    return _ParsedGemini(
      descriptions: descriptions,
      glossary: glossary,
      parseOk: recovery.parseOk,
      salvaged: recovery.salvaged,
      verifiedNonverbalIds: verifiedIds,
    );
  }

  void _mergeGlossary(
    List<Map<String, Object?>> current,
    List<Map<String, Object?>> incoming,
  ) {
    final merged = AudioDescriptionFallbacks.mergeCharacterCatalog(
      current,
      [for (final item in incoming) {
        ...item,
        if (_tmdbCandidates.isNotEmpty) 'provisional': true,
      }],
      // Windows generate_descriptions_chunked keeps up to 96 established and
      // newly observed characters throughout the episode/series continuity.
      maxCharacters: 96,
    );
    current
      ..clear()
      ..addAll(merged);
  }

  List<_GeneratedDescription> _dedupeDescriptions(List<_GeneratedDescription> input) {
    if (input.isEmpty) return const <_GeneratedDescription>[];
    final ordered = List<_GeneratedDescription>.of(input)
      ..sort((a, b) => a.requestedStart.compareTo(b.requestedStart));
    final result = <_GeneratedDescription>[ordered.first];
    for (var i = 1; i < ordered.length; i++) {
      if (ordered[i].text.trim() != result.last.text.trim()) {
        result.add(ordered[i]);
      }
    }
    return result;
  }

  List<String> _characterNamesFromGlossary(List<Map<String, Object?>> glossary) {
    final names = <String, String>{};
    for (final item in glossary) {
      final name = (item['name']?.toString() ?? '')
          .replaceAll(RegExp(r'\s+'), ' ')
          .trim()
          .replaceAll(RegExp(r'^[ ,.;:]+|[ ,.;:]+$'), '');
      if (name.length < 2 || !RegExp(r'[A-Za-zÀ-ÖØ-öø-ÿĀ-žА-Яа-яІіЇїЄє一-龯]').hasMatch(name)) {
        continue;
      }
      names.putIfAbsent(name.toLowerCase(), () => name);
    }
    final result = names.values.toList()
      ..sort((a, b) => b.length.compareTo(a.length));
    return result;
  }

  List<_GeneratedDescription> _suppressRepeatedLeadingCharacterNames(
    List<_GeneratedDescription> descriptions,
    List<Map<String, Object?>> glossary, {
    required String languageCode,
    double maxGapSec = 20.0,
  }) {
    if (AudioDescriptionFallbacks.normalizeLanguageCode(languageCode) != 'it') {
      return List<_GeneratedDescription>.of(descriptions);
    }
    final names = _characterNamesFromGlossary(glossary);
    if (descriptions.isEmpty || names.isEmpty) {
      return List<_GeneratedDescription>.of(descriptions);
    }
    // Match a unique first name while retaining the full catalog identity.
    final firstNames = <String, List<String>>{};
    for (final name in names) {
      firstNames.putIfAbsent(name.split(' ').first.toLowerCase(), () => []).add(name);
    }
    final aliases = <String, String>{for (final name in names) name: name};
    for (final entry in firstNames.entries) {
      if (entry.value.length == 1) {
        final name = entry.value.single;
        aliases.putIfAbsent(name.split(' ').first, () => name);
      } else {
        aliases.removeWhere((alias, _) => alias.toLowerCase() == entry.key);
      }
    }
    final orderedAliases = aliases.keys.toList()
      ..sort((a, b) => b.length.compareTo(a.length));
    final patterns = <(String, RegExp)>[
      for (final alias in orderedAliases)
        (
          aliases[alias]!,
          RegExp('^(${RegExp.escape(alias)})(?=\\s|,)', caseSensitive: false),
        ),
    ];
    final cleaned = <_GeneratedDescription>[];
    String? activeName;
    double? previousEnd;
    for (final item in descriptions) {
      final text = item.text.trim();
      String? leadingName;
      RegExpMatch? match;
      for (final entry in patterns) {
        final candidate = entry.$2.firstMatch(text);
        if (candidate != null) {
          leadingName = entry.$1;
          match = candidate;
          break;
        }
      }
      final closeToPrevious = previousEnd != null &&
          item.requestedStart - previousEnd <= maxGapSec;
      var replacement = text;
      if (leadingName != null && match != null) {
        final remainder = text.substring(match.end).trimLeft();
        final remainderWithoutComma = remainder.replaceFirst(RegExp(r'^[, ]+'), '');
        final lowered = remainderWithoutComma.toLowerCase();
        final coordinatedSubject = lowered.startsWith('e ') ||
            lowered.startsWith('ed ') ||
            lowered.startsWith('and ') ||
            lowered.startsWith('& ') ||
            lowered.startsWith('con ') ||
            lowered.startsWith('with ');
        if (activeName == leadingName.toLowerCase() &&
            closeToPrevious &&
            remainderWithoutComma.isNotEmpty &&
            !coordinatedSubject) {
          replacement = remainderWithoutComma[0].toUpperCase() +
              remainderWithoutComma.substring(1);
        }
        activeName = coordinatedSubject ? null : leadingName.toLowerCase();
      } else {
        activeName = null;
      }
      cleaned.add(item.copyWith(text: replacement));
      previousEnd = item.requestedEnd;
    }
    return cleaned;
  }

  List<(double, double)> _subtractReservedRanges(
    List<(double, double)> ranges,
    List<(double, double)> reserved,
  ) {
    var available = List<(double, double)>.of(ranges);
    for (final block in reserved) {
      final next = <(double, double)>[];
      for (final range in available) {
        if (block.$2 <= range.$1 || block.$1 >= range.$2) {
          next.add(range);
          continue;
        }
        if (block.$1 > range.$1) next.add((range.$1, math.min(block.$1, range.$2)));
        if (block.$2 < range.$2) next.add((math.max(block.$2, range.$1), range.$2));
      }
      available = next.where((range) => range.$2 > range.$1 + 0.001).toList();
    }
    return available;
  }

  List<(double, double)> _mergedSafeRanges(List<AdFallbackSlot> slots) {
    final ordered = slots
        .map((slot) => (slot.start, slot.end))
        .where((range) => range.$2 > range.$1)
        .toList()
      ..sort((a, b) => a.$1.compareTo(b.$1));
    final merged = <(double, double)>[];
    for (final range in ordered) {
      if (merged.isNotEmpty && range.$1 <= merged.last.$2 + 0.001) {
        final previous = merged.removeLast();
        merged.add((previous.$1, math.max(previous.$2, range.$2)));
      } else {
        merged.add(range);
      }
    }
    return merged;
  }

  double? _chooseWindowsStyleStart({
    required List<(double, double)> ranges,
    required double desiredStart,
    required double requiredDuration,
  }) {
    double? best;
    var bestDistance = double.infinity;
    for (final range in ranges) {
      if (range.$2 - range.$1 + 1e-6 < requiredDuration) continue;
      final latest = range.$2 - requiredDuration;
      final candidate = desiredStart.clamp(range.$1, latest).toDouble();
      final distance = (candidate - desiredStart).abs();
      if (distance > AudioDescriptionFallbacks.maxPlacementShiftSeconds + 1e-6) {
        continue;
      }
      if (distance < bestDistance) {
        bestDistance = distance;
        best = candidate;
      }
    }
    return best;
  }

  double? _chooseWindowsStylePlacement({
    required List<AdFallbackSlot> slots,
    required List<(double, double)> reserved,
    required String preferredSlotId,
    required double desiredStart,
    required double requiredDuration,
  }) {
    final preferred = slots.where((slot) => slot.id == preferredSlotId).toList();
    if (preferred.isNotEmpty) {
      final preferredRanges = _subtractReservedRanges(
        <(double, double)>[(preferred.first.start, preferred.first.end)],
        reserved,
      );
      final preferredStart = _chooseWindowsStyleStart(
        ranges: preferredRanges,
        desiredStart: desiredStart,
        requiredDuration: requiredDuration,
      );
      if (preferredStart != null) return preferredStart;
    }
    final allRanges = _subtractReservedRanges(_mergedSafeRanges(slots), reserved);
    return _chooseWindowsStyleStart(
      ranges: allRanges,
      desiredStart: desiredStart,
      requiredDuration: requiredDuration,
    );
  }

  Future<List<_Placement>> _synthesizeAndPlace({
    required AiAudioDescriptionSettings settings,
    required List<_GeneratedDescription> descriptions,
    required List<_SafeSlot> slots,
    required Directory ttsDir,
    required double mediaDurationSec,
    required void Function(AiAudioDescriptionProgress progress) onProgress,
    bool allowDialogueOverlap = false,
    double? ttsSpeed,
  }) async {
    final result = <_Placement>[];
    final ordered = List<_GeneratedDescription>.of(descriptions)
      ..sort((a, b) {
        if (allowDialogueOverlap) {
          return a.requestedStart.compareTo(b.requestedStart);
        }
        if (a.mandatory != b.mandatory) return a.mandatory ? -1 : 1;
        return a.slotStart.compareTo(b.slotStart);
      });

    final fallbackSlots = slots
        .map((slot) => AdFallbackSlot(
              id: slot.id,
              start: slot.start,
              end: slot.end,
              mandatory: slot.mandatory,
              partitionIndex: slot.partitionIndex,
              partitionCount: slot.partitionCount,
            ))
        .toList();
    final reservedRanges = <(double, double)>[];
    final usedExtendedAnchorIds = <String>{};
    var overlapCursor = 0.0;
    final flutterTts = FlutterTts();
    final appSettings = AppSettingsService();
    final voiceDictionary = VoiceDictionaryService();
    final dictionaryEntries = await voiceDictionary.loadEntries();
    final speed = ttsSpeed ?? await appSettings.loadTtsSpeed();
    final pitch = settings.ttsPitch ?? await appSettings.loadTtsPitch();
    if (settings.ttsEngine == 'system') {
      await flutterTts.awaitSpeakCompletion(true);
      await flutterTts.setSpeechRate(speed * 0.5);
      await flutterTts.setPitch(pitch);
      await flutterTts.setVolume(1.0);
      if (settings.systemVoice != null && settings.systemVoice!.trim().isNotEmpty) {
        await flutterTts.setVoice(<String, String>{
          'name': settings.systemVoice!,
          'locale': settings.systemLanguage,
        });
      } else {
        await flutterTts.setLanguage(settings.systemLanguage);
      }
    }

    for (var i = 0; i < ordered.length; i++) {
      _checkCancel();
      if (settings.ttsEngine == 'gemini' && i % GeminiTtsBridge.maxParallelRequests == 0) {
        await Future.wait([
          for (var j = i; j < math.min(i + GeminiTtsBridge.maxParallelRequests, ordered.length); j++)
            _synthesizeTtsWithFallback(
              settings: settings, flutterTts: flutterTts,
              text: AudioDescriptionFallbacks.normalizePronunciationText(
                voiceDictionary.applyToText(ordered[j].text, dictionaryEntries)),
              target: File(p.join(ttsDir.path, 'tts_${j.toString().padLeft(4, '0')}.wav')),
              speed: speed, pitch: pitch,
            ),
        ]);
      }
      final item = ordered[i];
      _emit(
        onProgress,
        'tts',
        0.62 + (i / math.max(1, ordered.length)) * 0.22,
        detail: '${i + 1}/${ordered.length}',
      );
      final ext = (settings.ttsEngine == 'libra' || settings.ttsEngine == 'gemini') ? 'wav' : settings.ttsEngine == 'system' && Platform.isIOS
          ? 'caf'
          : settings.ttsEngine == 'system'
              ? 'wav'
              : 'mp3';
      final target = File(
        p.join(ttsDir.path, 'tts_${i.toString().padLeft(4, '0')}.$ext'),
      );
      final spokenText = AudioDescriptionFallbacks.normalizePronunciationText(
        voiceDictionary.applyToText(item.text, dictionaryEntries),
      );
      try {
        if (settings.ttsEngine != 'gemini') {
          await _synthesizeTtsWithFallback(
          settings: settings,
          flutterTts: flutterTts,
          text: spokenText,
          target: target,
          speed: speed,
          pitch: pitch,
        );
        }
        // Unlike the desktop bridge, Mobile has no estimated-duration filter:
        // every parsed cue reaches real TTS before placement. Keep this order
        // so brief cues are not lost before the native-speed fallback below.
        final duration = await _audioDuration(target.path);
        if (duration <= 0) throw StateError('TTS_DURATION_INVALID');

        if (allowDialogueOverlap) {
          final start = AudioDescriptionFallbacks.dialogueOverlapStart(
            visualStartSec: item.requestedStart,
            requiredDurationSec: duration,
            mediaDurationSec: mediaDurationSec,
            cursorSec: overlapCursor,
          );
          if (start != null) {
            result.add(_Placement.included(
              description: item,
              ttsPath: target.path,
              ttsDuration: duration,
              originalStart: start,
              extraPause: 0.0,
            ));
            overlapCursor = start + math.max(duration, 0.001);
            continue;
          }
          result.add(_Placement.excluded(item, 'dialogue_overlap_shift_exceeded'));
          try {
            await target.delete();
          } catch (_) {}
          continue;
        }

        final selectedStart = _chooseWindowsStylePlacement(
          slots: fallbackSlots,
          reserved: reservedRanges,
          preferredSlotId: item.slotId,
          desiredStart: item.requestedStart,
          requiredDuration: duration,
        );
        if (selectedStart != null) {
          result.add(_Placement.included(
            description: item,
            ttsPath: target.path,
            ttsDuration: duration,
            originalStart: selectedStart,
            extraPause: 0.0,
          ));
          reservedRanges.add((selectedStart, selectedStart + duration + 0.001));
          continue;
        }

        if (settings.allowExtendedPauses) {
          final anchors = fallbackSlots
              .where((slot) => !usedExtendedAnchorIds.contains(slot.id))
              .where((slot) => slot.duration >= 1.0 && slot.duration < 3.0)
              .where((slot) => AudioDescriptionFallbacks.extendedAnchorHasFollowingScene(
                    anchorEndSec: slot.end,
                    mediaDurationSec: mediaDurationSec,
                  ))
              .toList()
            ..sort((a, b) {
              final da = (((a.start + a.end) / 2) - item.requestedStart).abs();
              final db = (((b.start + b.end) / 2) - item.requestedStart).abs();
              return da.compareTo(db);
            });
          AdFallbackSlot? anchor;
          for (final candidate in anchors) {
            final center = (candidate.start + candidate.end) / 2.0;
            if ((center - item.requestedStart).abs() <=
                AudioDescriptionFallbacks.maxPlacementShiftSeconds) {
              anchor = candidate;
              break;
            }
          }
          if (anchor != null) {
            final extra = duration - anchor.duration + _extendedTailPadding;
            result.add(_Placement.included(
              description: item,
              ttsPath: target.path,
              ttsDuration: duration,
              originalStart: anchor.start,
              extraPause: math.max(0.0, extra),
            ));
            usedExtendedAnchorIds.add(anchor.id);
            continue;
          }
        }

        result.add(_Placement.excluded(item, 'no_safe_space_after_exact_tts', duration));
        // Gemini recovery needs this exact recording; do not delete it before
        // the local tempo attempts below. The job cache owns its cleanup.
        if (settings.ttsEngine != 'gemini') {
          try {
            await target.delete();
          } catch (_) {}
        }
      } catch (error) {
        _checkCancel();
        if (settings.ttsEngine == 'libra' || error is GeminiTtsException || AudioDescriptionFallbacks.isPermanentTtsError(error.toString())) {
          rethrow;
        }
        await AppLogger.log(
          'Audio description mobile: TTS failed slot=${item.slotId} error=$error',
        );
        result.add(_Placement.excluded(item, 'tts_error'));
      }
    }
    if (!allowDialogueOverlap) {
      // Preserve all normal placements, including anchors of extended pauses.
      final retryReserved = <(double, double)>[
        ...reservedRanges,
        for (final slot in fallbackSlots)
          if (usedExtendedAnchorIds.contains(slot.id)) (slot.start, slot.end),
      ];
      for (var i = 0; i < result.length; i++) {
        final rejected = result[i];
        if (rejected.reason != 'no_safe_space_after_exact_tts') continue;
        _checkCancel();
        final item = rejected.description;
        final ext = (settings.ttsEngine == 'libra' || settings.ttsEngine == 'gemini') ? 'wav' : settings.ttsEngine == 'system'
            ? (Platform.isIOS ? 'caf' : 'wav') : 'mp3';
        final target = File(p.join(ttsDir.path, 'retry_$i.$ext'));
        try {
          final recovery = await _recoverDescriptionTiming(
            engine: settings.ttsEngine, target: target,
            source: File(p.join(ttsDir.path, 'tts_${i.toString().padLeft(4, '0')}.$ext')),
            baseSpeed: speed,
            originalDuration: rejected.ttsDuration,
            chooseStart: (duration) => _chooseWindowsStylePlacement(
              slots: fallbackSlots, reserved: retryReserved,
              preferredSlotId: item.slotId, desiredStart: item.requestedStart,
              requiredDuration: duration,
            ),
            synthesize: (retrySpeed) async {
              if (settings.ttsEngine == 'system') {
                await flutterTts.setSpeechRate(retrySpeed * 0.5);
              }
              await _synthesizeTtsWithFallback(
                settings: settings, flutterTts: flutterTts,
                text: AudioDescriptionFallbacks.normalizePronunciationText(
                  voiceDictionary.applyToText(item.text, dictionaryEntries)),
                target: target, speed: retrySpeed, pitch: pitch,
              );
              return _audioDuration(target.path);
            },
          );
          if (recovery != null) {
            result[i] = _Placement.included(
              description: item, ttsPath: target.path,
              ttsDuration: recovery.duration, originalStart: recovery.start,
              extraPause: 0, ttsSpeedOverride: recovery.speed,
            );
            retryReserved.add((recovery.start, recovery.start + recovery.duration + 0.001));
          } else if (await target.exists()) {
            await target.delete();
          }
          await AppLogger.log('Audio description mobile: native-speed fallback '
              'slot=${item.slotId} accepted=${recovery != null} '
              'speed=${recovery?.speed} duration=${recovery?.duration}');
        } catch (error) {
          _checkCancel();
          await AppLogger.log('Audio description mobile: native-speed fallback failed '
              'slot=${item.slotId} error=$error');
        }
      }
    }
    return result;
  }

  // Every attempt starts from the same original, never from an accelerated retry.
  Future<({double speed, double duration, double start})?> _recoverDescriptionTiming({
    required String engine,
    required File source,
    required File target,
    required double baseSpeed,
    required double originalDuration,
    required double? Function(double) chooseStart,
    required Future<double> Function(double) synthesize,
  }) async {
    if (engine != 'gemini') {
      return AudioDescriptionFallbacks.recoverNativeTts(
        baseSpeed: baseSpeed, originalDuration: originalDuration,
        chooseStart: chooseStart, synthesize: synthesize,
      );
    }
    final original = await source.copy('${target.path}.tempo-original.wav');
    try {
      final recovery = await AudioDescriptionFallbacks.recoverNativeTts(
        baseSpeed: baseSpeed, originalDuration: originalDuration,
        chooseStart: chooseStart, synthesize: synthesize,
        accelerate: (factor) => _accelerateGeminiAudio(original, target, factor),
      );
      if (recovery == null && source.path == target.path) await original.copy(target.path);
      return recovery;
    } finally {
      if (await original.exists()) await original.delete();
    }
  }

  Future<double> _accelerateGeminiAudio(File original, File target, double factor) async {
    _checkCancel();
    if (!factor.isFinite || factor < 1 || factor > 1.200001) {
      throw GeminiTtsException('invalid_audio_tempo');
    }
    final output = File('${target.path}.tempo.wav');
    try {
      await _runFfmpeg([
        '-y', '-i', original.path, '-vn', '-af', 'atempo=${factor.toStringAsFixed(8)}',
        '-c:a', 'pcm_s16le', output.path,
      ], 'Gemini audio tempo');
      _checkCancel();
      final duration = await _audioDuration(output.path);
      if (duration <= 0 || !await _ttsFileHasAudibleSignal(output.path)) {
        throw StateError('TTS_EMPTY_OUTPUT');
      }
      await output.copy(target.path);
      return duration;
    } finally {
      if (await output.exists()) await output.delete();
    }
  }

  Future<void> _synthesizeTtsWithFallback({
    required AiAudioDescriptionSettings settings,
    required FlutterTts flutterTts,
    required String text,
    required File target,
    required double speed,
    double? baseSpeed,
    required double pitch,
  }) async {
    while (true) {
      _checkCancel();
      try {
        if (await target.exists()) await target.delete();
        if (settings.ttsEngine == 'system') {
          await _synthesizeSystem(flutterTts, text, target);
        } else {
          final bridge = EdgeTtsBridge();
          _activeEdgeTts.add(bridge);
          late File edge;
          try {
          edge = await bridge.speakToFile(
            text: text,
            voice: settings.edgeVoice,
            libraLanguage: settings.languageCode.replaceAll('_','-').split('-').first,
            speed: settings.ttsEngine == 'gemini' ? (baseSpeed ?? speed) : speed,
            pitch: pitch,
          );
          } finally { _activeEdgeTts.remove(bridge); }
          _checkCancel();
          await edge.copy(target.path);
          try {
            await edge.delete();
          } catch (_) {}
          if (settings.ttsEngine == 'edge') await _trimEdgeTrailingSilenceBestEffort(target.path);
        }
        _checkCancel();
        if (!await target.exists() || await target.length() <= 512) {
          throw StateError('TTS_EMPTY_OUTPUT');
        }
        if (!await _ttsFileHasAudibleSignal(target.path)) {
          throw StateError('TTS_SILENT_OUTPUT');
        }
        if (await _audioDuration(target.path) <= 0) {
          throw StateError('TTS_DURATION_INVALID');
        }
        if (settings.ttsEngine == 'gemini' && baseSpeed != null && speed > baseSpeed) {
          final original = await target.copy('${target.path}.tempo-original.wav');
          try {
            await _accelerateGeminiAudio(original, target, (speed / baseSpeed).clamp(1.0, 1.2));
          } finally {
            if (await original.exists()) await original.delete();
          }
        }
        return;
      } catch (error) {
        _checkCancel();
        if (settings.ttsEngine == 'libra' || error is GeminiTtsException || AudioDescriptionFallbacks.isPermanentTtsError(error.toString())) {
          rethrow;
        }
        await AppLogger.log(
          'Audio description mobile: retryable TTS/empty-output failure; '
          'retrying in ${AudioDescriptionFallbacks.transientRetryDelaySeconds}s '
          'error=$error',
        );
        await _cancelableDelay(AudioDescriptionFallbacks.transientRetryDelaySeconds);
      }
    }
  }

  Future<void> _trimEdgeTrailingSilenceBestEffort(String path) async {
    try {
      final duration = await _audioDuration(path);
      if (duration < 0.100) return;
      _checkCancel();
      final volumeSession = await FFmpegKit.executeWithArguments(<String>[
        '-hide_banner', '-nostats', '-i', path,
        '-af', 'volumedetect', '-f', 'null', '-',
      ]);
      final volumeLogs = await volumeSession.getAllLogsAsString() ?? '';
      final meanMatch = RegExp(
        r'mean_volume:\s*(-?\d+(?:\.\d+)?)\s*dB',
        caseSensitive: false,
      ).firstMatch(volumeLogs);
      final meanDb = double.tryParse(meanMatch?.group(1) ?? '') ?? -20.0;
      final thresholdDb = math.max(-55.0, meanDb - 35.0);
      _checkCancel();
      final silenceSession = await FFmpegKit.executeWithArguments(<String>[
        '-hide_banner', '-nostats', '-i', path,
        '-af', 'silencedetect=noise=${thresholdDb.toStringAsFixed(2)}dB:d=0.06',
        '-f', 'null', '-',
      ]);
      final logs = await silenceSession.getAllLogsAsString() ?? '';
      final starts = RegExp(r'silence_start:\s*([0-9]+(?:\.[0-9]+)?)')
          .allMatches(logs)
          .map((m) => double.tryParse(m.group(1) ?? ''))
          .whereType<double>()
          .toList();
      if (starts.isEmpty) return;
      final ends = RegExp(r'silence_end:\s*([0-9]+(?:\.[0-9]+)?)')
          .allMatches(logs)
          .map((m) => double.tryParse(m.group(1) ?? ''))
          .whereType<double>()
          .toList();
      final silenceStart = starts.last;
      var silenceEnd = ends.isNotEmpty ? ends.last : duration;
      if (silenceEnd < silenceStart || silenceStart > (ends.isNotEmpty ? ends.last : duration)) {
        silenceEnd = duration;
      }
      // If the last detected end belongs to an earlier silence, the final
      // silence continues to EOF.
      if (ends.isEmpty || starts.length > ends.length || silenceEnd < silenceStart) {
        silenceEnd = duration;
      }
      final trimEnd = AudioDescriptionFallbacks.edgeTrailingTrimEnd(
        durationSec: duration,
        silenceStartSec: silenceStart,
        silenceEndSec: silenceEnd,
      );
      if (trimEnd == null) return;
      final temporary = '$path.edge-trim.mp3';
      _checkCancel();
      final session = await FFmpegKit.executeWithArguments(<String>[
        '-y', '-hide_banner', '-loglevel', 'error', '-i', path,
        '-af', 'atrim=end=${trimEnd.toStringAsFixed(6)},asetpts=PTS-STARTPTS',
        '-vn', '-c:a', 'libmp3lame', '-b:a', '192k', temporary,
      ]);
      final code = await session.getReturnCode();
      final trimmed = File(temporary);
      if (ReturnCode.isSuccess(code) && await trimmed.exists() && await trimmed.length() > 512) {
        await File(path).delete();
        await trimmed.rename(path);
        await AppLogger.log(
          'Audio description mobile: Edge trailing silence trimmed '
          'duration=${duration.toStringAsFixed(3)} -> ${trimEnd.toStringAsFixed(3)}',
        );
      } else if (await trimmed.exists()) {
        await trimmed.delete();
      }
    } catch (error) {
      await AppLogger.log(
        'Audio description mobile: Edge trailing-silence cleanup skipped error=$error',
      );
    }
  }

  Future<bool> _ttsFileHasAudibleSignal(String path) async {
    _checkCancel();
    final session = await FFmpegKit.executeWithArguments(<String>[
      '-hide_banner', '-nostats', '-i', path,
      '-af', 'volumedetect', '-f', 'null', '-',
    ]);
    final logs = await session.getAllLogsAsString() ?? '';
    return AudioDescriptionFallbacks.ttsLogHasAudibleSignal(logs);
  }

  Future<void> _synthesizeSystem(FlutterTts tts, String text, File output) async {
    if (await output.exists()) await output.delete();
    final completer = Completer<void>();
    Object? ttsError;
    tts.setCompletionHandler(() {
      if (!completer.isCompleted) completer.complete();
    });
    tts.setErrorHandler((message) {
      ttsError = message;
      if (!completer.isCompleted) completer.complete();
    });
    _checkCancel();
    _activeSystemTts = tts;
    await Future.any<dynamic>([
      tts.synthesizeToFile(text, output.path, true),
      _cancelSignal.future.then<dynamic>((_) => throw const _AudioDescriptionCancelled()),
    ]);
    _checkCancel();
    final deadline = DateTime.now().add(const Duration(seconds: 90));
    var previous = -1;
    var stable = 0;
    while (DateTime.now().isBefore(deadline)) {
      _checkCancel();
      if (ttsError != null) throw StateError(ttsError.toString());
      if (await output.exists()) {
        final length = await output.length();
        if (length > 512 && length == previous) {
          stable++;
          if (stable >= 2) return;
        } else {
          stable = 0;
        }
        previous = length;
      }
      await Future<void>.delayed(const Duration(milliseconds: 250));
    }
    throw TimeoutException('SYSTEM_TTS_TIMEOUT');
  }

  Future<double> _audioDuration(String path) async {
    _checkCancel();
    final session = await FFprobeKit.getMediaInformation(path);
    _checkCancel();
    final code = await session.getReturnCode();
    final info = session.getMediaInformation();
    if (!ReturnCode.isSuccess(code) || info == null) return 0.0;
    return double.tryParse(info.getDuration() ?? '') ?? 0.0;
  }

  Future<void> _renderFinalMp3({
    required String sourcePath,
    int? audioStreamIndex,
    required String outputPath,
    required double sourceDurationSec,
    required bool hasAudio,
    required List<_Placement> placements,
    required int bitrateKbps,
    required double sourceVolume,
    void Function(double)? onProgress,
  }) async {
    final included = placements.where((p) => p.included).toList()
      ..sort((a, b) => a.originalStart.compareTo(b.originalStart));
    final extensions = included.where((p) => p.extraPause > 0).toList();

    final args = <String>['-y', '-hide_banner', '-loglevel', 'error', '-i', sourcePath];
    for (final placement in included) {
      args.addAll(<String>['-i', placement.ttsPath!]);
    }

    final sourceAudio = audioStreamIndex == null ? '0:a' : '0:$audioStreamIndex';
    final filter = StringBuffer();
    if (extensions.isEmpty) {
      if (hasAudio) {
        filter.write('[$sourceAudio]aresample=48000,aformat=channel_layouts=stereo[base0];');
      } else {
        filter.write('anullsrc=r=48000:cl=stereo,atrim=duration=${sourceDurationSec.toStringAsFixed(6)}[base0];');
      }
    } else {
      final labels = <String>[];
      var previous = 0.0;
      var part = 0;
      for (final placement in extensions) {
        final point = placement.description.slotEnd.clamp(previous, sourceDurationSec).toDouble();
        if (point > previous + 0.0001) {
          final label = 'seg$part';
          if (hasAudio) {
            filter.write('[$sourceAudio]atrim=start=${previous.toStringAsFixed(6)}:end=${point.toStringAsFixed(6)},asetpts=PTS-STARTPTS,aresample=48000,aformat=channel_layouts=stereo[$label];');
          } else {
            filter.write('anullsrc=r=48000:cl=stereo,atrim=duration=${(point - previous).toStringAsFixed(6)}[$label];');
          }
          labels.add('[$label]');
          part++;
        }
        final padLabel = 'pad$part';
        filter.write('anullsrc=r=48000:cl=stereo,atrim=duration=${placement.extraPause.toStringAsFixed(6)}[$padLabel];');
        labels.add('[$padLabel]');
        part++;
        previous = point;
      }
      if (sourceDurationSec > previous + 0.0001) {
        final label = 'seg$part';
        if (hasAudio) {
          filter.write('[$sourceAudio]atrim=start=${previous.toStringAsFixed(6)}:end=${sourceDurationSec.toStringAsFixed(6)},asetpts=PTS-STARTPTS,aresample=48000,aformat=channel_layouts=stereo[$label];');
        } else {
          filter.write('anullsrc=r=48000:cl=stereo,atrim=duration=${(sourceDurationSec - previous).toStringAsFixed(6)}[$label];');
        }
        labels.add('[$label]');
      }
      filter.write('${labels.join()}concat=n=${labels.length}:v=0:a=1[base0];');
    }

    final ttsLabels = <String>[];
    for (var i = 0; i < included.length; i++) {
      final placement = included[i];
      final priorExtras = extensions
          .where((ext) => ext.description.slotEnd <= placement.originalStart + 0.000001)
          .fold<double>(0.0, (value, ext) => value + ext.extraPause);
      placement.finalStart = placement.originalStart + priorExtras;
      placement.finalEnd = placement.finalStart + placement.ttsDuration;

      final delay = math.max(0, (placement.finalStart * 1000).round());
      final ttsLabel = 'tts$i';
      filter.write('[${i + 1}:a]aresample=48000,aformat=channel_layouts=stereo,adelay=$delay|$delay[$ttsLabel];');
      ttsLabels.add('[$ttsLabel]');
    }

    final duckIntervals = _mergeDuckingIntervals(
      included
          .where((placement) => placement.extraPause <= 0.0001)
          .map((placement) => (placement.finalStart, placement.finalEnd))
          .toList(),
    );
    await AppLogger.log(
      'Audio description mobile: building ducking envelope '
      'intervals=${duckIntervals.length}',
    );
    final duckExpressions = _buildWindowsDuckingExpressions(duckIntervals);
    await AppLogger.log(
      'Audio description mobile: ducking envelope ready '
      'intervals=${duckIntervals.length} filters=${duckExpressions.length} '
      'chars=${duckExpressions.fold<int>(0, (sum, item) => sum + item.length)}',
    );
    // The base soundtrack level is independent of narration and ducking.
    // Keep the default graph unchanged; apply gain only after source concat.
    var duckedBase = '[base0]';
    if (normalizeAudioDescriptionSourceVolume(sourceVolume) != 1.0) {
      filter.write(
        '[base0]${audioDescriptionSourceVolumeFilter(sourceVolume)}[sourcebase];',
      );
      duckedBase = '[sourcebase]';
    }
    for (var index = 0; index < duckExpressions.length; index++) {
      final expression = duckExpressions[index];
      if (expression == '1') continue;
      final outputLabel = 'duckedbase$index';
      filter.write(
        "${duckedBase}volume='$expression':eval=frame[$outputLabel];",
      );
      duckedBase = '[$outputLabel]';
    }
    filter.write('$duckedBase${ttsLabels.join()}${audioDescriptionMixFilter(ttsLabels.length + 1)}[outa]');
    await AppLogger.log('Audio description mobile: final mix '
        'voices=${ttsLabels.length} normalize=false duckingDb=-12 '
        'attackMs=280 preDuckMs=180 releaseMs=600 curve=cosine limiter=0.97');

    args.addAll(<String>[
      '-filter_complex', filter.toString(),
      '-map', '[outa]', '-vn',
      ...audioDescriptionMp3EncodingArguments(bitrateKbps),
      '-id3v2_version', '3', outputPath,
    ]);
    final outputDuration = sourceDurationSec +
        extensions.fold<double>(0, (sum, item) => sum + item.extraPause);
    await _runFfmpeg(
      args,
      'final mix',
      durationSec: outputDuration,
      onProgress: onProgress,
    );
  }


  Future<String> _muxAudioDescriptionIntoVideo({
    required String sourcePath,
    required String audioPath,
    required String outputBasePath,
    required double durationSec,
  }) async {
    final mp4Path = '$outputBasePath.mp4';
    try {
      await _runFfmpeg(
        <String>[
          '-y',
          '-hide_banner',
          '-loglevel',
          'error',
          '-i',
          sourcePath,
          '-i',
          audioPath,
          '-map',
          '0:v:0',
          '-map',
          '1:a:0',
          '-c:v',
          'copy',
          '-c:a',
          'aac',
          '-b:a',
          '192k',
          '-map_metadata',
          '0',
          '-movflags',
          '+faststart',
          '-shortest',
          mp4Path,
        ],
        'audio-described video mp4',
        durationSec: durationSec,
      );
      final output = File(mp4Path);
      if (await output.exists() && await output.length() > 1024) {
        return mp4Path;
      }
    } catch (error) {
      // Windows parity: retry as MKV only for MP4 container/packet
      // compatibility failures. Cancellation, permissions, disk-full and
      // unrelated processing errors must be surfaced instead of hidden by a
      // second export attempt.
      if (!_mp4MuxErrorAllowsMkvFallback(error)) rethrow;
      await AppLogger.log(
        'Audio description mobile: MP4 mux failed with a container/packet '
        'compatibility error; trying MKV without re-encoding the video. '
        'error=$error',
      );
      try {
        final file = File(mp4Path);
        if (await file.exists()) await file.delete();
      } catch (_) {}
    }

    final mkvPath = '$outputBasePath.mkv';
    await _runFfmpeg(
      <String>[
        '-y',
        '-hide_banner',
        '-loglevel',
        'error',
        '-i',
        sourcePath,
        '-i',
        audioPath,
        '-map',
        '0:v:0',
        '-map',
        '1:a:0',
        '-c:v',
        'copy',
        '-c:a',
        'copy',
        '-map_metadata',
        '0',
        '-shortest',
        mkvPath,
      ],
      'audio-described video mkv fallback',
      durationSec: durationSec,
    );
    final output = File(mkvPath);
    if (!await output.exists() || await output.length() <= 1024) {
      throw StateError('AUDIO_DESCRIPTION_VIDEO_OUTPUT_INVALID');
    }
    return mkvPath;
  }

  bool _mp4MuxErrorAllowsMkvFallback(Object error) {
    final lower = error.toString().toLowerCase();
    if (lower.contains('saving canceled') ||
        lower.contains('cancelled') ||
        lower.contains('canceled') ||
        lower.contains('no space left') ||
        lower.contains('permission denied') ||
        lower.contains('access is denied')) {
      return false;
    }
    return lower.contains('failed to write header') ||
        lower.contains('av_interleaved_write_frame');
  }

  List<(double, double)> _mergeDuckingIntervals(
    List<(double, double)> intervals,
  ) {
    if (intervals.isEmpty) return const <(double, double)>[];
    final sorted = intervals
        .where((item) => item.$2 > item.$1)
        .toList()
      ..sort((a, b) => a.$1.compareTo(b.$1));
    if (sorted.isEmpty) return const <(double, double)>[];

    final mergeGap = _duckAttackSec + _duckPreDuckSec + _duckReleaseSec;
    final merged = <(double, double)>[];
    var currentStart = sorted.first.$1;
    var currentEnd = sorted.first.$2;
    for (final item in sorted.skip(1)) {
      if (item.$1 <= currentEnd + mergeGap) {
        currentEnd = math.max(currentEnd, item.$2);
      } else {
        merged.add((currentStart, currentEnd));
        currentStart = item.$1;
        currentEnd = item.$2;
      }
    }
    merged.add((currentStart, currentEnd));
    return merged;
  }

  List<String> _buildWindowsDuckingExpressions(
    List<(double, double)> intervals,
  ) {
    if (intervals.isEmpty) return const <String>['1'];
    final expressions = <String>[];
    for (var start = 0;
        start < intervals.length;
        start += _maxDuckingIntervalsPerFilter) {
      final end = math.min(
        intervals.length,
        start + _maxDuckingIntervalsPerFilter,
      );
      expressions.add(
        _buildWindowsDuckingExpression(intervals.sublist(start, end)),
      );
    }
    return expressions;
  }

  String _buildWindowsDuckingExpression(List<(double, double)> intervals) {
    if (intervals.isEmpty) return '1';

    // Keep the Windows sample envelope but express each interval as a delta
    // from unity instead of recursively nesting if() expressions. The old
    // implementation duplicated the already-built expression twice per
    // interval, so its size grew exponentially and iOS could terminate the
    // process before FFmpeg started on films with many narrations.
    //
    // FFmpeg's expression evaluator also has practical complexity limits for
    // one very large expression. Intervals are already sorted and merged so
    // their attack/release windows cannot overlap; splitting them into small
    // independent volume filters is therefore mathematically equivalent. Each
    // filter is 1.0 outside its own intervals, and chaining the filters keeps
    // the exact -12 dB / 280 ms / 180 ms / 600 ms Windows envelope.
    final expression = StringBuffer('1');
    for (final interval in intervals) {
      final start = interval.$1;
      final end = interval.$2;
      final fullDuckStart = math.max(0.0, start - _duckPreDuckSec);
      final attackStart = math.max(0.0, fullDuckStart - _duckAttackSec);
      final releaseEnd = end + _duckReleaseSec;
      final attackPosition =
          '(t-${attackStart.toStringAsFixed(6)})/${_duckAttackSec.toStringAsFixed(3)}';
      final releasePosition =
          '(t-${end.toStringAsFixed(6)})/${_duckReleaseSec.toStringAsFixed(3)}';

      expression
        ..write('+gte(t,${attackStart.toStringAsFixed(6)})')
        ..write('*lt(t,${fullDuckStart.toStringAsFixed(6)})')
        ..write('*(($_duckVolume-1)')
        ..write('*(0.5-0.5*cos(PI*$attackPosition)))')
        ..write('+gte(t,${fullDuckStart.toStringAsFixed(6)})')
        ..write('*lte(t,${end.toStringAsFixed(6)})')
        ..write('*($_duckVolume-1)')
        ..write('+gt(t,${end.toStringAsFixed(6)})')
        ..write('*lte(t,${releaseEnd.toStringAsFixed(6)})')
        ..write('*(($_duckVolume-1)')
        ..write('*(0.5+0.5*cos(PI*$releasePosition)))');
    }
    return expression.toString();
  }

  Future<void> _writeProject({
    required String projectPath,
    required String sourcePath,
    required String outputMp3Path,
    required bool outputIsVideo,
    required AiAudioDescriptionSettings settings,
    required String effectiveGeminiModel,
    required PyannoteMobileResult pyannote,
    required List<PyannoteInterval> effectiveProtectedIntervals,
    required List<Map<String, Object?>> glossary,
    required List<_Placement> placements,
  }) async {
    final now = DateTime.now().toUtc().toIso8601String();
    final appSettings = AppSettingsService();
    final speed = await appSettings.loadTtsSpeed();
    final pitch = settings.ttsPitch ?? await appSettings.loadTtsPitch();
    final inserted = placements.where((item) => item.included).toList()
      ..sort((a, b) => a.originalStart.compareTo(b.originalStart));
    final descriptions = <AudioDescriptionProjectItem>[];
    for (var index = 0; index < inserted.length; index++) {
      final placement = inserted[index];
      final item = placement.description;
      descriptions.add(AudioDescriptionProjectItem(
        ttsSpeedOverride: placement.ttsSpeedOverride,
        id: index,
        text: item.text,
        originalText: item.text,
        renderedText: item.text,
        modified: false,
        geminiStartSec: item.requestedStart,
        visualEvidenceTimeSec: item.evidenceTime,
        sourceStartSec: placement.originalStart,
        outputStartSec: placement.finalStart,
        outputEndSec: placement.finalEnd,
        ttsDurationSec: placement.ttsDuration,
        extendedPause: placement.extraPause > 0.0001,
        extendedPauseDurationSec: placement.extraPause,
        duckStartSec: placement.extraPause > 0.0001
            ? null
            : math.max(
                0.0,
                placement.finalStart - _duckAttackSec - _duckPreDuckSec,
              ),
        duckEndSec: placement.extraPause > 0.0001
            ? null
            : placement.finalEnd + _duckReleaseSec,
      ));
    }
    final excluded = <Map<String, Object?>>[];
    var excludedId = descriptions.length;
    for (final placement in placements.where((item) => !item.included)) {
      excluded.add(<String, Object?>{
        'id': excludedId++,
        'text': placement.description.text,
        'gemini_start_sec': placement.description.requestedStart,
        'tts_duration_sec': placement.ttsDuration,
        'reason': placement.reason ?? 'excluded',
      });
    }
    final intervals = effectiveProtectedIntervals
        .map((item) => AudioDescriptionProjectInterval(
              startSec: item.start,
              endSec: item.end,
            ))
        .toList();
    final language = settings.languageCode == 'pt_BR'
        ? 'pt_BR'
        : settings.languageCode == 'zh_CN'
            ? 'zh_CN'
            : settings.languageCode;
    final voice = settings.ttsEngine != 'system'
        ? settings.edgeVoice
        : (settings.systemVoice ?? '');
    final project = AudioDescriptionEditableProject(
      projectPath: projectPath,
      createdAtUtc: now,
      updatedAtUtc: now,
      sourcePath: sourcePath,
      outputMp3Path: outputMp3Path,
      outputIsVideo: outputIsVideo,
      audioStreamIndex: settings.audioStreamIndex,
      sourceDurationSec: pyannote.durationSec,
      outputDurationSec: pyannote.durationSec + inserted.fold<double>(
        0.0,
        (value, placement) => value + placement.extraPause,
      ),
      languageCode: language,
      verbosity: settings.verbosity,
      customInstructions: settings.customInstructions,
      allowExtendedPauses: settings.allowExtendedPauses,
      allowNonverbalVocals: settings.allowNonverbalVocals,
      allowDialogueOverlap: settings.allowDialogueOverlap,
      recognizeCharacters: settings.recognizeCharacters,
      recognizeScreenText: settings.recognizeScreenText,
      geminiModel:
          settings.provider == 'gemini' ? effectiveGeminiModel : 'server-managed',
      ttsEngine: settings.ttsEngine,
      ttsVoice: voice,
      edgeLanguage: settings.edgeLanguage,
      systemLanguage: settings.systemLanguage,
      systemVoice: settings.systemVoice,
      ttsSpeed: speed,
      ttsPitch: pitch,
      bitrateKbps: settings.bitrateKbps,
      sourceVolume: settings.sourceVolume,
      duckingDb: -12.0,
      fadeMs: 280,
      protectedIntervals: intervals,
      descriptions: descriptions,
      excludedDescriptions: excluded,
      characterGlossary: glossary,
    );
    final payload = project.toJson();
    payload['character_glossary'] = glossary;
    payload['provider'] = settings.provider;
    payload['keep_character_catalog'] =
        settings.recognizeCharacters && settings.keepCharacterCatalog;
    payload['character_catalog_name'] = settings.characterCatalogName;
    payload['pyannote'] = <String, Object?>{
      'model_sha256': pyannote.modelSha256,
      'runtime_version': pyannote.runtimeVersion,
      'window_sec': PyannoteMobileService.windowSec,
      'step_sec': PyannoteMobileService.stepSec,
      'batch_size': PyannoteMobileService.batchSize,
      'padding_sec': PyannoteMobileService.defaultPaddingSec,
    };
    await File(projectPath).writeAsString(
      const JsonEncoder.withIndent('  ').convert(payload),
      flush: true,
    );
  }

  Future<AudioDescriptionEditableProject> loadEditableProject(String projectPath) async {
    final file = File(projectPath);
    if (!await file.exists()) {
      throw FileSystemException('Audio description project not found', projectPath);
    }
    final decoded = jsonDecode(await file.readAsString());
    if (decoded is! Map) {
      throw const FormatException('AUDIO_DESCRIPTION_PROJECT_INVALID_JSON');
    }
    final map = Map<String, Object?>.from(decoded);
    final isWindows = map['format'] == 'sonarpad-audio-description-project';
    final isLegacyMobile = map['schema'] == 'sonarpad-audio-description-project';
    if (!isWindows && !isLegacyMobile) {
      throw const FormatException('AUDIO_DESCRIPTION_PROJECT_UNSUPPORTED');
    }
    final version = (map[isWindows ? 'version' : 'schema_version'] as num?)?.toInt() ?? 0;
    if (version != 1) {
      throw const FormatException('AUDIO_DESCRIPTION_PROJECT_UNSUPPORTED_VERSION');
    }

    double number(Object? value, [double fallback = 0]) =>
        value is num ? value.toDouble() : double.tryParse('$value') ?? fallback;
    bool boolean(Object? value, [bool fallback = false]) =>
        value is bool ? value : fallback;
    String string(Object? value, [String fallback = '']) {
      final result = value?.toString() ?? '';
      return result.isEmpty ? fallback : result;
    }

    List<AudioDescriptionProjectInterval> parseIntervals(Object? raw) {
      if (raw is! List) return const <AudioDescriptionProjectInterval>[];
      final result = <AudioDescriptionProjectInterval>[];
      for (final item in raw) {
        if (item is List && item.length >= 2) {
          final start = number(item[0], double.nan);
          final end = number(item[1], double.nan);
          if (start.isFinite && end.isFinite && end > start) {
            result.add(AudioDescriptionProjectInterval(startSec: start, endSec: end));
          }
        } else if (item is Map) {
          final start = number(item['start_sec'], double.nan);
          final end = number(item['end_sec'], double.nan);
          if (start.isFinite && end.isFinite && end > start) {
            result.add(AudioDescriptionProjectInterval(startSec: start, endSec: end));
          }
        }
      }
      result.sort((a, b) => a.startSec.compareTo(b.startSec));
      return result;
    }

    final rawDescriptions = map['descriptions'];
    final descriptions = <AudioDescriptionProjectItem>[];
    if (rawDescriptions is List) {
      for (var index = 0; index < rawDescriptions.length; index++) {
        final raw = rawDescriptions[index];
        if (raw is! Map) continue;
        final item = Map<String, Object?>.from(raw);
        final text = string(item[isWindows ? 'text' : 'description_text']).trim();
        if (text.isEmpty) continue;
        final sourceStart = number(
          item[isWindows ? 'source_start_sec' : 'original_start_sec'],
          number(item['slot_start_sec']),
        );
        final ttsDuration = number(item['tts_duration_sec']);
        final outputStart = number(item['output_start_sec'], sourceStart);
        final outputEnd = number(item['output_end_sec'], outputStart + ttsDuration);
        final extendedAmount = number(
          item[isWindows ? 'extended_pause_duration_sec' : 'extended_pause_sec'],
        );
        final extended = isWindows
            ? boolean(item['extended_pause'])
            : extendedAmount > 0.0001;
        descriptions.add(AudioDescriptionProjectItem(
          ttsSpeedOverride: (item['mobile_tts_speed_override'] as num?)?.toDouble() ??
              ((item['tts_rate_override'] as num?) == null ? null :
                  1.0 + (item['tts_rate_override'] as num).toDouble() / 100.0),
          id: (item['id'] as num?)?.toInt() ?? index,
          text: text,
          originalText: string(item['original_text'], text),
          renderedText: string(item['rendered_text'], text),
          modified: boolean(item['modified'], false),
          geminiStartSec: number(
            item['gemini_start_sec'],
            number(item['evidence_time_sec'], sourceStart),
          ),
          visualEvidenceTimeSec: item['visual_evidence_time_sec'] == null &&
                  item['evidence_time_sec'] == null
              ? null
              : number(item['visual_evidence_time_sec'] ?? item['evidence_time_sec']),
          sourceStartSec: sourceStart,
          outputStartSec: outputStart,
          outputEndSec: outputEnd,
          ttsDurationSec: ttsDuration > 0 ? ttsDuration : math.max(0.001, outputEnd - outputStart),
          extendedPause: extended,
          extendedPauseDurationSec: extendedAmount,
          duckStartSec: item['duck_start_sec'] == null ? null : number(item['duck_start_sec']),
          duckEndSec: item['duck_end_sec'] == null ? null : number(item['duck_end_sec']),
        ));
      }
    }
    if (descriptions.isEmpty) {
      throw const FormatException('AUDIO_DESCRIPTION_PROJECT_NO_DESCRIPTIONS');
    }
    descriptions.sort((a, b) => a.sourceStartSec.compareTo(b.sourceStartSec));

    final rawExcluded = map['excluded_descriptions'];
    final excluded = <Map<String, Object?>>[];
    if (rawExcluded is List) {
      for (final item in rawExcluded) {
        if (item is Map) excluded.add(Map<String, Object?>.from(item));
      }
    }

    final pyannote = map['pyannote'];
    final protected = parseIntervals(
      isWindows
          ? map['protected_intervals']
          : (pyannote is Map ? pyannote['protected_intervals'] : null),
    );
    var sourceDuration = number(map['source_duration_sec']);
    if (sourceDuration <= 0) {
      for (final interval in protected) {
        sourceDuration = math.max(sourceDuration, interval.endSec);
      }
      for (final item in descriptions) {
        sourceDuration = math.max(sourceDuration, item.sourceStartSec + item.ttsDurationSec);
      }
    }
    var outputDuration = number(map['output_duration_sec']);
    if (outputDuration <= 0) {
      outputDuration = sourceDuration + descriptions
          .where((item) => item.extendedPause)
          .fold<double>(0, (value, item) => value + item.extendedPauseDurationSec);
    }

    final projectDirectory = p.dirname(projectPath);
    final legacySourceName = string(map['source_file']);
    var sourcePath = string(map['source_path'], legacySourceName);
    if (sourcePath.isNotEmpty && !p.isAbsolute(sourcePath)) {
      final candidate = p.join(projectDirectory, sourcePath);
      if (await File(candidate).exists()) sourcePath = candidate;
    }
    var outputPath = string(map['output_mp3_path']);
    if (outputPath.isEmpty) {
      final base = p.basename(projectPath).replaceFirst(RegExp(r'\.sonarpad-ad\.json$', caseSensitive: false), '');
      outputPath = p.join(projectDirectory, '$base.mp3');
    }

    final rawLanguage = string(map['language_code'], string(map['language'], 'it'));
    final language = switch (rawLanguage.replaceAll('-', '_').toLowerCase()) {
      'pt_br' => 'pt_BR',
      'zh' || 'zh_cn' => 'zh_CN',
      'tr' || 'tr_tr' => 'tr',
      _ => rawLanguage.replaceAll('-', '_'),
    };
    final mobileEngine = string(map['mobile_tts_engine']);
    final windowsEngine = string(map['tts_engine'], 'edge');
    final engine = mobileEngine.isNotEmpty ? mobileEngine : windowsEngine;
    final mobileVoice = string(map['mobile_tts_voice']);
    final windowsVoice = string(map['tts_voice']);
    final ttsVoice = mobileVoice.isNotEmpty ? mobileVoice : engine == 'libra' && LibraModel.voices.contains(windowsVoice) ? 'libra:$windowsVoice' : windowsVoice;
    final defaultLocale = _defaultLocaleForProjectLanguage(language);

    return AudioDescriptionEditableProject(
      projectPath: projectPath,
      createdAtUtc: string(
        map['created_at_utc'],
        string(map['created_at'], DateTime.now().toUtc().toIso8601String()),
      ),
      updatedAtUtc: string(
        map['updated_at_utc'],
        DateTime.now().toUtc().toIso8601String(),
      ),
      sourcePath: sourcePath,
      outputMp3Path: outputPath,
      outputIsVideo: boolean(map['output_is_video'], false),
      audioStreamIndex: (map['audio_stream_index'] as num?)?.toInt(),
      sourceDurationSec: sourceDuration,
      outputDurationSec: outputDuration,
      languageCode: language,
      verbosity: string(map['verbosity'], 'detailed'),
      customInstructions: string(map['custom_instructions'], ''),
      allowExtendedPauses: boolean(map['allow_extended_pauses'], true),
      allowNonverbalVocals: boolean(map['allow_nonverbal_vocals'], false),
      allowDialogueOverlap: map['allow_dialogue_overlap'] == true,
      recognizeCharacters: boolean(map['recognize_characters'], true),
      recognizeScreenText: boolean(map['recognize_screen_text'], true),
      geminiModel: string(map['gemini_model'], 'gemini-3.5-flash-lite'),
      ttsEngine: engine,
      ttsVoice: ttsVoice,
      edgeLanguage: string(map['mobile_edge_language'], defaultLocale),
      systemLanguage: string(map['mobile_system_language'], defaultLocale),
      systemVoice: map['mobile_system_voice']?.toString(),
      ttsSpeed: number(map['mobile_tts_speed'], 1.0),
      ttsPitch: number(map['mobile_tts_pitch'], 1.0),
      bitrateKbps: normalizeAudioDescriptionBitrate(map['bitrate_kbps']),
      sourceVolume: normalizeAudioDescriptionSourceVolume(map['source_volume']),
      duckingDb: number(map['ducking_db'], -12.0),
      fadeMs: (map['fade_ms'] as num?)?.toInt() ?? 150,
      protectedIntervals: protected,
      descriptions: descriptions,
      excludedDescriptions: excluded,
      characterGlossary: [
        for (final item in (map['character_glossary'] as List? ?? const []))
          if (item is Map) Map<String, Object?>.from(item),
      ],
    );
  }

  String _defaultLocaleForProjectLanguage(String languageCode) {
    final code = languageCode.replaceAll('_', '-').toLowerCase();
    if (code == 'pt-br') return 'pt-BR';
    if (code.startsWith('en')) return 'en-US';
    if (code.startsWith('de')) return 'de-DE';
    if (code.startsWith('nl')) return 'nl-NL';
    if (code.startsWith('es')) return 'es-ES';
    if (code.startsWith('fr')) return 'fr-FR';
    if (code.startsWith('pt')) return 'pt-PT';
    if (code.startsWith('pl')) return 'pl-PL';
    if (code.startsWith('cs')) return 'cs-CZ';
    if (code.startsWith('uk')) return 'uk-UA';
    if (code.startsWith('ro')) return 'ro-RO';
    if (code.startsWith('tr')) return 'tr-TR';
    if (code.startsWith('zh')) return 'zh-CN';
    return 'it-IT';
  }

  Future<void> saveEditableProject(AudioDescriptionEditableProject project) async {
    final file = File(project.projectPath);
    await file.parent.create(recursive: true);
    final temporary = File('${file.path}.tmp');
    await temporary.writeAsString(
      const JsonEncoder.withIndent('  ').convert(project.toJson()),
      flush: true,
    );
    if (await file.exists()) await file.delete();
    await temporary.rename(file.path);
  }

  double? audioDescriptionProjectAvailableDuration(
    AudioDescriptionEditableProject project,
    int index,
  ) {
    final current = project.descriptions[index];
    if (current.extendedPause) return null;
    final intervals = List<AudioDescriptionProjectInterval>.of(project.effectiveProtectedIntervals)
      ..sort((a, b) => a.startSec.compareTo(b.startSec));
    final free = <AudioDescriptionProjectInterval>[];
    var cursor = 0.0;
    for (final interval in intervals) {
      final start = interval.startSec.clamp(0.0, project.sourceDurationSec).toDouble();
      final end = interval.endSec.clamp(0.0, project.sourceDurationSec).toDouble();
      if (start > cursor + 0.0001) {
        free.add(AudioDescriptionProjectInterval(startSec: cursor, endSec: start));
      }
      if (end > cursor) cursor = end;
    }
    if (project.sourceDurationSec > cursor + 0.0001) {
      free.add(AudioDescriptionProjectInterval(startSec: cursor, endSec: project.sourceDurationSec));
    }
    final start = current.sourceStartSec;
    AudioDescriptionProjectInterval? gap;
    for (final candidate in free) {
      if (start + 0.001 >= candidate.startSec && start <= candidate.endSec + 0.001) {
        gap = candidate;
        break;
      }
    }
    if (gap == null) return 0.0;
    double end = gap.endSec;
    for (var i = 0; i < project.descriptions.length; i++) {
      if (i == index) continue;
      final other = project.descriptions[i].sourceStartSec;
      if (other > start + 0.001) end = math.min(end, other);
    }
    return math.max(0.0, end - start);
  }

  /// Renders a short soundtrack sample with the exact export voice and mixer.
  ///
  /// Use a dedicated service instance and await [cancelPreview] before
  /// replacing a sample. Null speed/pitch use the global creation settings.
  /// [preferredSourceTimeSec] is the desired start of the source excerpt;
  /// otherwise a point about one third into the film is used. A complete
  /// excerpt and voice are cached independently of volume and MP3 bitrate.
  Future<AudioDescriptionMixPreview> previewMix({
    required String sourcePath,
    required AiAudioDescriptionSettings settings,
    required String text,
    double? ttsSpeed,
    double? ttsPitch,
    double? preferredSourceTimeSec,
  }) async {
    if (_mixPreviewCompletion != null) {
      throw StateError('AUDIO_DESCRIPTION_MIX_PREVIEW_BUSY');
    }
    final completion = Completer<void>();
    _mixPreviewCompletion = completion;
    _mixPreviewTtsStop = null;
    _resetCancellation();
    File? rendered;
    try {
      final normalized = text.trim();
      if (normalized.isEmpty) {
        throw StateError('AUDIO_DESCRIPTION_PROJECT_EMPTY_TEXT');
      }
      if (settings.ttsEngine != 'edge' && settings.ttsEngine != 'system' && settings.ttsEngine != 'gemini' && settings.ttsEngine != 'libra') {
        throw StateError('AUDIO_DESCRIPTION_PROJECT_UNSUPPORTED_TTS_ENGINE');
      }
      final source = File(sourcePath.trim());
      final stat = await source.stat();
      _checkCancel();
      if (sourcePath.trim().isEmpty || stat.type != FileSystemEntityType.file) {
        throw StateError('AUDIO_DESCRIPTION_PROJECT_SOURCE_REQUIRED');
      }
      final appSettings = AppSettingsService();
      final speed = ttsSpeed ?? await appSettings.loadTtsSpeed();
      final pitch = ttsPitch ?? settings.ttsPitch ?? await appSettings.loadTtsPitch();
      final dictionary = VoiceDictionaryService();
      final entries = await dictionary.loadEntries();
      final spoken = AudioDescriptionFallbacks.normalizePronunciationText(
        dictionary.applyToText(normalized, entries),
      );
      final preferredStart =
          preferredSourceTimeSec != null && preferredSourceTimeSec.isFinite
          ? math.max(0.0, preferredSourceTimeSec)
          : null;
      final key = jsonEncode(<Object?>[
        source.absolute.path,
        stat.size,
        stat.modified.microsecondsSinceEpoch,
        spoken,
        settings.ttsEngine,
        if (settings.ttsEngine == 'gemini') await appSettings.loadGeminiTtsLanguage(),
        settings.edgeLanguage,
        settings.edgeVoice,
        settings.systemLanguage,
        settings.systemVoice,
        speed,
        pitch,
        preferredStart,
        settings.audioStreamIndex,
      ]);
      var cache = _mixPreviewCache;
      if (cache != null &&
          (cache.key != key ||
              !await File(cache.sourcePath).exists() ||
              !await File(cache.narrationPath).exists())) {
        _mixPreviewCache = null;
        if (await cache.directory.exists()) {
          await cache.directory.delete(recursive: true);
        }
        cache = null;
      }
      _checkCancel();
      if (cache == null) {
        cache = await _prepareMixPreviewCache(
          key: key,
          sourcePath: source.path,
          settings: settings,
          spokenText: spoken,
          speed: speed,
          pitch: pitch,
          preferredSourceTimeSec: preferredStart,
        );
        _mixPreviewCache = cache;
      }
      _checkCancel();
      rendered = File(p.join(cache.directory.path, 'mix_preview.mp3'));
      final description = _GeneratedDescription(
        slotId: 'MIX_PREVIEW',
        slotStart: cache.narrationStartSec,
        slotEnd: cache.narrationStartSec + cache.narrationDurationSec,
        requestedStart: cache.narrationStartSec,
        requestedEnd: cache.narrationStartSec + cache.narrationDurationSec,
        evidenceTime: null,
        text: normalized,
        mandatory: false,
      );
      await _renderFinalMp3(
        sourcePath: cache.sourcePath,
        outputPath: rendered.path,
        sourceDurationSec: cache.durationSec,
        hasAudio: cache.hasAudio,
        placements: <_Placement>[
          _Placement.included(
            description: description,
            ttsPath: cache.narrationPath,
            ttsDuration: cache.narrationDurationSec,
            originalStart: cache.narrationStartSec,
            extraPause: 0.0,
          ),
        ],
        bitrateKbps: settings.bitrateKbps,
        sourceVolume: settings.sourceVolume,
      );
      _checkCancel();
      if (!await rendered.exists() || await rendered.length() <= 0) {
        throw StateError('AUDIO_DESCRIPTION_PROJECT_EXPORT_INVALID');
      }
      return AudioDescriptionMixPreview(
        path: rendered.path,
        durationSec: cache.durationSec,
        sourceStartSec: cache.sourceStartSec,
        narrationStartSec: cache.narrationStartSec,
        narrationDurationSec: cache.narrationDurationSec,
      );
    } catch (_) {
      if (rendered != null && await rendered.exists()) {
        await rendered.delete();
      }
      rethrow;
    } finally {
      try {
        await _mixPreviewTtsStop;
      } finally {
        _activeEdgeTts.clear();
        _activeSystemTts = null;
        _mixPreviewTtsStop = null;
        _mixPreviewCompletion = null;
        completion.complete();
      }
    }
  }

  /// Previews the editor's candidate project, including a not-yet-saved voice.
  Future<AudioDescriptionMixPreview> previewProjectMix({
    required AudioDescriptionEditableProject project,
    required String text,
    String? sourcePathOverride,
  }) {
    final cues =
        project.descriptions
            .where(
              (item) =>
                  item.sourceStartSec.isFinite && item.sourceStartSec > 2.0,
            )
            .toList()
          ..sort(
            (a, b) => (a.sourceStartSec - project.sourceDurationSec / 3)
                .abs()
                .compareTo(
                  (b.sourceStartSec - project.sourceDurationSec / 3).abs(),
                ),
          );
    return previewMix(
      sourcePath: (sourcePathOverride?.trim().isNotEmpty ?? false)
          ? sourcePathOverride!.trim()
          : project.sourcePath,
      settings: _projectTtsSettings(project),
      text: text,
      ttsSpeed: project.ttsSpeed,
      ttsPitch: project.ttsPitch,
      preferredSourceTimeSec: cues.isEmpty
          ? null
          : math.max(0.0, cues.first.sourceStartSec - 2.0),
    );
  }

  Future<_AudioDescriptionMixPreviewCache> _prepareMixPreviewCache({
    required String key,
    required String sourcePath,
    required AiAudioDescriptionSettings settings,
    required String spokenText,
    required double speed,
    required double pitch,
    required double? preferredSourceTimeSec,
  }) async {
    final probe = await _probe(sourcePath, audioStreamIndex: settings.audioStreamIndex);
    final root = await AppCacheService.directory(
      'audio_description_mix_preview',
    );
    final dir = Directory(p.join(root.path, const Uuid().v4()));
    await dir.create(recursive: true);
    FlutterTts? flutterTts;
    var prepared = false;
    try {
      _checkCancel();
      flutterTts = FlutterTts();
      if (settings.ttsEngine == 'system') {
        await flutterTts.awaitSpeakCompletion(true);
        await flutterTts.setSpeechRate(speed * 0.5);
        await flutterTts.setPitch(pitch);
        await flutterTts.setVolume(1.0);
        if (settings.systemVoice != null &&
            settings.systemVoice!.trim().isNotEmpty) {
          await flutterTts.setVoice(<String, String>{
            'name': settings.systemVoice!,
            'locale': settings.systemLanguage,
          });
        } else {
          await flutterTts.setLanguage(settings.systemLanguage);
        }
      }
      final extension = (settings.ttsEngine == 'libra' || settings.ttsEngine == 'gemini') ? 'wav' : settings.ttsEngine == 'system' && Platform.isIOS
          ? 'caf'
          : settings.ttsEngine == 'system'
          ? 'wav'
          : 'mp3';
      final voice = File(p.join(dir.path, 'narration.$extension'));
      // This is the export's complete synthesis/finalization path, including
      // pronunciation rules, Edge tail trimming and audible-output validation.
      await _synthesizeTtsWithFallback(
        settings: settings,
        flutterTts: flutterTts,
        text: spokenText,
        target: voice,
        speed: speed,
        pitch: pitch,
      );
      final narrationDuration = await _audioDuration(voice.path);
      if (narrationDuration <= 0) throw StateError('TTS_DURATION_INVALID');
      const narrationStart = 2.0;
      // Preserve the full phrase and both sides of the actual attack/release.
      // Very short or silent films use trailing silence, never clipped speech.
      final duration = math.max(10.0, narrationDuration + narrationStart + 2.0);
      final sourceStart = (preferredSourceTimeSec ?? probe.durationSec / 3)
          .clamp(0.0, math.max(0.0, probe.durationSec - duration))
          .toDouble();
      final excerpt = File(p.join(dir.path, 'source.wav'));
      final extraction = <String>['-y', '-hide_banner', '-loglevel', 'error'];
      if (probe.hasAudio) {
        extraction.addAll(<String>[
          '-ss',
          sourceStart.toStringAsFixed(6),
          '-i',
          sourcePath,
          '-map',
          settings.audioStreamIndex == null ? '0:a:0' : '0:${settings.audioStreamIndex}',
          '-vn',
          if (probe.durationSec - sourceStart < duration) ...<String>[
            '-af',
            'apad=whole_dur=${duration.toStringAsFixed(6)}',
          ],
        ]);
      } else {
        extraction.addAll(<String>[
          '-f',
          'lavfi',
          '-i',
          'anullsrc=r=48000:cl=stereo',
        ]);
      }
      extraction.addAll(<String>[
        '-t',
        duration.toStringAsFixed(6),
        '-map_metadata',
        '-1',
        '-c:a',
        'pcm_f32le',
        '-f',
        'wav',
        excerpt.path,
      ]);
      await _runFfmpeg(extraction, 'mix preview source', durationSec: duration);
      _checkCancel();
      if (!await excerpt.exists() || await excerpt.length() <= 0) {
        throw StateError('AUDIO_DESCRIPTION_PROJECT_EXPORT_INVALID');
      }
      prepared = true;
      return _AudioDescriptionMixPreviewCache(
        key: key,
        directory: dir,
        sourcePath: excerpt.path,
        narrationPath: voice.path,
        durationSec: duration,
        sourceStartSec: sourceStart,
        narrationStartSec: narrationStart,
        narrationDurationSec: narrationDuration,
        hasAudio: probe.hasAudio,
      );
    } finally {
      if (settings.ttsEngine == 'system' && flutterTts != null) {
        try {
          await flutterTts.stop();
        } catch (error) {
          await AppLogger.log(
            'Audio description mobile: preview TTS cleanup failed $error',
          );
        }
      }
      _activeSystemTts = null;
      _activeEdgeTts.clear();
      if (!prepared && await dir.exists()) await dir.delete(recursive: true);
    }
  }

  AiAudioDescriptionSettings _projectTtsSettings(
    AudioDescriptionEditableProject project,
  ) =>
      AiAudioDescriptionSettings(
        provider: 'gemini',
        geminiApiKey: '',
        sonarpadCode: '',
        geminiModel: project.geminiModel,
        audioStreamIndex: project.audioStreamIndex,
        languageCode: project.languageCode,
        verbosity: project.verbosity,
        customInstructions: project.customInstructions,
        allowExtendedPauses: project.allowExtendedPauses,
        allowNonverbalVocals: project.allowNonverbalVocals,
        allowDialogueOverlap: project.allowDialogueOverlap,
        recognizeCharacters: project.recognizeCharacters,
        recognizeScreenText: project.recognizeScreenText,
        keepCharacterCatalog: false,
        characterCatalogName: null,
        saveProject: true,
        createVideoOutput: false,
        bitrateKbps: project.bitrateKbps,
        sourceVolume: project.sourceVolume,
        ttsEngine: project.ttsEngine,
        edgeLanguage: project.edgeLanguage,
        edgeVoice: project.ttsVoice,
        systemLanguage: project.systemLanguage,
        systemVoice: project.systemVoice,
        ttsPitch: project.ttsPitch,
      );

  Future<AudioDescriptionProjectPreview> previewProjectDescription({
    required AudioDescriptionEditableProject project,
    required int index,
    required String text,
    bool resetCancellation = true,
  }) async {
    if (resetCancellation) _resetCancellation();
    final normalized = text.trim();
    if (normalized.isEmpty) throw StateError('AUDIO_DESCRIPTION_PROJECT_EMPTY_TEXT');
    if (index < 0 || index >= project.descriptions.length) {
      throw RangeError.index(index, project.descriptions);
    }
    if (project.ttsEngine != 'edge' && project.ttsEngine != 'system' && project.ttsEngine != 'gemini' && project.ttsEngine != 'libra') {
      throw StateError('AUDIO_DESCRIPTION_PROJECT_UNSUPPORTED_TTS_ENGINE');
    }
    final dir = Directory(p.join(
      (await getTemporaryDirectory()).path,
      'sonarpad_ad_project_preview',
    ));
    await dir.create(recursive: true);
    final extension = (project.ttsEngine == 'libra' || project.ttsEngine == 'gemini') ? 'wav' : project.ttsEngine == 'system' && Platform.isIOS
        ? 'caf'
        : project.ttsEngine == 'system'
            ? 'wav'
            : 'mp3';
    final target = File(p.join(dir.path, 'preview_$index.$extension'));
    final flutterTts = FlutterTts();
    try {
      if (project.ttsEngine == 'system') {
        await flutterTts.awaitSpeakCompletion(true);
        await flutterTts.setSpeechRate((project.descriptions[index].ttsSpeedOverride ?? project.ttsSpeed) * 0.5);
        await flutterTts.setPitch(project.ttsPitch);
        await flutterTts.setVolume(1.0);
        if (project.systemVoice != null && project.systemVoice!.trim().isNotEmpty) {
          await flutterTts.setVoice(<String, String>{
            'name': project.systemVoice!,
            'locale': project.systemLanguage,
          });
        } else {
          await flutterTts.setLanguage(project.systemLanguage);
        }
      }
      final dictionary = await VoiceDictionaryService().loadEntries();
      final spoken = AudioDescriptionFallbacks.normalizePronunciationText(
        VoiceDictionaryService().applyToText(normalized, dictionary),
      );
      await _synthesizeTtsWithFallback(
        settings: _projectTtsSettings(project),
        flutterTts: flutterTts,
        text: spoken,
        target: target,
        speed: (project.descriptions[index].ttsSpeedOverride ?? project.ttsSpeed),
        baseSpeed: project.ttsSpeed,
        pitch: project.ttsPitch,
      );
      var duration = await _audioDuration(target.path);
      final available = audioDescriptionProjectAvailableDuration(project, index);
      var recoveredSpeed = project.descriptions[index].ttsSpeedOverride;
      if (available != null && duration > available + 0.010 && recoveredSpeed == null) {
        final recovery = await _recoverDescriptionTiming(
          engine: project.ttsEngine, target: target, source: target,
          baseSpeed: project.ttsSpeed, originalDuration: duration,
          chooseStart: (value) => value <= available + 0.010 ? 0.0 : null,
          synthesize: (speed) async {
            if (project.ttsEngine == 'system') await flutterTts.setSpeechRate(speed * 0.5);
            await _synthesizeTtsWithFallback(
              settings: _projectTtsSettings(project), flutterTts: flutterTts,
              text: spoken, target: target, speed: speed, pitch: project.ttsPitch,
            );
            return _audioDuration(target.path);
          },
        );
        if (recovery != null) { duration = recovery.duration; recoveredSpeed = recovery.speed; }
            }
      if (available != null && duration > available + 0.010) {
        throw AudioDescriptionProjectTooLongException(
          index: index,
          availableSec: available,
          actualSec: duration,
        );
      }
      return AudioDescriptionProjectPreview(
        path: target.path,
        durationSec: duration,
        availableSec: available,
        ttsSpeedOverride: recoveredSpeed,
      );
    } finally {
      await flutterTts.stop();
    }
  }

  /// Same ordered matching as the desktop editor: unmatched saved cues stay put.
  AudioDescriptionEditableProject mergeReanalyzedSegment({
    required AudioDescriptionEditableProject project,
    required List<AudioDescriptionProjectItem> fresh,
    required double startSec,
    required double endSec,
  }) {
    final old = [for (var i = 0; i < project.descriptions.length; i++)
      if (project.descriptions[i].sourceStartSec >= startSec &&
          project.descriptions[i].sourceStartSec < endSec) i]
      ..sort((a, b) => project.descriptions[a].sourceStartSec.compareTo(project.descriptions[b].sourceStartSec));
    final incoming = fresh.where((item) => item.text.trim().isNotEmpty &&
        item.sourceStartSec.isFinite && item.ttsDurationSec.isFinite &&
        item.ttsDurationSec > 0 && item.sourceStartSec >= startSec &&
        item.sourceStartSec < endSec).toList()
      ..sort((a, b) => a.sourceStartSec.compareTo(b.sourceStartSec));
    final cost = List.generate(old.length + 1,
        (_) => List.filled(incoming.length + 1, double.infinity));
    final step = List.generate(old.length + 1,
        (_) => List.filled(incoming.length + 1, 0));
    cost[0][0] = 0;
    void update(int i, int j, double value, int action) {
      if (value < cost[i][j]) { cost[i][j] = value; step[i][j] = action; }
    }
    for (var i = 0; i <= old.length; i++) {
      for (var j = 0; j <= incoming.length; j++) {
        if (i < old.length) update(i + 1, j, cost[i][j] + 4, 1);
        if (j < incoming.length) update(i, j + 1, cost[i][j] + 4, 2);
        if (i < old.length && j < incoming.length) {
          final distance = (project.descriptions[old[i]].sourceStartSec - incoming[j].sourceStartSec).abs();
          if (distance <= 12) update(i + 1, j + 1, cost[i][j] + distance, 3);
        }
      }
    }
    final matches = <(int, int)>[];
    var i = old.length;
    var j = incoming.length;
    while (i > 0 || j > 0) {
      switch (step[i][j]) {
        case 3: matches.add((old[--i], --j)); break;
        case 1: i--; break;
        case 2: j--; break;
        default: if (i > 0) { i--; } else { j--; }
      }
    }
    final items = List<AudioDescriptionProjectItem>.of(project.descriptions);
    final used = <int>{};
    for (final (index, incomingIndex) in matches.reversed) {
      used.add(incomingIndex);
      final item = incoming[incomingIndex];
      final available = audioDescriptionProjectAvailableDuration(project, index);
      if (available != null && item.ttsDurationSec > available + 0.010) continue;
      final saved = items[index];
      items[index] = saved.copyWith(
        text: item.text, renderedText: item.renderedText,
        modified: item.text != saved.originalText,
        ttsDurationSec: item.ttsDurationSec,
        ttsSpeedOverride: item.ttsSpeedOverride,
        clearTtsSpeedOverride: item.ttsSpeedOverride == null,
      );
    }
    var nextId = 0;
    for (final item in items) { nextId = math.max(nextId, item.id); }
    for (final item in project.excludedDescriptions) {
      nextId = math.max(nextId, (item['id'] as num?)?.toInt() ?? 0);
    }
    for (var index = 0; index < incoming.length; index++) {
      final item = incoming[index];
      if (used.contains(index) || item.extendedPause) continue;
      final start = item.sourceStartSec;
      final end = start + item.ttsDurationSec;
      if (end > endSec || end > project.sourceDurationSec ||
          project.effectiveProtectedIntervals.any((interval) => start < interval.endSec && end > interval.startSec) ||
          items.any((saved) => start < saved.sourceStartSec +
              (saved.extendedPause ? 1.0 : saved.ttsDurationSec) && end > saved.sourceStartSec)) {
        continue;
      }
      final precedingPause = items.where((saved) => saved.extendedPause && saved.sourceStartSec <= start)
          .fold<double>(0, (sum, saved) => sum + saved.extendedPauseDurationSec);
      final outputStart = start + precedingPause;
      items.add(AudioDescriptionProjectItem(
        id: ++nextId, text: item.text, originalText: item.originalText,
        renderedText: item.renderedText, modified: false,
        ttsSpeedOverride: item.ttsSpeedOverride,
        geminiStartSec: item.geminiStartSec, visualEvidenceTimeSec: item.visualEvidenceTimeSec,
        sourceStartSec: start, outputStartSec: outputStart,
        outputEndSec: outputStart + item.ttsDurationSec, ttsDurationSec: item.ttsDurationSec,
        extendedPause: false, extendedPauseDurationSec: 0,
        duckStartSec: math.max(0, outputStart - _duckAttackSec - _duckPreDuckSec),
        duckEndSec: outputStart + item.ttsDurationSec + _duckReleaseSec,
      ));
    }
    items.sort((a, b) => a.sourceStartSec.compareTo(b.sourceStartSec));
    return project.copyWith(descriptions: items,
        updatedAtUtc: DateTime.now().toUtc().toIso8601String());
  }

  static int projectSegmentCount(AudioDescriptionEditableProject project) =>
      math.max(1, (project.sourceDurationSec / _visualChunkSeconds).ceil());

  static (double, double) projectSegmentRange(AudioDescriptionEditableProject project, int index) {
    if (index < 0 || index >= projectSegmentCount(project)) throw RangeError.value(index);
    return (index * _visualChunkSeconds,
        math.min(project.sourceDurationSec, (index + 1) * _visualChunkSeconds));
  }

  Future<AudioDescriptionEditableProject> reanalyzeProjectSegment({
    required AudioDescriptionEditableProject project,
    required int segmentIndex,
    String? sourcePathOverride,
    required void Function(AiAudioDescriptionProgress) onProgress,
  }) async {
    _resetCancellation();
    if (project.ttsEngine != 'edge' && project.ttsEngine != 'system' && project.ttsEngine != 'gemini' && project.ttsEngine != 'libra') {
      throw StateError('AUDIO_DESCRIPTION_PROJECT_UNSUPPORTED_TTS_ENGINE');
    }
    final (start, end) = projectSegmentRange(project, segmentIndex);
    final sourcePath = sourcePathOverride ?? project.sourcePath;
    final probe = await _probe(sourcePath, audioStreamIndex: project.audioStreamIndex);
    if ((probe.durationSec - project.sourceDurationSec).abs() >
        math.max(2.0, project.sourceDurationSec * 0.002)) {
      throw StateError('AUDIO_DESCRIPTION_PROJECT_SOURCE_DURATION_MISMATCH');
    }
    final preferences = await AiAudioDescriptionPreferences.load(defaultLanguage: project.languageCode);
    final settings = _projectTtsSettings(project).copyWith(
      provider: preferences['provider'] as String,
      geminiApiKey: preferences['apiKey'] as String,
      sonarpadCode: preferences['sonarpadCode'] as String,
      geminiModel: preferences['model'] as String,
    );
    final token = settings.provider == 'sonarpad'
        ? await _ensureSonarpadToken(settings.sonarpadCode) : null;
    if (settings.provider == 'gemini' && settings.geminiApiKey.trim().isEmpty) {
      throw StateError('AUDIO_DESCRIPTION_API_KEY_REQUIRED');
    }
    // Saved Pyannote intervals already include verified nonverbal windows.
    // Bound the existing slot builder to the selected segment; no second audio analysis.
    final protected = [
      if (start > 0) PyannoteInterval(0, start),
      ...project.effectiveProtectedIntervals.map((item) => PyannoteInterval(item.startSec, item.endSec)),
      if (end < project.sourceDurationSec) PyannoteInterval(end, project.sourceDurationSec),
    ];
    final slots = _safeSlots(project.sourceDurationSec, protected);
    if (slots.isEmpty) throw StateError('AUDIO_DESCRIPTION_NO_DESCRIPTIONS');
    final directory = await _createOperationDirectory();
    try {
      _emit(onProgress, 'gemini', 0.1);
      final result = await _processChunkWithFallbacks(
        allowOriginalReuse: false,
        restartRanges: AudioDescriptionFallbacks.narrationRestartRanges(
          slots.where((slot) => slot.mandatory).map((slot) => AdTimeRange(slot.start, slot.end)), start, end),
        sourcePath: sourcePath, chunksDir: directory, chunkIndex: segmentIndex,
        chunkStart: start, chunkEnd: end, hasAudio: probe.hasAudio,
        settings: settings, sonarpadToken: token, activeGeminiModel: settings.geminiModel,
        chunkSlots: slots, glossary: project.characterGlossary,
      );
      _checkCancel();
      final placements = await _synthesizeAndPlace(
        settings: settings, descriptions: _dedupeDescriptions(result.parsed.descriptions),
        slots: slots, ttsDir: directory, mediaDurationSec: project.sourceDurationSec,
        ttsSpeed: project.ttsSpeed, onProgress: onProgress,
      );
      final fresh = <AudioDescriptionProjectItem>[
        for (final placed in placements)
          if (placed.included)
            AudioDescriptionProjectItem(
              id: 0, text: placed.description.text, originalText: placed.description.text,
              renderedText: placed.description.text, modified: false,
              geminiStartSec: placed.description.requestedStart,
              visualEvidenceTimeSec: placed.description.evidenceTime,
              sourceStartSec: placed.originalStart, outputStartSec: placed.originalStart,
              outputEndSec: placed.originalStart + placed.ttsDuration,
              ttsDurationSec: placed.ttsDuration, ttsSpeedOverride: placed.ttsSpeedOverride,
              extendedPause: placed.extraPause > 0, extendedPauseDurationSec: placed.extraPause,
              duckStartSec: null, duckEndSec: null,
            ),
      ];
      if (fresh.isEmpty) throw StateError('AUDIO_DESCRIPTION_NO_DESCRIPTIONS');
      final candidate = mergeReanalyzedSegment(project: project, fresh: fresh, startSec: start, endSec: end);
      _checkCancel();
      if (jsonEncode(candidate.descriptions.map((item) => item.toJson()).toList()) ==
          jsonEncode(project.descriptions.map((item) => item.toJson()).toList())) {
        throw StateError('AUDIO_DESCRIPTION_NO_DESCRIPTIONS');
      }
      await saveEditableProject(candidate);
      _emit(onProgress, 'completed', 1);
      return candidate;
    } finally {
      if (await directory.exists()) await directory.delete(recursive: true);
    }
  }

  Future<AudioDescriptionEditableProject> applyProjectDescriptionEdit({
    required AudioDescriptionEditableProject project,
    required int index,
    required String text,
  }) async {
    await previewProjectDescription(
      project: project,
      index: index,
      text: text,
    );
    final normalized = text.trim();
    final current = project.descriptions[index];
    final updatedItems = List<AudioDescriptionProjectItem>.of(project.descriptions);
    updatedItems[index] = current.copyWith(
      text: normalized,
      renderedText: normalized,
      modified: normalized != current.originalText,
    );
    final updated = project.copyWith(
      updatedAtUtc: DateTime.now().toUtc().toIso8601String(),
      descriptions: updatedItems,
    );
    await saveEditableProject(updated);
    return updated;
  }

  Future<AudioDescriptionEditableProject> deleteProjectDescription({
    required AudioDescriptionEditableProject project,
    required int index,
  }) async {
    if (project.descriptions.length <= 1) {
      throw StateError('AUDIO_DESCRIPTION_PROJECT_DELETE_LAST');
    }
    final items = List<AudioDescriptionProjectItem>.of(project.descriptions)
      ..removeAt(index);
    final updated = project.copyWith(
      updatedAtUtc: DateTime.now().toUtc().toIso8601String(),
      descriptions: items,
    );
    await saveEditableProject(updated);
    return updated;
  }

  Future<AudioDescriptionEditableProject> changeProjectVoice({
    required AudioDescriptionEditableProject project,
    required String ttsEngine,
    required String edgeLanguage,
    required String edgeVoice,
    required String systemLanguage,
    required String? systemVoice,
    required double speed,
    required double pitch,
    void Function(double progress)? onProgress,
    Future<String?> Function(AudioDescriptionProjectItem item, AudioDescriptionProjectTooLongException error)? repairText,
  }) async {
    _resetCancellation();
    final voice = ttsEngine != 'system' ? edgeVoice : (systemVoice ?? '');
    var candidate = project.copyWith(
      descriptions: project.descriptions.map((item) => item.copyWith(clearTtsSpeedOverride: true)).toList(),
      ttsEngine: ttsEngine,
      ttsVoice: voice,
      edgeLanguage: edgeLanguage,
      systemLanguage: systemLanguage,
      systemVoice: systemVoice,
      clearSystemVoice: ttsEngine != 'system' || systemVoice == null,
      ttsSpeed: speed,
      ttsPitch: pitch,
      updatedAtUtc: DateTime.now().toUtc().toIso8601String(),
    );
    for (var i = 0; i < candidate.descriptions.length; i++) {
      _checkCancel();
      while (true) {
        _checkCancel();
        final item = candidate.descriptions[i];
        try {
          final preview = await previewProjectDescription(
            project: candidate, index: i, text: item.text, resetCancellation: false,
          );
          final items = List<AudioDescriptionProjectItem>.of(candidate.descriptions);
          items[i] = item.copyWith(ttsDurationSec: preview.durationSec,
            ttsSpeedOverride: preview.ttsSpeedOverride, clearTtsSpeedOverride: preview.ttsSpeedOverride == null);
          candidate = candidate.copyWith(descriptions: items);
          break;
        } on AudioDescriptionProjectTooLongException catch (error) {
          if (repairText == null) rethrow;
          final edited = await repairText(item, error);
          _checkCancel();
          if (edited == null) throw StateError('AUDIO_DESCRIPTION_CANCELLED');
          if (edited.trim().isEmpty) continue;
          final items = List<AudioDescriptionProjectItem>.of(candidate.descriptions);
          items[i] = item.copyWith(text: edited.trim(), renderedText: edited.trim(),
            modified: edited.trim() != item.originalText, clearTtsSpeedOverride: true);
          candidate = candidate.copyWith(descriptions: items);
        }
      }
      onProgress?.call((i + 1) / candidate.descriptions.length);
    }
    await saveEditableProject(candidate);
    return candidate;
  }

  Future<AudioDescriptionProjectExportResult> reexportEditableProject({
    required AudioDescriptionEditableProject project,
    String? sourcePathOverride,
    void Function(AiAudioDescriptionProgress progress)? onProgress,
  }) async {
    _resetCancellation();
    final sourcePath = (sourcePathOverride?.trim().isNotEmpty ?? false)
        ? sourcePathOverride!.trim()
        : project.sourcePath;
    if (sourcePath.isEmpty || !await File(sourcePath).exists()) {
      throw StateError('AUDIO_DESCRIPTION_PROJECT_SOURCE_REQUIRED');
    }
    if (project.ttsEngine != 'edge' && project.ttsEngine != 'system' && project.ttsEngine != 'gemini' && project.ttsEngine != 'libra') {
      throw StateError('AUDIO_DESCRIPTION_PROJECT_UNSUPPORTED_TTS_ENGINE');
    }
    final probe = await _probe(sourcePath, audioStreamIndex: project.audioStreamIndex);
    if (project.sourceDurationSec > 0) {
      final tolerance = math.max(2.0, project.sourceDurationSec * 0.002);
      if ((probe.durationSec - project.sourceDurationSec).abs() > tolerance) {
        throw StateError('AUDIO_DESCRIPTION_PROJECT_SOURCE_MISMATCH');
      }
    }
    final root = await AppCacheService.directory('audio_description_project_export');
    final dir = Directory(p.join(root.path, const Uuid().v4()));
    final ttsDir = Directory(p.join(dir.path, 'tts'));
    await ttsDir.create(recursive: true);
    final flutterTts = FlutterTts();
    if (project.ttsEngine == 'system') {
      await flutterTts.awaitSpeakCompletion(true);
      await flutterTts.setSpeechRate(project.ttsSpeed * 0.5);
      await flutterTts.setPitch(project.ttsPitch);
      await flutterTts.setVolume(1.0);
      if (project.systemVoice != null && project.systemVoice!.trim().isNotEmpty) {
        await flutterTts.setVoice(<String, String>{
          'name': project.systemVoice!,
          'locale': project.systemLanguage,
        });
      } else {
        await flutterTts.setLanguage(project.systemLanguage);
      }
    }
    final placements = <_Placement>[];
    final updatedItems = <AudioDescriptionProjectItem>[];
    var currentSystemSpeed = project.ttsSpeed;
    try {
      final dictionary = await VoiceDictionaryService().loadEntries();
      for (var i = 0; i < project.descriptions.length; i++) {
        _checkCancel();
        if (project.ttsEngine == 'gemini' && i % GeminiTtsBridge.maxParallelRequests == 0) {
          await Future.wait([
            for (var j = i; j < math.min(i + GeminiTtsBridge.maxParallelRequests, project.descriptions.length); j++)
              _synthesizeTtsWithFallback(
                settings: _projectTtsSettings(project), flutterTts: flutterTts,
                text: AudioDescriptionFallbacks.normalizePronunciationText(
                  VoiceDictionaryService().applyToText(project.descriptions[j].text, dictionary)),
                target: File(p.join(ttsDir.path, 'project_${j.toString().padLeft(4, '0')}.wav')),
                speed: project.descriptions[j].ttsSpeedOverride ?? project.ttsSpeed,
                baseSpeed: project.ttsSpeed,
                pitch: project.ttsPitch,
              ),
          ]);
        }
        onProgress?.call(AiAudioDescriptionProgress(
          'project_tts',
          0.05 + (i / math.max(1, project.descriptions.length)) * 0.60,
          detail: '${i + 1}/${project.descriptions.length}',
        ));
        final item = project.descriptions[i];
        final ext = (project.ttsEngine == 'libra' || project.ttsEngine == 'gemini') ? 'wav' : project.ttsEngine == 'system' && Platform.isIOS
            ? 'caf'
            : project.ttsEngine == 'system'
                ? 'wav'
                : 'mp3';
        final target = File(p.join(ttsDir.path, 'project_${i.toString().padLeft(4, '0')}.$ext'));
        final spoken = AudioDescriptionFallbacks.normalizePronunciationText(
          VoiceDictionaryService().applyToText(item.text, dictionary),
        );
        final itemSpeed = item.ttsSpeedOverride ?? project.ttsSpeed;
        if (project.ttsEngine == 'system' && itemSpeed != currentSystemSpeed) {
          await flutterTts.setSpeechRate(itemSpeed * 0.5);
          currentSystemSpeed = itemSpeed;
        }
        if (project.ttsEngine != 'gemini') {
          await _synthesizeTtsWithFallback(
          settings: _projectTtsSettings(project),
          flutterTts: flutterTts,
          text: spoken,
          target: target,
          speed: item.ttsSpeedOverride ?? project.ttsSpeed,
          pitch: project.ttsPitch,
        );
        }
        var duration = await _audioDuration(target.path);
        final available = audioDescriptionProjectAvailableDuration(project, i);
        var recoveredSpeed = item.ttsSpeedOverride;
        if (available != null && duration > available + 0.010 && recoveredSpeed == null) {
          final recovery = await _recoverDescriptionTiming(
            engine: project.ttsEngine, target: target, source: target,
            baseSpeed: project.ttsSpeed, originalDuration: duration,
            chooseStart: (value) => value <= available + 0.010 ? 0.0 : null,
            synthesize: (speed) async {
              if (project.ttsEngine == 'system') await flutterTts.setSpeechRate(speed * 0.5);
              await _synthesizeTtsWithFallback(
                settings: _projectTtsSettings(project), flutterTts: flutterTts,
                text: spoken, target: target, speed: speed, pitch: project.ttsPitch,
              );
              return _audioDuration(target.path);
            },
          );
          if (recovery != null) { duration = recovery.duration; recoveredSpeed = recovery.speed; }
          if (project.ttsEngine == 'system') await flutterTts.setSpeechRate(currentSystemSpeed * 0.5);
        }
        if (available != null && duration > available + 0.010) {
          throw AudioDescriptionProjectTooLongException(
            index: i,
            availableSec: available,
            actualSec: duration,
          );
        }
        final generated = _GeneratedDescription(
          slotId: 'PROJECT_${item.id}',
          slotStart: item.sourceStartSec,
          slotEnd: item.sourceStartSec,
          requestedStart: item.geminiStartSec,
          requestedEnd: item.geminiStartSec,
          evidenceTime: item.visualEvidenceTimeSec,
          text: item.text,
          mandatory: false,
        );
        placements.add(_Placement.included(
          description: generated,
          ttsPath: target.path,
          ttsDuration: duration,
          originalStart: item.sourceStartSec,
          extraPause: item.extendedPause ? duration : 0.0,
        ));
        updatedItems.add(item.copyWith(ttsDurationSec: duration, ttsSpeedOverride: recoveredSpeed));
      }

      onProgress?.call(const AiAudioDescriptionProgress('project_export', 0.70));
      final base = _safeBaseName(
        p.basename(project.outputMp3Path).replaceFirst(RegExp(r'\.mp3$', caseSensitive: false), ''),
      );
      final mp3Path = p.join(dir.path, '${base.isEmpty ? 'audiodescritto' : base}_modificato.mp3');
      await _renderFinalMp3(
        sourcePath: sourcePath,
        audioStreamIndex: project.audioStreamIndex,
        outputPath: mp3Path,
        sourceDurationSec: probe.durationSec,
        hasAudio: probe.hasAudio,
        placements: placements,
        bitrateKbps: project.bitrateKbps,
        sourceVolume: project.sourceVolume,
        onProgress: (value) => onProgress?.call(
          AiAudioDescriptionProgress('project_export', 0.70 + value * 0.28),
        ),
      );
      if (!await File(mp3Path).exists() || await File(mp3Path).length() <= 0) {
        throw StateError('AUDIO_DESCRIPTION_PROJECT_EXPORT_INVALID');
      }

      var exportedOutputPath = mp3Path;
      if (project.outputIsVideo) {
        exportedOutputPath = await _muxAudioDescriptionIntoVideo(
          sourcePath: sourcePath,
          audioPath: mp3Path,
          outputBasePath: p.join(
            dir.path,
            '${base.isEmpty ? 'audiodescritto' : base}_modificato',
          ),
          durationSec: probe.durationSec,
        );
        try {
          final tempMp3 = File(mp3Path);
          if (await tempMp3.exists()) await tempMp3.delete();
        } catch (_) {}
      }

      var offset = 0.0;
      final finalItems = <AudioDescriptionProjectItem>[];
      for (var i = 0; i < updatedItems.length; i++) {
        final item = updatedItems[i];
        final duration = placements[i].ttsDuration;
        final outputStart = item.sourceStartSec + offset;
        final outputEnd = outputStart + duration;
        finalItems.add(item.copyWith(
          outputStartSec: outputStart,
          outputEndSec: outputEnd,
          ttsDurationSec: duration,
          extendedPauseDurationSec: item.extendedPause ? duration : 0.0,
          duckStartSec: item.extendedPause
              ? null
              : math.max(
                  0.0,
                  outputStart - _duckAttackSec - _duckPreDuckSec,
                ),
          duckEndSec:
              item.extendedPause ? null : outputEnd + _duckReleaseSec,
          clearDuck: item.extendedPause,
        ));
        if (item.extendedPause) offset += duration;
      }
      final outputDuration = probe.durationSec + offset;
      final projectPath = p.join(dir.path, '${base.isEmpty ? 'audiodescritto' : base}_modificato.sonarpad-ad.json');
      final updatedProject = project.copyWith(
        projectPath: projectPath,
        sourcePath: sourcePath,
        outputMp3Path: exportedOutputPath,
        outputIsVideo: project.outputIsVideo,
        outputDurationSec: outputDuration,
        updatedAtUtc: DateTime.now().toUtc().toIso8601String(),
        duckingDb: -12.0,
        fadeMs: 280,
        descriptions: finalItems,
      );
      await saveEditableProject(updatedProject);
      onProgress?.call(const AiAudioDescriptionProgress('completed', 1.0));
      return AudioDescriptionProjectExportResult(
        mp3Path: exportedOutputPath,
        projectPath: projectPath,
        project: updatedProject,
      );
    } finally {
      await flutterTts.stop();
    }
  }

  Future<String> exportEditableProjectSubtitle({
    required AudioDescriptionEditableProject project,
    required String format,
  }) async {
    final normalized = format.toLowerCase();
    if (normalized != 'srt' && normalized != 'vtt') {
      throw ArgumentError.value(format, 'format');
    }
    String timestamp(double seconds, String separator) {
      final totalMs = math.max(0, (seconds * 1000).round());
      final hours = totalMs ~/ 3600000;
      final minutes = (totalMs % 3600000) ~/ 60000;
      final secs = (totalMs % 60000) ~/ 1000;
      final millis = totalMs % 1000;
      String two(int value) => value.toString().padLeft(2, '0');
      return '${two(hours)}:${two(minutes)}:${two(secs)}$separator${millis.toString().padLeft(3, '0')}';
    }
    final buffer = StringBuffer();
    if (normalized == 'vtt') buffer.write('WEBVTT\r\n\r\n');
    var cue = 1;
    for (final item in project.descriptions) {
      final text = item.text.replaceAll('\r\n', '\n').replaceAll('\r', '\n').trim();
      if (text.isEmpty) continue;
      final start = math.max(0.0, item.outputStartSec);
      final end = math.max(start + 0.001, item.outputEndSec);
      if (normalized == 'srt') buffer.write('$cue\r\n');
      buffer.write('${timestamp(start, normalized == 'srt' ? ',' : '.')} --> ${timestamp(end, normalized == 'srt' ? ',' : '.')}\r\n');
      buffer.write('${text.replaceAll('\n', '\r\n')}\r\n\r\n');
      cue++;
    }
    final dir = Directory(p.join(
      (await getTemporaryDirectory()).path,
      'sonarpad_ad_project_subtitles',
    ));
    await dir.create(recursive: true);
    final base = p.basename(project.projectPath).replaceFirst(RegExp(r'\.sonarpad-ad\.json$', caseSensitive: false), '');
    final path = p.join(dir.path, '${base.isEmpty ? 'audiodescrizione' : base}.$normalized');
    await File(path).writeAsString(buffer.toString(), flush: true);
    return path;
  }

  Future<String> _ensureSonarpadToken(String code) async {
    final trace = _nextSonarpadAiTrace('ensure-token');
    final trimmed = code.trim();
    final existing = await AiAudioDescriptionPreferences.loadSonarpadToken();
    final savedCode = await AiAudioDescriptionPreferences.loadSonarpadCode();
    await _logSonarpadAi(
      '$trace START inputCode={${_sonarpadCodeDiagnostics(code)}} '
      'existingTokenPresent=${existing != null} '
      'existingTokenDiag=${existing == null ? 'none' : _tokenDiagnostics(existing)} '
      'savedCodePresent=${savedCode != null} '
      'savedCodeFingerprint=${savedCode == null ? 'none' : _secretFingerprint(savedCode)} '
      'trimmedMatchesSaved=${savedCode != null && trimmed == savedCode}',
    );
    if (existing != null && (trimmed.isEmpty || trimmed == savedCode)) {
      await _logSonarpadAi('$trace RETURN existing saved token');
      return existing;
    }
    if (trimmed.isEmpty) {
      await _logSonarpadAi('$trace ABORT code empty and reusable token unavailable');
      throw StateError('SONARPAD_AI_CODE_REQUIRED');
    }
    await _logSonarpadAi(
      '$trace ACTIVATE reason=${existing == null ? 'no_saved_token' : 'input_code_differs_from_saved_code'}',
    );
    final token = await activateSonarpadAi(trimmed);
    await _logSonarpadAi('$trace RETURN newly activated token ${_tokenDiagnostics(token)}');
    return token;
  }

  Map<String, Object?> _windowsGenerationConfig(
    String model, {
    required bool enableThinking,
    double temperature = 0.3,
  }) {
    final config = <String, Object?>{
      'temperature': temperature,
      'responseMimeType': 'application/json',
    };
    final lower = model.toLowerCase();
    if (enableThinking &&
        (lower.contains('1.5') ||
            lower.contains('2.5') ||
            lower.contains('2.0'))) {
      config['thinkingConfig'] = <String, Object?>{
        'includeThoughts': true,
        'thinkingBudget': 8192,
      };
    }
    return config;
  }

  List<Object?> _windowsSafetySettings() => const <Object?>[
        <String, Object?>{
          'category': 'HARM_CATEGORY_HARASSMENT',
          'threshold': 'OFF',
        },
        <String, Object?>{
          'category': 'HARM_CATEGORY_HATE_SPEECH',
          'threshold': 'OFF',
        },
        <String, Object?>{
          'category': 'HARM_CATEGORY_SEXUALLY_EXPLICIT',
          'threshold': 'OFF',
        },
        <String, Object?>{
          'category': 'HARM_CATEGORY_DANGEROUS_CONTENT',
          'threshold': 'OFF',
        },
        <String, Object?>{
          'category': 'HARM_CATEGORY_CIVIC_INTEGRITY',
          'threshold': 'OFF',
        },
      ];

  Map<String, Object?> _windowsSystemInstruction(String text) =>
      <String, Object?>{
        'parts': <Object?>[<String, Object?>{'text': text}],
      };

  Future<_AiGenerationResult> _generateViaGemini({
    required String chunkPath,
    required String apiKey,
    required String model,
    required _GeminiPromptBundle prompt,
    bool enableThinking = true,
    AiAudioDescriptionHighDemandCallback? onHighDemand,
    AiAudioDescriptionQuotaCallback? onQuota,
    int prohibitedAttempts = AudioDescriptionFallbacks.prohibitedContentMaxAttempts,
    bool allowSafetyResponse = false,
  }) async {
    final key = apiKey.trim();
    if (key.isEmpty) throw StateError('GEMINI_API_KEY_REQUIRED');
    final file = File(chunkPath);
    final bytes = await file.length();
    var activeModel = await _validateGeminiModel(
      apiKey: key,
      model: model,
      onHighDemand: onHighDemand,
    );
    final exhausted = <String>{};
    final preferInline = AudioDescriptionFallbacks.shouldUseInlineVideo(bytes);

    Future<_AiGenerationResult> runWithParts(List<Object?> parts) async {
      if (prompt.characterReferences) parts = [...parts, ..._tmdbParts];
      var prohibitedCount = 0;
      var malformedCount = 0;
      while (true) {
        _checkCancel();
        final uri = Uri.parse(
          '$_geminiBase/models/${Uri.encodeComponent(activeModel)}:generateContent',
        ).replace(queryParameters: <String, String>{'key': key});
        final response = await _postJsonWithRetry(
          uri,
          headers: const {'Content-Type': 'application/json'},
          body: <String, Object?>{
            'systemInstruction': _windowsSystemInstruction(
              prompt.systemInstruction,
            ),
            'contents': <Object?>[
              <String, Object?>{'role': 'user', 'parts': parts},
            ],
            'generationConfig': _windowsGenerationConfig(
              activeModel,
              enableThinking: enableThinking,
            ),
            'safetySettings': _windowsSafetySettings(),
          },
          timeout: const Duration(minutes: 10),
          label: 'Gemini generate',
          onHighDemand: onHighDemand,
        );
        final failure = AudioDescriptionFallbacks.classifyHttp(
          statusCode: response.statusCode,
          body: response.body,
        );
        if (failure == AdFailureKind.quotaExhausted) {
          exhausted.add(activeModel);
          if (onQuota == null) {
            throw _AdProviderException(
              AdFailureKind.quotaExhausted,
              'Gemini quota exhausted for $activeModel',
              statusCode: response.statusCode,
            );
          }
          final decision = await onQuota(activeModel, Set<String>.unmodifiable(exhausted));
          _checkCancel();
          if (decision.action == AiAudioDescriptionQuotaAction.stop) {
            throw const _AudioDescriptionCancelled();
          }
          if (decision.action == AiAudioDescriptionQuotaAction.switchModel) {
            final replacement = AudioDescriptionFallbacks.normalizeGeminiModelId(
              decision.model ?? '',
            );
            if (replacement.isEmpty ||
                replacement == activeModel ||
                exhausted.contains(replacement)) {
              throw _AdProviderException(
                AdFailureKind.quotaExhausted,
                'No usable replacement Gemini model selected',
                statusCode: response.statusCode,
              );
            }
            activeModel = await _validateGeminiModel(
              apiKey: key,
              model: replacement,
              onHighDemand: onHighDemand,
            );
            continue;
          }
          await _cancelableDelay(AudioDescriptionFallbacks.transientRetryDelaySeconds);
          continue;
        }
        if (response.statusCode < 200 || response.statusCode >= 300) {
          throw _AdProviderException(
            failure,
            'Gemini HTTP ${response.statusCode}: ${_short(response.body)}',
            statusCode: response.statusCode,
          );
        }
        final decoded = jsonDecode(response.body);
        if (AudioDescriptionFallbacks.isProhibitedContent(decoded)) {
          prohibitedCount++;
          if (prohibitedCount >= prohibitedAttempts) {
            throw _AdProviderException(
              AdFailureKind.prohibitedContent,
              'Gemini PROHIBITED_CONTENT persisted after $prohibitedCount attempt(s)',
            );
          }
          await AppLogger.log(
            'Audio description mobile: PROHIBITED_CONTENT retry '
            '$prohibitedCount/$prohibitedAttempts',
          );
          await _cancelableDelay(AudioDescriptionFallbacks.transientRetryDelaySeconds);
          continue;
        }
        if (AudioDescriptionFallbacks.isMalformedResponse(decoded)) {
          malformedCount++;
          if (malformedCount >= AudioDescriptionFallbacks.malformedResponseMaxAttempts) {
            throw _AdProviderException(
              AdFailureKind.malformedResponse,
              'Gemini MALFORMED_RESPONSE persisted after $malformedCount attempt(s)',
            );
          }
          await AppLogger.log(
            'Audio description mobile: MALFORMED_RESPONSE retry '
            '$malformedCount/${AudioDescriptionFallbacks.malformedResponseMaxAttempts}',
          );
          await _cancelableDelay(AudioDescriptionFallbacks.transientRetryDelaySeconds);
          continue;
        }
        return _AiGenerationResult(
          text: allowSafetyResponse && _finishReason(decoded).toUpperCase() == 'SAFETY'
              ? '' : _extractCandidateText(decoded),
          model: activeModel,
          rawResponse: decoded,
        );
      }
    }

    Future<List<Object?>> inlineParts() async {
      final data = base64Encode(await file.readAsBytes());
      return <Object?>[
        <String, Object?>{'text': prompt.userPrompt},
        <String, Object?>{
          'inlineData': <String, Object?>{
            'mimeType': AudioDescriptionFallbacks.mimeTypeForPath(chunkPath),
            'data': data,
          },
        },
      ];
    }

    if (preferInline) {
      try {
        return await runWithParts(await inlineParts());
      } on _AdProviderException catch (error) {
        if (error.kind != AdFailureKind.invalidArgument &&
            error.kind != AdFailureKind.fileProcessingFailed &&
            error.kind != AdFailureKind.permissionDenied) {
          rethrow;
        }
        await AppLogger.log(
          'Audio description mobile: inline Gemini path failed; '
          'falling back to Files API kind=${error.kind.name}',
        );
      }
    }

    _GeminiUpload? upload;
    try {
      try {
        upload = await _uploadGeminiFileWithProcessingFallback(chunkPath, key);
      } on _AdProviderException catch (error) {
        if (error.kind == AdFailureKind.fileProcessingFailed &&
            AudioDescriptionFallbacks.canFallbackToInlineVideo(bytes)) {
          await AppLogger.log(
            'Audio description mobile: Files API processing failed; '
            'retrying same prepared chunk inline',
          );
          return await runWithParts(await inlineParts());
        }
        rethrow;
      }
      try {
        return await runWithParts(<Object?>[
          <String, Object?>{'text': prompt.userPrompt},
          <String, Object?>{
            'fileData': <String, Object?>{
              'mimeType': AudioDescriptionFallbacks.mimeTypeForPath(chunkPath),
              'fileUri': upload.uri,
            },
          },
        ]);
      } on _AdProviderException catch (error) {
        if (error.kind == AdFailureKind.permissionDenied &&
            AudioDescriptionFallbacks.canFallbackToInlineVideo(bytes)) {
          await AppLogger.log(
            'Audio description mobile: Files API generation permission denied; '
            'retrying same prepared chunk inline',
          );
          return await runWithParts(await inlineParts());
        }
        rethrow;
      }
    } finally {
      if (upload != null) await _deleteGeminiFile(upload.name, key);
    }
  }

  Future<_GeminiUpload> _uploadGeminiFileWithProcessingFallback(
    String path,
    String apiKey,
  ) async {
    var processingFailures = 0;
    while (true) {
      try {
        return await _uploadGeminiFile(path, apiKey);
      } on _GeminiFileProcessingException catch (error) {
        processingFailures++;
        final maxReuploads = AudioDescriptionFallbacks.maxFileProcessingReuploads(
          providerCode: error.providerCode,
        );
        if (processingFailures > maxReuploads) {
          throw _AdProviderException(
            AdFailureKind.fileProcessingFailed,
            error.toString(),
            providerCode: error.providerCode,
          );
        }
        await AppLogger.log(
          'Audio description mobile: Gemini file processing failed '
          'code=${error.providerCode ?? 'unknown'}; reupload '
          '$processingFailures/$maxReuploads',
        );
        await _cancelableDelay(AudioDescriptionFallbacks.transientRetryDelaySeconds);
      }
    }
  }

  Future<_GeminiUpload> _uploadGeminiFile(String path, String apiKey) async {
    final file = File(path);
    final length = await file.length();
    final mime = AudioDescriptionFallbacks.mimeTypeForPath(path);
    final start = await _http.post(
      Uri.parse('$_geminiUploadBase/files').replace(
        queryParameters: <String, String>{'key': apiKey},
      ),
      headers: <String, String>{
        'Content-Type': 'application/json; charset=utf-8',
        'X-Goog-Upload-Protocol': 'resumable',
        'X-Goog-Upload-Command': 'start',
        'X-Goog-Upload-Header-Content-Length': '$length',
        'X-Goog-Upload-Header-Content-Type': mime,
      },
      body: jsonEncode(<String, Object?>{
        'file': <String, Object?>{'display_name': p.basename(path)},
      }),
    ).timeout(const Duration(seconds: 60));
    final startFailure = AudioDescriptionFallbacks.classifyHttp(
      statusCode: start.statusCode,
      body: start.body,
    );
    if (start.statusCode < 200 || start.statusCode >= 300) {
      throw _AdProviderException(
        startFailure,
        'Gemini upload start HTTP ${start.statusCode}: ${_short(start.body)}',
        statusCode: start.statusCode,
      );
    }
    final uploadUrl = start.headers['x-goog-upload-url'];
    if (uploadUrl == null || uploadUrl.isEmpty) {
      throw StateError('GEMINI_UPLOAD_URL_MISSING');
    }
    final uploaded = await _streamFileUpload(uploadUrl, file, mimeType: mime);
    if (uploaded.statusCode < 200 || uploaded.statusCode >= 300) {
      final failure = AudioDescriptionFallbacks.classifyHttp(
        statusCode: uploaded.statusCode,
        body: uploaded.body,
      );
      throw _AdProviderException(
        failure,
        'Gemini direct upload HTTP ${uploaded.statusCode}: ${_short(uploaded.body)}',
        statusCode: uploaded.statusCode,
      );
    }
    var decoded = jsonDecode(uploaded.body);
    final name = _findString(decoded, const ['name']) ?? '';
    var uri = _findString(decoded, const ['uri', 'fileUri', 'file_uri']) ?? '';
    if (name.isEmpty) throw StateError('GEMINI_FILE_NAME_MISSING');

    var active = _findString(decoded, const ['state'])?.toUpperCase() == 'ACTIVE';
    String? processingCode;
    for (var i = 0; i < 90 && (!active || uri.isEmpty); i++) {
      await _cancelableDelay(2);
      final status = await _http.get(
        Uri.parse('$_geminiBase/$name').replace(
          queryParameters: <String, String>{'key': apiKey},
        ),
      ).timeout(const Duration(seconds: 30));
      if (status.statusCode < 200 || status.statusCode >= 300) {
        final kind = AudioDescriptionFallbacks.classifyHttp(
          statusCode: status.statusCode,
          body: status.body,
        );
        if (kind == AdFailureKind.transient || kind == AdFailureKind.highDemand) {
          continue;
        }
        throw _AdProviderException(
          kind,
          'Gemini file status HTTP ${status.statusCode}: ${_short(status.body)}',
          statusCode: status.statusCode,
        );
      }
      decoded = jsonDecode(status.body);
      final latestState = _findString(decoded, const ['state'])?.toUpperCase();
      processingCode = _findString(decoded, const ['code', 'errorCode', 'error_code']);
      uri = _findString(decoded, const ['uri', 'fileUri', 'file_uri']) ?? uri;
      if (latestState == 'FAILED') {
        await _deleteGeminiFile(name, apiKey);
        throw _GeminiFileProcessingException(providerCode: processingCode);
      }
      if (latestState != null &&
          latestState.isNotEmpty &&
          latestState != 'PROCESSING' &&
          latestState != 'ACTIVE') {
        await _deleteGeminiFile(name, apiKey);
        throw _GeminiFileProcessingException(
          providerCode: processingCode,
          state: latestState,
        );
      }
      active = latestState == 'ACTIVE';
    }
    if (!active || uri.isEmpty) {
      await _deleteGeminiFile(name, apiKey);
      throw _GeminiFileProcessingException(
        providerCode: processingCode,
        state: 'TIMEOUT',
      );
    }
    return _GeminiUpload(name: name, uri: uri);
  }

  Future<void> _deleteGeminiFile(String name, String apiKey) async {
    if (name.isEmpty) return;
    try {
      await _http.delete(
        Uri.parse('$_geminiBase/$name').replace(
          queryParameters: <String, String>{'key': apiKey},
        ),
      ).timeout(const Duration(seconds: 30));
    } catch (_) {}
  }

  Future<({String uploadId, String fileUri})> _uploadViaSonarpadAi({
    required String chunkPath, required String activeToken, required String trace,
    bool optionalReference = false,
    AiAudioDescriptionHighDemandCallback? onHighDemand,
  }) async {
    final file = File(chunkPath);
    final length = await file.length();
    final mime = AudioDescriptionFallbacks.mimeTypeForPath(chunkPath);
    Map<String, String> headers() => {
      'Authorization': 'Bearer $activeToken', 'Content-Type': _sonarpadAiJsonContentType,
      'Accept': 'application/json', 'User-Agent': _sonarpadAiUserAgent,
    };
      final start = await _postJsonWithRetry(
        Uri.parse('$_sonarpadAiBase/upload/start'),
        headers: headers(),
        body: <String, Object?>{
          'mime_type': mime,
          'bytes': length,
          'display_name': p.basename(chunkPath),
        },
        timeout: const Duration(seconds: 60),
        label: 'Sonarpad AI upload/start',
        onHighDemand: onHighDemand,
        maxAttempts: optionalReference ? 1 : null,
      );
      if (start.statusCode == 401 || start.statusCode == 403) {
        throw _AdProviderException(
          AdFailureKind.permissionDenied,
          'SONARPAD_AI_SESSION_EXPIRED',
          statusCode: start.statusCode,
        );
      }
      final startFailure = AudioDescriptionFallbacks.classifyHttp(
        statusCode: start.statusCode,
        body: start.body,
      );
      if (start.statusCode < 200 || start.statusCode >= 300) {
        throw _AdProviderException(
          startFailure,
          'Sonarpad AI upload/start HTTP ${start.statusCode}: ${_short(start.body)}',
          statusCode: start.statusCode,
        );
      }
      final startJson = jsonDecode(start.body);
      final uploadUrl = _findString(startJson, const ['upload_url', 'uploadUrl']);
      final uploadId = _findString(startJson, const ['upload_id', 'uploadId']);
      await _logSonarpadAi(
        '$trace UPLOAD_START_PARSED decodedType=${startJson.runtimeType} '
        'topKeys=${startJson is Map ? startJson.keys.map((e) => e.toString()).join(',') : 'n/a'} '
        'uploadUrlPresent=${uploadUrl != null} '
        'uploadUrl=${uploadUrl == null ? 'none' : _safeUriForLog(Uri.parse(uploadUrl))} '
        'uploadIdPresent=${uploadId != null} '
        'uploadIdFingerprint=${uploadId == null ? 'none' : _secretFingerprint(uploadId)}',
      );
      if (uploadUrl == null || uploadId == null) {
        await _logSonarpadAi('$trace FAILURE invalid upload/start response');
        throw StateError('SONARPAD_AI_UPLOAD_START_INVALID');
      }

      if (optionalReference) _tmdbUploadIds.add(uploadId);
      final uploaded = await _streamFileUpload(
        uploadUrl,
        file,
        mimeType: mime,
        diagnosticLabel: 'Sonarpad AI direct upload',
      );
      if (uploaded.statusCode < 200 || uploaded.statusCode >= 300) {
        throw _AdProviderException(
          AudioDescriptionFallbacks.classifyHttp(
            statusCode: uploaded.statusCode,
            body: uploaded.body,
          ),
          'Google direct upload HTTP ${uploaded.statusCode}: ${_short(uploaded.body)}',
          statusCode: uploaded.statusCode,
        );
      }
      final uploadedJson = jsonDecode(uploaded.body);
      final fileName = _findString(uploadedJson, const ['name']);
      final uploadedUri = _findString(uploadedJson, const ['uri', 'fileUri', 'file_uri']);
      await _logSonarpadAi(
        '$trace DIRECT_UPLOAD_PARSED decodedType=${uploadedJson.runtimeType} '
        'topKeys=${uploadedJson is Map ? uploadedJson.keys.map((e) => e.toString()).join(',') : 'n/a'} '
        'fileNamePresent=${fileName != null} fileNameFingerprint=${fileName == null ? 'none' : _secretFingerprint(fileName)} '
        'uploadedUriPresent=${uploadedUri != null} '
        'uploadedUri=${uploadedUri == null ? 'none' : _safeUriForLog(Uri.parse(uploadedUri))}',
      );
      if (fileName == null) {
        await _logSonarpadAi('$trace FAILURE Google upload response missing file name');
        throw StateError('SONARPAD_AI_GOOGLE_FILE_NAME_MISSING');
      }

      final complete = await _postJsonWithRetry(
        Uri.parse('$_sonarpadAiBase/upload/complete'),
        headers: headers(),
        body: <String, Object?>{
          'upload_id': uploadId,
          'file_name': fileName,
        },
        timeout: const Duration(minutes: 3),
        label: 'Sonarpad AI upload/complete',
        onHighDemand: onHighDemand,
        maxAttempts: optionalReference ? 1 : null,
        boundFileVerificationFailures: true,
      );
      if (complete.statusCode == 401 || complete.statusCode == 403) {
        throw _AdProviderException(
          AdFailureKind.permissionDenied,
          'SONARPAD_AI_SESSION_EXPIRED',
          statusCode: complete.statusCode,
        );
      }
      if (complete.statusCode < 200 || complete.statusCode >= 300) {
        final kind = AudioDescriptionFallbacks.classifyHttp(
          statusCode: complete.statusCode,
          body: complete.body,
        );
        throw _AdProviderException(
          kind,
          'Sonarpad AI upload/complete HTTP ${complete.statusCode}: ${_short(complete.body)}',
          statusCode: complete.statusCode,
        );
      }
      final completeJson = jsonDecode(complete.body);
      final fileUri = _findString(
            completeJson,
            const ['file_uri', 'fileUri', 'uri'],
          ) ??
          uploadedUri;
      await _logSonarpadAi(
        '$trace UPLOAD_COMPLETE_PARSED decodedType=${completeJson.runtimeType} '
        'topKeys=${completeJson is Map ? completeJson.keys.map((e) => e.toString()).join(',') : 'n/a'} '
        'fileUriPresent=${fileUri != null && fileUri.isNotEmpty} '
        'fileUri=${fileUri == null || fileUri.isEmpty ? 'none' : _safeUriForLog(Uri.parse(fileUri))} '
        'usedFallbackUploadedUri=${_findString(completeJson, const ['file_uri', 'fileUri', 'uri']) == null}',
      );
      if (fileUri == null || fileUri.isEmpty) {
        await _logSonarpadAi('$trace FAILURE upload/complete missing file URI');
        throw StateError('SONARPAD_AI_FILE_URI_MISSING');
      }

    return (uploadId: uploadId, fileUri: fileUri);
  }

  Future<_AiGenerationResult> _generateViaSonarpadAi({
    required String chunkPath,
    required String token,
    required String sonarpadCode,
    required String modelHint,
    required _GeminiPromptBundle prompt,
    required String idempotencyKey,
    bool enableThinking = true,
    AiAudioDescriptionHighDemandCallback? onHighDemand,
    int prohibitedAttempts = AudioDescriptionFallbacks.prohibitedContentMaxAttempts,
    bool allowSafetyResponse = false,
    bool allowSessionReactivation = true,
  }) async {
    final trace = _nextSonarpadAiTrace('chunk');
    final file = File(chunkPath);
    final length = await file.length();
    final savedToken = await AiAudioDescriptionPreferences.loadSonarpadToken();
    var activeToken = savedToken ?? token;
    final mime = AudioDescriptionFallbacks.mimeTypeForPath(chunkPath);
    await _logSonarpadAi(
      '$trace START chunk=${p.basename(chunkPath)} bytes=$length mime=$mime '
      'modelHint=$modelHint enableThinking=$enableThinking idempotencyKey=$idempotencyKey '
      'allowSessionReactivation=$allowSessionReactivation prohibitedAttempts=$prohibitedAttempts '
      'inputTokenDiag=${_tokenDiagnostics(token)} savedTokenPresent=${savedToken != null} '
      'activeTokenSource=${savedToken != null ? 'saved' : 'argument'} '
      'activeTokenDiag=${_tokenDiagnostics(activeToken)} '
      'code={${_sonarpadCodeDiagnostics(sonarpadCode)}} '
      'systemInstructionChars=${prompt.systemInstruction.length} '
      'systemInstructionFingerprint=${_secretFingerprint(prompt.systemInstruction)} '
      'userPromptChars=${prompt.userPrompt.length} userPromptFingerprint=${_secretFingerprint(prompt.userPrompt)}',
    );

    Future<_AiGenerationResult> attempt() async {
      await _logSonarpadAi('$trace ATTEMPT begin activeToken=${_tokenDiagnostics(activeToken)}');
      Map<String, String> headers() => <String, String>{
        'Authorization': 'Bearer $activeToken',
        'Content-Type': _sonarpadAiJsonContentType,
        'Accept': 'application/json',
        'User-Agent': _sonarpadAiUserAgent,
      };
      final upload = await _uploadViaSonarpadAi(chunkPath: chunkPath,
          activeToken: activeToken, trace: trace, onHighDemand: onHighDemand);
      final uploadId = upload.uploadId;
      final fileUri = upload.fileUri;

      var prohibitedCount = 0;
      var malformedCount = 0;
      try {
        while (true) {
          final generate = await _postJsonWithRetry(
            Uri.parse('$_sonarpadAiBase/generate'),
            headers: <String, String>{
              ...headers(),
              'X-Idempotency-Key': idempotencyKey,
            },
            body: <String, Object?>{
              'systemInstruction': _windowsSystemInstruction(
                prompt.systemInstruction,
              ),
              'contents': <Object?>[
                <String, Object?>{
                  'role': 'user',
                  'parts': <Object?>[
                    if (prompt.characterReferences) ..._tmdbParts,
                    <String, Object?>{'text': prompt.userPrompt},
                    <String, Object?>{
                      'fileData': <String, Object?>{
                        'mimeType': mime,
                        'fileUri': fileUri,
                      },
                    },
                  ],
                },
              ],
              'generationConfig': _windowsGenerationConfig(
                modelHint,
                enableThinking: enableThinking,
              ),
              'safetySettings': _windowsSafetySettings(),
            },
            timeout: const Duration(minutes: 12),
            label: 'Sonarpad AI generate',
            onHighDemand: onHighDemand,
          );
          if (generate.statusCode == 401 || generate.statusCode == 403) {
            throw _AdProviderException(
              AdFailureKind.permissionDenied,
              'SONARPAD_AI_SESSION_EXPIRED',
              statusCode: generate.statusCode,
            );
          }
          if (generate.statusCode < 200 || generate.statusCode >= 300) {
            if (_sonarpadErrorCode(generate.body) == 'insufficient_credit') {
              throw const SonarpadAiInsufficientCreditException();
            }
            throw _AdProviderException(
              AudioDescriptionFallbacks.classifyHttp(
                statusCode: generate.statusCode,
                body: generate.body,
              ),
              'Sonarpad AI generate HTTP ${generate.statusCode}: ${_short(generate.body)}',
              statusCode: generate.statusCode,
            );
          }
          final decoded = jsonDecode(generate.body);
          await _logSonarpadAi(
            '$trace GENERATE_PARSED decodedType=${decoded.runtimeType} '
            'topKeys=${decoded is Map ? decoded.keys.map((e) => e.toString()).join(',') : 'n/a'} '
            'prohibited=${AudioDescriptionFallbacks.isProhibitedContent(decoded)} '
            'malformed=${AudioDescriptionFallbacks.isMalformedResponse(decoded)} '
            'prohibitedCount=$prohibitedCount malformedCount=$malformedCount',
          );
          if (AudioDescriptionFallbacks.isProhibitedContent(decoded)) {
            prohibitedCount++;
            await _logSonarpadAi(
              '$trace GENERATE_RETRY prohibitedContent count=$prohibitedCount max=$prohibitedAttempts',
            );
            if (prohibitedCount >= prohibitedAttempts) {
              throw _AdProviderException(
                AdFailureKind.prohibitedContent,
                'Sonarpad AI PROHIBITED_CONTENT persisted',
              );
            }
            await _cancelableDelay(AudioDescriptionFallbacks.transientRetryDelaySeconds);
            continue;
          }
          if (AudioDescriptionFallbacks.isMalformedResponse(decoded)) {
            malformedCount++;
            await _logSonarpadAi(
              '$trace GENERATE_RETRY malformedResponse count=$malformedCount '
              'max=${AudioDescriptionFallbacks.malformedResponseMaxAttempts}',
            );
            if (malformedCount >= AudioDescriptionFallbacks.malformedResponseMaxAttempts) {
              throw _AdProviderException(
                AdFailureKind.malformedResponse,
                'Sonarpad AI MALFORMED_RESPONSE persisted',
              );
            }
            await _cancelableDelay(AudioDescriptionFallbacks.transientRetryDelaySeconds);
            continue;
          }
          final extractedText = allowSafetyResponse && _finishReason(decoded).toUpperCase() == 'SAFETY'
              ? '' : _extractCandidateText(decoded);
          await _logSonarpadAi(
            '$trace GENERATE_SUCCESS textChars=${extractedText.length} '
            'textFingerprint=${_secretFingerprint(extractedText)}',
          );
          return _AiGenerationResult(
            text: extractedText,
            model: 'server-managed',
            rawResponse: decoded,
          );
        }
      } finally {
        final deleteUri = Uri.parse('$_sonarpadAiBase/upload/delete');
        final deleteBody = jsonEncode(<String, Object?>{'upload_id': uploadId});
        final deleteWatch = Stopwatch()..start();
        try {
          await _logSonarpadAi(
            '$trace CLEANUP_REQUEST uri=${_safeUriForLog(deleteUri)} '
            'uploadIdFingerprint=${_secretFingerprint(uploadId)} headers={${_safeHeadersForLog(headers())}}',
          );
          final deleteResponse = await _http.post(
            deleteUri,
            headers: headers(),
            body: deleteBody,
          ).timeout(const Duration(seconds: 45));
          deleteWatch.stop();
          await _logSonarpadAi(
            '$trace CLEANUP_RESPONSE status=${deleteResponse.statusCode} '
            'elapsedMs=${deleteWatch.elapsedMilliseconds} body=${_safeResponsePreview(deleteResponse.body)}',
          );
        } catch (error, stackTrace) {
          if (deleteWatch.isRunning) deleteWatch.stop();
          await _logSonarpadAi(
            '$trace CLEANUP_EXCEPTION elapsedMs=${deleteWatch.elapsedMilliseconds} '
            'type=${error.runtimeType} error=$error\n$stackTrace',
          );
        }
      }
    }

    try {
      final result = await attempt();
      await _logSonarpadAi('$trace COMPLETE success model=${result.model}');
      return result;
    } on _AdProviderException catch (error, stackTrace) {
      await _logSonarpadAi(
        '$trace PROVIDER_EXCEPTION kind=${error.kind.name} status=${error.statusCode} '
        'message=${error.message} allowReactivation=$allowSessionReactivation\n$stackTrace',
      );
      if (allowSessionReactivation &&
          error.kind == AdFailureKind.permissionDenied &&
          error.message.contains('SONARPAD_AI_SESSION_EXPIRED') &&
          sonarpadCode.trim().isNotEmpty) {
        await _logSonarpadAi(
          '$trace REACTIVATE clearing token and activating codeFingerprint=${_secretFingerprint(sonarpadCode.trim())}',
        );
        await AiAudioDescriptionPreferences.clearSonarpadToken();
        activeToken = await activateSonarpadAi(sonarpadCode);
        await _logSonarpadAi('$trace REACTIVATE success token=${_tokenDiagnostics(activeToken)}; retrying chunk');
        return _generateViaSonarpadAi(
          chunkPath: chunkPath,
          token: activeToken,
          sonarpadCode: sonarpadCode,
          modelHint: modelHint,
          prompt: prompt,
          idempotencyKey: idempotencyKey,
          enableThinking: enableThinking,
          onHighDemand: onHighDemand,
          prohibitedAttempts: prohibitedAttempts,
          allowSafetyResponse: allowSafetyResponse,
          allowSessionReactivation: false,
        );
      }
      rethrow;
    }
  }

  Future<String> _validateGeminiModel({
    required String apiKey,
    required String model,
    AiAudioDescriptionHighDemandCallback? onHighDemand,
  }) async {
    final normalized = AudioDescriptionFallbacks.normalizeGeminiModelId(model);
    if (normalized.isEmpty) throw StateError('GEMINI_MODEL_REQUIRED');
    if (_validatedGeminiModels.contains(normalized)) return normalized;
    final response = await _getWithRetry(
      Uri.parse('$_geminiBase/models/${Uri.encodeComponent(normalized)}')
          .replace(queryParameters: <String, String>{'key': apiKey}),
      headers: const <String, String>{'Accept': 'application/json'},
      timeout: const Duration(seconds: 45),
      label: 'Gemini model validation',
      onHighDemand: onHighDemand,
    );
    final failure = AudioDescriptionFallbacks.classifyHttp(
      statusCode: response.statusCode,
      body: response.body,
    );
    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw _AdProviderException(
        failure,
        'Gemini model validation HTTP ${response.statusCode}: ${_short(response.body)}',
        statusCode: response.statusCode,
      );
    }
    final decoded = jsonDecode(response.body);
    if (!AudioDescriptionFallbacks.modelSupportsGenerateContent(decoded)) {
      throw _AdProviderException(
        AdFailureKind.invalidArgument,
        'Gemini model $normalized does not support generateContent',
      );
    }
    _validatedGeminiModels.add(normalized);
    return normalized;
  }

  Future<http.Response> _getWithRetry(
    Uri uri, {
    required Map<String, String> headers,
    required Duration timeout,
    required String label,
    AiAudioDescriptionHighDemandCallback? onHighDemand,
  }) async {
    var highDemandFailures = 0;
    var highDemandDecisionTaken = false;
    while (true) {
      _checkCancel();
      try {
        final response = await _http.get(uri, headers: headers).timeout(timeout);
        final failure = AudioDescriptionFallbacks.classifyHttp(
          statusCode: response.statusCode,
          body: response.body,
        );
        if (failure == AdFailureKind.highDemand) {
          highDemandFailures++;
          if (!highDemandDecisionTaken &&
              AudioDescriptionFallbacks.shouldPromptAfterHighDemand(highDemandFailures)) {
            highDemandDecisionTaken = true;
            if (onHighDemand != null &&
                await onHighDemand() == AiAudioDescriptionWaitDecision.stop) {
              throw const _AudioDescriptionCancelled();
            }
          }
          await _cancelableDelay(AudioDescriptionFallbacks.transientRetryDelaySeconds);
          continue;
        }
        if (failure == AdFailureKind.transient) {
          await _cancelableDelay(AudioDescriptionFallbacks.transientRetryDelaySeconds);
          continue;
        }
        return response;
      } on _AudioDescriptionCancelled {
        rethrow;
      } on TimeoutException catch (error) {
        await AppLogger.log('Audio description mobile: $label timeout $error');
        await _cancelableDelay(AudioDescriptionFallbacks.transientRetryDelaySeconds);
      } on SocketException catch (error) {
        if (!AudioDescriptionFallbacks.isRetryableExceptionText(error.toString())) rethrow;
        await _cancelableDelay(AudioDescriptionFallbacks.transientRetryDelaySeconds);
      } on http.ClientException catch (error) {
        if (_cancelRequested) throw const _AudioDescriptionCancelled();
        if (!AudioDescriptionFallbacks.isRetryableExceptionText(error.toString())) rethrow;
        await _cancelableDelay(AudioDescriptionFallbacks.transientRetryDelaySeconds);
      }
    }
  }

  Future<http.Response> _postJsonWithRetry(
    Uri uri, {
    required Map<String, String> headers,
    required Map<String, Object?> body,
    required Duration timeout,
    required String label,
    AiAudioDescriptionHighDemandCallback? onHighDemand,
    bool boundFileVerificationFailures = false,
    int? maxAttempts,
  }) async {
    var highDemandFailures = 0;
    var highDemandDecisionTaken = false;
    var verificationFailures = 0;
    var attempt = 0;
    final isSonarpadAi = label.startsWith('Sonarpad AI');
    final trace = isSonarpadAi ? _nextSonarpadAiTrace('http') : '';
    while (true) {
      _checkCancel();
      attempt++;
      if (maxAttempts != null && attempt > maxAttempts) throw StateError('OPTIONAL_REFERENCE_UPLOAD_FAILED');
      final encodedBody = jsonEncode(body);
      if (isSonarpadAi) {
        await _logSonarpadAi(
          '$trace REQUEST label="$label" attempt=$attempt method=POST '
          'uri=${_safeUriForLog(uri)} timeoutMs=${timeout.inMilliseconds} '
          'headers={${_safeHeadersForLog(headers)}} '
          'bodyBytes=${utf8.encode(encodedBody).length} bodySummary={${_sonarpadBodySummary(body)}} '
          'highDemandFailures=$highDemandFailures verificationFailures=$verificationFailures',
        );
      }
      final stopwatch = Stopwatch()..start();
      try {
        final response = await _http
            .post(uri, headers: headers, body: encodedBody)
            .timeout(timeout);
        stopwatch.stop();
        final failure = AudioDescriptionFallbacks.classifyHttp(
          statusCode: response.statusCode,
          body: response.body,
          sonarpadApi: uri.toString().startsWith('$_sonarpadAiBase/'),
        );
        if (isSonarpadAi) {
          await _logSonarpadAi(
            '$trace RESPONSE label="$label" attempt=$attempt status=${response.statusCode} '
            'elapsedMs=${stopwatch.elapsedMilliseconds} classification=${failure.name} '
            'errorCode=${_sonarpadErrorCode(response.body) ?? 'none'} '
            'bodyBytes=${utf8.encode(response.body).length} '
            'headers={${_responseHeaderDiagnostics(response.headers)}} '
            'body=${_safeResponsePreview(response.body)}',
          );
        }
        if (failure == AdFailureKind.fileVerificationFailed &&
            boundFileVerificationFailures) {
          verificationFailures++;
          if (isSonarpadAi) {
            await _logSonarpadAi(
              '$trace RETRY fileVerificationFailed count=$verificationFailures '
              'max=${AudioDescriptionFallbacks.sonarpadVerificationMaxAttempts}',
            );
          }
          if (verificationFailures >=
              AudioDescriptionFallbacks.sonarpadVerificationMaxAttempts) {
            if (isSonarpadAi) {
              await _logSonarpadAi('$trace RETURN verification retry limit reached');
            }
            return response;
          }
          await _cancelableDelay(AudioDescriptionFallbacks.transientRetryDelaySeconds);
          continue;
        }
        if (failure == AdFailureKind.highDemand) {
          highDemandFailures++;
          if (isSonarpadAi) {
            await _logSonarpadAi(
              '$trace RETRY highDemand count=$highDemandFailures '
              'promptTaken=$highDemandDecisionTaken delay=${AudioDescriptionFallbacks.transientRetryDelaySeconds}s',
            );
          }
          if (!highDemandDecisionTaken &&
              AudioDescriptionFallbacks.shouldPromptAfterHighDemand(
                highDemandFailures,
              )) {
            highDemandDecisionTaken = true;
            if (onHighDemand != null) {
              final decision = await onHighDemand();
              if (isSonarpadAi) {
                await _logSonarpadAi('$trace HIGH_DEMAND userDecision=${decision.name}');
              }
              if (decision == AiAudioDescriptionWaitDecision.stop) {
                throw const _AudioDescriptionCancelled();
              }
            }
          }
          await _cancelableDelay(AudioDescriptionFallbacks.transientRetryDelaySeconds);
          continue;
        }
        if (failure == AdFailureKind.transient) {
          await AppLogger.log(
            'Audio description mobile: $label temporary HTTP '
            '${response.statusCode}; retrying in '
            '${AudioDescriptionFallbacks.transientRetryDelaySeconds}s',
          );
          if (isSonarpadAi) {
            await _logSonarpadAi(
              '$trace RETRY transient status=${response.statusCode} '
              'delay=${AudioDescriptionFallbacks.transientRetryDelaySeconds}s',
            );
          }
          await _cancelableDelay(AudioDescriptionFallbacks.transientRetryDelaySeconds);
          continue;
        }
        if (isSonarpadAi) {
          await _logSonarpadAi('$trace RETURN status=${response.statusCode} afterAttempts=$attempt');
        }
        return response;
      } on _AudioDescriptionCancelled {
        if (stopwatch.isRunning) stopwatch.stop();
        if (isSonarpadAi) {
          await _logSonarpadAi(
            '$trace CANCELLED label="$label" attempt=$attempt elapsedMs=${stopwatch.elapsedMilliseconds}',
          );
        }
        rethrow;
      } on TimeoutException catch (error, stackTrace) {
        if (stopwatch.isRunning) stopwatch.stop();
        await AppLogger.log('Audio description mobile: $label timeout $error');
        if (isSonarpadAi) {
          await _logSonarpadAi(
            '$trace EXCEPTION timeout label="$label" attempt=$attempt '
            'elapsedMs=${stopwatch.elapsedMilliseconds} error=$error\n$stackTrace',
          );
        }
        await _cancelableDelay(AudioDescriptionFallbacks.transientRetryDelaySeconds);
      } on SocketException catch (error, stackTrace) {
        if (stopwatch.isRunning) stopwatch.stop();
        if (!AudioDescriptionFallbacks.isRetryableExceptionText(error.toString())) {
          if (isSonarpadAi) {
            await _logSonarpadAi(
              '$trace EXCEPTION socket nonRetryable label="$label" attempt=$attempt '
              'elapsedMs=${stopwatch.elapsedMilliseconds} error=$error\n$stackTrace',
            );
          }
          rethrow;
        }
        await AppLogger.log('Audio description mobile: $label network retry $error');
        if (isSonarpadAi) {
          await _logSonarpadAi(
            '$trace EXCEPTION socket retry label="$label" attempt=$attempt '
            'elapsedMs=${stopwatch.elapsedMilliseconds} error=$error\n$stackTrace',
          );
        }
        await _cancelableDelay(AudioDescriptionFallbacks.transientRetryDelaySeconds);
      } on http.ClientException catch (error, stackTrace) {
        if (stopwatch.isRunning) stopwatch.stop();
        if (_cancelRequested) throw const _AudioDescriptionCancelled();
        if (!AudioDescriptionFallbacks.isRetryableExceptionText(error.toString())) {
          if (isSonarpadAi) {
            await _logSonarpadAi(
              '$trace EXCEPTION client nonRetryable label="$label" attempt=$attempt '
              'elapsedMs=${stopwatch.elapsedMilliseconds} error=$error\n$stackTrace',
            );
          }
          rethrow;
        }
        await AppLogger.log(
          'Audio description mobile: $label client retry ${error.message} '
          'uri=${_safeUriForLog(uri)}',
        );
        if (isSonarpadAi) {
          await _logSonarpadAi(
            '$trace EXCEPTION client retry label="$label" attempt=$attempt '
            'elapsedMs=${stopwatch.elapsedMilliseconds} error=$error\n$stackTrace',
          );
        }
        await _cancelableDelay(AudioDescriptionFallbacks.transientRetryDelaySeconds);
      } catch (error, stackTrace) {
        if (stopwatch.isRunning) stopwatch.stop();
        if (isSonarpadAi) {
          await _logSonarpadAi(
            '$trace EXCEPTION unexpected label="$label" attempt=$attempt '
            'elapsedMs=${stopwatch.elapsedMilliseconds} type=${error.runtimeType} '
            'error=$error\n$stackTrace',
          );
        }
        rethrow;
      }
    }
  }

  Future<void> _cancelableDelay(int seconds) async {
    for (var second = 0; second < seconds; second++) {
      _checkCancel();
      await Future<void>.delayed(const Duration(seconds: 1));
    }
  }

  Future<http.Response> _streamFileUpload(
    String uploadUrl,
    File file, {
    String mimeType = 'video/mp4',
    String? diagnosticLabel,
  }) async {
    _checkCancel();
    final length = await file.length();
    final uri = Uri.parse(uploadUrl);
    final request = http.StreamedRequest('POST', uri);
    request.headers['Content-Type'] = mimeType;
    request.contentLength = length;
    request.headers['X-Goog-Upload-Offset'] = '0';
    request.headers['X-Goog-Upload-Command'] = 'upload, finalize';
    request.headers['User-Agent'] = _sonarpadAiUserAgent;
    final trace = diagnosticLabel == null ? null : _nextSonarpadAiTrace('direct-upload');
    if (trace != null) {
      await _logSonarpadAi(
        '$trace REQUEST label="$diagnosticLabel" method=POST uri=${_safeUriForLog(uri)} '
        'file=${p.basename(file.path)} fileBytes=$length mime=$mimeType '
        'headers={${_safeHeadersForLog(request.headers)}}',
      );
    }
    final stopwatch = Stopwatch()..start();
    try {
      // Start the HTTP request before feeding StreamedRequest.sink.  A
      // StreamedRequest is back-pressure driven: if addStream() is awaited
      // before Client.send(), there is no listener consuming the request body
      // yet and large uploads can remain blocked forever.  This was visible
      // only in the paid Sonarpad AI path because it stalled on the first
      // direct Google upload before BODY_STREAMED was ever logged.
      final sendFuture = _http
          .send(request)
          .timeout(mimeType.startsWith('image/') ? const Duration(seconds: 30) : const Duration(minutes: 8));
      // Attach an error listener immediately so cancellation via _http.close()
      // cannot surface as an unhandled asynchronous error while the file body
      // is still being streamed. The same Future is awaited below afterwards.
      unawaited(sendFuture.then<void>(
        (_) {},
        onError: (Object _, StackTrace _) {},
      ));
      if (trace != null) {
        await _logSonarpadAi(
          '$trace SEND_STARTED contentLength=$length elapsedMs=${stopwatch.elapsedMilliseconds}',
        );
      }

      var streamedBytes = 0;
      var nextProgressLog = 1024 * 1024;
      final bodyStream = file.openRead().asyncMap((chunk) async {
        _checkCancel();
        streamedBytes += chunk.length;
        if (trace != null &&
            (streamedBytes >= nextProgressLog || streamedBytes >= length)) {
          final pct = length <= 0 ? 100.0 : (streamedBytes * 100.0 / length);
          await _logSonarpadAi(
            '$trace BODY_PROGRESS bytes=$streamedBytes/$length '
            'percent=${pct.toStringAsFixed(1)} elapsedMs=${stopwatch.elapsedMilliseconds}',
          );
          while (nextProgressLog <= streamedBytes) {
            nextProgressLog += 1024 * 1024;
          }
        }
        return chunk;
      });

      await request.sink.addStream(bodyStream);
      _checkCancel();
      // package:http documents that StreamedRequest.sink.close() may not
      // complete until the request is being sent; do not await it here. The
      // active sendFuture below is the synchronization point for completion.
      unawaited(request.sink.close());
      _checkCancel();
      if (trace != null) {
        await _logSonarpadAi(
          '$trace BODY_STREAMED bytes=$streamedBytes elapsedMs=${stopwatch.elapsedMilliseconds}',
        );
      }

      final streamed = await Future.any<http.StreamedResponse>(<Future<http.StreamedResponse>>[
        sendFuture,
        _cancelSignal.future.then<http.StreamedResponse>(
          (_) => throw const _AudioDescriptionCancelled(),
        ),
      ]);
      _checkCancel();
      final response = await Future.any<http.Response>(<Future<http.Response>>[
        http.Response.fromStream(streamed),
        _cancelSignal.future.then<http.Response>(
          (_) => throw const _AudioDescriptionCancelled(),
        ),
      ]);
      stopwatch.stop();
      if (trace != null) {
        await _logSonarpadAi(
          '$trace RESPONSE status=${response.statusCode} elapsedMs=${stopwatch.elapsedMilliseconds} '
          'bodyBytes=${utf8.encode(response.body).length} '
          'headers={${_responseHeaderDiagnostics(response.headers)}} '
          'body=${_safeResponsePreview(response.body)}',
        );
      }
      return response;
    } on _AudioDescriptionCancelled catch (error, stackTrace) {
      if (stopwatch.isRunning) stopwatch.stop();
      if (trace != null) {
        await _logSonarpadAi(
          '$trace CANCELLED elapsedMs=${stopwatch.elapsedMilliseconds} '
          'streamCancelled=true error=$error\n$stackTrace',
        );
      }
      rethrow;
    } catch (error, stackTrace) {
      if (stopwatch.isRunning) stopwatch.stop();
      if (_cancelRequested) {
        if (trace != null) {
          await _logSonarpadAi(
            '$trace CANCELLED_BY_CLIENT_CLOSE elapsedMs=${stopwatch.elapsedMilliseconds} '
            'type=${error.runtimeType} error=$error\n$stackTrace',
          );
        }
        throw const _AudioDescriptionCancelled();
      }
      if (trace != null) {
        await _logSonarpadAi(
          '$trace EXCEPTION elapsedMs=${stopwatch.elapsedMilliseconds} '
          'type=${error.runtimeType} error=$error\n$stackTrace',
        );
      }
      rethrow;
    }
  }

  String _extractCandidateText(Object? decoded) {
    if (decoded is Map) {
      final candidates = decoded['candidates'];
      if (candidates is List && candidates.isNotEmpty) {
        final candidate = candidates.first;
        if (candidate is Map) {
          final content = candidate['content'];
          if (content is Map && content['parts'] is List) {
            final texts = <String>[];
            for (final part in content['parts'] as List) {
              if (part is Map && part['text'] != null) texts.add('${part['text']}');
            }
            if (texts.isNotEmpty) return texts.join('\n');
          }
        }
      }
      for (final key in const ['response', 'provider_response', 'gemini_response', 'data']) {
        if (decoded.containsKey(key)) {
          try {
            return _extractCandidateText(decoded[key]);
          } catch (_) {}
        }
      }
      final text = _findString(decoded, const ['text', 'output_text']);
      if (text != null && text.isNotEmpty) return text;
    }
    throw StateError('GEMINI_RESPONSE_TEXT_MISSING');
  }

  String? _sonarpadErrorCode(String body) {
    try {
      final decoded = jsonDecode(body);
      if (decoded is Map) {
        final error = decoded['error'];
        if (error is String && error.trim().isNotEmpty) return error.trim();
        if (error is Map) {
          final code = error['code'] ?? error['status'];
          if (code is String && code.trim().isNotEmpty) return code.trim();
        }
      }
    } catch (_) {}
    return null;
  }

  String? _findString(Object? value, List<String> keys) {
    if (value is Map) {
      for (final key in keys) {
        final direct = value[key];
        if (direct is String && direct.trim().isNotEmpty) return direct.trim();
      }
      for (final child in value.values) {
        final found = _findString(child, keys);
        if (found != null) return found;
      }
    } else if (value is List) {
      for (final child in value) {
        final found = _findString(child, keys);
        if (found != null) return found;
      }
    }
    return null;
  }

  Future<void> _runFfmpeg(
    List<String> args,
    String label, {
    double? durationSec,
    void Function(double)? onProgress,
  }) async {
    _checkCancel();
    await AppLogger.log('Audio description mobile FFmpeg: $label start');
    _checkCancel();

    // Always use the asynchronous FFmpegKit API. The old synchronous branch
    // could leave create() waiting inside FFmpeg after the user had already
    // requested cancellation, which in turn left the UI on "cancelling".
    final completed = Completer<FFmpegSession>();
    var lastPercent = -1;
    final started = await FFmpegKit.executeWithArgumentsAsync(
      args,
      (result) {
        if (!completed.isCompleted) completed.complete(result);
      },
      null,
      (statistics) {
        if (_cancelRequested || completed.isCompleted) return;
        if (onProgress != null && durationSec != null && durationSec > 0) {
          final value = (statistics.getTime() / (durationSec * 1000))
              .clamp(0.0, 0.99)
              .toDouble();
          final percent = (value * 100).floor();
          if (percent > lastPercent) {
            lastPercent = percent;
            onProgress(value);
          }
        }
      },
    );
    final sessionId = started.getSessionId();

    if (_cancelRequested) {
      try {
        await FFmpegKit.cancel(sessionId).timeout(const Duration(seconds: 3));
      } catch (_) {}
      // A replacement preview must not reuse/delete files while this short
      // native render is still running. Ordinary export cancellation is unchanged.
      if (_mixPreviewCompletion != null) await completed.future;
      throw const _AudioDescriptionCancelled();
    }

    // Race completion against the shared cancellation signal, but keep the
    // cancellation future side-effect free after normal completion. This
    // avoids a later cancellation (during upload/TTS) trying to cancel an
    // already-finished FFmpeg session from an earlier stage.
    final outcome = await Future.any<Object?>(<Future<Object?>>[
      completed.future.then<Object?>((value) => value),
      _cancelSignal.future.then<Object?>((_) => null),
    ]);
    if (outcome == null) {
      try {
        await FFmpegKit.cancel(sessionId).timeout(const Duration(seconds: 3));
      } catch (error) {
        await AppLogger.log(
          'Audio description mobile: FFmpeg targeted cancel warning '
          'label=$label session=$sessionId error=$error',
        );
      }
      if (_mixPreviewCompletion != null) await completed.future;
      throw const _AudioDescriptionCancelled();
    }
    final session = outcome as FFmpegSession;
    final code = await session.getReturnCode();
    _checkCancel();
    if (!ReturnCode.isSuccess(code)) {
      final logs = await session.getAllLogsAsString() ?? '';
      throw _AdProviderException(
        AdFailureKind.fileProcessingFailed,
        _short(logs),
      );
    }
    onProgress?.call(1.0);
    await AppLogger.log('Audio description mobile FFmpeg: $label complete');
  }

  Future<Directory> _createOperationDirectory() =>
      MediaExportDestinationService.createAudioDescriptionDirectory();

  static Future<void> cleanupResult(AiAudioDescriptionResult result) async {
    final parent = File(result.mp3Path).parent;
    try {
      if (await parent.exists()) {
        await parent.delete(recursive: true);
        await AppLogger.log(
          'Audio description mobile: exported result cleanup path="${parent.path}"',
        );
      }
    } catch (_) {}
  }

  void _checkCancel() {
    if (_cancelRequested) throw const _AudioDescriptionCancelled();
  }

  void _emit(
    void Function(AiAudioDescriptionProgress progress) callback,
    String stage,
    double value, {
    String? detail,
  }) {
    callback(
      AiAudioDescriptionProgress(
        stage,
        value.clamp(0.0, 1.0).toDouble(),
        detail: detail,
      ),
    );
  }

  double? _asDouble(Object? value) {
    if (value is num) return value.toDouble();
    return double.tryParse(value?.toString() ?? '');
  }

  String _safeBaseName(String value) {
    final cleaned = value.replaceAll(RegExp(r'[\\/:*?"<>|]+'), '_').trim();
    return cleaned.isEmpty ? 'video' : cleaned;
  }

  String _short(String value) {
    final flat = value.replaceAll(RegExp(r'\s+'), ' ').trim();
    return flat.length <= 600 ? flat : '${flat.substring(0, 600)}…';
  }
}

class _AudioDescriptionMixPreviewCache {
  const _AudioDescriptionMixPreviewCache({
    required this.key,
    required this.directory,
    required this.sourcePath,
    required this.narrationPath,
    required this.durationSec,
    required this.sourceStartSec,
    required this.narrationStartSec,
    required this.narrationDurationSec,
    required this.hasAudio,
  });

  final String key;
  final Directory directory;
  final String sourcePath;
  final String narrationPath;
  final double durationSec;
  final double sourceStartSec;
  final double narrationStartSec;
  final double narrationDurationSec;
  final bool hasAudio;
}

class _ProbeInfo {
  const _ProbeInfo({required this.durationSec, required this.hasAudio});
  final double durationSec;
  final bool hasAudio;
}

class _SafeSlot {
  const _SafeSlot({
    required this.id,
    required this.start,
    required this.end,
    required this.mandatory,
    required this.maxWords,
    required this.partitionIndex,
    required this.partitionCount,
  });
  final String id;
  final double start;
  final double end;
  final bool mandatory;
  final int maxWords;
  final int partitionIndex;
  final int partitionCount;

  Map<String, Object?> toJson() => <String, Object?>{
        'slot_id': id,
        'start_time_sec': double.parse(start.toStringAsFixed(3)),
        'end_time_sec': double.parse(end.toStringAsFixed(3)),
        'duration_sec': double.parse((end - start).toStringAsFixed(3)),
        'mandatory': mandatory,
        'max_words': maxWords,
      };
}

class _GeneratedDescription {
  const _GeneratedDescription({
    required this.slotId,
    required this.slotStart,
    required this.slotEnd,
    required this.requestedStart,
    required this.requestedEnd,
    required this.evidenceTime,
    required this.text,
    required this.mandatory,
  });

  final String slotId;
  final double slotStart;
  final double slotEnd;
  final double requestedStart;
  final double requestedEnd;
  final double? evidenceTime;
  final String text;
  final bool mandatory;

  Map<String, Object?> toCheckpoint() => <String, Object?>{
        'slot_id': slotId,
        'slot_start': slotStart,
        'slot_end': slotEnd,
        'requested_start': requestedStart,
        'requested_end': requestedEnd,
        if (evidenceTime != null) 'evidence_time': evidenceTime,
        'text': text,
        'mandatory': mandatory,
      };

  static _GeneratedDescription? fromCheckpoint(Map<dynamic, dynamic> item) {
    double? number(Object? value) => value is num
        ? value.toDouble()
        : double.tryParse('${value ?? ''}');
    final slotId = '${item['slot_id'] ?? ''}'.trim();
    final text = '${item['text'] ?? ''}'.trim();
    final slotStart = number(item['slot_start']);
    final slotEnd = number(item['slot_end']);
    final requestedStart = number(item['requested_start']);
    final requestedEnd = number(item['requested_end']);
    final evidence = number(item['evidence_time']);
    if (slotId.isEmpty || text.isEmpty || slotStart == null || slotEnd == null ||
        requestedStart == null || requestedEnd == null) {
      return null;
    }
    return _GeneratedDescription(
      slotId: slotId,
      slotStart: slotStart,
      slotEnd: slotEnd,
      requestedStart: requestedStart,
      requestedEnd: requestedEnd,
      evidenceTime: evidence,
      text: text,
      mandatory: item['mandatory'] == true,
    );
  }

  _GeneratedDescription copyWith({String? text}) => _GeneratedDescription(
        slotId: slotId,
        slotStart: slotStart,
        slotEnd: slotEnd,
        requestedStart: requestedStart,
        requestedEnd: requestedEnd,
        evidenceTime: evidenceTime,
        text: text ?? this.text,
        mandatory: mandatory,
      );
}

class _Placement {
  _Placement.included({
    this.ttsSpeedOverride,
    required this.description,
    required this.ttsPath,
    required this.ttsDuration,
    required this.originalStart,
    required this.extraPause,
  })  : included = true,
        reason = null,
        finalStart = 0,
        finalEnd = 0;

  _Placement.excluded(this.description, this.reason, [double duration = 0])
      : ttsSpeedOverride = null,
        included = false,
        ttsPath = null,
        ttsDuration = duration,
        originalStart = description.slotStart,
        extraPause = 0,
        finalStart = 0,
        finalEnd = 0;

  final double? ttsSpeedOverride;
  final _GeneratedDescription description;
  final bool included;
  final String? reason;
  final String? ttsPath;
  final double ttsDuration;
  final double originalStart;
  final double extraPause;
  double finalStart;
  double finalEnd;

  Map<String, Object?> toJson() => <String, Object?>{
        'slot_id': description.slotId,
        'slot_start_sec': description.slotStart,
        'slot_end_sec': description.slotEnd,
        if (description.evidenceTime != null)
          'evidence_time_sec': description.evidenceTime,
        'description_text': description.text,
        'mandatory': description.mandatory,
        'included': included,
        'excluded_reason': reason,
        'tts_duration_sec': ttsDuration,
        'original_start_sec': originalStart,
        'output_start_sec': included ? finalStart : null,
        'output_end_sec': included ? finalEnd : null,
        'extended_pause_sec': extraPause,
      };
}

class _ParsedGemini {
  const _ParsedGemini({
    required this.descriptions,
    required this.glossary,
    this.parseOk = true,
    this.salvaged = false,
    this.verifiedNonverbalIds = const <String>{},
  });
  final List<_GeneratedDescription> descriptions;
  final List<Map<String, Object?>> glossary;
  final bool parseOk;
  final bool salvaged;
  final Set<String> verifiedNonverbalIds;
}

class _AiGenerationResult {
  const _AiGenerationResult({
    required this.text,
    required this.model,
    required this.rawResponse,
  });
  final String text;
  final String model;
  final Object? rawResponse;
}

class _BriefVisualRetryResult {
  const _BriefVisualRetryResult({
    required this.descriptions,
    required this.glossary,
    required this.model,
  });
  final List<_GeneratedDescription> descriptions;
  final List<Map<String, Object?>> glossary;
  final String model;
}

class _ChunkProcessResult {
  const _ChunkProcessResult({required this.parsed, required this.model});
  final _ParsedGemini parsed;
  final String model;
}

class _AdCheckpoint {
  const _AdCheckpoint({
    required this.path,
    required this.completedChunks,
    required this.customInstructions,
    required this.model,
    required this.keepCharacterCatalog,
    required this.characterCatalogName,
    required this.descriptions,
    required this.glossary,
    this.approvedNonverbalIds = const <String>{},
  });
  final String path;
  final int completedChunks;
  final String customInstructions;
  final String model;
  final bool keepCharacterCatalog;
  final String? characterCatalogName;
  final List<_GeneratedDescription> descriptions;
  final List<Map<String, Object?>> glossary;
  final Set<String> approvedNonverbalIds;
}

class _AdProviderException implements Exception {
  const _AdProviderException(
    this.kind,
    this.message, {
    this.statusCode,
    this.providerCode,
  });
  final AdFailureKind kind;
  final String message;
  final int? statusCode;
  final String? providerCode;

  @override
  String toString() => 'AD_PROVIDER_${kind.name.toUpperCase()}: $message';
}

class _GeminiFileProcessingException implements Exception {
  const _GeminiFileProcessingException({this.providerCode, this.state = 'FAILED'});
  final String? providerCode;
  final String state;

  @override
  String toString() =>
      'GEMINI_FILE_PROCESSING_FAILED state=$state code=${providerCode ?? 'unknown'}';
}

class _GeminiUpload {
  const _GeminiUpload({required this.name, required this.uri});
  final String name;
  final String uri;
}

class _AudioDescriptionCancelled implements Exception {
  const _AudioDescriptionCancelled();
  @override
  String toString() => 'AUDIO_DESCRIPTION_CANCELLED';
}

class AudioDescriptionResumeUnavailableException implements Exception {
  const AudioDescriptionResumeUnavailableException();
  @override
  String toString() => 'AUDIO_DESCRIPTION_RESUME_UNAVAILABLE';
}

class _GeminiPromptBundle {
  const _GeminiPromptBundle({
    required this.systemInstruction,
    required this.userPrompt,
    this.characterReferences = false,
  });

  final bool characterReferences;
  final String systemInstruction;
  final String userPrompt;
}

class _WindowsPromptLanguage {
  const _WindowsPromptLanguage(
    this.name,
    this.descriptionExample,
    this.glossaryExample,
  );

  final String name;
  final String descriptionExample;
  final String glossaryExample;
}
