import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:just_audio_background/just_audio_background.dart';
import 'package:sonarpad_mobile_starter/l10n/app_localizations.dart';
import 'package:sonarpad_mobile_starter/screens/audiobook_voice_dialog.dart';
import 'package:sonarpad_mobile_starter/services/audiobook_voice.dart';
import 'package:sonarpad_mobile_starter/services/audiobook_export_service.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sonarpad_mobile_starter/tts/libra_model.dart';
import 'package:sonarpad_mobile_starter/utils/app_logger.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  testWidgets(
    'audiobook Libra preview finishes with background audio enabled',
    (tester) async {
      expect(await LibraModel.ready(), isTrue);
      await JustAudioBackground.init(
        androidNotificationChannelId: 'com.ryanheise.bg_demo.channel.audio',
        androidNotificationChannelName: 'Sonarpad',
        androidNotificationOngoing: true,
      );
      await const AudiobookVoice(
        engine: 'libra',
        language: 'it',
        voice: 'libra:Nina',
        pitch: 1,
        volume: .7,
      ).save();
      final marker =
          'Audiobook preview test ${DateTime.now().microsecondsSinceEpoch}';
      await AppLogger.log(marker);
      await tester.pumpWidget(
        const MaterialApp(
          locale: Locale('it'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(body: AudiobookVoiceDialog()),
        ),
      );
      final l = AppLocalizations.of(
        tester.element(find.byType(AudiobookVoiceDialog)),
      );
      final button = find.text(l.settingsTestVoice);
      final deadline = DateTime.now().add(const Duration(minutes: 2));
      while (button.evaluate().isEmpty && DateTime.now().isBefore(deadline)) {
        await tester.pump(const Duration(milliseconds: 100));
      }
      await tester.ensureVisible(button);
      await tester.tap(button);
      await tester.pump();
      String log;
      do {
        await tester.pump(const Duration(milliseconds: 250));
        log = (await AppLogger.readLogs()).split(marker).last;
        expect(log, isNot(contains('Audiobook voice selection failed')));
      } while (!log.contains(
            'Audiobook voice preview completed engine=libra',
          ) &&
          DateTime.now().isBefore(deadline));
      expect(log, contains('Audiobook voice preview completed engine=libra'));
    },
    skip: !const bool.fromEnvironment('LIBRA_DEVICE_TEST'),
  );
  testWidgets(
    'audiobook exports a long Libra sentence as one utterance',
    (_) async {
      const text =
          'Uscendo di casa quella mattina guardò dalla parte del fiume, '
          'poi attraversò lentamente la piazza dove aveva incontrato gli amici la sera prima, '
          'si fermò davanti alla vetrina della vecchia libreria e riprese il cammino verso '
          'la scuola con il quaderno sotto il braccio, pensando alle storie che avrebbe '
          'potuto raccontare ai bambini una volta arrivata in classe.';
      final marker =
          'Long Libra sentence test ${DateTime.now().microsecondsSinceEpoch}';
      await AppLogger.log(marker);
      final dir = await (await getTemporaryDirectory()).createTemp(
        'book-sentence-',
      );
      addTearDown(() => dir.delete(recursive: true));
      final File book = await AudiobookExportService().export(
        selection: const AudiobookVoice(
          engine: 'libra',
          language: 'it',
          voice: 'libra:Nina',
          pitch: 1,
          volume: 1,
        ),
        text: text,
        title: 'Racconto',
        outputDirectory: dir.path,
        format: AudiobookExportFormat.mp3,
      );
      expect(await book.length(), greaterThan(1024));
      final log = (await AppLogger.readLogs()).split(marker).last;
      expect(log, contains('audiobook utterances=1'));
      expect(log, contains('Audiobook export: completed'));
    },
    skip: !const bool.fromEnvironment('LIBRA_DEVICE_TEST'),
    timeout: const Timeout(Duration(minutes: 5)),
  );
}
