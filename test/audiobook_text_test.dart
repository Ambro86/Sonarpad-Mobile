import 'package:flutter_test/flutter_test.dart';
import 'package:sonarpad_mobile_starter/tts/edge_tts_bridge.dart';

void main() {
  final tts = EdgeTtsBridge();

  test('short clauses stay together up to and including 650 characters', () {
    final text = 'Prima; poi: ancora, ' + 'a' * 629 + '.';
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
