import 'package:flutter_test/flutter_test.dart';
import 'package:sonarpad_mobile_starter/services/radio_song_recognition.dart';

void main() {
  test('keeps the complete title separate from the announced artist', () {
    final song = RecognizedRadioSong.fromMatch({
      'title': '  A Song — Live  ',
      'artist': 'The Band',
    })!;
    expect(song.title, 'A Song — Live');
    expect(song.label, 'A Song — Live — The Band');
    expect(RecognizedRadioSong.fromMatch({'title': 'Hello'})!.label, 'Hello');
  });

  test(
    'no title is searchable when only the artist or no match is returned',
    () {
      final song = RecognizedRadioSong.fromMatch({
        'title': ' ',
        'artist': 'Elisa',
      })!;
      expect(song.title, isEmpty);
      expect(song.label, 'Elisa');
      expect(
        RecognizedRadioSong.fromMatch({'title': ' ', 'artist': null}),
        isNull,
      );
      expect(RecognizedRadioSong.fromMatch(null), isNull);
    },
  );
}
