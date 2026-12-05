import 'dart:async';
import 'dart:io';
import 'dart:math' as math;
import 'dart:typed_data';

import '../services/audio_player_service.dart';
import '../utils/app_logger.dart';

/// Public test passage. Keeping the same input makes readings on different
/// devices comparable without logging any text from the user's documents.
const libraTestArticle = <String>[
  'Le notizie di oggi.',
  'Il treno parte domani mattina dalla stazione di Torino.',
  'A Roma splende il sole.',
  'Nel pomeriggio il museo aprirà le porte ai visitatori.',
  'La gara è finita.',
  'Domani sarà pubblicato il calendario della prossima stagione.',
  'Entriamo ora nella biblioteca comunale.',
  'Nella sala principale sono già disponibili i libri della nuova collezione.',
  'Le scuole potranno prenotare una visita a partire da lunedì.',
  'Il servizio è gratuito.',
  'Nel fine settimana gli orari dei treni subiranno alcune modifiche.',
  'Si conclude qui il nostro notiziario.',
];

/// Measures the player's media clock. The physical output route may add
/// latency (for example Bluetooth). No microphone or recording is involved.
class LibraReadingProbe {
  LibraReadingProbe(AudioPlayerService audio) {
    _positions = audio.positionStream.listen((position) {
      final index = _index;
      if (index == null || !audio.isPlaying || position <= Duration.zero) {
        return;
      }
      final now = _watch.elapsedMilliseconds;
      final pos = position.inMilliseconds;
      if (pos > now - _selectedMs + 200 || pos > (_duration[index] ?? 0)) {
        return; // A late position event from the previous source.
      }
      final origin = now - pos;
      _starts.putIfAbsent(index, () => origin);
      _lastOrigin[index] = origin;
    });
    _memory = Timer.periodic(const Duration(milliseconds: 500), (_) {
      _rss = math.max(_rss, ProcessInfo.currentRss);
    });
  }

  final _epochUs = DateTime.now().microsecondsSinceEpoch;
  final _watch = Stopwatch()..start();
  final _sentences = <int, int>{};
  final _duration = <int, int>{},
      _starts = <int, int>{},
      _lastOrigin = <int, int>{};
  late final StreamSubscription<Duration> _positions;
  late final Timer _memory;
  int _rss = ProcessInfo.currentRss, _selectedMs = 0, _startupWait = 0;
  int? _pcmMs, _offerMs, _voiceOffsetMs, _index;

  void firstPcm(int epochUs) => _pcmMs = (epochUs - _epochUs) ~/ 1000;
  void startupWait(int ms) => _startupWait = ms;

  void offered(int index, File wav, {int? sentence}) {
    _sentences[index] = sentence ?? index;
    _duration[index] = (wav.lengthSync() - 44) ~/ 48;
    if (_offerMs != null) return;
    _offerMs = _watch.elapsedMilliseconds;
    final file = wav.openSync();
    try {
      file.setPositionSync(44);
      final samples = ByteData.sublistView(file.readSync(96000));
      // First voiced 10 ms window of the fixed 24 kHz mono reference.
      for (var start = 0; start + 480 <= samples.lengthInBytes; start += 480) {
        var energy = 0;
        for (var offset = start; offset < start + 480; offset += 2) {
          final sample = samples.getInt16(offset, Endian.little);
          energy += sample * sample;
        }
        if (energy > 240 * 32767 * 32767 * 1e-5) {
          _voiceOffsetMs = start ~/ 48;
          break;
        }
      }
    } finally {
      file.closeSync();
    }
  }

  void selected(int index) {
    if (_index == index) return;
    _index = index;
    _selectedMs = _watch.elapsedMilliseconds;
  }

  Future<void> finish(String pass, {required bool completed}) async {
    _watch.stop();
    _memory.cancel();
    await _positions.cancel();
    var maxGap = 0, totalGap = 0;
    for (final entry in _starts.entries) {
      final previous = _lastOrigin[entry.key - 1];
      final duration = _duration[entry.key - 1];
      final within = math.max(0, _lastOrigin[entry.key]! - entry.value);
      final between = previous == null || duration == null
          ? 0
          : math.max(0, entry.value - previous - duration);
      for (final gap in [within, between]) {
        if (gap >= 60) {
          maxGap = math.max(maxGap, gap);
          totalGap += gap;
        }
      }
    }
    final start = _starts[0], offer = _offerMs, onset = _voiceOffsetMs;
    await AppLogger.log(
      '[Libra] readingTest pass=$pass completed=$completed startEpochUs=$_epochUs '
      'firstPcmMs=$_pcmMs startupHoldMs=$_startupWait firstOfferMs=$offer '
      'playerStartDelayMs=${start != null && offer != null ? start - offer : null} '
      'firstWordEstimateMs=${start != null && onset != null ? start + onset : null} '
      'maxGapEstimateMs=$maxGap totalGapEstimateMs=$totalGap '
      'timedSentences=${_starts.keys.map((i) => _sentences[i]).toSet().length}/${libraTestArticle.length} '
      'totalMs=${_watch.elapsedMilliseconds} sampledPeakRssMiB=${_rss ~/ 1048576}',
    );
  }
}
