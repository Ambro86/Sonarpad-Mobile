import '../media_build.dart';
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';

import '../l10n/app_localizations.dart';
import '../services/app_settings_service.dart';
import '../services/audiodescription_service.dart';
import '../widgets/media_preservation_progress_dialog.dart';
import 'audiodescription_all_screen.dart';
import 'audiodescription_scheduled_screen.dart';
import 'audiodescription_search_results_screen.dart';
import '../models/podcast.dart';
import 'podcast_episode_player_screen.dart';
import '../utils/status_message.dart';
import '../widgets/universal_accessible_view.dart';

const _scheduledAudiodescriptionsTitle = 'Audiodescrizioni in programma';

class AudiodescriptionRecentScreen extends StatefulWidget {
  const AudiodescriptionRecentScreen({super.key});

  @override
  State<AudiodescriptionRecentScreen> createState() =>
      _AudiodescriptionRecentScreenState();
}

class _AudiodescriptionRecentScreenState
    extends State<AudiodescriptionRecentScreen> {
  final _service = AudiodescriptionService();
  final _searchController = TextEditingController();

  List<AudiodescriptionItem> _items = [];
  bool _loading = true;
  String _error = '';

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    try {
      final code = await AppSettingsService().getTvSecretCode();
      final items = await _service.fetchRecentCatalog(code);
      if (mounted) {
        setState(() {
          _items = items;
          _loading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _error = e.toString();
          _loading = false;
        });
      }
    }
  }

  Future<void> _searchAll(String query) async {
    final trimmed = query.trim();
    if (trimmed.isEmpty) return;
    await Navigator.push(
      context,
      MaterialPageRoute(
        settings: const RouteSettings(name: '/audiodescriptions/search'),
        builder: (_) => AudiodescriptionSearchResultsScreen(query: trimmed),
      ),
    );
  }

  Future<void> _play(AudiodescriptionItem item) async {
    try {
      final resolvedUrl = await _service.resolveAudioUrl(item.audioUrl);
      if (!mounted) return;
      Navigator.push(
        context,
        MaterialPageRoute(
          settings: const RouteSettings(name: '/audiodescriptions/player'),
          builder: (_) => PodcastEpisodePlayerScreen(
            italianStream: !mediaEnabled,
            episode: PodcastEpisode(
              title: item.title,
              description: item.description,
              audioUrl: resolvedUrl,
              id: item.audioUrl,
              publishedAt: DateTime.now(),
            ),
          ),
        ),
      );
    } catch (e) {
      if (mounted) {
                showStatusMessage(context, e.toString());
      }
    }
  }

  Future<void> _preserveMedia(AudiodescriptionItem item) async {
    if (!mediaEnabled) return;
    await preserveMediaWithProgress(
      context,
      title: item.title,
      resolveUrl: () => _service.resolveAudioUrl(item.audioUrl),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      appBar: SonarpadAppBar(
        title: Text(l10n.audiodescriptionTitle),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(60),
          child: Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            child: Semantics(
              container: true,
              explicitChildNodes: true,
              child: Row(
                children: [
                  Expanded(
                    child: Semantics(
                      sortKey: const OrdinalSortKey(1),
                      child: TextField(
                        controller: _searchController,
                        decoration: InputDecoration(
                          labelText: l10n.audiodescriptionSearch,
                          filled: true,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        textInputAction: TextInputAction.search,
                        onSubmitted: _searchAll,
                      ),
                    ),
                  ),
                  ValueListenableBuilder<TextEditingValue>(
                    valueListenable: _searchController,
                    builder: (_, value, _) => value.text.isEmpty
                        ? const SizedBox.shrink()
                        : Semantics(
                            sortKey: const OrdinalSortKey(2),
                            child: IconButton(
                              tooltip: l10n.clearSearch,
                              icon: const Icon(Icons.clear),
                              onPressed: _searchController.clear,
                            ),
                          ),
                  ),
                  Semantics(
                    sortKey: const OrdinalSortKey(3),
                    child: IconButton(
                      tooltip: l10n.search,
                      icon: const Icon(Icons.search),
                      onPressed: () => _searchAll(_searchController.text),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      body: _loading
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const CircularProgressIndicator(),
                  const SizedBox(height: 16),
                  Text(l10n.audiodescriptionLoading),
                ],
              ),
            )
          : _error.isNotEmpty
              ? Center(child: Text('${l10n.audiodescriptionError}: $_error'))
              : useSharedAccessibleViewModel
                  ? UniversalAccessibleList(
                      sections: [
                        AccessibleListSection(
                          rows: [
                            const AccessibleListRow(id: 'scheduled', title: _scheduledAudiodescriptionsTitle),
                            AccessibleListRow(id: 'all', title: l10n.audiodescriptionAll),
                            ..._items.asMap().entries.map((entry) => AccessibleListRow(
                                  id: 'item_${entry.key}',
                                  title: entry.value.title,
                                  subtitle: '${entry.value.date} ${entry.value.description}'.trim(),
                                  actions: [
                                    if (mediaEnabled)
                                      AccessibleCustomAction(
                                        id: 'preserve_media',
                                        label: l10n.preserveMedia,
                                      ),
                                  ],
                                  visualActionId: mediaEnabled ? 'preserve_media' : null,
                                  visualActionIcon: mediaEnabled ? 'download' : null,
                                )),
                          ],
                        ),
                      ],
                      onEvent: (event) async {
                        if (event.id == null) return;
                        if (event.id!.startsWith('item_') &&
                            event.type == 'customAction' &&
                            event.action == 'preserve_media') {
                          final index = int.tryParse(event.id!.substring(5));
                          if (index != null &&
                              index >= 0 &&
                              index < _items.length) {
                            await _preserveMedia(_items[index]);
                          }
                          return;
                        }
                        if (event.type != 'activate') return;
                        if (event.id == 'scheduled') {
                          Navigator.push(context, MaterialPageRoute(
                            settings: const RouteSettings(name: '/audiodescriptions/scheduled'),
                            builder: (_) => const AudiodescriptionScheduledScreen(),
                          ));
                        } else if (event.id == 'all') {
                          Navigator.push(context, MaterialPageRoute(
                            settings: const RouteSettings(name: '/audiodescriptions/all'),
                            builder: (_) => const AudiodescriptionAllScreen(),
                          ));
                        } else if (event.id!.startsWith('item_')) {
                          final index = int.tryParse(event.id!.substring(5));
                          if (index != null && index >= 0 && index < _items.length) await _play(_items[index]);
                        }
                      },
                    )
                  : ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemCount: _items.length + 2,
                  separatorBuilder: (_, _) => const Divider(),
                  itemBuilder: (context, index) {
                    if (index == 0) {
                      return ListTile(
                        leading: const Icon(Icons.event_available),
                        title: const Text(_scheduledAudiodescriptionsTitle,
                            style:
                                TextStyle(fontWeight: FontWeight.bold)),
                        trailing: const Icon(Icons.chevron_right),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              settings: const RouteSettings(
                                  name: '/audiodescriptions/scheduled'),
                              builder: (_) =>
                                  const AudiodescriptionScheduledScreen(),
                            ),
                          );
                        },
                      );
                    }

                    if (index == 1) {
                      return ListTile(
                        leading: const Icon(Icons.list),
                        title: Text(l10n.audiodescriptionAll,
                            style:
                                TextStyle(fontWeight: FontWeight.bold)),
                        trailing: const Icon(Icons.chevron_right),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              settings: const RouteSettings(
                                  name: '/audiodescriptions/all'),
                              builder: (_) => const AudiodescriptionAllScreen(),
                            ),
                          );
                        },
                      );
                    }

                    final item = _items[index - 2];
                    return Semantics(
                      container: true,
                      customSemanticsActions: {
                        if (mediaEnabled)
                          CustomSemanticsAction(label: l10n.preserveMedia): () =>
                            unawaited(_preserveMedia(item)),
                      },
                      child: ListTile(
                        title: Text(item.title),
                        subtitle:
                            Text('${item.date} ${item.description}'.trim()),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.play_arrow),
                            if (mediaEnabled)
                              ExcludeSemantics(
                                child: IconButton(
                                  icon: const Icon(Icons.download),
                                  tooltip: l10n.preserveMedia,
                                  onPressed: () => unawaited(_preserveMedia(item)),
                                ),
                              ),
                          ],
                        ),
                        onTap: () => _play(item),
                      ),
                    );
                  },
                ),
    );
  }
}
