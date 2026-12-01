import 'dart:convert';

import 'package:html/dom.dart' show Element;
import 'package:html/parser.dart' as html;
import 'package:http/http.dart' as http;

/// Wiktionary lookup and plain-text rules ported from Windows wiktionary.rs.
class DictionaryEntry {
  const DictionaryEntry({
    required this.word,
    required this.language,
    required this.definitions,
    required this.synonyms,
    this.limited = false,
    this.grammarHeadings = const {},
    this.verbForms,
  });
  final String word;
  final String language;
  final List<String> definitions;
  final List<String> synonyms;
  final bool limited;
  final Map<int, String> grammarHeadings;
  final String? verbForms;
  Uri get source => Uri.https('$language.wiktionary.org', '/wiki/$word');
}

class DictionaryRequestException implements Exception {
  const DictionaryRequestException(this.code);
  final String code;
}

class OnlineDictionaryService {
  OnlineDictionaryService({http.Client? client})
    : _client = client ?? http.Client();
  final http.Client _client;
  void close() => _client.close();

  Future<Map<String, dynamic>> _request(
    String language,
    Map<String, String> parameters,
  ) async {
    final response = await _client
        .get(
          Uri.https('$language.wiktionary.org', '/w/api.php', {
            ...parameters,
            'format': 'json',
            'formatversion': '2',
          }),
          headers: {'User-Agent': 'SonarpadMobile/1.0 (Wiktionary dictionary)'},
        )
        .timeout(const Duration(seconds: 15));
    if (response.statusCode != 200) {
      throw DictionaryRequestException('http_${response.statusCode}');
    }
    final data =
        jsonDecode(utf8.decode(response.bodyBytes)) as Map<String, dynamic>;
    if (data['error'] != null) {
      final code = data['error']['code'];
      throw DictionaryRequestException(
        code == 'missingtitle' ? 'not_found' : 'api_error',
      );
    }
    return data;
  }

  Future<DictionaryEntry> lookup(String word, {String language = 'it'}) async {
    word = word.trim();
    if (word.isEmpty ||
        !RegExp(r'^[a-z]{2,3}(?:-[a-z]+)?$').hasMatch(language)) {
      throw const DictionaryRequestException('invalid_query');
    }
    if (RegExp(r'^\p{Lu}', unicode: true).hasMatch(word)) {
      if (language == 'tr') {
        word = word.replaceAll('İ', 'i').replaceAll('I', 'ı');
      }
      word = word.toLowerCase();
    }
    final info = await _request(language, {
      'action': 'query',
      'prop': 'info',
      'titles': word,
      'redirects': '1',
    });
    final pages = info['query']?['pages'] as List? ?? const [];
    if (pages.isEmpty || pages.first['missing'] == true) {
      throw const DictionaryRequestException('not_found');
    }
    final page = pages.first as Map;
    final title = page['title'] as String? ?? word;
    final limited = (page['length'] as num? ?? 0) > 30000;
    var section = '1';
    Future<String> readSection(String index) async {
      final parsed = await _request(language, {
        'action': 'parse',
        'page': title,
        'prop': 'wikitext',
        'section': index,
      });
      final text = parsed['parse']?['wikitext'];
      if (text is! String) {
        throw const DictionaryRequestException('invalid_response');
      }
      return text;
    }

    var text = await readSection(section);
    // In the English edition, codes and symbols may precede the English entry.
    final firstLanguage = RegExp(
      r'^==\s*([^=]+?)\s*==\s*$',
      multiLine: true,
    ).firstMatch(text)?[1];
    if (language == 'en' && firstLanguage == 'Translingual') {
      try {
        final index = await _request(language, {
          'action': 'parse',
          'page': title,
          'prop': 'sections',
        });
        final english = (index['parse']?['sections'] as List? ?? const [])
            .whereType<Map>()
            .where(
              (h) => h['line'] == 'English' && h['level'].toString() == '2',
            )
            .firstOrNull;
        if (english != null) {
          final englishSection = english['index'].toString();
          text = await readSection(englishSection);
          section = englishSection;
        }
      } on Exception {
        // The original section is still available if the index cannot be read.
      }
    }
    final entry = WiktionaryParser.parse(
      text,
      word: title,
      language: language,
      limited: limited,
    );
    if (entry.definitions.isEmpty) {
      throw const DictionaryRequestException('not_found');
    }
    if (entry.grammarHeadings.values.any(WiktionaryParser.isVerbHeading)) {
      try {
        final response = await _request(language, {
          'action': 'parse',
          'prop': 'text',
          'disableeditsection': '1',
          'page': language == 'it'
              ? 'Appendice:Coniugazioni/Italiano/$title'
              : title,
          if (language != 'it') 'section': section,
        });
        final rendered = response['parse']?['text'];
        if (rendered is String) {
          final forms = WiktionaryParser.verbForms(rendered, language, title);
          if (forms != null) {
            return DictionaryEntry(
              word: title,
              language: language,
              definitions: entry.definitions,
              synonyms: entry.synonyms,
              limited: limited,
              grammarHeadings: entry.grammarHeadings,
              verbForms: forms,
            );
          }
        }
      } on Exception {
        // Inflections are supplementary. The definitions are already available.
      }
    }
    return entry;
  }
}

class WiktionaryParser {
  static final _letters = RegExp(r'\p{L}', unicode: true);
  static final _alphanumeric = RegExp(r'[\p{L}\p{N}]', unicode: true);
  static const _codes = {
    'en',
    'it',
    'es',
    'pt',
    'sv',
    'vi',
    'cs',
    'pl',
    'fr',
    'sr',
    'de',
  };
  static const _grammar = {
    'w',
    'm',
    'f',
    'n',
    'mf',
    'fm',
    'sg',
    'pl',
    'sing',
    'plural',
    'case',
    'nom',
    'gen',
    'dat',
    'acc',
    'voc',
  };

  static List<String> _parts(String input) {
    final parts = <String>[];
    var braces = 0, links = 0, start = 0;
    for (var i = 0; i < input.length; i++) {
      final pair = i + 1 < input.length ? input.substring(i, i + 2) : '';
      if (pair == '{{') {
        braces++;
        i++;
      } else if (pair == '}}') {
        braces--;
        i++;
      } else if (pair == '[[') {
        links++;
        i++;
      } else if (pair == ']]') {
        links--;
        i++;
      } else if (input[i] == '|' && braces == 0 && links == 0) {
        parts.add(input.substring(start, i));
        start = i + 1;
      }
    }
    parts.add(input.substring(start));
    return parts;
  }

  static String _template(String text) {
    final parts = _parts(text);
    if (parts.first.trim().toLowerCase() == 'w') return '';
    var chosen = '';
    for (var part in parts.skip(1)) {
      part = part.trim();
      if (part.startsWith('ft=')) {
        if (_letters.hasMatch(part.substring(3))) chosen = part.substring(3);
      } else if (!part.contains('=') &&
          part.isNotEmpty &&
          (_letters.hasMatch(part) || !_letters.hasMatch(chosen))) {
        chosen = part;
      }
    }
    return chosen;
  }

  static String clean(String input) {
    var text = input.replaceAll(RegExp(r'<!--.*?(?:-->|$)', dotAll: true), '');
    text = text.replaceAll(
      RegExp(
        r'<ref\b[^>]*?/>|<ref\b[^>]*>.*?(?:</ref\s*>|$)',
        caseSensitive: false,
        dotAll: true,
      ),
      '',
    );
    // Images are not part of a definition; remove balanced links including captions.
    text = _links(text, imagesOnly: true);
    while (text.contains('{{')) {
      final start = text.indexOf('{{');
      var depth = 0, end = -1;
      for (var i = start; i + 1 < text.length; i++) {
        final pair = text.substring(i, i + 2);
        if (pair == '{{') {
          depth++;
          i++;
        } else if (pair == '}}') {
          depth--;
          i++;
          if (depth == 0) {
            end = i + 1;
            break;
          }
        }
      }
      if (end < 0) {
        text = text.substring(0, start);
        break;
      }
      text = text.replaceRange(
        start,
        end,
        _template(text.substring(start + 2, end - 2)),
      );
    }
    text = _links(text);
    text = text.replaceAllMapped(
      RegExp(r'\[https?://[^\s\]]+(?:\s+([^\]]*))?\]'),
      (m) => m[1] ?? '',
    );
    text = html.parseFragment(text).text ?? '';
    return text.replaceAll("''", '').replaceAll(RegExp(r'\s+'), ' ').trim();
  }

  static String _links(String text, {bool imagesOnly = false}) {
    final out = StringBuffer();
    for (var i = 0; i < text.length;) {
      if (!text.startsWith('[[', i)) {
        out.write(text[i++]);
        continue;
      }
      final start = i;
      var depth = 1;
      i += 2;
      final contentStart = i;
      while (i < text.length && depth > 0) {
        if (text.startsWith('[[', i)) {
          depth++;
          i += 2;
        } else if (text.startsWith(']]', i)) {
          depth--;
          i += 2;
        } else {
          i++;
        }
      }
      if (depth != 0) {
        out.write(text.substring(start));
        break;
      }
      final content = text.substring(contentStart, i - 2);
      final image = RegExp(
        r'^(File|Image|Fichier|Datei|Immagine):',
        caseSensitive: false,
      ).hasMatch(content);
      if (image) continue;
      out.write(
        imagesOnly ? text.substring(start, i) : _links(_parts(content).last),
      );
    }
    return out.toString();
  }

  static String _grammarToken(String token) =>
      token.toLowerCase().replaceAll(RegExp(r'^[^a-z-]+|[^a-z-]+$'), '');
  static String normalize(String text) {
    final words = text.split(RegExp(r'\s+'));
    final qid = RegExp(r'^[Qq]\d+[a-zA-Z]?$');
    while (words.isNotEmpty &&
        (_codes.contains(words.first) || qid.hasMatch(words.first))) {
      words.removeAt(0);
    }
    var grammarCount = 0;
    while (grammarCount < words.length &&
        _grammar.contains(_grammarToken(words[grammarCount]))) {
      grammarCount++;
    }
    if (grammarCount == words.length) return '';
    if (grammarCount >= 2) words.removeRange(0, grammarCount);
    while (words.isNotEmpty &&
        (RegExp(
              r'^[a-z]$|^[a-fA-F0-9]{6}(?:[a-fA-F0-9]{2})?$',
            ).hasMatch(words.last) ||
            qid.hasMatch(words.last))) {
      words.removeLast();
    }
    text = words
        .join(' ')
        .replaceFirst(RegExp(r'[\s.,;]*\d{4}-\d{1,2}-\d{1,2}$'), '')
        .replaceFirst(RegExp(r'^[Qq]\d+(?:[a-zA-Z](?=\W|$))?\s*'), '')
        .trim();
    if (text == 'ing-form' ||
        text == 'inflection of' ||
        _codes.contains(text) ||
        qid.hasMatch(text)) {
      return '';
    }
    return text;
  }

  static const _italianHeadings = {
    'sost': 'Sostantivo',
    'sost form': 'Forma nominale',
    'agg': 'Aggettivo',
    'agg form': 'Forma aggettivale',
    'verb': 'Verbo',
    'verb form': 'Forma verbale',
    'avv': 'Avverbio',
    'pronome': 'Pronome',
    'art': 'Articolo',
    'inter': 'Interiezione',
    'prep': 'Preposizione',
    'cong': 'Congiunzione',
    'espr': 'Espressione',
    'nome proprio': 'Nome proprio',
  };
  static const _englishHeadings = {
    'Noun',
    'Proper noun',
    'Verb',
    'Adjective',
    'Adverb',
    'Preposition',
    'Interjection',
    'Pronoun',
    'Conjunction',
    'Determiner',
    'Article',
    'Numeral',
    'Phrase',
    'Proverb',
    'Particle',
    'Prefix',
    'Suffix',
    'Symbol',
    'Letter',
    'Participle',
  };
  static final _italianSection = RegExp(r'^\{\{-([^|}]+?)-(?:\|[^}]*)?\}\}');
  static final _italianVerbType = RegExp(
    r'^\{\{(transitivo|intransitivo|riflessivo|pronominale|impersonale)(?:\|it)?\}\}',
    caseSensitive: false,
  );
  static final _section = RegExp(r'^={2,}\s*(.*?)\s*={2,}\s*$');
  static final _spanishPos = RegExp(
    r'^(sustantivo|verbo|adjetivo|adverbio|interjección|preposición|pronombre|conjunción|artículo|locución|numeral|determinante)(?: [a-záéíóúüñ]+)*$',
  );

  // null means this line is not a heading; an empty heading ends the previous group.
  static String? _heading(String line, String lang, String current) {
    if (lang == 'it') {
      final tag = _italianSection.firstMatch(line);
      if (tag != null) return _italianHeadings[tag[1]] ?? '';
      if (isVerbHeading(current)) {
        final subtype = _italianVerbType.firstMatch(line);
        if (subtype != null) return 'Verbo ${subtype[1]!.toLowerCase()}';
      }
    }
    if (!line.startsWith('==')) return null;
    final heading = _section.firstMatch(line)?[1]?.trim();
    if (heading == null) return null;
    if (lang == 'en' && _englishHeadings.contains(heading)) return heading;
    if (lang == 'es') {
      final name = heading
          .replaceFirst('{{', '')
          .split('|')
          .first
          .replaceAll('}}', '')
          .trim()
          .toLowerCase();
      if (_spanishPos.hasMatch(name)) {
        return name[0].toUpperCase() + name.substring(1);
      }
    }
    return '';
  }

  static bool isVerbHeading(String label) =>
      label == 'Verb' || label == 'Verbo' || label.startsWith('Verbo ');

  static Element? _tableOf(Element child) {
    var parent = child.parent;
    while (parent != null && parent.localName != 'table') {
      parent = parent.parent;
    }
    return parent;
  }

  static String? verbForms(String rendered, String language, String word) {
    final doc = html.parseFragment(rendered);
    final forms = <String>{};
    if (language == 'en') {
      for (final head in doc.querySelectorAll('.headword-line')) {
        if (head.querySelector('.headword[lang="en"]')?.text.trim() != word) {
          continue;
        }
        final inflections = head.querySelectorAll('.form-of[lang="en"]');
        String? firstForm(String type) => inflections
            .where((el) => el.classes.contains(type))
            .firstOrNull
            ?.text
            .trim();
        final past = firstForm('spast-form-of');
        final participle = firstForm('past|part-form-of');
        if (past != null && participle != null) {
          forms.add('Simple past: $past. Past participle: $participle');
        }
        final combined = firstForm('ed-form-form-of');
        if (combined != null) {
          forms.add('Simple past and past participle: $combined');
        }
      }
    } else if (language == 'es' || language == 'it') {
      final italian = language == 'it';
      for (final header in doc.querySelectorAll('th')) {
        if (header.text.trim().toLowerCase() !=
            (italian ? 'participio passato' : 'participio')) {
          continue;
        }
        final table = _tableOf(header);
        final sameLemma =
            table
                ?.querySelectorAll('th')
                .any(
                  (h) =>
                      _tableOf(h) == table &&
                      h.text.trim().toLowerCase() ==
                          (italian ? 'infinito' : 'infinitivo') &&
                      h.nextElementSibling?.text.trim() == word,
                ) ??
            false;
        final cell = header.nextElementSibling;
        if (!sameLemma || cell?.localName != 'td') continue;
        var form = cell!.text.trim().replaceAll(RegExp(r'\s+'), ' ');
        if (!italian &&
            form.contains('†') &&
            RegExp(r'†\s*arcaico').hasMatch(doc.text ?? '')) {
          form = form.replaceAll('†', ' (arcaico)');
        }
        if (form.isNotEmpty && form.length < 100 && _letters.hasMatch(form)) {
          forms.add("${italian ? 'Participio passato' : 'Participio'}: $form");
        }
      }
    }
    return forms.length == 1 ? forms.single : null;
  }

  static DictionaryEntry parse(
    String text, {
    required String word,
    required String language,
    bool limited = false,
  }) {
    final senses = <({String definition, String heading})>[];
    var heading = '';
    final synonyms = <String>[];
    var block = '';
    final singleLemma = RegExp(r'^[\p{Ll}][\p{L}\x27’-]*\.$', unicode: true);
    for (final raw in const LineSplitter().convert(text)) {
      final line = raw.trimLeft();
      heading = _heading(line, language, heading) ?? heading;
      if (line.startsWith('{{')) {
        block = line.startsWith('{{Bedeutungen}}')
            ? 'definitions'
            : line.startsWith('{{Synonyme}}') || line.startsWith('{{-sin-}}')
            ? 'synonyms'
            : '';
      }
      if (block == 'synonyms' && !limited) {
        final match = RegExp(
          r'^:\s*\[[\d\s,–—?*\-]+\]\s*(.*)$',
        ).firstMatch(line);
        final value =
            match?[1] ?? (line.startsWith('*') ? line.substring(1) : null);
        if (value != null) {
          final cleaned = normalize(clean(value));
          if (cleaned.isNotEmpty) synonyms.add(cleaned);
        }
      }
      if (senses.length >= (limited ? 5 : 1000)) continue;
      String? value;
      var subpoint = false;
      if (language == 'de') {
        if (block == 'definitions') {
          final body = line.replaceFirst('{{Bedeutungen}}', '');
          value = RegExp(
            r'^:\s*\[[\d\s,–—?*\-]+\]\s*(.*)$',
          ).firstMatch(body.trim())?[1];
        }
      } else if (line.startsWith('# ')) {
        value = line.substring(2);
      } else if (line.startsWith('#*') && !line.startsWith('#**')) {
        value = line.substring(2);
        subpoint = true;
      } else {
        final match = RegExp(r'^;\s*\d+([^\n]*)').firstMatch(line);
        if (match != null) {
          value = match[1]!;
          if (value.contains(':')) {
            value = value.substring(value.indexOf(':') + 1);
          }
          subpoint = true;
        }
      }
      if (value == null) continue;
      var cleaned = normalize(clean(value));
      if (cleaned.isEmpty || !_alphanumeric.hasMatch(cleaned)) continue;
      if ((subpoint || senses.isNotEmpty) && singleLemma.hasMatch(cleaned)) {
        continue;
      }
      if (subpoint &&
          RegExp(
            r'^\p{Ll}+\s+[Pp](?:ág\.?|ag\.?|\.)\s*\d',
            unicode: true,
          ).hasMatch(cleaned)) {
        continue;
      }
      cleaned = String.fromCharCodes(cleaned.runes.take(500));
      senses.add((definition: cleaned, heading: heading));
    }
    if (language == 'es' && senses.length > 1) {
      senses.removeWhere(
        (s) => RegExp(
          r'^[\p{L}-]+(?:ar|er|ir)[.,;:]?$',
          unicode: true,
        ).hasMatch(s.definition),
      );
    }
    // A compact Italian sense marker (#text) is valid too. Only retry it
    // when the original extraction yielded no definitions.
    if (language == 'it' &&
        senses.isEmpty &&
        RegExp(r'^#(?=\p{L})', multiLine: true, unicode: true).hasMatch(text)) {
      return parse(
        text.replaceAll(
          RegExp(r'^#(?=\p{L})', multiLine: true, unicode: true),
          '# ',
        ),
        word: word,
        language: language,
        limited: limited,
      );
    }
    return DictionaryEntry(
      word: word,
      language: language,
      definitions: senses.map((sense) => sense.definition).toList(),
      grammarHeadings: {
        for (var i = 0; i < senses.length; i++)
          if (senses[i].heading.isNotEmpty &&
              (i == 0 || senses[i - 1].heading != senses[i].heading))
            i: senses[i].heading,
      },
      synonyms: synonyms,
      limited: limited,
    );
  }
}
