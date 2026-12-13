import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
// ignore: depend_on_referenced_packages
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';
import 'package:sonarpad_mobile_starter/l10n/app_localizations.dart';
import 'package:sonarpad_mobile_starter/screens/audiobook_voice_dialog.dart';
import 'package:sonarpad_mobile_starter/services/app_settings_service.dart';
import 'package:sonarpad_mobile_starter/services/audiobook_voice.dart';

class _BookPaths extends PathProviderPlatform {
  _BookPaths(this.cache);
  final Directory cache;
  @override
  Future<String?> getApplicationCachePath() async => cache.path;
}

void main() {
  test(
    'legacy audiobook choices keep the saved voice without splitting',
    () async {
      SharedPreferences.setMockInitialValues({
        'sonarpad_audiobook_voice_v1':
            '{"engine":"system","language":"it-IT","voice":"Test","pitch":1,"volume":0.8}',
      });
      final saved = await AudiobookVoice.load(AppSettingsService());
      expect((saved.voice, saved.parts), ('Test', 0));
      expect(saved.announcement, AudiobookPartAnnouncement.none);
    },
  );

  testWidgets(
    'audiobook confirmation remembers the voice, pitch and volume independently of reading',
    (tester) async {
      SharedPreferences.setMockInitialValues({'sonarpad_tts_engine': 'system'});
      final cache = Directory.systemTemp.createTempSync(
        'sonarpad-book-voices-',
      );
      final paths = PathProviderPlatform.instance;
      PathProviderPlatform.instance = _BookPaths(cache);
      addTearDown(() {
        PathProviderPlatform.instance = paths;
        cache.deleteSync(recursive: true);
      });
      final messenger = tester.binding.defaultBinaryMessenger;
      const channel = MethodChannel('flutter_tts');
      messenger.setMockMethodCallHandler(
        channel,
        (call) async => call.method == 'getVoices'
            ? [
                {'locale': 'it-IT', 'name': 'Test Uno'},
                {'locale': 'it-IT', 'name': 'Test Due'},
              ]
            : 1,
      );
      addTearDown(() => messenger.setMockMethodCallHandler(channel, null));
      final settings = AppSettingsService();
      await settings.saveSystemTtsLanguage('it-IT');
      await settings.saveSystemTtsVoice('Test Uno');
      AudiobookVoice? result;
      await tester.pumpWidget(
        MaterialApp(
          locale: const Locale('it'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Builder(
            builder: (context) => Scaffold(
              body: TextButton(
                child: const Text('Apri'),
                onPressed: () async {
                  result = await showDialog<AudiobookVoice>(
                    context: context,
                    builder: (_) => const AudiobookVoiceDialog(),
                  );
                },
              ),
            ),
          ),
        ),
      );
      Future<void> open() async {
        await tester.tap(find.text('Apri'));
        for (var i = 0; i < 80 && find.byType(Slider).evaluate().isEmpty; i++) {
          await tester.runAsync(
            () => Future<void>.delayed(const Duration(milliseconds: 25)),
          );
          await tester.pump(const Duration(milliseconds: 25));
        }
        await tester.pumpAndSettle();
      }

      Future<void> select(int field, int index) async {
        tester.widget<Slider>(find.byType(Slider).at(field)).onChanged!(
          index.toDouble(),
        );
        await tester.pumpAndSettle();
      }

      final semantics = tester.ensureSemantics();
      await open();
      final l = AppLocalizations.of(
        tester.element(find.byType(AudiobookVoiceDialog)),
      );
      expect(find.text(l.settingsTestVoice), findsOneWidget);
      final split = find.bySemanticsLabel(l.audiobookSplit);
      await tester.ensureVisible(find.text(l.audiobookSplit));
      await tester.pumpAndSettle();
      final initial = tester.getSemantics(split);
      expect(initial.value, 'Nessuna divisione');
      expect(find.text(l.audiobookAnnouncement), findsNothing);
      for (final count in [1, 2, 4, 8]) {
        final node = tester.getSemantics(split);
        node.owner!.performAction(node.id, SemanticsAction.increase);
        await tester.pumpAndSettle();
        expect(tester.getSemantics(split).id, initial.id);
        expect(tester.getSemantics(split).value, l.audiobookPartCount(count));
      }
      await tester.ensureVisible(find.text(l.audiobookAnnouncement));
      await tester.pumpAndSettle();
      final announcement = find.bySemanticsLabel(l.audiobookAnnouncement);
      final first = tester.getSemantics(announcement);
      expect(first.value, 'Nessun annuncio');
      for (final choice in [
        l.audiobookAnnouncementTitle,
        l.audiobookAnnouncementTitleNumber,
        l.audiobookAnnouncementFileName,
        l.audiobookAnnouncementFileNameNumber,
      ]) {
        first.owner!.performAction(first.id, SemanticsAction.increase);
        await tester.pumpAndSettle();
        expect(tester.getSemantics(announcement).id, first.id);
        expect(tester.getSemantics(announcement).value, choice);
        expect(tester.getSemantics(split).value, '8 parti');
      }
      await tester.ensureVisible(find.text(l.settingsReadingEngine));
      await tester.pumpAndSettle();
      final engine = find.bySemanticsLabel(l.settingsReadingEngine);
      expect(engine, findsOneWidget);
      final node = tester.getSemantics(engine);
      expect(node.value, l.settingsSystemVoices);
      node.owner!.performAction(node.id, SemanticsAction.decrease);
      await tester.pumpAndSettle();
      expect(tester.getSemantics(engine).value, l.settingsEdgeTtsQuality);
      final edgeNode = tester.getSemantics(engine);
      edgeNode.owner!.performAction(edgeNode.id, SemanticsAction.increase);
      await tester.pumpAndSettle();
      expect(tester.getSemantics(engine).value, l.settingsSystemVoices);
      final systemNode = tester.getSemantics(engine);
      systemNode.owner!.performAction(systemNode.id, SemanticsAction.increase);
      await tester.pumpAndSettle();
      final geminiNode = tester.getSemantics(engine);
      expect(geminiNode.value, 'Gemini');
      expect(tester.widget<Slider>(find.byType(Slider).first).divisions, 2);
      await select(0, 1);
      await select(2, 2);
      await select(3, 7);
      await select(4, 7);
      await tester.tap(find.text(l.ok));
      await tester.pumpAndSettle();
      expect(
        (result!.engine, result!.voice, result!.pitch, result!.volume),
        ('system', 'Test Due', 1.2, .7),
      );
      expect(result!.parts, 8);
      expect(
        result!.announcement,
        AudiobookPartAnnouncement.fileNamePartNumber,
      );
      expect(await settings.loadSystemTtsVoice(), 'Test Uno');
      await open();
      expect(find.text('Test Due'), findsOneWidget);
      expect(find.text('70%'), findsOneWidget);
      expect(find.text('8 parti'), findsOneWidget);
      expect(find.text(l.audiobookAnnouncementFileNameNumber), findsOneWidget);
      await select(5, 0);
      expect(find.text(l.audiobookAnnouncement), findsNothing);
      await select(5, 1);
      expect(find.text(l.audiobookAnnouncementFileNameNumber), findsOneWidget);
      await select(6, 0);
      await select(4, 3);
      await tester.tap(find.text(l.cancel));
      await tester.pumpAndSettle();
      expect(result, isNull);
      expect((await AudiobookVoice.load(settings)).volume, .7);
      expect((await AudiobookVoice.load(settings)).parts, 8);
      expect(
        (await AudiobookVoice.load(settings)).announcement,
        AudiobookPartAnnouncement.fileNamePartNumber,
      );

      await const AudiobookVoice(
        engine: 'libra',
        language: 'it',
        voice: 'libra:Sofia',
        pitch: 0.9,
        volume: 0.8,
      ).save();
      await open();
      expect(tester.getSemantics(engine).value, l.settingsSystemVoices);
      await tester.tap(find.text(l.cancel));
      await tester.pumpAndSettle();
      expect(await settings.loadTtsEngine(), 'system');
      semantics.dispose();
    },
  );
}
