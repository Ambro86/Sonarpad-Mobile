import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Online media extras stay out of public release notes', () {
    final entries = (jsonDecode(File('assets/changelog.json').readAsStringSync())
            as List)
        .cast<Map<String, dynamic>>();
    final current = entries.singleWhere((e) => e['version'] == '0.5.6');
    final previous = entries.singleWhere((e) => e['version'] == '0.5.2');
    for (final item in ['DailyEmotion', 'Shazam', 'AirPlay', 'SonarMusic']) {
      expect(current['it_extra'], contains(contains(item)));
    }
    expect(previous['it_extra'], contains(contains('SonarMusic')));
    for (final entry in [current, previous]) {
      for (final field in entry.entries) {
        if (field.key == 'it_extra' || field.value is! List) continue;
        final notes = (field.value as List).cast<String>();
        for (final note in notes) {
          expect(note, isNot(matches(RegExp('DailyEmotion|Shazam|DLNA|AirPlay'))));
          if (entry == current) expect(note, isNot(contains('SonarMusic')));
        }
      }
    }
  });


  test('0.5.1 past TV programme recording fix is Italian extra only', () {
    final decoded = jsonDecode(File('assets/changelog.json').readAsStringSync());
    final entries = (decoded as List).cast<Map<String, dynamic>>();
    final entry = entries.firstWhere((item) => item['version'] == '0.5.1');

    const expected =
        'Nella guida TV, l’azione “Programma registrazione” non viene più mostrata per i programmi già terminati; resta disponibile per i programmi attualmente in onda e per quelli futuri.';

    final extras = (entry['it_extra'] as List).cast<String>();
    expect(extras, contains(expected));

    for (final language in const [
      'it',
      'en',
      'fr',
      'es',
      'pt',
      'pt_BR',
      'pl',
      'cs',
      'de',
      'zh_CN',
      'uk',
      'ro',
    ]) {
      final changes = (entry[language] as List).cast<String>();
      expect(changes.length, greaterThanOrEqualTo(6), reason: language);
      expect(changes.length, (entry['it'] as List).length, reason: language);
      expect(changes, everyElement(isNotEmpty), reason: language);
      expect(changes, contains(contains('Edge')), reason: language);
      expect(changes, contains(contains('SonarMusic')), reason: language);
      expect(changes, isNot(contains(expected)), reason: language);
    }

    // New release notes can be prepended without removing existing features.
    final italian = (entry['it'] as List).cast<String>();
    expect(italian, contains(contains('Apri URL')));
    expect(italian, contains(contains('ricorda automaticamente')));
    expect(italian, contains(allOf(
      contains('Crea audiodescrizione con IA'),
      contains('libreria Foto'),
    )));
    expect(italian, contains(contains('voci Edge')));
    expect(italian, contains(contains('SonarMusic')));
    expect(italian, contains(contains('Taglia file media')));
  });
  test('0.5.0 Rai audio-description preference is Italian extra only', () {
    final decoded = jsonDecode(File('assets/changelog.json').readAsStringSync());
    final entries = (decoded as List).cast<Map<String, dynamic>>();
    final entry = entries.firstWhere((item) => item['version'] == '0.5.0');

    const italianExtra =
        'Aggiunta per i canali Rai l’impostazione protetta “Preferisci l’audiodescrizione quando disponibile”, attiva di default: chi ha inserito un codice Sonarpad valido può scegliere se usare automaticamente la traccia audiodescritta oppure preferire l’audio italiano normale.';

    final extras = (entry['it_extra'] as List).cast<String>();
    expect(extras.where((change) => change == italianExtra).length, 1);

    const publicTranslations = <String, String>{
      'it': italianExtra,
      'en': 'Added the protected “Prefer audio description when available” setting for Rai channels, enabled by default: users with a valid Sonarpad code can choose whether to use the audio-described track automatically or prefer the normal Italian audio.',
      'fr': 'Ajout pour les chaînes Rai du réglage protégé « Préférer l’audiodescription lorsqu’elle est disponible », activé par défaut : les utilisateurs disposant d’un code Sonarpad valide peuvent choisir d’utiliser automatiquement la piste avec audiodescription ou de préférer l’audio italien normal.',
      'es': 'Añadido para los canales Rai el ajuste protegido “Preferir la audiodescripción cuando esté disponible”, activado por defecto: quienes tengan un código Sonarpad válido pueden elegir entre usar automáticamente la pista con audiodescripción o preferir el audio italiano normal.',
      'pt': 'Adicionada para os canais Rai a definição protegida «Preferir audiodescrição quando disponível», ativa por predefinição: quem tiver um código Sonarpad válido pode escolher entre usar automaticamente a faixa com audiodescrição ou preferir o áudio italiano normal.',
      'pt_BR': 'Adicionada para os canais Rai a configuração protegida “Preferir audiodescrição quando disponível”, ativada por padrão: quem tiver um código Sonarpad válido pode escolher entre usar automaticamente a faixa com audiodescrição ou preferir o áudio italiano normal.',
      'pl': 'Dodano dla kanałów Rai chronione ustawienie „Preferuj audiodeskrypcję, gdy jest dostępna”, domyślnie włączone: użytkownicy z prawidłowym kodem Sonarpad mogą wybrać automatyczną audiodeskrypcję albo zwykły włoski dźwięk.',
      'cs': 'Pro kanály Rai bylo přidáno chráněné nastavení „Upřednostnit audiopopis, pokud je k dispozici“, které je ve výchozím nastavení zapnuté: uživatelé s platným kódem Sonarpad si mohou vybrat automatický audiopopis nebo běžný italský zvuk.',
      'de': 'Für Rai-Sender wurde die geschützte Einstellung „Audiodeskription bevorzugen, wenn verfügbar“ hinzugefügt und standardmäßig aktiviert: Nutzer mit gültigem Sonarpad-Code können zwischen automatischer Audiodeskription und normalem italienischem Ton wählen.',
      'zh_CN': 'Rai 频道新增受保护的“有音频描述时优先使用”设置，默认开启：持有有效 Sonarpad 代码的用户可选择自动使用音频描述音轨，或优先使用普通意大利语音轨。',
      'uk': 'Для каналів Rai додано захищене налаштування «Віддавати перевагу аудіодискрипції, коли вона доступна», увімкнене за замовчуванням: користувачі з дійсним кодом Sonarpad можуть вибрати автоматичну аудіодискрипцію або звичайне італійське аудіо.',
      'ro': 'Pentru canalele Rai a fost adăugată setarea protejată „Preferă audiodescrierea când este disponibilă”, activată implicit: utilizatorii cu un cod Sonarpad valid pot alege audiodescrierea automată sau sunetul italian normal.',
    };

    for (final item in publicTranslations.entries) {
      final changes = (entry[item.key] as List).cast<String>();
      expect(changes, isNot(contains(item.value)), reason: item.key);
    }
  });

  test('0.4.0 Italian extra changelog entries stay code-gated', () {
    final decoded = jsonDecode(File('assets/changelog.json').readAsStringSync());
    final entries = (decoded as List).cast<Map<String, dynamic>>();
    final entry = entries.firstWhere((item) => item['version'] == '0.4.0');

    final extras = (entry['it_extra'] as List).cast<String>();
    expect(extras, hasLength(7));
    expect(extras[0], contains('Aggiunte le registrazioni programmate di Radio e TV'));
    expect(extras[1], contains('recupero della lista dei canali'));
    expect(extras[2], contains('canali regionali e nazionali'));
    expect(extras[3], contains('leggere la trama di ogni programma'));
    expect(extras[4], contains('audiodescrizioni e i contenuti di RaiPlay Sound'));
    expect(extras[5], contains('Aggiunto La7 Play'));
    expect(extras[6], contains('Riproduci diretta'));

    for (final language in const [
      'en',
      'fr',
      'es',
      'pt',
      'pt_BR',
      'pl',
      'cs',
      'de',
      'uk',
      'zh_CN',
    ]) {
      final changes = (entry[language] as List).cast<String>().join('\n');
      expect(changes, isNot(contains('registrazioni programmate di Radio e TV')));
      expect(changes, isNot(contains('canali regionali e nazionali')));
      expect(changes, isNot(contains('leggere la trama di ogni programma')));
      expect(changes, isNot(contains('audiodescrizioni e i contenuti di RaiPlay Sound')));
      expect(changes, isNot(contains('Riproduci diretta')));
    }

    final publicItalian = (entry['it'] as List).cast<String>().join('\n');
    for (final extra in extras) {
      expect(publicItalian, isNot(contains(extra)));
    }
  });

  test('0.4.0 includes the fullscreen video fix in every language', () {
    final decoded = jsonDecode(File('assets/changelog.json').readAsStringSync());
    final entries = (decoded as List).cast<Map<String, dynamic>>();
    final entry = entries.firstWhere((item) => item['version'] == '0.4.0');

    final expectedOptionNames = <String, String>{
      'it': 'Video orizzontale a schermo intero',
      'en': 'Landscape full-screen video',
      'fr': 'Vidéo horizontale en plein écran',
      'es': 'Vídeo horizontal a pantalla completa',
      'pt': 'Vídeo horizontal em ecrã inteiro',
      'pt_BR': 'Vídeo horizontal em tela cheia',
      'pl': 'Wideo poziome na pełnym ekranie',
      'cs': 'Vodorovné video přes celou obrazovku',
      'de': 'Video im Querformat als Vollbild',
      'zh_CN': '横屏全屏视频',
      'uk': 'Відео на весь екран у горизонтальній орієнтації',
    };

    for (final option in expectedOptionNames.entries) {
      final changes = (entry[option.key] as List).cast<String>().join('\n');
      expect(changes, contains('SonarTube'));
      expect(changes, contains(option.value));
    }
  });


  test('0.4.0 includes readable Edge labels and direct news sharing in every language', () {
    final decoded = jsonDecode(File('assets/changelog.json').readAsStringSync());
    final entries = (decoded as List).cast<Map<String, dynamic>>();
    final entry = entries.firstWhere((item) => item['version'] == '0.4.0');

    final edgeSnippets = <String, String>{
      'it': 'etichette più umane e meno tecniche',
      'en': 'more human-friendly and less technical labels',
      'fr': 'libellés plus naturels et moins techniques',
      'es': 'etiquetas más claras y menos técnicas',
      'pt': 'etiquetas mais naturais e menos técnicas',
      'pt_BR': 'rótulos mais naturais e menos técnicos',
      'pl': 'bardziej zrozumiałe i mniej techniczne etykiety',
      'cs': 'přirozenější a méně technické',
      'de': 'verständlicheren und weniger technischen Bezeichnungen',
      'zh_CN': '标签更加自然易懂',
      'uk': 'зрозумілішими та менш технічними',
    };
    final shareSnippets = <String, String>{
      'it': 'azioni secondarie',
      'en': 'secondary actions',
      'fr': 'actions secondaires',
      'es': 'acciones secundarias',
      'pt': 'ações secundárias',
      'pt_BR': 'ações secundárias',
      'pl': 'akcji dodatkowych',
      'cs': 'vedlejších akcí',
      'de': 'sekundären Aktionen',
      'zh_CN': '辅助操作',
      'uk': 'додаткові дії',
    };

    for (final language in edgeSnippets.keys) {
      final changes = (entry[language] as List).cast<String>();
      expect(changes.any((change) => change.contains(edgeSnippets[language]!)), isTrue);
      expect(changes.any((change) => change.contains(shareSnippets[language]!)), isTrue);
    }

    final news = File('lib/screens/news_screen.dart').readAsStringSync();
    expect(news, contains("id: 'share'"));
    expect(news, contains('label: l10n.shareArticle'));
    expect(news, contains("event.type == 'customAction' && event.action == 'share'"));
    expect(news, contains('CustomSemanticsAction(label: l10n.shareArticle)'));
    expect(news, contains('_shareArticle(article)'));
  });

  test('0.4.0 includes document rename from secondary actions in every language', () {
    final decoded = jsonDecode(File('assets/changelog.json').readAsStringSync());
    final entries = (decoded as List).cast<Map<String, dynamic>>();
    final entry = entries.firstWhere((item) => item['version'] == '0.4.0');

    final renameSnippets = <String, String>{
      'it': 'rinominare i documenti',
      'en': 'rename documents',
      'fr': 'renommer les documents',
      'es': 'renombrar documentos',
      'pt': 'renomear documentos',
      'pt_BR': 'renomear documentos',
      'pl': 'zmiany nazw dokumentów',
      'cs': 'přejmenovat dokumenty',
      'de': 'Dokumente können jetzt umbenannt werden',
      'zh_CN': '重命名文档',
      'uk': 'перейменовувати документи',
    };

    for (final item in renameSnippets.entries) {
      final changes = (entry[item.key] as List).cast<String>();
      expect(changes.any((change) => change.contains(item.value)), isTrue);
    }
  });

  test('0.4.0 keeps VoiceOver three-finger note on iOS and TalkBack long press on Android', () {
    final decoded = jsonDecode(File('assets/changelog.json').readAsStringSync());
    final entries = (decoded as List).cast<Map<String, dynamic>>();
    final entry = entries.firstWhere((item) => item['version'] == '0.4.0');

    final threeFingerSnippets = <String, String>{
      'it': 'gesto a tre dita di VoiceOver',
      'en': 'three-finger gesture',
      'fr': 'geste VoiceOver à trois doigts',
      'es': 'gesto de tres dedos de VoiceOver',
      'pt': 'gesto de três dedos do VoiceOver',
      'pt_BR': 'gesto de três dedos do VoiceOver',
      'pl': 'gestem VoiceOver trzema palcami',
      'cs': 'tříprstým gestem VoiceOveru',
      'de': 'Drei-Finger-Geste von VoiceOver',
      'zh_CN': 'VoiceOver 的三指手势',
      'uk': 'жестом VoiceOver трьома пальцями',
    };
    final androidLongPressSnippets = <String, String>{
      'it': 'doppio tap trattenuto',
      'en': 'double tap and hold',
      'fr': 'double appui prolongé',
      'es': 'doble toque mantenido',
      'pt': 'duplo toque prolongado',
      'pt_BR': 'toque duplo prolongado',
      'pl': 'podwójne stuknięcie z przytrzymaniem',
      'cs': 'dvojitým klepnutím s podržením',
      'de': 'Doppeltippen und Halten',
      'zh_CN': '双击并按住',
      'uk': 'подвійним дотиком з утриманням',
    };
    final iosLongPressSnippets = <String, String>{
      'it': 'doppio tap trattenuto',
      'en': 'double tap and hold',
      'fr': 'double appui prolongé',
      'es': 'doble toque mantenido',
      'pt': 'duplo toque prolongado',
      'pt_BR': 'toque duplo prolongado',
      'pl': 'podwójnym stuknięciem z przytrzymaniem',
      'cs': 'dvojitým klepnutím s podržením',
      'de': 'Doppeltippen und Halten',
      'zh_CN': '双击并按住',
      'uk': 'подвійним дотиком з утриманням',
    };
    final ios = (entry['ios'] as Map<String, dynamic>);
    final android = (entry['android'] as Map<String, dynamic>);

    for (final language in threeFingerSnippets.keys) {
      final base = (entry[language] as List).cast<String>().join('\n');
      final iosText = (ios[language] as List).cast<String>().join('\n');
      final androidText = (android[language] as List).cast<String>().join('\n');
      expect(base, isNot(contains(threeFingerSnippets[language]!)));
      expect(base, isNot(contains(androidLongPressSnippets[language]!)));
      expect(iosText, contains(threeFingerSnippets[language]!));
      expect(iosText, contains('VoiceOver'));
      expect(iosText, contains(iosLongPressSnippets[language]!));
      expect(androidText, contains('TalkBack'));
      expect(androidText, contains(androidLongPressSnippets[language]!));
    }

    final service = File('lib/services/changelog_service.dart').readAsStringSync();
    expect(service, contains("readPlatformChanges('ios')"));
    expect(service, contains("readPlatformChanges('android')"));
    expect(service, contains('TargetPlatform.iOS'));
    expect(service, contains('TargetPlatform.android'));
    expect(service, contains('platform: defaultTargetPlatform'));
  });

  test('changelog resolves Italian extras only after validating Sonarpad code', () {
    final service = File('lib/services/changelog_service.dart').readAsStringSync();
    expect(service, contains("json['it_extra']"));
    expect(service, contains("languageCode == 'it'"));
    expect(service, contains('hasSonarpadExtraAccess()'));
    expect(service, contains('AppSettingsService().getTvSecretCode()'));
    expect(service, contains('TvService().isSecretCodeValid(code)'));
    expect(service, contains('RaiPlayService().isSecretCodeValid(code)'));
    expect(service, contains('RaiPlaySoundService().isSecretCodeValid(code)'));
    expect(service, contains('includeItalianExtras: includeItalianExtras'));

    final screen = File('lib/screens/changelog_screen.dart').readAsStringSync();
    expect(screen, contains('visibleChangesFor(entry, languageCode)'));
  });
}
