import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// ignore: depend_on_referenced_packages
import 'package:ffmpeg_kit_flutter_platform_interface/ffmpeg_kit_flutter_platform_interface.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
// ignore: depend_on_referenced_packages
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sonarpad_mobile_starter/l10n/app_localizations.dart';
import 'package:sonarpad_mobile_starter/screens/audiobook_voice_dialog.dart';
import 'package:sonarpad_mobile_starter/services/app_settings_service.dart';
import 'package:sonarpad_mobile_starter/services/voice_dictionary_service.dart';
import 'package:sonarpad_mobile_starter/services/audiobook_export_service.dart';
import 'package:sonarpad_mobile_starter/services/audiobook_voice.dart';
import 'package:sonarpad_mobile_starter/services/document_library_service.dart';
import 'package:sonarpad_mobile_starter/tts/edge_tts_bridge.dart';

class _Paths extends PathProviderPlatform {
  _Paths(this.dir);
  final Directory dir;
  @override
  Future<String?> getApplicationDocumentsPath() async => dir.path;
  @override
  Future<String?> getApplicationCachePath() async => dir.path;
  @override
  Future<String?> getTemporaryPath() async => dir.path;
}

class _Speech extends EdgeTtsBridge {
  _Speech(this.dir);
  final Directory dir;
  final spoken = <String>[];
  final settings = <(String, double?, double?)>[];
  @override
  Future<File> speakToFile({
    required String text,
    String voice = 'test',
    double? speed,
    double? pitch,
    String? geminiLanguage,
    String? libraLanguage,
    bool audiobook = false,
  }) async {
    spoken.add(text);
    settings.add((voice, speed, pitch));
    return File(
      p.join(dir.path, 'sample.mp3'),
    ).writeAsBytes(List.filled(1024, spoken.length));
  }
}

// Simulate the native encoder while checking the actual concat lists and names.
class _Encoder extends FFmpegKitPlatform {
  final calls = <List<String>>[];
  @override
  Future<Map<dynamic, dynamic>?> abstractSessionCreateFFmpegSession(
    List<String> args,
  ) async {
    calls.add(args);
    return {
      'sessionId': calls.length,
      'createTime': 0,
      'startTime': 0,
      'command': args.join(' '),
      'type': 1,
    };
  }

  @override
  Future<void> ffmpegKitConfigFFmpegExecute(int? sessionId) async {
    final args = calls[sessionId! - 1];
    final list = File(args[args.indexOf('-i') + 1]);
    final output = File(args.last);
    for (final line in await list.readAsLines()) {
      final file = File(
        line.substring(6, line.length - 1).replaceAll("'\\''", "'"),
      );
      await output.writeAsBytes(
        await file.readAsBytes(),
        mode: FileMode.append,
      );
    }
  }

  @override
  Future<int?> abstractSessionGetReturnCode(int? sessionId) async => 0;
  @override
  Future<String?> abstractSessionGetAllLogsAsString(
    int? sessionId,
    int? waitTimeout,
  ) async => '';
  @override
  Future<int?> ffmpegKitFlutterInitializerGetLogLevel() async => 16;
  @override
  Future<void> ffmpegKitConfigSetLogLevel(int level) async {}
  @override
  Future<String?> ffmpegKitConfigGetPlatform() async => 'test';
  @override
  Future<String> archDetectGetArch() async => 'test';
  @override
  Future<String?> getPackageName() async => 'ffmpeg';
  @override
  Future<List<dynamic>?> getExternalLibraries() async => [];
  @override
  Future<void> ffmpegKitConfigEnableRedirection() async {}
  @override
  Future<bool?> ffmpegKitConfigIsLTSBuild() async => false;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final encoder = _Encoder();
  FFmpegKitPlatform.instance = encoder;
  final l = lookupAppLocalizations(const Locale('it'));
  Future<Directory> prepare() async {
    SharedPreferences.setMockInitialValues({});
    final temp = await Directory.systemTemp.createTemp('book-parts-');
    final previous = PathProviderPlatform.instance;
    PathProviderPlatform.instance = _Paths(temp);
    addTearDown(() async {
      PathProviderPlatform.instance = previous;
      await temp.delete(recursive: true);
    });
    return temp;
  }

  const bookText = 'Primo capitolo.\n\nSecondo capitolo.';
  const original = AudiobookVoice(
    engine: 'edge',
    language: 'it',
    voice: 'it-IT-ElsaNeural',
    pitch: 1.2,
    volume: .7,
    parts: 2,
    announcement: AudiobookPartAnnouncement.titlePartNumber,
  );

  Future<AudiobookResume?> findJob({
    String id = 'book',
    String text = bookText,
    AudiobookExportFormat format = AudiobookExportFormat.mp3,
  }) => AudiobookExportService().findResume(
    documentId: id,
    format: format,
    title: 'Libro',
    text: text,
  );

  Future<List<File>> generate(
    _Speech speech, {
    AudiobookExportFormat format = AudiobookExportFormat.mp3,
    int? stopAfter,
    AudiobookVoice selection = original,
    AudiobookResume? resume,
  }) => AudiobookExportService(edgeTts: speech).export(
    documentId: 'book',
    title: 'Libro',
    text: bookText,
    outputDirectory: speech.dir.path,
    format: format,
    resume: resume,
    selection: resume == null ? selection : null,
    fileNameSuffix: resume == null ? 'audiolibro' : 'different',
    announcePart: resume == null
        ? l.audiobookAnnouncePart
        : (_, _) => 'changed',
    onProgress: (progress) {
      if (progress.stage == AudiobookExportProgressStage.generating &&
          progress.current == stopAfter) {
        throw StateError('interrupted');
      }
    },
  );

  Future<void> interrupt(
    _Speech speech, {
    int after = 2,
    AudiobookExportFormat format = AudiobookExportFormat.mp3,
  }) async {
    await expectLater(
      generate(speech, stopAfter: after, format: format),
      throwsA(
        isA<StateError>().having((e) => e.message, 'message', 'interrupted'),
      ),
    );
  }

  test('system voice resumes from the completed audio file', () async {
    final speech = _Speech(await prepare());
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    const channel = MethodChannel('flutter_tts');
    final generated = <String>[];
    messenger.setMockMethodCallHandler(channel, (call) async {
      if (call.method == 'synthesizeToFile') {
        final args = call.arguments as Map;
        final file = File(args['fileName'] as String);
        generated.add(p.basename(file.path));
        await file.writeAsBytes(List.filled(1024, generated.length));
      }
      return 1;
    });
    addTearDown(() => messenger.setMockMethodCallHandler(channel, null));
    const voice = AudiobookVoice(
      engine: 'system',
      language: 'it-IT',
      voice: 'Test',
      pitch: 1,
      volume: 1,
    );
    await expectLater(
      generate(speech, stopAfter: 1, selection: voice),
      throwsA(isA<StateError>()),
    );
    final resume = (await findJob())!;
    expect(resume.percent, 50);
    final files = await generate(speech, resume: resume);
    expect(generated, hasLength(2));
    expect((await files.single.readAsBytes()).last, 2);
    expect(speech.spoken, isEmpty);
    expect(await findJob(), isNull);
  });

  test('restart regenerates even with identical voice settings', () async {
    final temp = await prepare();
    await interrupt(_Speech(temp));
    expect((await findJob())!.percent, 50);
    final speech = _Speech(temp);
    await generate(speech);
    expect(speech.spoken.length, 4);
    expect(await findJob(), isNull);
  });

  test('ignore empty, partial, unrelated and corrupt jobs', () async {
    final temp = await prepare();
    await interrupt(_Speech(temp), after: 0);
    expect(await findJob(), isNull);
    await interrupt(_Speech(temp));
    expect(await findJob(id: 'another'), isNull);
    expect(await findJob(text: '$bookText Changed'), isNull);
    expect(await findJob(format: AudiobookExportFormat.m4b), isNull);
    final job = temp
        .listSync(recursive: true)
        .whereType<File>()
        .singleWhere((f) => p.basename(f.path) == 'resume.json')
        .parent;
    await File(p.join(job.path, 'chunk_00001.mp3')).writeAsBytes([1]);
    await File(
      p.join(job.path, 'chunk_00002.mp3.partial'),
    ).writeAsBytes(List.filled(1024, 1));
    expect((await findJob())!.completed, 1);
    await File(p.join(job.path, 'resume.json')).writeAsString('{');
    expect(await findJob(), isNull);
  });

  testWidgets('resume skips voice selection, cancellation preserves progress', (
    tester,
  ) async {
    final previous = await tester.runAsync(() async {
      final temp = await prepare();
      await interrupt(_Speech(temp));
      return findJob();
    });
    expect(previous, isNotNull);
    ({AudiobookVoice selection, AudiobookResume? resume})? answer;
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('it'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Builder(
          builder: (context) => Scaffold(
            body: TextButton(
              child: const Text('MP3'),
              onPressed: () async {
                answer = await chooseAudiobookExport(context, previous);
              },
            ),
          ),
        ),
      ),
    );
    Future<void> tap(String label) async {
      await tester.tap(find.text(label));
      await tester.pumpAndSettle();
    }

    await tap('MP3');
    expect(find.text(l.audiobookResumeMessage(50)), findsOneWidget);
    await tap(l.audioDescriptionResume);
    expect(answer!.resume, same(previous));
    expect(find.byType(AudiobookVoiceDialog), findsNothing);
    await tap('MP3');
    await tap(l.cancel);
    expect(answer, isNull);
    await tap('MP3');
    await tap(l.audiobookRestart);
    expect(find.byType(AudiobookVoiceDialog), findsOneWidget);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(answer, isNull);
    expect((await tester.runAsync(() => findJob()))!.percent, 50);
  });

  for (final format in AudiobookExportFormat.values) {
    test(
      'resume $format with the original settings after another export',
      () async {
        final temp = await prepare();
        await AppSettingsService().saveTtsSpeed(1.3);
        await VoiceDictionaryService().saveEntries([
          const VoiceDictionaryEntry(
            original: 'Secondo',
            replacement: 'Ultimo',
            matchCase: true,
          ),
        ]);
        await interrupt(_Speech(temp), format: format);
        await AppSettingsService().saveTtsSpeed(.9);
        await VoiceDictionaryService().saveEntries([]);
        await const AudiobookVoice(
          engine: 'system',
          language: 'en',
          voice: 'Other',
          pitch: 1,
          volume: 1,
        ).save();
        final resume = (await findJob(format: format))!;
        expect(resume.percent, 50);
        expect(resume.selection.toJson(), original.toJson());
        final speech = _Speech(temp);
        final output = await generate(speech, format: format, resume: resume);
        expect(speech.spoken, ['Libro, parte 2.', 'Ultimo capitolo.']);
        expect(speech.settings.toSet(), {('it-IT-ElsaNeural', 1.3, 1.2)});
        expect(output.length, 2);
        expect(
          p.basename(output.last.path),
          'Libro - audiolibro - 2.${format.extension}',
        );
        expect(encoder.calls.last, contains('volume=0.7'));
        expect(await findJob(format: format), isNull);
      },
    );

    test(
      'resume $format after synthesis does not regenerate any audio',
      () async {
        final temp = await prepare();
        await interrupt(_Speech(temp), after: 4, format: format);
        final resume = (await findJob(format: format))!;
        expect(resume.percent, 100);
        final speech = _Speech(temp);
        expect(
          await generate(speech, format: format, resume: resume),
          hasLength(2),
        );
        expect(speech.spoken, isEmpty);
      },
    );

    for (final (count, mode, headers) in [
      (0, AudiobookPartAnnouncement.title, <String>[]),
      (1, AudiobookPartAnnouncement.titlePartNumber, ['Il libro, parte 1.']),
      (2, AudiobookPartAnnouncement.none, <String>[]),
      (2, AudiobookPartAnnouncement.title, ['Il libro.', 'Il libro.']),
      (
        2,
        AudiobookPartAnnouncement.titlePartNumber,
        ['Il libro, parte 1.', 'Il libro, parte 2.'],
      ),
      (
        2,
        AudiobookPartAnnouncement.fileName,
        ['Il libro audiolibro 1.', 'Il libro audiolibro 2.'],
      ),
      (
        2,
        AudiobookPartAnnouncement.fileNamePartNumber,
        ['Il libro audiolibro, parte 1.', 'Il libro audiolibro, parte 2.'],
      ),
    ]) {
      test(
        'announce $mode at the start of each $format file, split $count',
        () async {
          final temp = await prepare();
          final speech = _Speech(temp);
          final output = await AudiobookExportService(edgeTts: speech).export(
            documentId: 'book',
            text: 'Primo capitolo.\n\nSecondo capitolo.',
            title: 'Il_libro',
            outputDirectory: temp.path,
            format: format,
            fileNameSuffix: l.documentExportAudiobookSuffix,
            announcePart: l.audiobookAnnouncePart,
            selection: AudiobookVoice(
              engine: 'edge',
              language: 'it',
              voice: 'it-IT-ElsaNeural',
              pitch: 1,
              volume: 1,
              parts: count,
              announcement: mode,
            ),
          );
          expect(speech.spoken, [
            if (headers.isNotEmpty) headers.first,
            'Primo capitolo.',
            if (headers.length == 2) headers.last,
            'Secondo capitolo.',
          ]);
          expect(output.length, count == 0 ? 1 : count);
          for (var i = 0; i < output.length; i++) {
            final data = await output[i].readAsBytes();
            final blocks = (count == 2 ? 1 : 2) + (headers.isEmpty ? 0 : 1);
            expect(data.length, blocks * 1024);
            expect(data.first, 1 + blocks * i);
            expect(data.last, blocks * (i + 1));
          }
        },
      );
    }

    for (final count in AudiobookVoice.partCounts) {
      test('export and reopen ${format.name}, split $count', () async {
        final temp = await prepare();
        final speech = _Speech(temp);
        final text = List.generate(16, (i) => 'Capitolo $i.').join('\n\n');
        final before = encoder.calls.length;
        final output = await AudiobookExportService(edgeTts: speech).export(
          documentId: 'book',
          announcePart: l.audiobookAnnouncePart,
          text: text,
          title: 'Test',
          outputDirectory: temp.path,
          format: format,
          selection: AudiobookVoice(
            engine: 'edge',
            language: 'it',
            voice: 'it-IT-ElsaNeural',
            pitch: 1,
            volume: 1,
            parts: count,
          ),
        );
        final total = count == 0 ? 1 : count;
        expect(output.length, total);
        expect(encoder.calls.length - before, total);
        expect(speech.spoken.length, 16);
        final expected = [
          for (var i = 1; i <= total; i++)
            count == 0
                ? 'Test_audiobook.${format.extension}'
                : 'Test - audiobook - $i.${format.extension}',
        ];
        expect(output.map((file) => p.basename(file.path)), expected);
        final library = DocumentLibraryService();
        final folder = await library.createFolder('Books');
        final source = await library.createTextDocument(
          name: 'Test.txt',
          content: text,
          parentId: folder.id,
        );
        await library.add(source);
        await library.saveMediaParts(source, output);
        final reopened = DocumentLibraryService();
        await reopened.load();
        final parts = reopened.documents
            .where((doc) => doc.extension == format.extension)
            .toList();
        expect(parts.map((part) => part.name), expected);
        final ids = <int>[];
        for (final part in parts) {
          expect(part.parentId, folder.id);
          final data = await File(
            await reopened.resolveFilePath(part),
          ).readAsBytes();
          for (var j = 0; j < data.length; j += 1024) {
            ids.add(data[j]);
          }
        }
        expect(ids, List.generate(16, (i) => i + 1));
      });
    }
  }
}
