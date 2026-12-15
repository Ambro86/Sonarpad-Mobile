import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../models/radio_station.dart';
import '../services/global_recording_service.dart';
import '../services/recording_feature_access.dart';
import 'tv_recording_schedule_action.dart';

bool canScheduleRadioRecording(
  AppLocalizations l10n,
  bool recordingFeatureUnlocked,
) => RecordingFeatureAccess.canAccessRecordings(
  l10n.localeName,
  recordingFeatureUnlocked,
);

GlobalRecordingTarget radioRecordingTargetForStation(RadioStation station) =>
    GlobalRecordingTarget(
      id: 'radio:${station.streamUrl}',
      stationName: station.name,
      streamUrl: station.streamUrl,
      includeVideo: false,
    );

Future<void> showRadioScheduleRecordingAction(
  BuildContext context,
  RadioStation station,
) async {
  if (!await RecordingFeatureAccess.isUnlocked()) return;
  if (!context.mounted || AppLocalizations.of(context).localeName != 'it') {
    return;
  }
  await showRecordingScheduleDialog(
    context,
    radioRecordingTargetForStation(station),
  );
}
