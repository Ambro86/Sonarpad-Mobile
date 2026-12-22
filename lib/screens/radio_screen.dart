import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';

import '../l10n/app_localizations.dart';
import '../l10n/localized_dynamic_labels.dart';
import '../models/radio_station.dart';
import '../services/app_settings_service.dart';
import '../services/radio_service.dart';
import '../media_build.dart';
import '../services/recording_feature_access.dart';
import '../widgets/radio_recording_schedule_action.dart';
import '../utils/country_name_helper.dart';
import 'add_radio_screen.dart';
import 'favorite_radios_screen.dart';
import 'radio_recordings_screen.dart';
import 'radio_search_results_screen.dart';
import 'recent_radios_screen.dart';
import '../utils/status_message.dart';
import '../widgets/letter_jump_option_picker_screen.dart';
import '../widgets/universal_accessible_view.dart';

enum _RadioBrowseMode { language, country, city }

class RadioScreen extends StatefulWidget {
  const RadioScreen({super.key});

  @override
  State<RadioScreen> createState() => _RadioScreenState();
}

class _RadioScreenState extends State<RadioScreen> {
  final _settings = AppSettingsService();
  final _service = RadioService();
  final _searchController = TextEditingController();

  String? _languageCode;
  String? _countryCode;
  String? _cityCode;
  _RadioBrowseMode _browseMode = _RadioBrowseMode.language;
  RadioGenreOption _genre = RadioService.genres.first;
  List<RadioLanguageOption> _languageOptions = RadioService.languages;
  List<RadioCountryOption> _countryOptions = RadioService.countries;
  bool _loadingDirectory = false;
  bool _isRecordingFeatureUnlocked = false;

  @override
  void initState() {
    super.initState();
    _loadSavedBrowseChoices();
    _loadDirectoryOptions();
    if (mediaEnabled) _loadRecordingFeatureAccess();
  }

  Future<void> _loadSavedBrowseChoices() async {
    final savedLanguage = await _settings.loadRadioLanguage();
    final savedCountry = await _settings.loadRadioCountry();
    final savedGenre = await _settings.loadRadioGenre();
    if (!mounted) return;
    setState(() {
      if (savedLanguage != null && savedLanguage.trim().isNotEmpty) {
        _languageCode = savedLanguage.trim();
      }
      if (savedCountry != null && savedCountry.trim().isNotEmpty) {
        final countryCode = savedCountry.trim().replaceFirst('country:', '');
        _countryCode = 'country:$countryCode';
      }
      if (savedGenre != null && savedGenre.trim().isNotEmpty) {
        _genre = RadioService.genres.firstWhere(
          (item) => item.value == savedGenre.trim(),
          orElse: () => _genre,
        );
      }
    });
  }

  Future<void> _loadDirectoryOptions() async {
    setState(() => _loadingDirectory = true);
    try {
      final languages = await _service.loadDirectoryLanguages();
      final countries = await _service.loadDirectoryCountries();
      if (!mounted) return;
      setState(() {
        _languageOptions = languages.isEmpty ? RadioService.languages : languages;
        _countryOptions = countries.isEmpty ? RadioService.countries : countries;
        if (_languageCode != null &&
            !_languageOptions.any((item) => item.code == _languageCode)) {
          _languageCode = _languageOptions.first.code;
        }
        if (_countryCode != null) {
          final countryCode = _countryCode!.replaceFirst('country:', '');
          if (!_countryOptions.any((item) => item.code == countryCode)) {
            _countryCode = 'country:${_countryOptions.first.code}';
          }
        }
      });
    } finally {
      if (mounted) setState(() => _loadingDirectory = false);
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_languageCode == null) {
      final localeName = AppLocalizations.of(context).localeName;
      _languageCode = _defaultRadioLanguageForLocale(localeName);
      _countryCode = 'country:${_defaultRadioCountryForLocale(localeName)}';
    }
  }


  Future<void> _loadRecordingFeatureAccess() async {
    final isUnlocked = await RecordingFeatureAccess.isUnlocked();
    if (!mounted) return;
    setState(() => _isRecordingFeatureUnlocked = isUnlocked);
  }

  Future<void> _resetFilters() async {
    final localeName = AppLocalizations.of(context).localeName;
    final defaultLanguage = _defaultRadioLanguageForLocale(localeName);
    final defaultCountry = _defaultRadioCountryForLocale(localeName);
    final defaultGenre = RadioService.genres.first;

    _searchController.clear();
    setState(() {
      _languageCode = defaultLanguage;
      _countryCode = 'country:$defaultCountry';
      _cityCode = null;
      _browseMode = _RadioBrowseMode.language;
      _genre = defaultGenre;
    });

    await _settings.saveRadioLanguage(defaultLanguage);
    await _settings.saveRadioCountry(defaultCountry);
    await _settings.saveRadioGenre(defaultGenre.value);

    if (!mounted) return;
        showStatusMessage(context, AppLocalizations.of(context).radioFiltersReset);
  }

  String _activeFiltersSummary(AppLocalizations l10n) {
    final parts = <String>[];

    switch (_browseMode) {
      case _RadioBrowseMode.language:
        final selectedLanguage = _languageOptions.firstWhere(
          (item) => item.code == _languageCode,
          orElse: () => _languageOptions.first,
        );
        parts.add('${l10n.radioLanguage}: ${_languageOptionLabel(l10n, selectedLanguage)}');
        break;
      case _RadioBrowseMode.country:
        final selectedCountryCode = (_countryCode ?? '').replaceFirst('country:', '');
        final selectedCountry = _countryOptions.firstWhere(
          (item) => item.code == selectedCountryCode,
          orElse: () => _countryOptions.first,
        );
        parts.add('${l10n.radioCountry}: ${_countryOptionLabel(l10n, selectedCountry)}');
        break;
      case _RadioBrowseMode.city:
        final city = (_cityCode ?? '').trim();
        if (city.isNotEmpty) {
          parts.add('${l10n.radioCity}: $city');
        }
        break;
    }

    parts.add('${l10n.radioGenre}: ${l10n.radioGenreLabel(_genre.value)}');
    return parts.join('; ');
  }

  void _search() {
    final languageCode = _browseMode == _RadioBrowseMode.language
        ? _languageCode!
        : (_browseMode == _RadioBrowseMode.country
            ? _countryCode!
            : 'city:${_cityCode ?? ""}');
    Navigator.push(
      context,
      MaterialPageRoute(
        settings: const RouteSettings(name: '/radio/search_results'),
        builder: (_) => RadioSearchResultsScreen(
          languageCode: languageCode,
          genre: _genre,
          query: _searchController.text,
          recordingFeatureUnlocked: _isRecordingFeatureUnlocked,
        ),
      ),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final canAccessRecordings = mediaEnabled && canScheduleRadioRecording(
      l10n,
      _isRecordingFeatureUnlocked,
    );
    final countryItems = _countryOptions
        .map((country) => MapEntry(
              'country:${country.code}',
              _countryOptionLabel(l10n, country),
            ))
        .toList()
      ..sort((a, b) {
        if (a.key == _countryCode) return -1;
        if (b.key == _countryCode) return 1;
        return a.value.compareTo(b.value);
      });

    final languageItems = List.of(_languageOptions)
      ..sort((a, b) {
        if (a.code == _languageCode) return -1;
        if (b.code == _languageCode) return 1;
        return _languageOptionLabel(l10n, a).compareTo(_languageOptionLabel(l10n, b));
      });

    final genreItems = List.of(RadioService.genres)
      ..sort((a, b) {
        if (a.value == _genre.value) return -1;
        if (b.value == _genre.value) return 1;
        return l10n.radioGenreLabel(a.value).compareTo(l10n.radioGenreLabel(b.value));
      });

    return Scaffold(
      appBar: SonarpadAppBar(title: Text(l10n.radioTitle)),
      body: useSharedAccessibleViewModel
          ? UniversalAccessibleList(
              key: ValueKey('shared-radio-main-$_languageCode-$_countryCode-${_genre.value}-${_browseMode.name}'),
              sections: [
                AccessibleListSection(
                  rows: [
                    AccessibleListRow(id: 'favorites', title: l10n.radioFavoritesButton, kind: 'action'),
                    AccessibleListRow(id: 'recent', title: l10n.recentRadios, kind: 'action'),
                    if (canAccessRecordings)
                      AccessibleListRow(id: 'recordings', title: l10n.recordings, kind: 'action'),
                  ],
                ),
                AccessibleListSection(
                  header: l10n.radioSearch,
                  rows: [
                    AccessibleListRow(
                      id: 'search_text',
                      title: l10n.radioSearchText,
                      kind: 'textField',
                      value: _searchController.text,
                      placeholder: l10n.radioSearchHint,
                      textInputAction: 'search',
                      onSubmitted: (_) => _search(),
                    ),
                    if (_loadingDirectory)
                      AccessibleListRow(
                        id: 'directory_loading',
                        title: l10n.radioDirectoryLoading,
                        kind: 'text',
                        enabled: false,
                      ),
                    AccessibleListRow(
                      id: 'active_filters',
                      title: l10n.radioActiveFilters,
                      subtitle: _activeFiltersSummary(l10n),
                      kind: 'text',
                    ),
                    AccessibleListRow(id: 'reset_filters', title: l10n.radioResetFilters, kind: 'button'),
                    AccessibleListRow(
                      id: 'language',
                      title: l10n.radioBrowseByLanguage,
                      kind: 'action',
                      value: _languageCode,
                      valueLabel: _languageOptionLabel(
                        l10n,
                        _languageOptions.firstWhere(
                          (e) => e.code == _languageCode,
                          orElse: () => _languageOptions.first,
                        ),
                      ),
                      selected: _browseMode == _RadioBrowseMode.language,
                      onActivate: () async {
                        final result = await Navigator.push<RadioLanguageOption>(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                LetterJumpOptionPickerScreen<RadioLanguageOption>(
                              title: l10n.radioBrowseByLanguage,
                              options: languageItems,
                              labelBuilder: (o) => _languageOptionLabel(l10n, o),
                              selectedBuilder: (o) => o.code == _languageCode,
                              selectedLabel: l10n.selectedRecently,
                              leadingBuilder: (selected) => Icon(
                                selected ? Icons.check : Icons.language,
                              ),
                              selectLetterLabel:
                                  l10n.letterJumpSelectLetter,
                              selectLetterTitle:
                                  l10n.letterJumpSelectLetter,
                            ),
                          ),
                        );
                        if (!mounted || result == null) return;
                        setState(() {
                          _languageCode = result.code;
                          _browseMode = _RadioBrowseMode.language;
                        });
                        await _settings.saveRadioLanguage(result.code);
                        if (mounted) _search();
                      },
                    ),
                    AccessibleListRow(
                      id: 'country',
                      title: l10n.radioBrowseByCountry,
                      kind: 'action',
                      value: _countryCode,
                      valueLabel: countryItems
                          .firstWhere(
                            (e) => e.key == _countryCode,
                            orElse: () => countryItems.first,
                          )
                          .value,
                      selected: _browseMode == _RadioBrowseMode.country,
                      onActivate: () async {
                        final result =
                            await Navigator.push<MapEntry<String, String>>(
                          context,
                          MaterialPageRoute(
                            builder: (_) => LetterJumpOptionPickerScreen<
                                MapEntry<String, String>>(
                              title: l10n.radioBrowseByCountry,
                              options: countryItems,
                              labelBuilder: (o) => o.value,
                              selectedBuilder: (o) => o.key == _countryCode,
                              selectedLabel: l10n.selectedRecently,
                              leadingBuilder: (selected) => Icon(
                                selected ? Icons.check : Icons.public,
                              ),
                              selectLetterLabel:
                                  l10n.letterJumpSelectLetter,
                              selectLetterTitle:
                                  l10n.letterJumpSelectLetter,
                            ),
                          ),
                        );
                        if (!mounted || result == null) return;
                        setState(() {
                          _countryCode = result.key;
                          _browseMode = _RadioBrowseMode.country;
                        });
                        await _settings.saveRadioCountry(
                          result.key.replaceFirst('country:', ''),
                        );
                        if (mounted) _search();
                      },
                    ),
                    AccessibleListRow(
                      id: 'city',
                      title: l10n.radioBrowseByCity,
                      kind: 'textField',
                      value: _cityCode ?? '',
                      placeholder: l10n.radioCityInputHint,
                      textInputAction: 'search',
                      onSubmitted: (value) {
                        final city = value.trim();
                        if (city.isEmpty) return;
                        setState(() {
                          _cityCode = city;
                          _browseMode = _RadioBrowseMode.city;
                        });
                        _search();
                      },
                    ),
                    AccessibleListRow(
                      id: 'genre',
                      title: l10n.radioGenre,
                      kind: 'picker',
                      value: _genre.value,
                      valueLabel: l10n.radioGenreLabel(_genre.value),
                      options: genreItems
                          .map((e) => AccessibleOption(
                                value: e.value,
                                label: l10n.radioGenreLabel(e.value),
                              ))
                          .toList(),
                    ),
                    AccessibleListRow(id: 'search', title: l10n.radioSearch, kind: 'button'),
                  ],
                ),
                AccessibleListSection(
                  rows: [
                    AccessibleListRow(id: 'add', title: l10n.radioAddCommunity, kind: 'action'),
                  ],
                ),
              ],
              onEvent: (event) async {
                if (event.type == 'textChanged') {
                  final value = event.value?.toString() ?? '';
                  if (event.id == 'search_text') {
                    _searchController.value = TextEditingValue(
                      text: value,
                      selection: TextSelection.collapsed(offset: value.length),
                    );
                  } else if (event.id == 'city') {
                    // Keep the native text field alive while editing. The
                    // UniversalAccessibleList key contains _browseMode, so a
                    // setState here would recreate the UIKit list on the first
                    // character, drop first responder and close the keyboard.
                    final city = value.trim();
                    _cityCode = city.isEmpty ? null : city;
                    if (_cityCode != null) {
                      _browseMode = _RadioBrowseMode.city;
                    }
                  }
                  return;
                }
                if (event.type == 'picker') {
                  final value = event.value?.toString() ?? '';
                  if (event.id == 'language') {
                    setState(() { _languageCode = value; _browseMode = _RadioBrowseMode.language; });
                    await _settings.saveRadioLanguage(value);
                    if (mounted) _search();
                  } else if (event.id == 'country') {
                    setState(() { _countryCode = value; _browseMode = _RadioBrowseMode.country; });
                    await _settings.saveRadioCountry(value.replaceFirst('country:', ''));
                    if (mounted) _search();
                  } else if (event.id == 'genre') {
                    final found = RadioService.genres.firstWhere(
                      (e) => e.value == value,
                      orElse: () => RadioService.genres.first,
                    );
                    setState(() => _genre = found);
                    await _settings.saveRadioGenre(found.value);
                    if (mounted) _search();
                  }
                  return;
                }
                if (event.type != 'activate') return;
                switch (event.id) {
                  case 'favorites':
                    await Navigator.push(context, MaterialPageRoute(settings: const RouteSettings(name: '/radio/favorites'), builder: (_) => FavoriteRadiosScreen(
                      recordingFeatureUnlocked: _isRecordingFeatureUnlocked,
                    )));
                    break;
                  case 'recent':
                    await Navigator.push(context, MaterialPageRoute(settings: const RouteSettings(name: '/radio/recent'), builder: (_) => RecentRadiosScreen(
                      recordingFeatureUnlocked: _isRecordingFeatureUnlocked,
                    )));
                    break;
                  case 'recordings':
                    if (!canAccessRecordings) return;
                    await Navigator.push(context, MaterialPageRoute(settings: const RouteSettings(name: '/radio/recordings'), builder: (_) => const RadioRecordingsScreen()));
                    break;
                  case 'reset_filters': _resetFilters(); break;
                  case 'search': _search(); break;
                  case 'add':
                    await Navigator.push(context, MaterialPageRoute(settings: const RouteSettings(name: '/radio/add'), builder: (_) => const AddRadioScreen()));
                    break;
                }
              },
            )
          : ListView(
        padding: const EdgeInsets.all(16),
        children: [
          FilledButton.icon(
            style: FilledButton.styleFrom(
              minimumSize: const Size.fromHeight(56),
              alignment: Alignment.centerLeft,
            ),
            onPressed: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(
                  settings: const RouteSettings(name: '/radio/favorites'),
                  builder: (_) => FavoriteRadiosScreen(
                      recordingFeatureUnlocked: _isRecordingFeatureUnlocked,
                    ),
                ),
              );
            },
            icon: const Icon(Icons.favorite),
            label: Text(l10n.radioFavoritesButton),
          ),
          const SizedBox(height: 8),
          FilledButton.tonal(
            style: FilledButton.styleFrom(
              minimumSize: const Size.fromHeight(56),
              alignment: Alignment.centerLeft,
            ),
            onPressed: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(
                  settings: const RouteSettings(name: '/radio/recent'),
                  builder: (_) => RecentRadiosScreen(
                    recordingFeatureUnlocked: _isRecordingFeatureUnlocked,
                  ),
                ),
              );
            },
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.history),
                const SizedBox(width: 8),
                Text(l10n.recentRadios),
              ],
            ),
          ),
          if (canAccessRecordings) ...[
            const SizedBox(height: 8),
            // Non nascondere questo pulsante quando l'utente inizia a digitare.
            // In iOS con VoiceOver, la rimozione del blocco sopra il campo
            // causava la perdita del focus dopo la prima lettera nella ricerca radio.
            FilledButton.tonal(
              style: FilledButton.styleFrom(
                minimumSize: const Size.fromHeight(56),
                alignment: Alignment.centerLeft,
              ),
              onPressed: () async {
                await Navigator.push(
                  context,
                  MaterialPageRoute(
                    settings: const RouteSettings(name: '/radio/recordings'),
                    builder: (_) => const RadioRecordingsScreen(),
                  ),
                );
              },
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.mic),
                  const SizedBox(width: 8),
                  Text(l10n.recordings),
                ],
              ),
            ),
          ],
          const SizedBox(height: 16),
          TextField(
            controller: _searchController,
            decoration: InputDecoration(
              labelText: l10n.radioSearchText,
              hintText: l10n.radioSearchHint,
            ),
            textInputAction: TextInputAction.search,
            onSubmitted: (_) => _search(),
          ),
          if (_loadingDirectory) ...[
            const SizedBox(height: 8),
            Text(l10n.radioDirectoryLoading),
          ],
          const SizedBox(height: 8),
          Card(
            child: ListTile(
              leading: const Icon(Icons.filter_alt),
              title: Text(l10n.radioActiveFilters),
              subtitle: Text(_activeFiltersSummary(l10n)),
            ),
          ),
          const SizedBox(height: 8),
          OutlinedButton.icon(
            style: OutlinedButton.styleFrom(
              minimumSize: const Size.fromHeight(48),
              alignment: Alignment.centerLeft,
            ),
            onPressed: _resetFilters,
            icon: const Icon(Icons.restart_alt),
            label: Text(l10n.radioResetFilters),
          ),
          const SizedBox(height: 8),
          ListTile(
            title: Text(l10n.radioBrowseByLanguage),
            subtitle: Text(_languageOptionLabel(l10n, _languageOptions.firstWhere((e) => e.code == _languageCode, orElse: () => _languageOptions.first))),
            trailing: const Icon(Icons.chevron_right),
            selected: _browseMode == _RadioBrowseMode.language,
            onTap: () async {
              final result = await Navigator.push<RadioLanguageOption>(
                context,
                MaterialPageRoute(
                  builder: (_) => LetterJumpOptionPickerScreen<RadioLanguageOption>(
                    title: l10n.radioBrowseByLanguage,
                    options: languageItems,
                    labelBuilder: (o) => _languageOptionLabel(l10n, o),
                    selectedBuilder: (o) => o.code == _languageCode,
                    selectedLabel: l10n.selectedRecently,
                    leadingBuilder: (selected) => Icon(selected ? Icons.check : Icons.language),
                    selectLetterLabel: l10n.letterJumpSelectLetter,
                    selectLetterTitle: l10n.letterJumpSelectLetter,
                  ),
                ),
              );
              if (!mounted || result == null) return;
              setState(() {
                _languageCode = result.code;
                  _browseMode = _RadioBrowseMode.language;
              });
              await _settings.saveRadioLanguage(result.code);
              if (!mounted) return;
              _search();
            },
          ),
          ListTile(
            title: Text(l10n.radioBrowseByCountry),
            subtitle: Text(countryItems.firstWhere((e) => e.key == _countryCode, orElse: () => countryItems.first).value),
            trailing: const Icon(Icons.chevron_right),
            selected: _browseMode == _RadioBrowseMode.country,
            onTap: () async {
              final result = await Navigator.push<MapEntry<String, String>>(
                context,
                MaterialPageRoute(
                  builder: (_) => LetterJumpOptionPickerScreen<MapEntry<String, String>>(
                    title: l10n.radioBrowseByCountry,
                    options: countryItems,
                    labelBuilder: (o) => o.value,
                    selectedBuilder: (o) => o.key == _countryCode,
                    selectedLabel: l10n.selectedRecently,
                    leadingBuilder: (selected) => Icon(selected ? Icons.check : Icons.public),
                    selectLetterLabel: l10n.letterJumpSelectLetter,
                    selectLetterTitle: l10n.letterJumpSelectLetter,
                  ),
                ),
              );
              if (!mounted || result == null) return;
              setState(() {
                _countryCode = result.key;
                  _browseMode = _RadioBrowseMode.country;
              });
              await _settings.saveRadioCountry(
                result.key.replaceFirst('country:', ''),
              );
              if (!mounted) return;
              _search();
            },
          ),
          ListTile(
            title: Text(l10n.radioBrowseByCity),
            subtitle: Text(_browseMode == _RadioBrowseMode.city ? (_cityCode ?? '---') : '---'),
            trailing: const Icon(Icons.chevron_right),
            selected: _browseMode == _RadioBrowseMode.city,
            onTap: () async {
              final result = await showDialog<String>(
                context: context,
                barrierDismissible: false,
                builder: (context) {
                  final controller = TextEditingController(text: _cityCode);
                  return AlertDialog(
                    title: Text(l10n.radioBrowseByCity),
                    content: TextField(
                      controller: controller,
                      autofocus: true,
                      decoration: InputDecoration(hintText: l10n.radioCityInputHint),
                      onSubmitted: (v) => Navigator.pop(context, v),
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: Text(MaterialLocalizations.of(context).cancelButtonLabel),
                      ),
                      TextButton(
                        onPressed: () => Navigator.pop(context, controller.text),
                        child: Text(MaterialLocalizations.of(context).okButtonLabel),
                      ),
                    ],
                  );
                },
              );
              if (result != null && result.trim().isNotEmpty) {
                setState(() {
                  _cityCode = result.trim();
                  _browseMode = _RadioBrowseMode.city;
                });
                _search();
              }
            },
          ),
          ListTile(
            title: Text(l10n.radioGenre),
            subtitle: Text(l10n.radioGenreLabel(_genre.value)),
            trailing: const Icon(Icons.chevron_right),
            onTap: () async {
              final result = await Navigator.push<RadioGenreOption>(
                context,
                MaterialPageRoute(
                  builder: (_) => LetterJumpOptionPickerScreen<RadioGenreOption>(
                    title: l10n.radioGenre,
                    options: genreItems,
                    labelBuilder: (o) => l10n.radioGenreLabel(o.value),
                    selectedBuilder: (o) => o.value == _genre.value,
                    selectedLabel: l10n.selectedRecently,
                    leadingBuilder: (selected) => Icon(selected ? Icons.check : Icons.category),
                    selectLetterLabel: l10n.letterJumpSelectLetter,
                    selectLetterTitle: l10n.letterJumpSelectLetter,
                  ),
                ),
              );
              if (!mounted || result == null) return;
              setState(() => _genre = result);
              await _settings.saveRadioGenre(result.value);
              if (!mounted) return;
              _search();
            },
          ),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: _search,
            icon: const Icon(Icons.radio),
            label: Text(l10n.radioSearch),
          ),
          // I risultati vengono ora aperti in un'altra schermata tramite Navigator.push
          const Divider(height: 32),
          FilledButton.icon(
            style: FilledButton.styleFrom(
              minimumSize: const Size.fromHeight(56),
              alignment: Alignment.centerLeft,
            ),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  settings: const RouteSettings(name: '/radio/add'),
                  builder: (_) => const AddRadioScreen(),
                ),
              );
            },
            icon: const Icon(Icons.add),
            label: Text(l10n.radioAddCommunity),
          ),
        ],
      ),
    );
  }
}


String _languageOptionLabel(
  AppLocalizations l10n,
  RadioLanguageOption option,
) {
  final localized = l10n.radioLanguageLabel(option.code);
  if (localized != option.code) return localized;
  final label = option.label.trim();
  if (label.isNotEmpty) return _titleCaseRadioDirectoryLabel(label);
  return option.code;
}

String _countryOptionLabel(
  AppLocalizations l10n,
  RadioCountryOption option,
) {
  final code = option.code.trim().toUpperCase();
  final appFallback = l10n.radioCountryLabel(option.code);
  final radioBrowserFallback = option.label.trim();
  final fallback = appFallback != code ? appFallback : radioBrowserFallback;

  return countryDisplayNameWithCode(
    code,
    localeName: l10n.localeName,
    fallbackLabel: fallback,
  );
}

String _titleCaseRadioDirectoryLabel(String value) {
  final words = value.trim().split(RegExp(r'\s+'));
  return words
      .where((word) => word.isNotEmpty)
      .map((word) => word.length == 1
          ? word.toUpperCase()
          : '${word[0].toUpperCase()}${word.substring(1)}')
      .join(' ');
}


String _defaultRadioLanguageForLocale(String localeName) => switch (localeName) {
      'en' => 'en',
      'es' => 'es',
      'fr' => 'fr',
      'pt' => 'pt',
      'pt_BR' => 'pt',
      'pl' => 'pl',
      'cs' => 'cs',
      'de' => 'de',
      'nl' => 'nl',
      'zh_CN' => 'zh',
      'uk' => 'uk',
      'ro' => 'ro',
      'tr' || 'tr_TR' || 'tr-TR' => 'tr',
      _ => 'it',
    };

String _defaultRadioCountryForLocale(String localeName) => switch (localeName) {
      'en' => 'us',
      'es' => 'es',
      'fr' => 'fr',
      'pt' => 'pt',
      'pt_BR' => 'br',
      'pl' => 'pl',
      'cs' => 'cz',
      'de' => 'de',
      'nl' => 'nl',
      'zh_CN' => 'cn',
      'uk' => 'ua',
      'ro' => 'ro',
      'tr' || 'tr_TR' || 'tr-TR' => 'tr',
      _ => 'it',
    };

class RadioTile extends StatelessWidget {
  final RadioStation station;
  final bool isFavorite;
  final bool isPlaying;
  final VoidCallback onPlay;
  final VoidCallback onToggleFavorite;
  final Map<CustomSemanticsAction, VoidCallback>? extraSemanticsActions;
  final List<Widget> extraTrailingActions;
  final bool recordingFeatureUnlocked;

  const RadioTile({
    super.key,
    required this.station,
    required this.isFavorite,
    required this.isPlaying,
    required this.onPlay,
    required this.onToggleFavorite,
    this.extraSemanticsActions,
    this.extraTrailingActions = const [],
    this.recordingFeatureUnlocked = false,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final canSchedule = canScheduleRadioRecording(l10n, recordingFeatureUnlocked);
    void schedule() => showRadioScheduleRecordingAction(context, station);
    return MergeSemantics(
      child: Semantics(
        key: ValueKey('radio_tile_semantics_${station.streamUrl}'),
        container: true,
        customSemanticsActions: {
          CustomSemanticsAction(
              label: isFavorite
                  ? l10n.radioRemoveFavorite
                  : l10n.radioAddFavorite): onToggleFavorite,
          ...?extraSemanticsActions,
          if (canSchedule)
            CustomSemanticsAction(label: l10n.radioScheduleDialogTitle): schedule,
        },
        label: station.accessibilityLabel,
        child: Card(
          child: ListTile(
            leading: Icon(isPlaying ? Icons.volume_up : Icons.radio),
            title: ExcludeSemantics(child: Text(station.name)),
            subtitle: ExcludeSemantics(
              child: Text(station.detailsText,
                  maxLines: 2, overflow: TextOverflow.ellipsis),
            ),
            onTap: onPlay,
            trailing: ExcludeSemantics(
              child: Wrap(
                spacing: 4,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  IconButton(
                    tooltip: l10n.radioPlay,
                    onPressed: onPlay,
                    icon: const Icon(Icons.play_arrow),
                  ),
                  ...extraTrailingActions,
                  if (canSchedule)
                    IconButton(
                      key: ValueKey('radio_schedule_${station.streamUrl}'),
                      tooltip: l10n.radioScheduleDialogTitle,
                      onPressed: schedule,
                      icon: const Icon(Icons.schedule),
                    ),
                  IconButton(
                    tooltip: isFavorite
                        ? l10n.radioRemoveFavorite
                        : l10n.radioAddFavorite,
                    onPressed: onToggleFavorite,
                    icon: Icon(
                        isFavorite ? Icons.favorite : Icons.favorite_border),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
