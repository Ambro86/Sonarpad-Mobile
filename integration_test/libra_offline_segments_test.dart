import 'dart:async';
import 'dart:io';
import 'dart:math' as math;

import 'package:crypto/crypto.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sonarpad_mobile_starter/tts/libra_model.dart';
import 'package:sonarpad_mobile_starter/tts/libra_native.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  testWidgets(
    'compare Libra offline segment throughput',
    (_) async {
      expect(await LibraModel.ready(), isTrue);
      final model = (await LibraModel.directory()).path;
      final work = await (await getTemporaryDirectory()).createTemp(
        'libra-segments-',
      );
      addTearDown(() async {
        await LibraWorker.unloadForReadingTest();
        await work.delete(recursive: true);
      });
      const phrases = [
        'Nina chiude la porta.',
        'La strada era deserta. Dal ponte si vedevano ancora le luci delle case.',
        'Sul tavolo resta una chiave.',
        'Luca si volta verso la finestra.',
        'Camminarono fino alla stazione. Il treno era già fermo sul primo binario.',
        'I due si guardano in silenzio.',
      ];
      final cores = Platform.numberOfProcessors;
      const compareMax = int.fromEnvironment('LIBRA_OFFLINE_COMPARE_MAX');
      if (compareMax > 0) expect(LibraWorker.readAheadLimit, compareMax);
      final text = List.generate(
        phrases.length *
            const int.fromEnvironment('LIBRA_OFFLINE_COPIES', defaultValue: 1),
        (i) => phrases[i % phrases.length],
      );
      final base = math.min(4, cores);
      final modes =
          (compareMax > 0
                  ? <(int, int)>{(compareMax - 2, 1), (compareMax, 1)}
                  : <(int, int)>{(1, base), (2, 1), (2, 2), (4, 1), (1, 1)})
              .where((m) => m.$1 <= LibraWorker.readAheadLimit && m.$2 <= cores)
              .toList();
      debugPrint('OFFLINE cores=$cores modes=$modes');
      List<String>? baseline;
      final referenceAudio = <ByteData>[];
      final runs = const bool.fromEnvironment('LIBRA_OFFLINE_VERIFY')
          ? modes.where((m) => m == (1, base) || m == (2, 2) || m == (4, 1))
          : [...modes, ...modes.reversed];
      for (final (workers, threads) in runs) {
        expect(await LibraWorker.unloadForReadingTest(), isTrue);
        Future<int?> render(String phrase, String name) =>
            LibraWorker.synthesize(
              model,
              phrase,
              'Nina',
              'it',
              '${work.path}/$name.wav',
              threads: threads,
              ahead: workers > 1,
            );
        await render('Ciao.', 'warm');
        var next = 0;
        final lengths = List<int>.filled(text.length, 0);
        Future<void> worker() async {
          while (next < text.length) {
            final i = next++;
            lengths[i] = (await render(text[i], '$i'))!;
          }
        }

        var peak = ProcessInfo.currentRss;
        final probe = Timer.periodic(const Duration(milliseconds: 250), (_) {
          peak = math.max(peak, ProcessInfo.currentRss);
        });
        final watch = Stopwatch()..start();
        try {
          await Future.wait(List.generate(workers, (_) => worker()));
        } finally {
          watch.stop();
          probe.cancel();
        }
        final hashes = <String>[];
        var changedSamples = 0, maxDelta = 0, changedLengths = 0;
        for (var i = 0; i < text.length; i++) {
          final bytes = await File('${work.path}/$i.wav').readAsBytes();
          expect(lengths[i], greaterThan(0));
          expect(bytes.length, 44 + 2 * lengths[i]);
          hashes.add(sha256.convert(bytes).toString());
          final pcm = ByteData.sublistView(bytes, 44);
          if (baseline == null) {
            referenceAudio.add(pcm);
          } else if (hashes.last != baseline[i]) {
            final ref = referenceAudio[i];
            if (ref.lengthInBytes != pcm.lengthInBytes) changedLengths++;
            final end = math.min(ref.lengthInBytes, pcm.lengthInBytes);
            for (var offset = 0; offset < end; offset += 2) {
              final delta =
                  (ref.getInt16(offset, Endian.little) -
                          pcm.getInt16(offset, Endian.little))
                      .abs();
              if (delta > 0) changedSamples++;
              maxDelta = math.max(maxDelta, delta);
            }
          }
        }
        baseline ??= hashes;
        final matches = [
          for (var i = 0; i < text.length; i++) hashes[i] == baseline[i],
        ].where((equal) => equal).length;
        debugPrint(
          'OFFLINE workers=$workers threads=$threads ms=${watch.elapsedMilliseconds} '
          'audioSec=${lengths.reduce((a, b) => a + b) / 24000} exact=$matches/${text.length} '
          'peakRSSMiB=${peak ~/ (1024 * 1024)} changedLengths=$changedLengths '
          'changedSamples=$changedSamples maxDelta=$maxDelta',
        );
      }
    },
    skip: !const bool.fromEnvironment('LIBRA_OFFLINE_BENCH'),
    timeout: const Timeout(Duration(minutes: 25)),
  );
}
