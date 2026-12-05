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
      geminiNode.owner!.performAction(geminiNode.id, SemanticsAction.increase);
      await tester.pumpAndSettle();
      for (
        var i = 0;
        i < 80 && find.text(l.libraDownloadPrompt).evaluate().isEmpty;
        i++
      ) {
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 25)),
        );
        await tester.pump(const Duration(milliseconds: 25));
      }
      expect(find.text(l.libraDownloadPrompt), findsOneWidget);
      expect(find.text(l.download), findsOneWidget);
      await tester.tap(find.widgetWithText(TextButton, l.cancel).last);
      await tester.pumpAndSettle();
      expect(tester.getSemantics(engine).value, 'Gemini');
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
      expect(await settings.loadSystemTtsVoice(), 'Test Uno');
      await open();
      expect(find.text('Test Due'), findsOneWidget);
      expect(find.text('70%'), findsOneWidget);
      await select(4, 3);
      await tester.tap(find.text(l.cancel));
      await tester.pumpAndSettle();
      expect(result, isNull);
      expect((await AudiobookVoice.load(settings)).volume, .7);

      await const AudiobookVoice(
        engine: 'libra',
        language: 'it',
        voice: 'libra:Sofia',
        pitch: 0.9,
        volume: 0.8,
      ).save();
      await open();
      expect(tester.getSemantics(engine).value, l.libraExportEngine);
      expect(find.text('Sofia'), findsOneWidget);
      expect(tester.widget<Slider>(find.byType(Slider).at(2)).divisions, 7);
      await select(2, 3);
      await tester.tap(find.text(l.cancel));
      await tester.pumpAndSettle();
      expect((await AudiobookVoice.load(settings)).voice, 'libra:Sofia');
      expect(await settings.loadTtsEngine(), 'system');
      semantics.dispose();
    },
  );
}
