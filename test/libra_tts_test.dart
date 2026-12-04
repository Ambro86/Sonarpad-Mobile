import 'dart:convert';
import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sonarpad_mobile_starter/services/app_settings_service.dart';
import 'package:sonarpad_mobile_starter/tts/libra_model.dart';
import 'package:sonarpad_mobile_starter/tts/libra_native.dart';
import 'package:sonarpad_mobile_starter/tts/libra_text.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test(
    'CPU diagnostic includes the current limit and all reported processors',
    () {
      expect(LibraCpuTest.threadCounts(2), [2, 4, 6, 8]);
      expect(LibraCpuTest.threadCounts(6), [4, 6, 8]);
      expect(LibraCpuTest.threadCounts(12), [4, 6, 8, 12]);
    },
  );
  test('switching reading engines keeps their own voice preferences', () async {
    SharedPreferences.setMockInitialValues({});
    final settings = AppSettingsService();
    final edge = await settings.loadTtsVoice();
    await settings.saveLibraSettings('Sofia', 'it');
    await settings.saveTtsEngine('libra');
    expect(await settings.loadTtsVoice(), 'libra:Sofia');
    expect(await settings.loadLibraLanguage(), 'it');
    expect(
      LibraModel.voices.where((v) => LibraModel.isVoice('libra:$v')),
      hasLength(8),
    );
    await settings.saveTtsEngine('edge');
    expect(await settings.loadTtsVoice(), edge);
    expect(LibraModel.isVoice(edge), isFalse);
  });
  test('reading hands off complete phrases and retains long words', () {
    final word = 'lunghissima' * 8;
    expect(libraUtterances('Buongiorno! Come stai?', 14).toList(), [
      'Buongiorno!',
      'Come stai?',
    ]);
    expect(libraUtterances(word, 2).single, word);
    expect(libraUtterances('  ', 10), isEmpty);
    final text = List.filled(90, 'città').join(' ');
    expect(libraUtterances(text, 10).join(' '), text);
  });
  const dir = String.fromEnvironment('LIBRA_MODEL_TEST_DIR');
  test('live reading queues long clauses and keeps the export sentence intact', () {
    const first =
        'La gara riprende dopo la pausa e gli atleti tornano al cancelletto,';
    const second = 'mentre il pubblico segue i risultati sul tabellone.';
    const text = '$first $second';
    expect(libraReadingUtterances(text, 14), [first, second]);
    expect(libraUtterances(text, 14), [text]);
    expect(libraReadingUtterances('Ciao, come stai?', 14), [
      'Ciao, come stai?',
    ]);
    const numeric =
        'Il treno delle 12:45 passa per Saint-Vincent e percorre altri 12,5 chilometri prima di arrivare alla stazione.';
    expect(libraReadingUtterances(numeric, 14), [numeric]);
    const shortTail =
        'Il concorrente prosegue con grande precisione fino alla fine del tracciato e conclude la sua seconda discesa, per oggi.';
    expect(libraReadingUtterances(shortTail, 14), [shortTail]);
  });
  test('byte BPE agrees with the pinned reference tokenizer', () {
    final model = LibraTokenizer(
      jsonDecode(File('$dir/tokenizer.json').readAsStringSync()),
    );
    expect(model.encode('Ciao, questa è una prova.'), [
      34,
      22516,
      11,
      51601,
      11422,
      5093,
      96893,
      13,
    ]);
    expect(model.encode('Perché? Domani alle 8:30!'), [
      3889,
      74017,
      30,
      20751,
      5559,
      12304,
      220,
      23,
      25,
      18,
      15,
      0,
    ]);
    expect(model.encode('Hello, world!'), [9707, 11, 1879, 0]);
    expect(model.encode('你好，世界'), [108386, 3837, 99489]);
    expect(model.encode('Una citta\u0300.'), [64094, 96939, 13]);
  }, skip: dir.isEmpty);
}
