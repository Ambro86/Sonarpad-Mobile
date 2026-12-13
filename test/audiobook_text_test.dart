import 'package:flutter_test/flutter_test.dart';
import 'package:sonarpad_mobile_starter/services/audiobook_export_service.dart';
import 'package:sonarpad_mobile_starter/tts/edge_tts_bridge.dart';

void main() {
  final tts = EdgeTtsBridge();

  for (final count in [0, 1, 2, 4, 8]) {
    test('audiobook split $count keeps all speech in order', () {
      for (final text in [
        'Uno due tre quattro cinque sei sette otto.',
        '一。二。三。四。五。六。七。八。',
        List.generate(
          53,
          (i) => 'Titolo $i. ${"frase. " * (i % 7)}',
        ).join('\n\n'),
      ]) {
        final chunks = tts.splitTextForStreaming(text);
        final groups = AudiobookExportService.groupChunks(chunks, count);
        expect(groups.length, count == 0 ? 1 : count);
        expect(groups.every((part) => part.isNotEmpty), isTrue);
        expect(
          groups.expand((part) => part).every((s) => s.trim().isNotEmpty),
          isTrue,
        );
        expect(
          groups.expand((part) => part).join().replaceAll(' ', ''),
          chunks.join().replaceAll(' ', ''),
        );
        if (chunks.length >= count) {
          expect(groups.expand((part) => part), orderedEquals(chunks));
        }
      }
    });
  }

  test('does not split a word or create empty audio files', () {
    expect(
      () => AudiobookExportService.groupChunks(['Unica'], 2),
      throwsA(isA<AudiobookTooShort>()),
    );
  });

  test('short clauses stay together up to and including 650 characters', () {
    final text = 'Prima; poi: ancora, ${"a" * 629}.';
    expect(text.length, 650);
    expect(tts.splitTextForStreaming('Titolo\n\n$text'), ['Titolo', text]);
  });

  test('long sentences prefer the last semicolon, then colon, then comma', () {
    final a = 'a' * 180;
    final b = 'b' * 420;
    final c = 'c' * 530;
    final d = 'd' * 600;
    final text = 'Uno; $a; $b: $c, $d.';
    expect(tts.splitTextForStreaming(text), ['Uno; $a;', '$b:', '$c,', '$d.']);
  });

  test('space is the last fallback, including one early in the window', () {
    final word = 'a' * 650;
    expect(tts.splitTextForStreaming('Ciao $word'), ['Ciao', word]);
    expect(tts.splitTextForStreaming('$word fine'), [word, 'fine']);
  });

  test('a delimiter at the 650th character stays with the preceding text', () {
    final prefix = 'a' * 649;
    expect(tts.splitTextForStreaming('$prefix; fine.'), ['$prefix;', 'fine.']);
    expect(tts.splitTextForStreaming('$prefix；結束。'), ['$prefix；', '結束。']);
  });
}
