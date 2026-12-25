import '../models/media_playback_speed.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:intl/intl.dart';

import '../l10n/app_localizations.dart';
import '../media_build.dart';
import '../widgets/universal_accessible_view.dart';
import '../widgets/online_ai_audiodescription_action.dart';
import '../models/podcast.dart';
import '../models/tmdb_movie.dart';
import '../services/recording_feature_access.dart';
import '../services/sonartube_service.dart';
import '../services/tmdb_service.dart';
import 'podcast_episode_player_screen.dart';
import '../utils/status_message.dart';

class CinemaDetailScreen extends StatefulWidget {
  final TmdbMovie movie;

  const CinemaDetailScreen({super.key, required this.movie});

  @override
  State<CinemaDetailScreen> createState() => _CinemaDetailScreenState();
}

class _CinemaDetailScreenState extends State<CinemaDetailScreen> {
  final _service = TmdbService();
  final _sonarTubeService = SonarTubeService();
  bool _loadingTrailer = true;
  bool _openingTrailer = false;
  String? _trailerUrl;
  String? _trailerLocaleName;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final localeName = Localizations.localeOf(context).toString();
    if (_trailerLocaleName == localeName) return;
    _trailerLocaleName = localeName;
    _trailerUrl = null;
    _loadingTrailer = true;
    _sonarTubeService.setLocaleName(localeName);
    _loadTrailer(localeName);
  }

  Future<void> _loadTrailer(String localeName) async {
    try {
      if (!videoStreamingEnabled || (mediaEnabled && RecordingFeatureAccess.requiresOnlineMediaCode &&
          !await RecordingFeatureAccess.isUnlocked())) {
        if (mounted && _trailerLocaleName == localeName) {
          setState(() => _loadingTrailer = false);
        }
        return;
      }
      final url = await _service.getTrailerUrl(
        widget.movie.id,
        languageCode: localeName,
      );
      if (mounted && _trailerLocaleName == localeName) {
        setState(() {
          _trailerUrl = url;
          _loadingTrailer = false;
        });
      }
    } catch (e) {
      if (mounted && _trailerLocaleName == localeName) {
        setState(() {
          _loadingTrailer = false;
        });
      }
    }
  }

  Future<PodcastEpisode> _resolveTrailerEpisode({bool afterPlaybackFailure = false}) async {
    final trailerUrl = _trailerUrl;
    if (trailerUrl == null || trailerUrl.isEmpty) {
      throw StateError(AppLocalizations.of(context).cinemaNoTrailer);
    }
    final media = afterPlaybackFailure
        ? await _sonarTubeService.recoverPlaybackWithFormatFallback(SonarTubeItem(
            kind: SonarTubeItemKind.video,
            id: Uri.tryParse(trailerUrl)?.queryParameters['v'] ?? 'cinema_trailer:${widget.movie.id}',
            title: widget.movie.title,
            url: trailerUrl,
          ))
        : await _sonarTubeService.resolveUrl(trailerUrl, fallbackTitle: widget.movie.title);
    return PodcastEpisode(
      id: 'cinema_trailer:${widget.movie.id}',
      title: media.title,
      description: media.channel ?? '',
      audioUrl: media.audioUrl,
      videoUrl: media.videoUrl,
      isLive: media.isLive,
    );
  }

  Future<void> _openTrailer() async {
    if (_openingTrailer) return;
    final trailerUrl = _trailerUrl;
    if (trailerUrl == null || trailerUrl.isEmpty) {
      showStatusMessage(
        context,
        AppLocalizations.of(context).cinemaNoTrailer,
      );
      return;
    }

    setState(() => _openingTrailer = true);
    try {
      final episode = await _resolveTrailerEpisode();
      if (!mounted) return;
      final l10n = AppLocalizations.of(context);
      final canCreateAiAudiodescription = mediaEnabled && !episode.isLive &&
          l10n.localeName == 'it' &&
          await RecordingFeatureAccess.isUnlocked();
      if (!mounted) return;
      final trailerItem = SonarTubeItem(
        kind: SonarTubeItemKind.video,
        id: Uri.tryParse(trailerUrl)?.queryParameters['v'] ??
            'cinema_trailer:${widget.movie.id}',
        title: episode.title,
        url: trailerUrl,
        channel: episode.description,
        isLive: episode.isLive,
      );
      await Navigator.push<void>(
        context,
        MaterialPageRoute(
          settings: const RouteSettings(name: '/cinema/trailer'),
          builder: (_) => PodcastEpisodePlayerScreen(
            speedCategory: MediaPlaybackSpeedCategory.sonartube,
            episode: episode,
            isVideoSupported: true,
            startWithVideoThenRestorePreference: true,
            refreshEpisode: () => _resolveTrailerEpisode(afterPlaybackFailure: true),
            extraActions: [
              if (canCreateAiAudiodescription)
                PodcastPlayerExtraAction(
                  id: 'create_ai_audiodescription',
                  label: () => l10n.audioDescriptionCreateAiTitle,
                  icon: Icons.auto_awesome,
                  pauseBeforeOpen: true,
                  onPressed: () => createAiAudiodescriptionFromSonarTube(
                    context,
                    service: _sonarTubeService,
                    item: trailerItem,
                  ),
                ),
            ],
          ),
        ),
      );
    } on SonarTubePlaybackUnavailable catch (error) {
      if (mounted) showStatusMessage(context, error.message);
    } on SonarTubeScheduledVideo catch (error) {
      if (mounted) showStatusMessage(context, AppLocalizations.of(context).sonarTubeScheduledVideoUnavailable(error.schedule));
    } catch (_) {
      if (!mounted) return;
      final l10n = AppLocalizations.of(context);
      showStatusMessage(context, l10n.error(l10n.technicalErrorGeneric));
    } finally {
      if (mounted) setState(() => _openingTrailer = false);
    }
  }

  String _formatDate(String dateStr, String locale) {
    if (dateStr.isEmpty) return '';
    try {
      final date = DateTime.parse(dateStr);
      return DateFormat.yMMMMd(locale).format(date);
    } catch (_) {
      return dateStr;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final localeName = Localizations.localeOf(context).toString();
    final movie = widget.movie;
    final formattedDate = _formatDate(movie.releaseDate, localeName);
    
    bool isFuture = false;
    try {
      final date = DateTime.parse(movie.releaseDate);
      if (date.isAfter(DateTime.now())) {
        isFuture = true;
      }
    } catch (_) {}
    
    final releaseDateText = isFuture ? l10n.cinemaWillRelease(formattedDate) : l10n.cinemaReleased(formattedDate);

    return Scaffold(
      appBar: SonarpadAppBar(title: Text(movie.title)),
      body: useSharedAccessibleViewModel
          ? UniversalAccessibleList(
              sections: [
                AccessibleListSection(
                  rows: [
                    AccessibleListRow(id: 'title', title: movie.title, kind: 'text'),
                    AccessibleListRow(id: 'date', title: releaseDateText, kind: 'text'),
                    if (movie.overview.isNotEmpty)
                      AccessibleListRow(id: 'overview', title: l10n.cinemaOverviewLabel, subtitle: movie.overview, kind: 'text'),
                    if (_loadingTrailer || _openingTrailer)
                      AccessibleListRow(id: 'trailer_loading', title: l10n.cinemaTrailerLoading, kind: 'text')
                    else if (_trailerUrl != null)
                      AccessibleListRow(id: 'trailer', title: l10n.cinemaOpenTrailer, kind: 'button'),
                  ],
                ),
              ],
              onEvent: (event) async {
                if (event.type == 'activate' && event.id == 'trailer') await _openTrailer();
              },
            )
          : Semantics(
        explicitChildNodes: true,
        child: ListView(
          scrollCacheExtent: const ScrollCacheExtent.pixels(4000),
          physics: const BouncingScrollPhysics(
            parent: AlwaysScrollableScrollPhysics(),
          ),
          padding: const EdgeInsets.all(16),
        children: [
          ExcludeSemantics(
            child: Text(
              movie.title,
              style: const TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            releaseDateText,
            style: const TextStyle(
              fontSize: 18,
              fontStyle: FontStyle.italic,
            ),
          ),
          const SizedBox(height: 24),
          if (movie.overview.isNotEmpty) ...[
            Text(
              l10n.cinemaOverviewLabel,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              movie.overview,
              style: const TextStyle(fontSize: 18, height: 1.4),
            ),
            const SizedBox(height: 32),
          ],
          if (_loadingTrailer || _openingTrailer)
            const Center(child: CircularProgressIndicator())
          else if (_trailerUrl != null)
            FilledButton.icon(
              onPressed: _openTrailer,
              icon: const Icon(Icons.play_arrow),
              label: Text(l10n.cinemaOpenTrailer),
            ),
        ],
      ),
      ),
    );
  }
}
