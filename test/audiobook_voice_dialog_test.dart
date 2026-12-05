import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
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
      final cache = Directory.systemTemp.createTempSync('sonarpad-book-voices-');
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
        for (
          var i = 0;
          i < 80 && find.byType(DropdownButton<String>).evaluate().isEmpty;
          i++
        ) {
          await tester.runAsync(
            () => Future<void>.delayed(const Duration(milliseconds: 25)),
          );
          await tester.pump(const Duration(milliseconds: 25));
        }
        await tester.pumpAndSettle();
      }

      Future<void> select<T>(int index, String label) async {
        final field = find.byType(DropdownButton<T>).at(index);
        await tester.ensureVisible(field);
        await tester.tap(field);
        await tester.pumpAndSettle();
        final option = find.text(label).last;
        await tester.ensureVisible(option);
        await tester.tap(option);
        await tester.pumpAndSettle();
      }

      await open();
      final l = AppLocalizations.of(
        tester.element(find.byType(AudiobookVoiceDialog)),
      );
      expect(find.text(l.settingsTestVoice), findsOneWidget);
      await select<String>(0, l.libraExportEngine);
      for (var i = 0; i < 80 && find.text(l.libraDownloadPrompt).evaluate().isEmpty; i++) {
        await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 25)));
        await tester.pump(const Duration(milliseconds: 25));
      }
      expect(find.text(l.libraDownloadPrompt), findsOneWidget);
      expect(find.text(l.download), findsOneWidget);
      await tester.tap(find.widgetWithText(TextButton, l.cancel).last);
      await tester.pumpAndSettle();
      expect(tester.widget<DropdownButton<String>>(find.byType(DropdownButton<String>).first).value, 'system');
      expect(
        tester
            .widget<DropdownButton<String>>(
              find.byType(DropdownButton<String>).first,
            )
            .items!
            .map((i) => i.value),
        containsAll(['edge', 'system', 'gemini', 'libra']),
      );
      await select<String>(2, 'Test Due');
      await select<double>(0, '1.2×');
      await select<double>(1, '70%');
      await tester.tap(find.text(l.ok));
      await tester.pumpAndSettle();
      expect(
        (result!.engine, result!.voice, result!.pitch, result!.volume),
        ('system', 'Test Due', 1.2, .7),
      );
      expect(await settings.loadSystemTtsVoice(), 'Test Uno');
      await open();
      expect(
        tester
            .widget<DropdownButton<String>>(
              find.byType(DropdownButton<String>).at(2),
            )
            .value,
        'Test Due',
      );
      expect(
        tester
            .widget<DropdownButton<double>>(
              find.byType(DropdownButton<double>).last,
            )
            .value,
        .7,
      );
      await select<double>(1, '30%');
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
      final pickers = tester.widgetList<DropdownButton<String>>(
        find.byType(DropdownButton<String>),
      );
      expect(pickers.map((field) => field.value), [
        'libra',
        'it',
        'libra:Sofia',
      ]);
      expect(find.text(l.libraExportEngine), findsOneWidget);
      expect(pickers.last.items, hasLength(8));
      await select<String>(2, 'Omar');
      await tester.tap(find.text(l.cancel));
      await tester.pumpAndSettle();
      expect((await AudiobookVoice.load(settings)).voice, 'libra:Sofia');
      expect(await settings.loadTtsEngine(), 'system');
    },
  );
}
