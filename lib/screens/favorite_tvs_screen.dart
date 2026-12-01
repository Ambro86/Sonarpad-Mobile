import '../widgets/favorite_reorder.dart';
import '../widgets/clear_favorites_button.dart';
import 'dart:async';
import '../utils/tv_return_focus.dart';
import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';

import '../l10n/app_localizations.dart';

import '../services/tv_service.dart';
import '../utils/status_message.dart';
import '../widgets/tv_recording_schedule_action.dart';
import '../widgets/universal_accessible_view.dart';

class FavoriteTvsScreen extends StatefulWidget {
  const FavoriteTvsScreen({
    super.key,
    required this.channels,
    required this.currentPrograms,
    required this.onOpenChannel,
    required this.onPlayLive,
    required this.onPlayAndRecord,
    this.recordingFeatureUnlocked = false,
  });

  final List<TvChannel> channels;
  final Map<String, TvProgram> currentPrograms;
  final FutureOr<void> Function(TvChannel, List<TvChannel>) onOpenChannel;
  final FutureOr<void> Function(TvChannel, List<TvChannel>) onPlayLive;
  final FutureOr<void> Function(TvChannel, List<TvChannel>) onPlayAndRecord;
  final bool recordingFeatureUnlocked;

  @override
  State<FavoriteTvsScreen> createState() => _FavoriteTvsScreenState();
}

class _FavoriteTvsScreenState extends State<FavoriteTvsScreen> {
  final _returnFocus = AccessibleListController(debugName: 'tv-channel-return');
  bool _openingChannel = false;

  Future<void> _openAndRestore(TvChannel channel, FutureOr<void> Function(TvChannel, List<TvChannel>) action) async {
    if (_openingChannel) return;
    _openingChannel = true;
    try {
      await restoreTvRowAfterAction(context, _returnFocus, channel.name, () => action(channel, _favorites));
    } finally {
      _openingChannel = false;
    }
  }

  final _service = TvService();
  List<TvChannel> _favorites = [];
  bool _loading = true;

  TvProgram? _currentProgramFor(TvChannel channel) {
    for (final key in _service.guideLookupKeys(channel)) {
      final program = widget.currentPrograms[key];
      if (program != null) return program;
    }
    return null;
  }

  String _channelLabel(TvChannel channel, TvProgram? currentProgram) {
    final title = currentProgram?.title.trim();
    if (title != null && title.isNotEmpty) {
      return '${channel.name}. Ora in onda: $title';
    }
    return channel.name;
  }

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final favs = await _service.loadFavorites(
      currentChannels: widget.channels,
    );
    if (!mounted) return;
    setState(() {
      _favorites = favs;
      _loading = false;
    });
  }

  Future<void> _reorder(String action, int index) async {
    if (_favorites.length < 2) return;
    final sorted = await reorderFavorites(context, _favorites, index,
        action, (item) => item.name);
    if (sorted == null) return;
    await _service.saveFavorites(sorted);
    if (mounted) {
      setState(() => _favorites = sorted);
      if (action == 'sort_favorites') {
        showStatusMessage(context, AppLocalizations.of(context).alphabeticalSortCompleted);
      }
    }
  }

  Future<void> _removeFromFavorites(TvChannel channel) async {
    final favs = await _service.loadFavorites();
    final removedNames = favs.where((favorite) => _service.isSameFavoriteChannel(favorite, channel)).map((favorite) => favorite.name).toList();
    final remaining = favs.where((favorite) =>
        !_service.isSameFavoriteChannel(favorite, channel)).toList();
    await _service.saveFavorites(remaining, explicitlyRemoved: removedNames);
    if (!mounted) return;
    await _load();
    if (!mounted) return;
    showStatusMessage(context, '${channel.name} rimosso dai preferiti');
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: SonarpadAppBar(
        title: const Text('TV preferite'),
        actions: [
          if (!_loading && _favorites.isNotEmpty)
            ClearFavoritesButton(onClear: () async {
              await _service.clearFavorites();
              if (mounted) await _load();
            }),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _favorites.isEmpty
              ? const Center(
                  child: Text(
                    'Nessun canale TV preferito.',
                    style: TextStyle(fontSize: 18),
                  ),
                )
              : useSharedAccessibleViewModel
                  ? UniversalAccessibleList(
                      controller: _returnFocus,
                      key: ValueKey('shared-favorite-tvs-${_favorites.length}'),
                      sections: [
                        AccessibleListSection(
                          rows: _favorites.asMap().entries.map((entry) {
                            final index = entry.key;
                            final channel = entry.value;
                            final currentProgram = _currentProgramFor(channel);
                            return AccessibleListRow(
                              id: channel.name,
                              title: channel.name,
                              subtitle: currentProgram == null ? null : 'Ora in onda: ${currentProgram.title}',
                              accessibilityLabel: _channelLabel(channel, currentProgram),
                              hint: 'Tocca per aprire il canale TV',
                              kind: 'action',
                              actions: [
                                ...favoriteReorderActions(l10n, index, _favorites.length),
                                AccessibleCustomAction(
                                  id: 'play_live',
                                  label: l10n.tvPlayLive,
                                ),
                                const AccessibleCustomAction(
                                  id: 'remove',
                                  label: 'Rimuovi dai preferiti',
                                ),
                                if (widget.recordingFeatureUnlocked)
                                  AccessibleCustomAction(
                                    id: 'play_record',
                                    label: l10n.playAndRecord,
                                  ),
                                if (widget.recordingFeatureUnlocked)
                                  AccessibleCustomAction(
                                    id: 'schedule_recording',
                                    label: l10n.radioScheduleDialogTitle,
                                  ),
                              ],
                              visualActions: [
                                ...favoriteReorderVisuals(l10n, index, _favorites.length),
                                AccessibleVisualAction(
                                  id: 'play_live',
                                  label: l10n.tvPlayLive,
                                  icon: 'play',
                                ),
                                if (widget.recordingFeatureUnlocked)
                                  AccessibleVisualAction(
                                    id: 'play_record',
                                    label: l10n.playAndRecord,
                                    icon: 'record',
                                  ),
                                if (widget.recordingFeatureUnlocked)
                                  AccessibleVisualAction(
                                    id: 'schedule_recording',
                                    label: l10n.radioScheduleDialogTitle,
                                    icon: 'record',
                                  ),
                              ],
                            );
                          }).toList(),
                        ),
                      ],
                      onEvent: (event) async {
                        final id = event.id;
                        if (id == null) return;
                        final index = _favorites.indexWhere((e) => e.name == id);
                        if (index < 0) return;
                        final channel = _favorites[index];
                        if (event.type == 'customAction' &&
                            const {'move_up', 'move_down', 'move_position', 'sort_favorites'}.contains(event.action)) {
                          await _reorder(event.action!, index);
                        } else if (event.type == 'activate') {
                          await _openAndRestore(channel, widget.onOpenChannel);
                        } else if (event.type == 'customAction' &&
                            event.action == 'play_live') {
                          await _openAndRestore(channel, widget.onPlayLive);
                        } else if (event.type == 'customAction' && event.action == 'remove') {
                          await _removeFromFavorites(channel);
                        } else if (event.type == 'customAction' &&
                            event.action == 'play_record' &&
                            widget.recordingFeatureUnlocked) {
                          await _openAndRestore(channel, widget.onPlayAndRecord);
                        } else if (event.type == 'customAction' &&
                            event.action == 'schedule_recording' &&
                            widget.recordingFeatureUnlocked) {
                          await showTvScheduleRecordingAction(context, channel);
                        }
                      },
                    )
                  : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: _favorites.length,
                  itemBuilder: (context, index) {
                    final channel = _favorites[index];
                    final currentProgram = _currentProgramFor(channel);
                    final semanticsLabel = _channelLabel(
                      channel,
                      currentProgram,
                    );

                    return Padding(
                      key: ValueKey('favorite_tv_channel_row_${channel.name}'),
                      padding: const EdgeInsets.only(bottom: 8),
                      child: MergeSemantics(
                        child: Semantics(
                          key: ValueKey(
                              'favorite_tv_channel_semantics_${channel.name}'),
                          container: true,
                          button: true,
                          enabled: true,
                          label: semanticsLabel,
                          hint: 'Tocca per aprire il canale TV',
                          onTap: () => _openAndRestore(channel, widget.onOpenChannel),
                          customSemanticsActions: {
                            for (final action in favoriteReorderActions(l10n, index, _favorites.length))
                              CustomSemanticsAction(label: action.label): () => _reorder(action.id, index),
                            CustomSemanticsAction(
                              label: l10n.tvPlayLive,
                            ): () => _openAndRestore(channel, widget.onPlayLive),
                            const CustomSemanticsAction(
                                    label: 'Rimuovi dai preferiti'):
                                () => _removeFromFavorites(channel),
                            if (widget.recordingFeatureUnlocked)
                              CustomSemanticsAction(
                                label: l10n.playAndRecord,
                              ): () => _openAndRestore(channel, widget.onPlayAndRecord),
                            if (widget.recordingFeatureUnlocked)
                              CustomSemanticsAction(
                                label: l10n.radioScheduleDialogTitle,
                              ): () => showTvScheduleRecordingAction(
                                    context,
                                    channel,
                                  ),
                          },
                          child: ExcludeSemantics(
                            child: Column(
                              children: [
                                Row(children: [
                                Expanded(
                                  child: FilledButton(
                                    style: FilledButton.styleFrom(
                                      minimumSize: const Size.fromHeight(64),
                                      alignment: Alignment.centerLeft,
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 16, vertical: 8),
                                    ),
                                    onPressed: () => _openAndRestore(channel, widget.onOpenChannel),
                                    child: Row(
                                      children: [
                                        const Icon(Icons.tv),
                                        const SizedBox(width: 16),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              Text(
                                                channel.name,
                                                style: const TextStyle(fontSize: 20),
                                              ),
                                              if (currentProgram != null) ...[
                                                const SizedBox(height: 4),
                                                Text(
                                                  'Ora in onda: ${currentProgram.title}',
                                                  style: TextStyle(
                                                    fontSize: 14,
                                                    color: Theme.of(context)
                                                        .colorScheme
                                                        .onPrimary
                                                        .withValues(alpha: 0.8),
                                                  ),
                                                  maxLines: 1,
                                                  overflow: TextOverflow.ellipsis,
                                                ),
                                              ],
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                IconButton(
                                  key: ValueKey(
                                    'favorite_tv_play_live_${channel.name}',
                                  ),
                                  tooltip: l10n.tvPlayLive,
                                  icon: const Icon(Icons.play_arrow),
                                  onPressed: () => _openAndRestore(channel, widget.onPlayLive),
                                ),
                                if (widget.recordingFeatureUnlocked)
                                  IconButton(
                                    key: ValueKey(
                                      'favorite_tv_play_record_${channel.name}',
                                    ),
                                    tooltip: l10n.playAndRecord,
                                    icon: const Icon(Icons.fiber_manual_record),
                                    onPressed: () =>
                                        _openAndRestore(channel, widget.onPlayAndRecord),
                                  ),
                                if (widget.recordingFeatureUnlocked)
                                  IconButton(
                                    key: ValueKey(
                                      'favorite_tv_schedule_${channel.name}',
                                    ),
                                    tooltip: l10n.radioScheduleDialogTitle,
                                    icon: const Icon(Icons.schedule),
                                    onPressed: () => showTvScheduleRecordingAction(
                                      context,
                                      channel,
                                    ),
                                  ),
                                ]),
                                favoriteReorderButtons(l10n, index, _favorites.length,
                                    (action) => _reorder(action, index)),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
    );
  }
}
