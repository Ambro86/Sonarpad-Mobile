import 'dart:async';
import 'package:ffmpeg_kit_flutter_new/ffmpeg_kit.dart';
import 'package:ffmpeg_kit_flutter_new/return_code.dart';
import 'dart:io';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:sonarpad_mobile_starter/screens/libra_reading_test_dialog.dart';
import 'package:sonarpad_mobile_starter/l10n/app_localizations.dart';
import 'package:just_audio/just_audio.dart';
import 'package:sonarpad_mobile_starter/services/app_settings_service.dart';
import 'package:sonarpad_mobile_starter/services/ai_audiodescription_service.dart';
import 'package:sonarpad_mobile_starter/services/audiobook_export_service.dart';
import 'package:sonarpad_mobile_starter/services/audiobook_voice.dart';
import 'package:sonarpad_mobile_starter/tts/edge_tts_bridge.dart';
import 'package:sonarpad_mobile_starter/tts/libra_model.dart';
import 'package:sonarpad_mobile_starter/tts/libra_native.dart';
import 'package:sonarpad_mobile_starter/tts/libra_pcm_playback.dart';
import 'package:sonarpad_mobile_starter/tts/libra_reading.dart';
import 'package:sonarpad_mobile_starter/tts/libra_reading_probe.dart';
import 'package:sonarpad_mobile_starter/services/audio_player_service.dart';
import 'package:sonarpad_mobile_starter/utils/app_logger.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  testWidgets('Libra fits a real audio description before dialogue', (_) async {
    if (!await LibraModel.ready()) await LibraInstall().run((_) {});
    const text = 'Ciao, questa è una prova.';
    final service = AiAudioDescriptionService();
    Future<AudioDescriptionProjectPreview> preview(double gap) =>
        service.previewProjectDescription(
          index: 0, text: text,
          project: AudioDescriptionEditableProject(
            projectPath: '', createdAtUtc: '', updatedAtUtc: '', sourcePath: '',
            outputMp3Path: '', sourceDurationSec: 20, outputDurationSec: 20,
            languageCode: 'it', verbosity: 'standard', allowExtendedPauses: false,
            recognizeCharacters: false, recognizeScreenText: false, geminiModel: '',
            ttsEngine: 'libra', ttsVoice: 'libra:Nina', systemLanguage: 'it-IT',
            systemVoice: null, edgeLanguage: 'it-IT', ttsSpeed: 1, ttsPitch: 1,
            duckingDb: -12, fadeMs: 150, excludedDescriptions: const [],
            protectedIntervals: [AudioDescriptionProjectInterval(startSec: gap, endSec: 20)],
            descriptions: const [AudioDescriptionProjectItem(
              id: 1, text: text, originalText: text, renderedText: text, modified: false,
              geminiStartSec: 0, visualEvidenceTimeSec: 0, sourceStartSec: 0,
              outputStartSec: 0, outputEndSec: 0, ttsDurationSec: 0,
              extendedPause: false, extendedPauseDurationSec: 0,
              duckStartSec: null, duckEndSec: null,
            )],
          ),
        );
    final normal = await preview(18);
    addTearDown(() async {
      final file = File(normal.path);
      if (await file.exists()) await file.delete();
    });
    expect(normal.durationSec, greaterThan(1));
    expect(normal.ttsSpeedOverride, isNull);
    final gap = normal.durationSec / 1.17;
    final fitted = await preview(gap);
    expect(fitted.ttsSpeedOverride, 1.20);
    expect(fitted.durationSec, lessThanOrEqualTo(gap + 0.010));
    debugPrint('Libra Nina: normal=${normal.durationSec}s gap=${gap}s '
        'fitted=${fitted.durationSec}s speed=${fitted.ttsSpeedOverride}');
    await expectLater(preview(normal.durationSec / 2),
        throwsA(isA<AudioDescriptionProjectTooLongException>()));
  }, skip: !const bool.fromEnvironment('LIBRA_DEVICE_TEST'),
    timeout: const Timeout(Duration(minutes: 5)));

  testWidgets(
    'installs FP32 Libra, synthesizes Italian and plays it locally',
    (_) async {
      if (!await LibraModel.ready()) await LibraInstall().run((_) {});
      expect(await LibraModel.ready(), isTrue);
      final bridge = EdgeTtsBridge();
      final settings = AppSettingsService();
      for (final voice in ['Nina', 'Omar']) {
        await settings.saveLibraSettings(voice, 'it');
        final player = AudioPlayer();
        addTearDown(player.dispose);
        final watch = Stopwatch()..start();
        final file = await bridge.speakToFile(
          text: 'Ciao, questa è una prova.',
          voice: 'libra:$voice',
        );
        watch.stop();
        addTearDown(() => file.delete());
        final pcm = (await file.readAsBytes()).buffer.asByteData();
        final length = pcm.getUint32(40, Endian.little);
        expect(length, pcm.lengthInBytes - 44);
        expect(pcm.getUint32(24, Endian.little), 24000);
        expect(length, greaterThan(24000));
        expect(
          [
            for (var i = 44; i < pcm.lengthInBytes; i += 24)
              pcm.getInt16(i, Endian.little).abs(),
          ].reduce((a, b) => a > b ? a : b),
          greaterThan(500),
        );
        final duration = await player.setFilePath(file.path);
        expect(duration!.inMilliseconds, greaterThan(500));
        final digest = sha256.convert(
          Uint8List.view(pcm.buffer, pcm.offsetInBytes + 44, length),
        );
        debugPrint(
          'LIBRA_TEST $voice: ${duration.inMilliseconds} ms audio, '
          '${watch.elapsedMilliseconds} ms synthesis, PCM SHA-256 $digest',
        );
        final completed = player.processingStateStream.firstWhere(
          (state) => state == ProcessingState.completed,
        );
        await Future.wait([
          completed,
          player.play(),
        ]).timeout(const Duration(seconds: 30));
        await player.stop();
      }
      final interrupted = expectLater(
        bridge.speakToFile(
          text: 'Interrompi questa frase durante la lettura.',
          voice: 'libra:Nina',
        ),
        throwsA(predicate((e) => e.toString().contains('CANCELLED'))),
      );
      await Future<void>.delayed(const Duration(milliseconds: 300));
      bridge.cancelGeminiSpeech();
      await interrupted;
      final adjusted = await bridge.speakToFile(
        text: 'Ciao.',
        voice: 'libra:Nina',
        speed: 1.2,
        pitch: 0.9,
      );
      addTearDown(() => adjusted.delete());
      final player = AudioPlayer();
      addTearDown(player.dispose);
      expect(
        (await player.setFilePath(adjusted.path))!.inMilliseconds,
        greaterThan(100),
      );
      final book = await AudiobookExportService().export(
        selection: await AudiobookVoice.defaults(settings, 'libra'),
        text: 'Prima frase. Seconda frase.',
        title: 'Libra offline',
        outputDirectory: adjusted.parent.path,
        format: AudiobookExportFormat.mp3,
      );
      addTearDown(() => book.delete());
      final duration = await player.setFilePath(book.path);
      expect(duration!.inMilliseconds, greaterThan(1000));
      debugPrint('LIBRA_TEST MP3: ${duration.inMilliseconds} ms');
      const muted = AudiobookVoice(engine: 'libra', voice: 'libra:Nina',
          language: 'it', pitch: 1.2, volume: 0);
      await muted.save();
      final m4b = await AudiobookExportService().export(
        text: 'Una breve prova.', title: 'Volume Libra', outputDirectory: adjusted.parent.path,
        format: AudiobookExportFormat.m4b,
      );
      addTearDown(() => m4b.delete());
      final pcmFile = File('${m4b.path}.pcm');
      addTearDown(() => pcmFile.delete());
      final session = await FFmpegKit.executeWithArguments(['-y', '-i', m4b.path,
        '-f', 's16le', pcmFile.path]);
      expect(ReturnCode.isSuccess(await session.getReturnCode()), isTrue);
      final samples = await pcmFile.readAsBytes();
      expect(samples.length, greaterThan(24000));
      expect(samples.every((byte) => byte == 0), isTrue);

    },
    skip: !const bool.fromEnvironment('LIBRA_DEVICE_TEST'),
    timeout: const Timeout(Duration(minutes: 30)),
  );
  testWidgets(
    'ordered live news playback with shared FP32 sessions',
    (_) async {
      final tts = EdgeTtsBridge();
      final player = AudioPlayerService();
      addTearDown(player.dispose);
      final settings = AppSettingsService();
      await settings.saveLibraSettings('Nina', 'it');
      await settings.saveTtsSpeed(1);
      await settings.saveTtsPitch(1);
      const voice = 'libra:Nina';
      const phrases = libraTestArticle;
      // Simulate the old news producer: one phrase at a time, already running
      // while the player consumes its previous file.
      final before = StreamController<File>();
      final watch = Stopwatch();
      final reference = <Uint8List>[];
      Future<void> warm(bool parallel) async {
        final file = parallel
            ? await tts
                  .libraReadingFiles(['Prova.'], voice, active: () => true)
                  .single
            : await tts.speakToFile(text: 'Prova.', voice: voice);
        await file.delete();
      }

      await warm(false);
      watch.start();
      final producer = Future<void>(() async {
        try {
          for (final phrase in phrases) {
            final file = await tts.speakToFile(text: phrase, voice: voice);
            reference.add(await file.readAsBytes());
            before.add(file);
          }
        } catch (e, st) {
          before.addError(e, st);
        } finally {
          await before.close();
        }
      });
      final baseline = <int>[];
      var lastEnd = 0;
      await for (final file in before.stream) {
        baseline.add(watch.elapsedMilliseconds - lastEnd);
        await player.playFilesSequentially([file], resetAfterCompletion: false);
        lastEnd = watch.elapsedMilliseconds;
        await file.delete();
      }
      await producer;
      debugPrint('LIBRA_NEWS serial readyWaitMs=$baseline totalMs=$lastEnd');
      await warm(true);
      final indices = <int>[];
      watch.reset();
      await playLibraReading(
        sentences: phrases.indexed,
        tts: tts,
        audio: player,
        voice: voice,
        title: 'Notizie',
        active: () => true,
        paused: () => false,
        onStarted: indices.add,
      );
      expect(indices, List.generate(phrases.length, (i) => i));
      final wait = RegExp(r'\[Libra\] live sentence=\d+ readyWaitMs=(\d+)')
          .allMatches(await AppLogger.readLogs())
          .map((m) => int.parse(m[1]!))
          .toList();
      debugPrint(
        'LIBRA_NEWS parallel readyWaitMs=${wait.sublist(wait.length - phrases.length)} totalMs=${watch.elapsedMilliseconds}',
      );
      var compared = 0, peakError = 0;
      await for (final file in tts.libraReadingFiles(
        phrases,
        voice,
        active: () => true,
      )) {
        final bytes = await file.readAsBytes();
        final original = reference[compared++];
        expect(bytes.length, original.length);
        expect(bytes.sublist(0, 44), original.sublist(0, 44));
        final current = ByteData.sublistView(bytes),
            baseline = ByteData.sublistView(original);
        for (var i = 44; i < bytes.length; i += 2) {
          final delta =
              (current.getInt16(i, Endian.little) -
                      baseline.getInt16(i, Endian.little))
                  .abs();
          if (delta > peakError) peakError = delta;
        }
        await file.delete();
      }
      debugPrint(
        'LIBRA_NEWS same length and WAV format, max int16 difference=$peakError',
      );
      expect(compared, phrases.length);
      expect(peakError, lessThanOrEqualTo(1));
      final progressive = LibraPcmPlayback();
      final pcmBySentence = [
        for (final _ in phrases) BytesBuilder(copy: false),
      ];
      var pieces = 0;
      try {
        await for (final file in tts.libraReadingFiles(
          phrases,
          voice,
          active: () => true,
          progressive: progressive,
        )) {
          final bytes = await file.readAsBytes();
          pcmBySentence[progressive.sentence].add(
            Uint8List.sublistView(bytes, 44),
          );
          pieces++;
          await file.delete();
        }
      } finally {
        await progressive.dispose();
      }
      for (var i = 0; i < reference.length; i++) {
        final actual = ByteData.sublistView(pcmBySentence[i].takeBytes());
        final original = ByteData.sublistView(reference[i], 44);
        expect(actual.lengthInBytes, original.lengthInBytes);
        var maxError = 0;
        for (var j = 0; j < actual.lengthInBytes; j += 2) {
          final delta =
              (actual.getInt16(j, Endian.little) -
                      original.getInt16(j, Endian.little))
                  .abs();
          if (delta > maxError) maxError = delta;
        }
        expect(maxError, lessThanOrEqualTo(1), reason: 'PCM of sentence $i');
      }
      debugPrint(
        'LIBRA_NEWS progressive pieces=$pieces all sentence PCM verified',
      );
      var active = true;
      final received = <File>[];
      await for (final file in tts.libraReadingFiles(
        phrases,
        voice,
        active: () => active,
      )) {
        received.add(file);
        active = false;
        tts.cancelGeminiSpeech();
        await file.delete();
      }
      expect(received, hasLength(1));
      expect(
        await received.first.parent
            .list()
            .where((e) => e.path.endsWith('.wav.cancel'))
            .isEmpty,
        isTrue,
      );
      final playlistIndices = <int>[];
      await playLibraReading(
        sentences: [(3, phrases[0]), (5, '|'), (7, phrases[2])],
        tts: tts,
        audio: player,
        voice: voice,
        title: 'Documento',
        playlist: true,
        active: () => true,
        paused: () => false,
        onStarted: playlistIndices.add,
      );
      expect(playlistIndices, [3, 7]);
      var isPaused = false, isActive = true;
      final selection = Completer<void>();
      final spoken = <int>[];
      final reading = playLibraReading(
        sentences: phrases.indexed,
        tts: tts,
        audio: player,
        voice: voice,
        title: 'Pausa',
        playlist: true,
        active: () => isActive,
        paused: () => isPaused,
        onStarted: (index) {
          spoken.add(index);
          if (!selection.isCompleted) selection.complete();
        },
      );
      await selection.future.timeout(const Duration(seconds: 45));
      await Future<void>.delayed(const Duration(milliseconds: 350));
      isPaused = true;
      await player.pause();
      final position = player.position;
      await Future<void>.delayed(const Duration(milliseconds: 600));
      expect((player.position - position).abs().inMilliseconds, lessThan(150));
      expect(spoken, [0]);
      isPaused = false;
      final resumed = player.play();
      await Future<void>.delayed(const Duration(milliseconds: 350));
      isActive = false;
      tts.cancelGeminiSpeech();
      await player.stop();
      await resumed;
      await reading.timeout(const Duration(seconds: 20));
      expect(spoken, [0]);
      await warm(true);
    },
    skip: !const bool.fromEnvironment('LIBRA_DEVICE_TEST'),
    timeout: const Timeout(Duration(minutes: 25)),
  );
  testWidgets(
    'mobile queues one complete synthesized WAV per utterance',
    (_) async {
      if (!await LibraModel.ready()) await LibraInstall().run((_) {});
      final settings = AppSettingsService();
      await settings.saveLibraSettings('Nina', 'it');
      await settings.saveTtsSpeed(1);
      await settings.saveTtsPitch(1);
      final player = AudioPlayerService();
      addTearDown(player.dispose);
      final marker =
          'Libra whole utterance test ${DateTime.now().microsecondsSinceEpoch}';
      await AppLogger.log(marker);
      final spoken = <int>[];
      final probe = LibraReadingProbe(player);
      final pass = 'whole-${LibraWorker.readAheadLimit}';
      try {
        await playLibraReading(
          sentences: libraTestArticle.indexed,
          tts: EdgeTtsBridge(),
          audio: player,
          voice: 'libra:Nina',
          title: 'Notizie',
          playlist: true,
          active: () => true,
          paused: () => false,
          onStarted: spoken.add,
          probe: probe,
        );
      } finally {
        await probe.finish(pass, completed: spoken.length == libraTestArticle.length);
      }
      final log = (await AppLogger.readLogs()).split(marker).last;
      debugPrint(log.split('\n').lastWhere((line) => line.contains('readingTest pass=$pass ')));
      final ready = {
        for (final m in RegExp(
          r'request=([\w-]+) ready elapsedMs=\d+ bytes=(\d+)',
        ).allMatches(log))
          m[1]!: m[2]!,
      };
      final chunks = RegExp(
        r'stream chunk \d+ path=(.+?) exists=true size=(\d+)',
      ).allMatches(log);
      expect(spoken, List.generate(libraTestArticle.length, (i) => i));
      expect(chunks.length, libraTestArticle.length);
      for (final chunk in chunks) {
        final name = Uri.file(chunk[1]!).pathSegments.last;
        final request = RegExp(r'^libra-([\w-]+)\.wav$').firstMatch(name);
        expect(request, isNotNull, reason: 'Unexpected partial WAV: $name');
        expect(ready.remove(request![1]), chunk[2]);
      }
      expect(ready, isEmpty);
    },
    skip: !const bool.fromEnvironment('LIBRA_DEVICE_TEST'),
    timeout: const Timeout(Duration(minutes: 8)),
  );
  testWidgets(
    'reading diagnosis logs both passes and preserves voice settings',
    (tester) async {
      final settings = AppSettingsService();
      final originalSpeed = await settings.loadTtsSpeed();
      final originalPitch = await settings.loadTtsPitch();
      await settings.saveTtsSpeed(1.2);
      await settings.saveTtsPitch(.9);
      addTearDown(() async {
        await settings.saveTtsSpeed(originalSpeed);
        await settings.saveTtsPitch(originalPitch);
      });
      await tester.pumpWidget(
        MaterialApp(
          locale: const Locale('it'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Builder(
            builder: (context) => Scaffold(
              body: TextButton(
                onPressed: () => showDialog<void>(
                  context: context,
                  builder: (_) => const LibraReadingTestDialog(),
                ),
                child: const Text('diagnostic'),
              ),
            ),
          ),
        ),
      );
      Future<void> start() async {
        await tester.tap(find.text('diagnostic'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('OK'));
        await tester.pump();
      }

      await start();
      await Future<void>.delayed(const Duration(milliseconds: 600));
      await tester.tap(find.text('Stop'));
      await tester.pumpAndSettle();
      expect(find.byType(LibraReadingTestDialog), findsNothing);
      final deadline = DateTime.now().add(const Duration(minutes: 2));
      while (!await LibraWorker.unloadForReadingTest()) {
        if (DateTime.now().isAfter(deadline)) {
          fail('Libra remained busy after Stop');
        }
        await Future<void>.delayed(const Duration(milliseconds: 250));
      }
      final startTime = DateTime.now();
      await start();
      final l10n = AppLocalizations.of(
        tester.element(find.byType(LibraReadingTestDialog)),
      );
      while (find.text(l10n.libraCpuTestDone).evaluate().isEmpty) {
        if (DateTime.now().difference(startTime) > const Duration(minutes: 6)) {
          fail('The reading diagnosis did not finish');
        }
        await tester.pump(const Duration(milliseconds: 250));
      }
      final log = await AppLogger.readLogs();
      for (final pass in ['cold', 'warm']) {
        final rows = log
            .split('\n')
            .where(
              (line) => line.contains('readingTest pass=$pass completed=true'),
            );
        expect(rows, isNotEmpty);
        final row = rows.last;
        for (final key in [
          'firstPcmMs',
          'firstOfferMs',
          'firstWordEstimateMs',
        ]) {
          final ms = int.parse(RegExp('$key=(\\d+)').firstMatch(row)![1]!);
          expect(ms, greaterThan(0));
        }
        expect(row, contains('timedSentences=12/12'));
        debugPrint('LIBRA_READING_DIAGNOSTIC $row');
      }
      expect(await settings.loadTtsSpeed(), 1.2);
      expect(await settings.loadTtsPitch(), .9);
      await tester.tap(find.text('OK'));
      await tester.pumpAndSettle();
    },
    skip: !const bool.fromEnvironment('LIBRA_DEVICE_TEST'),
    timeout: const Timeout(Duration(minutes: 9)),
  );
}
