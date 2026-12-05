import 'dart:io';

import '../services/audio_player_service.dart';
import '../utils/app_logger.dart';
import 'edge_tts_bridge.dart';
import 'edge_tts_retry.dart';
import 'libra_reading_probe.dart';

/// The source index stays attached to the spoken sentence even when later
/// sentences finish synthesis first or the dictionary removes an entire chunk.
Future<void> playLibraReading({
  required Iterable<(int, String)> sentences,
  required EdgeTtsBridge tts,
  required AudioPlayerService audio,
  required String voice,
  required String title,
  required bool Function() active,
  required bool Function() paused,
  void Function(int)? onStarted,
  bool playlist = false,
  LibraReadingProbe? probe,
  AudioSessionType sessionType = AudioSessionType.playback,
}) async {
  final indices = <int>[];
  var nextFile = 0;
  final texts = sentences
      .where((entry) => EdgeTtsRetry.isTextUsable(entry.$2))
      .map((entry) {
        indices.add(entry.$1);
        return entry.$2;
      });
  final idle = Stopwatch()..start();
  var played = 0;
  try {
    final files = tts.libraReadingFiles(
      texts,
      voice,
      active: active,
      onFirstPcm: probe?.firstPcm,
      language: probe != null ? 'it' : null,
      speed: probe != null ? 1 : null,
      pitch: probe != null ? 1 : null,
    );
    if (playlist) {
      final queued = <File>[];
      final sourceIndices = <int>[];
      int? lastSentence;
      try {
        await audio.playFileStreamSequentially(
          files.map((file) {
            final sentence = nextFile++;
            sourceIndices.add(indices[sentence]);
            probe?.offered(queued.length, file, sentence: sentence);
            queued.add(file);
            return file;
          }),
          title: title,
          sessionType: sessionType,
          isPaused: paused,
          appendWhilePlaying: true,
          onChunkStarted: (index, _) {
            if (active()) {
              probe?.selected(index);
              final sentence = sourceIndices[index];
              if (lastSentence != sentence) onStarted?.call(sentence);
              lastSentence = sentence;
            }
          },
        );
      } finally {
        for (final file in queued) {
          if (await file.exists()) await file.delete();
        }
      }
      return;
    }
    await for (final file in files) {
      try {
        final waitMs = idle.elapsedMilliseconds;
        while (active() && paused()) {
          await Future<void>.delayed(const Duration(milliseconds: 100));
        }
        if (!active()) break;
        final index = indices[nextFile++];
        probe?.offered(index, file);
        await AppLogger.log(
          '[Libra] live sentence=$played readyWaitMs=$waitMs',
        );
        await audio.playFilesSequentially(
          [file],
          title: title,
          sessionType: sessionType,
          resetAfterCompletion: false,
          onChunkStarted: (_, _) {
            if (active()) {
              probe?.selected(index);
              onStarted?.call(index);
            }
          },
        );
        played++;
        idle.reset();
      } finally {
        if (await file.exists()) await file.delete();
      }
    }
  } catch (_) {
    if (active()) rethrow;
  }
}
