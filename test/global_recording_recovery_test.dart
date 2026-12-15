import 'dart:convert';
import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sonarpad_mobile_starter/services/global_recording_service.dart';
import 'package:sonarpad_mobile_starter/services/protected_wakelock.dart';
import 'package:sonarpad_mobile_starter/services/tv_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late bool awake;
  late WakeLockCoordinator wakeLock;
  setUp(() {
    SharedPreferences.setMockInitialValues({});
    awake = false;
    wakeLock = WakeLockCoordinator(
      read: () async => awake,
      write: (value) async {
        awake = value;
      },
    );
  });
  Future<void> settle() =>
      Future<void>.delayed(const Duration(milliseconds: 30));
  GlobalRecordingTarget target() => GlobalRecordingTarget(
    id: 'tv8',
    stationName: 'TV8',
    streamUrl: 'https://example.test/live.m3u8',
    includeVideo: true,
    tvChannel: TvChannel(
      name: 'TV8',
      url: 'https://example.test/live.m3u8',
      category: 'TV',
      tvgId: 'Tv8.it',
      httpUserAgent: 'test-agent',
    ),
  );
  Future<String> save(
    GlobalRecordingService service,
    DateTime start,
    DateTime end,
  ) async {
    await service.schedule(
      target: target(),
      start: start,
      end: end,
      title: 'Programme',
    );
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(GlobalRecordingService.scheduleStorageKey)!;
  }

  test(
    'pending schedule holds screen independently and cancellation clears storage',
    () async {
      final service = GlobalRecordingService.forTesting(wakeLock: wakeLock);
      final now = DateTime.now();
      await save(
        service,
        now.add(const Duration(hours: 1)),
        now.add(const Duration(hours: 2)),
      );
      await wakeLock.toggle(false);
      expect(awake, isTrue);
      expect(service.hasPendingScheduleFor('tv8'), isTrue);
      service.cancelSchedule();
      await settle();
      expect(awake, isFalse);
      expect(
        (await SharedPreferences.getInstance()).getString(
          GlobalRecordingService.scheduleStorageKey,
        ),
        isNull,
      );
    },
  );
  for (final video in [false, true]) {
    test('cancel only the pending ${video ? "TV" : "radio"} row', () async {
      final service = GlobalRecordingService.forTesting(wakeLock: wakeLock);
      addTearDown(() => service.cancelSchedule());
      final station = video
          ? target()
          : const GlobalRecordingTarget(
              id: 'radio:test',
              stationName: 'Test radio',
              streamUrl: 'https://example.test/live.mp3',
              includeVideo: false,
            );
      final start = DateTime.now().add(const Duration(hours: 1));
      await service.schedule(
        target: station,
        start: start,
        end: start.add(const Duration(hours: 1)),
      );
      final old = service.pendingScheduledOutput(includeVideo: video)!;
      await service.schedule(
        target: station,
        start: start.add(const Duration(minutes: 5)),
        end: start.add(const Duration(hours: 1)),
      );
      final current = service.pendingScheduledOutput(includeVideo: video)!;
      expect(service.cancelPendingScheduleForOutput(old), isFalse);
      expect(service.cancelPendingScheduleForOutput(File('saved.mp3')), isFalse);
      expect(service.hasPendingScheduleFor(station.id), isTrue);
      var refreshes = 0;
      service.addListener(() => refreshes++);
      expect(service.cancelPendingScheduleForOutput(current), isTrue);
      expect(service.cancelPendingScheduleForOutput(current), isFalse);
      expect(refreshes, 1);
      expect(service.pendingScheduledOutput(includeVideo: video), isNull);
      await settle();
      expect(awake, isFalse);
      final prefs = await SharedPreferences.getInstance();
      expect(prefs.containsKey(GlobalRecordingService.scheduleStorageKey), isFalse);
    });
  }

  test(
    'restart restores future schedule and all TV resolver metadata',
    () async {
      final now = DateTime.now();
      final first = GlobalRecordingService.forTesting(wakeLock: wakeLock);
      final raw = await save(
        first,
        now.add(const Duration(hours: 1)),
        now.add(const Duration(hours: 2)),
      );
      first.cancelSchedule();
      await settle();
      SharedPreferences.setMockInitialValues({
        GlobalRecordingService.scheduleStorageKey: raw,
      });
      final restored = GlobalRecordingService.forTesting(wakeLock: wakeLock);
      expect(await restored.restoreSchedule(), isNull);
      expect(restored.hasPendingScheduleFor('tv8'), isTrue);
      expect(awake, isTrue);
      final data = jsonDecode(
        (await SharedPreferences.getInstance()).getString(
          GlobalRecordingService.scheduleStorageKey,
        )!,
      );
      expect(data['tvChannel']['tvg_id'], 'Tv8.it');
      expect(data['tvChannel']['http_user_agent'], 'test-agent');
      restored.cancelSchedule();
      await settle();
    },
  );
  test(
    'ongoing programme resumes once; expired programme never starts',
    () async {
      final now = DateTime.now();
      final first = GlobalRecordingService.forTesting(wakeLock: wakeLock);
      final raw = await save(
        first,
        now.add(const Duration(hours: 1)),
        now.add(const Duration(hours: 2)),
      );
      first.cancelSchedule();
      await settle();
      final data = jsonDecode(raw) as Map<String, dynamic>;
      data['start'] = now
          .subtract(const Duration(minutes: 10))
          .toIso8601String();
      data['end'] = now.add(const Duration(hours: 1)).toIso8601String();
      SharedPreferences.setMockInitialValues({
        GlobalRecordingService.scheduleStorageKey: jsonEncode(data),
      });
      var starts = 0;
      var announcements = 0;
      late void Function() firstMedia;
      final restored = GlobalRecordingService.forTesting(
        wakeLock: wakeLock,
        startRecording: (target, title, onFirstMedia) async {
          firstMedia = onFirstMedia;
          starts++;
          expect(target.tvChannel!.tvgId, 'Tv8.it');
          expect(title, 'Programme');
          return File('test-recording.mp4');
        },
      );
      restored.onScheduledRecordingStarted = () => announcements++;
      await restored.restoreSchedule();
      await restored.restoreSchedule();
      await settle();
      expect(starts, 1);
      final row = restored.pendingScheduledOutput(includeVideo: true)!;
      expect(restored.cancelPendingScheduleForOutput(row), isFalse);
      expect(restored.hasAnySchedule, isTrue);
      expect(announcements, 0);
      firstMedia();
      expect(announcements, 1);
      restored.cancelSchedule();
      firstMedia();
      expect(announcements, 1);
      await settle();
      data['end'] = now.subtract(const Duration(minutes: 1)).toIso8601String();
      SharedPreferences.setMockInitialValues({
        GlobalRecordingService.scheduleStorageKey: jsonEncode(data),
      });
      final expired = GlobalRecordingService.forTesting(
        wakeLock: wakeLock,
        startRecording: (_, _, _) async {
          starts++;
          return File('unexpected.mp4');
        },
      );
      expect(await expired.restoreSchedule(), 'Programme');
      await settle();
      expect(starts, 1);
      expect(awake, isFalse);
      expect(expired.hasAnySchedule, isFalse);
      expect(
        (await SharedPreferences.getInstance()).getString(
          GlobalRecordingService.scheduleStorageKey,
        ),
        isNull,
      );
    },
  );
}
