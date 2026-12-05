import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:sonarpad_mobile_starter/services/radio_song_recognition.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  const url = String.fromEnvironment('SONARPAD_TEST_SONG_URL');
  const artist = String.fromEnvironment('SONARPAD_TEST_SONG_ARTIST');

  testWidgets('Recognizes an audio stream through the Shazam catalog', (
    _,
  ) async {
    final recognition = RadioSongRecognition();
    addTearDown(recognition.cancel);
    final match = await recognition.recognize(url);
    expect(match?.artist.toLowerCase(), contains(artist.toLowerCase()));
  }, skip: url.isEmpty || artist.isEmpty);
}
