import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:sonarpad_mobile_starter/services/audio_player_service.dart';
import 'package:sonarpad_mobile_starter/tts/edge_tts_bridge.dart';
import 'package:sonarpad_mobile_starter/tts/libra_model.dart';
import 'package:sonarpad_mobile_starter/tts/libra_reading.dart';
import 'package:sonarpad_mobile_starter/tts/libra_reading_probe.dart';
import 'package:sonarpad_mobile_starter/utils/app_logger.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  testWidgets(
    'sustained offline Libra news reading',
    (_) async {
      if (!await LibraModel.ready()) await LibraInstall().run((_) {});
      final player = AudioPlayerService();
      addTearDown(player.stopAndDispose);
      final timer = Stopwatch()..start();
      var pass = 0;
      while (true) {
        final seconds = timer.elapsed.inSeconds;
        final tag = 'sustained-${pass++}';
        debugPrint('LIBRA_ENDURANCE begin=$seconds pass=$tag');
        final indices = <int>[];
        final probe = LibraReadingProbe(player);
        try {
          await playLibraReading(
            sentences: libraTestArticle.indexed,
            voice: 'libra:Nina',
            tts: EdgeTtsBridge(),
            audio: player,
            title: 'Libra',
            playlist: true,
            active: () => true,
            paused: () => false,
            probe: probe,
            onStarted: indices.add,
          );
          expect(indices, List.generate(libraTestArticle.length, (i) => i));
        } finally {
          await probe.finish(
            tag,
            completed: indices.length == libraTestArticle.length,
          );
        }
        if (seconds >= 600) {
          final row = (await AppLogger.readLogs())
              .split('\n')
              .lastWhere((line) => line.contains('readingTest pass=$tag '));
          expect(row, contains('timedSentences=12/12'));
          debugPrint('LIBRA_ENDURANCE measuredAfter=$seconds $row');
          break;
        }
      }
    },
    skip:
        !(Platform.isAndroid || Platform.isIOS) ||
        !const bool.fromEnvironment('LIBRA_READING_ENDURANCE'),
    timeout: const Timeout(Duration(minutes: 25)),
  );
}
