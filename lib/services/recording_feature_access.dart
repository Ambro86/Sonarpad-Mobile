import '../media_build.dart';
import 'package:flutter/foundation.dart';

import 'app_settings_service.dart';
import 'raiplay_service.dart';
import 'raiplay_sound_service.dart';
import 'tv_service.dart';

/// Central access check for recording features that must stay hidden unless
/// the user has explicitly unlocked Sonarpad extra features.
class RecordingFeatureAccess {
  const RecordingFeatureAccess._();

  static bool get requiresOnlineMediaCode =>
      defaultTargetPlatform == TargetPlatform.iOS;

  static bool canAccessOnlineMedia(bool unlocked) =>
      mediaEnabled && (!requiresOnlineMediaCode || unlocked);

  static bool canAccessRecordings(String localeName, bool unlocked) =>
      mediaEnabled && localeName == 'it' && unlocked;

  static bool isCodeValid(String code) => mediaEnabled && isStreamingCodeValid(code);

  static bool isStreamingCodeValid(String code) {
    if (!italianStreamingEnabled) return false;
    final trimmed = code.trim();
    if (trimmed.isEmpty) return false;
    return TvService().isSecretCodeValid(trimmed) ||
        RaiPlayService().isSecretCodeValid(trimmed) ||
        RaiPlaySoundService().isSecretCodeValid(trimmed);
  }

  static Future<bool> isUnlocked() async {
    final code = await AppSettingsService().getTvSecretCode();
    return isCodeValid(code);
  }
}
