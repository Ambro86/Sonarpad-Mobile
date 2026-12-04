import 'dart:convert';
import 'dart:math' as math;

import 'package:unorm_dart/unorm_dart.dart' as unicode;

/// Byte-level BPE from the tokenizer distributed with the Libra FP32 model.
class LibraTokenizer {
  LibraTokenizer(Map<String, dynamic> json)
    : _vocab = (json['model']['vocab'] as Map).cast<String, int>(),
      _pieces = RegExp(
        json['pre_tokenizer']['pretokenizers'][0]['pattern']['Regex'] as String,
        unicode: true,
      ) {
    final merges = json['model']['merges'] as List;
    for (var i = 0; i < merges.length; i++) {
      final pair = merges[i] as List;
      _ranks[(pair[0] as String, pair[1] as String)] = i;
    }
  }

  final Map<String, int> _vocab;
  final RegExp _pieces;
  final _ranks = <(String, String), int>{};
  static final _alphabet = () {
    var extra = 256;
    return List.generate(
      256,
      (b) => String.fromCharCode(
        (b >= 33 && b <= 126 || b >= 161 && b <= 172 || b >= 174) ? b : extra++,
      ),
    );
  }();

  List<int> encode(String text) {
    final result = <int>[];
    for (final m in _pieces.allMatches(unicode.nfc(text))) {
      final parts = utf8.encode(m[0]!).map((b) => _alphabet[b]).toList();
      while (parts.length > 1) {
        var index = -1, best = 1 << 30;
        for (var i = 0; i + 1 < parts.length; i++) {
          final rank = _ranks[(parts[i], parts[i + 1])];
          if (rank != null && rank < best) {
            index = i;
            best = rank;
          }
        }
        if (index < 0) break;
        parts[index] += parts.removeAt(index + 1);
      }
      result.addAll(parts.map((s) => _vocab[s]!));
    }
    return result;
  }
}

/// Bound the model context by spoken duration. Prefer punctuation, then spaces.
Iterable<String> libraUtterances(String text, double charsPerSecond) sync* {
  final limit = math.max(32, (charsPerSecond * 18).floor());
  final sentence = RegExp(r'[.!?。！？…](?:\s|$)|[。！？\n]');
  var rest = text.trim();
  while (rest.isNotEmpty) {
    final prefix = String.fromCharCodes(rest.runes.take(limit));
    var end = prefix.length;
    final endings = sentence.allMatches(prefix);
    if (endings.isNotEmpty) {
      end = endings.first.end;
    } else if (end < rest.length) {
      final whitespace = prefix.lastIndexOf(RegExp(r'\s'));
      if (whitespace > 0) {
        end = whitespace;
      } else if (RegExp(
        r'^[\p{Script=Latin}\p{M}]+$',
        unicode: true,
      ).hasMatch(prefix)) {
        // Keep a long word intact even when it crosses the estimated limit.
        final boundary = rest.indexOf(
          RegExp(r'[^\p{Script=Latin}\p{M}]', unicode: true),
          end,
        );
        end = boundary < 0 ? rest.length : boundary;
      }
    }
    final part = rest.substring(0, end).trim();
    if (part.isNotEmpty) yield part;
    rest = rest.substring(end).trimLeft();
  }
}

/// Queue long sentences at existing clause boundaries during live playback.
/// A clause without a suitable pause stays in the same model utterance.
Iterable<String> libraReadingUtterances(
  String text,
  double charsPerSecond,
) sync* {
  final target = (charsPerSecond * 4.5).round();
  final minimum = (charsPerSecond * 2).ceil();
  final pause = RegExp(r'[,;:](?=\s)|[，；：、]');
  for (var sentence in libraUtterances(text, charsPerSecond)) {
    while (sentence.length >= target + minimum) {
      var split = 0;
      for (final match in pause.allMatches(sentence)) {
        final end = match.end;
        if (end < minimum || sentence.length - end < minimum) continue;
        if (split == 0 || (end - target).abs() < (split - target).abs()) {
          split = end;
        }
        if (end >= target) break;
      }
      if (split == 0) break;
      yield sentence.substring(0, split);
      sentence = sentence.substring(split).trimLeft();
    }
    yield sentence;
  }
}
