import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:sonarpad_mobile_starter/l10n/app_localizations.dart';
import 'package:sonarpad_mobile_starter/media_build.dart';
import 'package:sonarpad_mobile_starter/services/recording_feature_access.dart';

void main() {
  test('global recording service exposes active output state', () {
    final source =
        File('lib/services/global_recording_service.dart').readAsStringSync();
    expect(source, contains('enum GlobalRecordingOutputState'));
    expect(source, contains('GlobalRecordingOutputState outputStateFor(File file)'));
    expect(source, contains('GlobalRecordingOutputState.scheduledPending'));
    expect(source, contains('pendingScheduledOutput({required bool includeVideo})'));
    expect(source, contains('scheduledStartForOutput(File file)'));
    expect(source, contains('activeOutput.path != file.path'));
    expect(source, contains('GlobalRecordingOutputState.scheduledRecording'));
  });

  test('TV and radio recordings label and block the active output', () {
    for (final path in [
      'lib/screens/tv_recordings_screen.dart',
      'lib/screens/radio_recordings_screen.dart',
    ]) {
      final source = File(path).readAsStringSync();
      expect(source, contains('_globalRecordingService.addListener('), reason: path);
      expect(source, contains('_globalRecordingService.removeListener('), reason: path);
      expect(source, contains('scheduledRecordingPendingStatus'), reason: path);
      expect(source, contains('recordingCannotOpenBeforeScheduledStart'), reason: path);
      expect(source, contains('scheduledRecordingInProgressStatus'), reason: path);
      expect(source, contains('recordingCannotOpenWhileInProgress'), reason: path);
      expect(source, contains('pendingScheduledOutput(includeVideo:'), reason: path);
      expect(source, contains('value: _recordingStatus('), reason: path);
      expect(source, contains('subtitle: status == null ? null : Text(status)'), reason: path);
      expect(
        source,
        contains('if (_recordingState(file) != GlobalRecordingOutputState.none)'),
        reason: path,
      );
    }
  });

  test('recording access requires the full edition, Italian and a valid code', () {
    for (final locale in AppLocalizations.supportedLocales) {
      final language = locale.languageCode;
      expect(RecordingFeatureAccess.canAccessRecordings(language, false), isFalse);
      expect(RecordingFeatureAccess.canAccessRecordings(language, true), mediaEnabled && language == 'it');
    }
  });

  test('the player hides pending schedules and guards cancellation', () {
    final player = File('lib/screens/radio_player_screen.dart')
        .readAsStringSync()
        .replaceAll(RegExp(r'\s+'), ' ');
    expect(player, contains('_canScheduleRecording => RecordingFeatureAccess.canAccessRecordings('));
    expect(player, contains('_hasPendingScheduledRecording => _canScheduleRecording &&'));
    expect(player, contains('if (!mounted || !_hasPendingScheduledRecording) return;'));
    expect(player, contains('_scheduledRecordingSummary { if (!_canScheduleRecording) return null;'));
  });

  test('pending radio and TV rows expose one cancel action and a visual button', () {
    for (final kind in ['radio', 'tv']) {
      final source = File('lib/screens/${kind}_recordings_screen.dart')
          .readAsStringSync()
          .replaceAll(RegExp(r'\s+'), ' ');
      expect(source, contains('await RecordingFeatureAccess.isUnlocked()'));
      expect(source, contains('_canAccessRecordings => RecordingFeatureAccess.canAccessRecordings('));
      expect(source, contains(': !_canAccessRecordings ? Center(child: Text(l10n.noRecordings))'));
      expect(source, contains('if (!mounted || !_canAccessRecordings) return;'));
      expect(source, contains("if (isPending) AccessibleCustomAction( id: 'cancel_schedule', label: l10n.radioScheduleCancelAction,"));
      expect(source, contains("visualActions: isPending ? [ AccessibleVisualAction( id: 'cancel_schedule', label: l10n.radioScheduleCancelAction,"));
      expect(source, contains("event.action == 'cancel_schedule') { _cancelScheduledRecording(file);"));
      expect(source, contains('if (isPending) CustomSemanticsAction( label: l10n.radioScheduleCancelAction,'));
      expect(source, contains('trailing: isPending ? ExcludeSemantics( child: IconButton('));
      expect(source, contains('_globalRecordingService.cancelPendingScheduleForOutput(file)'));
    }
  });

  test('every locale contains recording-in-progress messages', () {
    final files = Directory('lib/l10n')
        .listSync()
        .whereType<File>()
        .where((file) => RegExp(r'app_[A-Za-z_]+\.arb$').hasMatch(file.path));
    for (final file in files) {
      final arb = jsonDecode(file.readAsStringSync()) as Map<String, dynamic>;
      for (final key in [
        'recordingInProgressStatus',
        'scheduledRecordingPendingStatus',
        'radioScheduleCancelAction',
        'radioScheduledRecordingCancelled',
        'scheduledRecordingInProgressStatus',
        'recordingCannotOpenBeforeScheduledStart',
        'recordingCannotOpenWhileInProgress',
      ]) {
        expect((arb[key] as String?)?.trim(), isNotEmpty,
            reason: '${file.path}: $key');
      }
    }
  });
}
