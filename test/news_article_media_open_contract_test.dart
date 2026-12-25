import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  test('custom RSS articles route only their known media links internally', () {
    final source = File(
      'lib/screens/news_webview_screen.dart',
    ).readAsStringSync().replaceAll('\r\n', '\n');
    expect(
      source,
      contains(
        'if (widget.article.allowInternalMediaLinks) ...widget.article.mediaLinks',
      ),
    );
    expect(source, contains('for (final link in _articleMediaLinks)'));
    expect(
      source,
      contains('if (_sameNormalizedUrl(link.url, url)) return link;'),
    );
    expect(source, contains("RouteSettings(name: '/news/media/audio')"));
    expect(source, contains("RouteSettings(name: '/news/media/pdf')"));
    expect(source, contains("RouteSettings(name: '/news/media/sonartube')"));
    expect(source, contains('if (videoStreamingEnabled) await _openArticleStream(link);'));
    expect(source, contains('if (videoStreamingEnabled) await _openArticleYouTube(link);'));
    expect(source, contains('PodcastEpisodePlayerScreen('));
    expect(source, contains('DocumentReaderScreen(document: document)'));
    expect(source, contains('startWithVideoThenRestorePreference: true'));
    expect(
      source,
      contains('MEDIA_OPEN_GUARD duplicate ignored source=news-article'),
    );
  });

  test('TGcom retains the full iOS edition code check before stopping speech', () {
    final action = File('lib/screens/news_webview_screen.dart')
        .readAsStringSync()
        .split('Future<void> _openTgcomVideo() async {')
        .last
        .split('Future<void> _openArticleStream')
        .first;
    expect(action, contains('if (mediaEnabled && RecordingFeatureAccess.requiresOnlineMediaCode)'));
    final check = action.indexOf('await RecordingFeatureAccess.isUnlocked()');
    final denial = action.indexOf('if (!unlocked)');
    final message = action.indexOf('showStatusMessage(context, AppLocalizations.of(context).videoTypeUnavailable)');
    final stop = action.indexOf('await _stopReading()');
    expect(check, greaterThanOrEqualTo(0));
    expect(denial, greaterThan(check));
    expect(message, greaterThan(denial));
    expect(stop, greaterThan(message));
    expect(action.substring(message, stop), contains('return;'));
    expect(action.indexOf('_tgcomVideoService.resolve(video)'), greaterThan(stop));
  });

  test('ordinary news articles cannot auto-open arbitrary embedded media', () {
    final source = File(
      'lib/screens/news_webview_screen.dart',
    ).readAsStringSync().replaceAll('\r\n', '\n');
    expect(
      source,
      isNot(contains('NewsArticleMediaLink.tryParse(request.url)')),
    );
    expect(source, isNot(contains('_knownArticleMediaLink(request.url)')));
    expect(source, contains('if (!_isKnownArticleMediaLink(link.url))'));
    expect(source, contains('mediaLinks: _articleMediaLinks'));
  });
}
