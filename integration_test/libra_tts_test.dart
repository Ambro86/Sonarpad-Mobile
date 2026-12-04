import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:flutter/foundation.dart' show debugPrint;
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:just_audio/just_audio.dart';
import 'package:sonarpad_mobile_starter/services/app_settings_service.dart';
import 'package:sonarpad_mobile_starter/services/audiobook_export_service.dart';
import 'package:sonarpad_mobile_starter/tts/edge_tts_bridge.dart';
import 'package:sonarpad_mobile_starter/tts/libra_model.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  testWidgets(
    'installs FP32 Libra, synthesizes Italian and plays it locally',
    (_) async {
      if (!await LibraModel.ready()) await LibraInstall().run((_) {});
      expect(await LibraModel.ready(), isTrue);
      final bridge = EdgeTtsBridge();
      final settings = AppSettingsService();
      await settings.saveTtsEngine('libra');
      for (final voice in ['Nina', 'Omar']) {
        await settings.saveLibraSettings(voice, 'it');
        final player = AudioPlayer();
        addTearDown(player.dispose);
        final watch = Stopwatch()..start();
        final file = await bridge.speakToFile(
          text: 'Ciao, questa è una prova.',
          voice: await settings.loadTtsVoice(),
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
        text: 'Prima frase. Seconda frase.',
        title: 'Libra offline',
        outputDirectory: adjusted.parent.path,
        format: AudiobookExportFormat.mp3,
      );
      addTearDown(() => book.delete());
      final duration = await player.setFilePath(book.path);
      expect(duration!.inMilliseconds, greaterThan(1000));
      debugPrint('LIBRA_TEST MP3: ${duration.inMilliseconds} ms');
    },
    skip: !const bool.fromEnvironment('LIBRA_DEVICE_TEST'),
    timeout: const Timeout(Duration(minutes: 30)),
  );
}
