import 'dart:async';
import 'package:flutter/material.dart';
import 'package:html/parser.dart' as html;
import 'package:intl/intl.dart';
import 'package:uuid/uuid.dart';
import 'package:sealed_countries/sealed_countries.dart';
import '../l10n/app_localizations.dart';
import '../l10n/travel_strings.dart';
import '../services/travel_service.dart';
import '../utils/app_logger.dart';
import '../utils/country_name_helper.dart';
import '../utils/status_message.dart';
import '../widgets/universal_accessible_view.dart';
import 'travel_browser_screen.dart';

part 'travel_passengers.dart';
part 'travel_ferry.dart';

TravelStrings _strings(BuildContext context) => TravelStrings(
  AppLocalizations.of(context).localeName,
  deviceCountry: WidgetsBinding.instance.platformDispatcher.locale.countryCode,
);
AccessibleListRow _action(
  String id,
  String title,
  FutureOr<void> Function() action, {
  bool enabled = true,
  String? subtitle,
  bool finishEditingOnActivate = false,
}) => AccessibleListRow(
  id: id,
  title: title,
  subtitle: subtitle,
  kind: 'button',
  enabled: enabled,
  onActivate: action,
  finishEditingOnActivate: finishEditingOnActivate,
);
AccessibleListRow _info(String id, String text) => AccessibleListRow(
  id: id,
  title: text,
  kind: 'text',
  accessibilityButtonTrait: false,
);
Widget _page(
  String title,
  List<AccessibleListRow> rows, {
  String? initialFocusId,
  Key? listKey,
  AccessibleListController? controller,
  String? debugTag,
}) => Scaffold(
  appBar: SonarpadAppBar(title: Text(title)),
  body: SafeArea(
    child: UniversalAccessibleList(
      key: listKey,
      controller: controller,
      debugTag: debugTag,
      initialFocusId: initialFocusId,
      sections: [AccessibleListSection(rows: rows)],
      padding: const EdgeInsets.all(16),
    ),
  ),
);
String _error(TravelStrings t, Object e) {
  var key = 'error';
  if (e is TravelException) {
    if (e.code == 'configuration') key = 'configuration';
    if (e.status == 401 || e.status == 410) key = 'expired';
    return '${t.t(key)}${e.reference == null ? '' : ' ${t.t('reference')}: ${e.reference}'}';
  }
  return t.t(key);
}

String _plain(dynamic s) =>
    html
        .parseFragment(
          '$s'.replaceAll(RegExp(r'<br\s*/?>', caseSensitive: false), '\n'),
        )
        .text ??
    '';
String _money(dynamic value, String currency, TravelStrings t) {
  if (value is Map) {
    currency = value['currency']?.toString() ?? currency;
    value = value['valueInCents'] ?? value['lowestUnitValue'];
  }
  return value is num
      ? NumberFormat.currency(
          locale: t.locale,
          name: currency,
          symbol: currency,
          decimalDigits: 2,
        ).format(value / 100)
      : t.t('priceUnavailable');
}

String _fareDetails(Map<String, dynamic> offer) {
  final details = <String>{};
  void add(Object? value) {
    if (value is! String) return;
    final text = _plain(value).trim();
    if (text.isNotEmpty) details.add(text);
  }

  for (final amenity in offer['amenities'] as List? ?? []) {
    if (amenity is Map) add(amenity['name']);
  }
  for (final fare in offer['fare'] as List? ?? []) {
    if (fare is Map) {
      add(fare['description']);
      add(fare['cancellationDescription']);
    }
  }
  return details.join('\n');
}

String _time(dynamic value, TravelStrings t) {
  // Preserve station-local wall time from the provider; do not convert to phone timezone.
  final raw = value?.toString() ?? '';
  final match = RegExp(r'^(\d{4}-\d{2}-\d{2})T(\d{2}:\d{2})').firstMatch(raw);
  if (match == null) return raw;
  final d = DateTime.tryParse(match[1]!);
  return d == null ? raw : '${DateFormat.yMd(t.locale).format(d)} ${match[2]}';
}

String? travelJourneyDuration(Map<String, dynamic> item, TravelStrings t) {
  DateTime? instant(dynamic raw) {
    if (raw is! String ||
        !RegExp(
          r'T.*(?:Z|[+-]\d{2}:?\d{2})$',
          caseSensitive: false,
        ).hasMatch(raw)) {
      return null;
    }
    return DateTime.tryParse(raw);
  }

  final departure = instant(item['departureTime']);
  final arrival = instant(item['arrivalTime']);
  if (departure == null || arrival == null) return null;
  final elapsed = arrival.difference(departure);
  if (elapsed <= Duration.zero) return null;
  final minutes = (elapsed.inSeconds / 60).ceil();
  final hours = minutes ~/ 60, remainder = minutes % 60;
  final parts = [
    if (hours > 0) t.durationValue(hours, hours: true),
    if (remainder > 0) t.durationValue(remainder, hours: false),
  ];
  return '${t.t('journeyDuration')}: ${parts.join(' ')}';
}

String _journeyChanges(Map<String, dynamic> item, TravelStrings t) {
  final count = item['stops']?.toString() ?? '?';
  final summary = "${t.t('changes')}: $count";
  final changes = item['changeovers'];
  if (changes is! List || changes.length != int.tryParse(count)) return summary;

  final parts = [summary];
  for (final (index, change) in changes.indexed) {
    if (change is! Map) return summary;
    final arrival = change['arrival'];
    final departure = change['departure'];
    if (arrival is! String ||
        departure is! String ||
        arrival.trim().isEmpty ||
        departure.trim().isEmpty) {
      return summary;
    }
    final key = arrival != departure
        ? 'changeStations'
        : change['airport'] == true
        ? 'changeAirport'
        : 'changeAt';
    parts.add(
      t
          .t(key)
          .replaceAll('{n}', '${index + 1}')
          .replaceAll('{arrival}', arrival)
          .replaceAll('{departure}', departure),
    );
  }
  return parts.join('. ');
}

String _journey(Map<String, dynamic> item, String currency, TravelStrings t) =>
    '${_time(item['departureTime'], t)} – ${_time(item['arrivalTime'], t)}. '
    '${item['departureStationName'] ?? ''} – ${item['arrivalStationName'] ?? ''}. '
    '${item['carrierCode'] ?? ''}. ${_money(item['totalPrice'] ?? item['price'], item['currency']?.toString() ?? currency, t)}. '
    '${_journeyChanges(item, t)}';

AccessibleListRow _timeBandRow(
  String id,
  String title,
  TravelTimeBand band,
  TravelStrings t,
  void Function(TravelTimeBand) change, {
  bool enabled = true,
}) {
  final options = TravelTimeBand.values;
  String label(int index) => t.t('time_${options[index].name}');
  return AccessibleListRow(
    id: id,
    title: title,
    kind: 'slider',
    enabled: enabled,
    value: band.name,
    valueLabel: label(band.index),
    options: [
      for (final option in options)
        AccessibleOption(value: option.index, label: label(option.index)),
    ],
    sliderValue: band.index.toDouble(),
    sliderMin: 0,
    sliderMax: (options.length - 1).toDouble(),
    sliderStep: 1,
    sliderIncreasedValueLabel: label(
      (band.index + 1).clamp(0, options.length - 1),
    ),
    sliderDecreasedValueLabel: label(
      (band.index - 1).clamp(0, options.length - 1),
    ),
    onValueChanged: (value) {
      final index = double.tryParse('$value');
      if (enabled && index != null && index.isFinite) {
        change(options[index.round().clamp(0, options.length - 1)]);
      }
    },
  );
}

class TravelScreen extends StatefulWidget {
  const TravelScreen({super.key});
  @override
  State<TravelScreen> createState() => _TravelScreenState();
}

class _TravelScreenState extends State<TravelScreen> {
  final _consent = TravelWelcomeConsent();
  bool _accepted = false, _busy = true, _failed = false, _loaded = false;
  @override
  void initState() {
    super.initState();
    _loadConsent();
  }

  Future<void> _loadConsent() async {
    try {
      final accepted = await _consent.isAccepted();
      if (mounted) setState(() => _accepted = accepted);
    } catch (_) {
      if (mounted) setState(() => _failed = true);
    } finally {
      if (mounted) {
        setState(() {
          _busy = false;
          _loaded = true;
        });
      }
    }
  }

  Future<void> _accept() async {
    if (_busy) return;
    setState(() {
      _busy = true;
      _failed = false;
    });
    try {
      await _consent.accept();
      if (mounted) setState(() => _accepted = true);
    } catch (_) {
      if (mounted) setState(() => _failed = true);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = _strings(context);
    if (!_loaded) {
      return _page(t.t('title'), [_info('loading', t.t('working'))]);
    }
    if (!_accepted) {
      return _page(t.t('welcomeTitle'), [
        if (_busy) _info('loading', t.t('working')),
        if (_failed) _info('error', t.t('welcomeSaveError')),
        for (var i = 1; i <= 5; i++) _info('welcome-$i', t.t('welcome$i')),
        _action('accept', t.t('accept'), _accept, enabled: !_busy),
        _action('decline', t.t('decline'), () async {
          await Navigator.of(context).maybePop();
        }, enabled: !_busy),
      ]);
    }
    return _page(t.t('title'), [
      _action(
        'new',
        t.t('new'),
        () => Navigator.of(context).push(
          MaterialPageRoute<void>(builder: (_) => const TravelSearchScreen()),
        ),
      ),
      _action(
        'recent',
        t.t('recent'),
        () => Navigator.of(context).push(
          MaterialPageRoute<void>(builder: (_) => const _RecentTravelScreen()),
        ),
      ),
    ]);
  }
}

class TravelSearchScreen extends StatefulWidget {
  const TravelSearchScreen({super.key, this.initial, this.serviceFactory});
  final TravelQuery? initial;
  final TravelService Function()? serviceFactory;
  @override
  State<TravelSearchScreen> createState() => _TravelSearchScreenState();
}

class _TravelSearchScreenState extends State<TravelSearchScreen> {
  TravelQuery? _query;
  TravelService? _service;
  bool _busy = false;
  bool _restored = false;
  String? _message;
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_query == null) {
      _query =
          widget.initial?.copy() ??
          TravelQuery(
            country: _strings(context).defaultCountry,
            currency: _strings(context).defaultCurrency,
          );
      if (widget.initial != null) {
        _restored = true;
      } else {
        _restore();
      }
    }
  }

  Future<void> _restore() async {
    try {
      final saved = await RecentTravelService().loadLast();
      if (!mounted) return;
      if (saved != null) {
        final today = DateUtilsTravel.today();
        if (saved.departure.isBefore(today)) saved.departure = today;
        if (saved.returnDate?.isBefore(saved.departure) == true) {
          saved.returnDate = saved.departure;
        }
        _query = saved;
      }
    } catch (_) {
      unawaited(AppLogger.log('[Travel] last_form_read_failed'));
    } finally {
      if (mounted) setState(() => _restored = true);
    }
  }

  Future<void> _remember(TravelCity city, bool from) async {
    if (!mounted) return;
    setState(() {
      if (from) {
        _query!.from = city.name;
        _query!.departureCity = city;
      } else {
        _query!.to = city.name;
        _query!.arrivalCity = city;
      }
    });
    try {
      await RecentTravelService().saveLast(_query!);
    } catch (_) {
      unawaited(AppLogger.log('[Travel] last_form_write_failed'));
    }
  }

  @override
  void dispose() {
    unawaited(_service?.close() ?? Future<void>.value());
    super.dispose();
  }

  AccessibleListRow _picker(
    String id,
    String title,
    String value,
    List<AccessibleOption> options,
    void Function(String) change,
  ) {
    final index = options
        .indexWhere((o) => o.value == value)
        .clamp(0, options.length - 1);
    return AccessibleListRow(
      id: id,
      title: title,
      kind: 'slider',
      value: value,
      valueLabel: options.where((o) => o.value == value).firstOrNull?.label,
      options: [
        for (var i = 0; i < options.length; i++)
          AccessibleOption(value: i, label: options[i].label),
      ],
      sliderValue: index.toDouble(),
      sliderMin: 0,
      sliderMax: (options.length - 1).toDouble(),
      sliderStep: 1,
      sliderIncreasedValueLabel:
          options[(index + 1).clamp(0, options.length - 1)].label,
      sliderDecreasedValueLabel:
          options[(index - 1).clamp(0, options.length - 1)].label,
      enabled: !_busy,
      onValueChanged: (v) {
        final position = v is num
            ? v.toDouble()
            : double.tryParse(v.toString());
        if (!_busy && position != null && position.isFinite) {
          final next = position.round().clamp(0, options.length - 1);
          setState(() => change(options[next].value.toString()));
        }
      },
    );
  }

  List<AccessibleOption> _numbers(int first, int last) => [
    for (var n = first; n <= last; n++)
      AccessibleOption(value: n.toString(), label: n.toString()),
  ];
  List<AccessibleListRow> _dateRows(
    String prefix,
    DateTime date,
    void Function(DateTime) setDate,
    TravelStrings t,
  ) => [
    _picker(
      '$prefix-day',
      '${t.t(prefix)}: ${t.t('day')}',
      '${date.day}',
      [
        for (
          var day = 1;
          day <= DateTime(date.year, date.month + 1, 0).day;
          day++
        )
          AccessibleOption(
            value: '$day',
            label: DateFormat.MMMMEEEEd(
              t.locale,
            ).format(DateTime(date.year, date.month, day)),
          ),
      ],
      (v) =>
          setDate(DateUtilsTravel.clamp(date.year, date.month, int.parse(v))),
    ),
    _picker(
      '$prefix-month',
      t.t('month'),
      '${date.month}',
      [
        for (var m = 1; m <= 12; m++)
          AccessibleOption(
            value: '$m',
            label: DateFormat.MMMM(t.locale).format(DateTime(2026, m)),
          ),
      ],
      (v) => setDate(DateUtilsTravel.clamp(date.year, int.parse(v), date.day)),
    ),
    _picker(
      '$prefix-year',
      t.t('year'),
      '${date.year}',
      _numbers(
        date.year < DateTime.now().year ? date.year : DateTime.now().year,
        DateTime.now().year + 2,
      ),
      (v) => setDate(DateUtilsTravel.clamp(int.parse(v), date.month, date.day)),
    ),
  ];

  Future<TravelCity?> _resolve(String query, bool from, TravelStrings t) async {
    final cities = await _service!.cities(query, _query!.country);
    if (!mounted) return null;
    if (cities.isEmpty) {
      setState(() => _message = t.t('noCity'));
      return null;
    }
    final remembered = from ? _query!.departureCity : _query!.arrivalCity;
    if (remembered != null && query == remembered.name) {
      final match = cities
          .where((city) => city.id == remembered.id)
          .firstOrNull;
      if (match != null) return match;
    }
    if (cities.length == 1) return cities.first;
    return Navigator.of(context).push<TravelCity>(
      MaterialPageRoute(
        builder: (context) => _page(t.t(from ? 'chooseFrom' : 'chooseTo'), [
          for (final city in cities)
            _action(
              'city-${city.id}',
              city.name,
              () => Navigator.pop(context, city),
              subtitle: [
                localizedCountryDisplayName(city.country, localeName: t.locale),
                city.region,
              ].where((s) => s.isNotEmpty).join(' — '),
            ),
        ]),
      ),
    );
  }

  Future<void> _search() async {
    if (_busy) return;
    final q = _query!, t = _strings(context);
    if (q.from.trim().length < 2 ||
        q.to.trim().length < 2 ||
        q.departure.isBefore(DateUtilsTravel.today()) ||
        (q.returnDate != null && q.returnDate!.isBefore(q.departure))) {
      setState(() => _message = t.t('invalid'));
      return;
    }
    FocusManager.instance.primaryFocus?.unfocus();
    setState(() {
      _busy = true;
      _message = null;
    });
    try {
      await _service?.close();
      if (!mounted) return;
      _service = widget.serviceFactory?.call() ?? TravelService();
      await _service!.start(t.locale, q.currency);
      if (!mounted) return;
      final from = await _resolve(q.from.trim(), true, t);
      if (from == null || !mounted) return;
      await _remember(from, true);
      if (!mounted) return;
      final to = await _resolve(q.to.trim(), false, t);
      if (to == null || !mounted) return;
      await _remember(to, false);
      if (!mounted) return;
      if (from.id == to.id) {
        setState(() => _message = t.t('sameCity'));
        return;
      }
      q.discountCards = [];
      if (['train', 'bus'].contains(q.mode) && q.useDiscountCards) {
        final data = await _service!.request(
          '/v1/discount-cards',
          query: {'departure_id': from.id, 'arrival_id': to.id, 'mode': q.mode},
        );
        if (!mounted) return;
        final cards = (data['items'] as List)
            .map((c) => Map<String, dynamic>.from(c as Map))
            .toList();
        final selected = await Navigator.of(context)
            .push<List<Map<String, dynamic>>>(
              MaterialPageRoute(
                builder: (_) => _TravelCardsScreen(cards: cards, ages: q.ages),
              ),
            );
        if (selected == null || !mounted) return;
        q.discountCards = selected;
      }
      await _service!.search(q, from, to);
      if (!mounted) return;
      final saved = q.copy()
        ..from = from.name
        ..to = to.name;
      try {
        await RecentTravelService().add(saved);
      } catch (_) {
        unawaited(AppLogger.log('[Travel] history_write_failed'));
      }
      if (!mounted) return;
      await Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => TravelResultsScreen(service: _service!, query: saved),
        ),
      );
    } catch (e) {
      unawaited(
        AppLogger.log('[Travel] search_flow_failed type=${e.runtimeType}'),
      );
      if (mounted) setState(() => _message = _error(t, e));
    } finally {
      await _service?.close();
      _service = null;
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final q = _query!, t = _strings(context);
    if (!_restored) {
      return _page(t.t('new'), [_info('loading', t.t('working'))]);
    }
    final countries = [
      'IT',
      'FR',
      'DE',
      'ES',
      'PT',
      'BR',
      'GB',
      'US',
      'CA',
      'AU',
      'NZ',
      'CH',
      'AT',
      'BE',
      'NL',
      'PL',
      'CZ',
      'UA',
      'RO',
      'TR',
      'CN',
      'SE',
      'NO',
      'DK',
      'GR',
    ];
    if (!countries.contains(q.country)) countries.add(q.country);
    return _page(t.t('new'), [
      _picker('currency', t.t('currency'), q.currency, [
        for (final c in TravelStrings.supportedCurrencies)
          AccessibleOption(value: c, label: c == 'EUR' ? 'Euro (EUR)' : c),
      ], (v) => q.currency = v),
      _picker('country', t.t('country'), q.country, [
        for (final c in countries)
          AccessibleOption(
            value: c,
            label: localizedCountryDisplayName(c, localeName: t.locale),
          ),
      ], (v) => q.country = v),
      AccessibleListRow(
        id: 'from',
        title: t.t('from'),
        kind: 'textField',
        value: q.from,
        enabled: !_busy,
        onValueChanged: (v) {
          q.from = v?.toString() ?? '';
          if (q.from.trim() != q.departureCity?.name) q.departureCity = null;
        },
      ),
      AccessibleListRow(
        id: 'to',
        title: t.t('to'),
        kind: 'textField',
        value: q.to,
        enabled: !_busy,
        onValueChanged: (v) {
          q.to = v?.toString() ?? '';
          if (q.to.trim() != q.arrivalCity?.name) q.arrivalCity = null;
        },
      ),
      _action(
        'swap-cities',
        t.t('swapCities'),
        () => setState(() {
          final previousFrom = q.from;
          final previousDepartureCity = q.departureCity;
          q.from = q.to;
          q.departureCity = q.arrivalCity;
          q.to = previousFrom;
          q.arrivalCity = previousDepartureCity;
        }),
        enabled: !_busy,
        finishEditingOnActivate: true,
      ),
      _picker('mode', t.t('mode'), q.mode, [
        for (final m in ['train', 'flight', 'bus', 'ferry'])
          AccessibleOption(value: m, label: t.t(m)),
      ], (v) => q.mode = v),
      ..._dateRows('outbound', q.departure, (v) => q.departure = v, t),
      AccessibleListRow(
        id: 'roundtrip',
        title: t.t('roundtrip'),
        kind: 'toggle',
        toggleValue: q.returnDate != null,
        enabled: !_busy,
        onValueChanged: (v) {
          if (!_busy) {
            setState(() => q.returnDate = v == true ? q.departure : null);
          }
        },
      ),
      if (q.returnDate != null)
        ..._dateRows('return', q.returnDate!, (v) => q.returnDate = v, t),
      _picker(
        'passengers',
        t.t('passengers'),
        '${q.ages.length}',
        _numbers(1, 9),
        (v) {
          final count = int.parse(v);
          q.ages = List.generate(
            count,
            (i) => i < q.ages.length ? q.ages[i] : 40,
          );
        },
      ),
      for (var i = 0; i < q.ages.length; i++)
        _picker(
          'age-$i',
          '${t.t('age')} ${i + 1}',
          '${q.ages[i]}',
          _numbers(0, 110),
          (v) => q.ages[i] = int.parse(v),
        ),
      if (['train', 'bus'].contains(q.mode))
        AccessibleListRow(
          id: 'discount-cards',
          title: t.t('useDiscountCards'),
          kind: 'toggle',
          toggleValue: q.useDiscountCards,
          enabled: !_busy,
          onValueChanged: (v) {
            if (!_busy) setState(() => q.useDiscountCards = v == true);
          },
        ),
      _timeBandRow(
        'outbound-time',
        t.t('departureTimeFilter'),
        q.outboundTime,
        t,
        (v) => setState(() => q.outboundTime = v),
        enabled: !_busy,
      ),
      if (q.returnDate != null)
        _timeBandRow(
          'inbound-time',
          '${t.t('departureTimeFilter')} — ${t.t('return')}',
          q.inboundTime,
          t,
          (v) => setState(() => q.inboundTime = v),
          enabled: !_busy,
        ),
      if (_message != null) _info('error', _message!),
      _action(
        'search',
        t.t(_busy ? 'working' : 'search'),
        _search,
        enabled: !_busy,
      ),
    ], debugTag: 'travel-search');
  }
}

class _TravelCardsScreen extends StatefulWidget {
  const _TravelCardsScreen({required this.cards, required this.ages});
  final List<Map<String, dynamic>> cards;
  final List<int> ages;

  @override
  State<_TravelCardsScreen> createState() => _TravelCardsScreenState();
}

class _TravelCardsScreenState extends State<_TravelCardsScreen> {
  late final _selected = List.filled(widget.ages.length, 0);
  late final _cards = [
    for (final age in widget.ages)
      widget.cards
          .where(
            (c) =>
                age >= (c['min_age'] as int? ?? 0) &&
                age <= (c['max_age'] as int? ?? 110),
          )
          .toList(),
  ];

  @override
  Widget build(BuildContext context) {
    final t = _strings(context);
    final options = [
      for (final cards in _cards)
        [
          AccessibleOption(value: '0', label: t.t('noDiscountCard')),
          for (var i = 0; i < cards.length; i++)
            AccessibleOption(
              value: '${i + 1}',
              label: [
                cards[i]['operator'],
                cards[i]['name'],
              ].whereType<String>().join(' — '),
            ),
        ],
    ];
    final empty = _cards.every((cards) => cards.isEmpty);
    final passengerLabels = [
      for (var i = 0; i < widget.ages.length; i++)
        '${t.t('passenger')} ${i + 1}',
    ];
    return _page(t.t('discountCards'), [
      _info('notice', t.t(empty ? 'noVerifiedCards' : 'discountCardNotice')),
      if (!empty)
        for (var i = 0; i < widget.ages.length; i++)
          if (_cards[i].isEmpty)
            _info('card-$i', '${passengerLabels[i]}: ${t.t('noDiscountCard')}')
          else
            AccessibleListRow(
              id: 'card-$i',
              title: passengerLabels[i],
              kind: 'slider',
              value: '${_selected[i]}',
              valueLabel: options[i][_selected[i]].label,
              options: options[i],
              sliderValue: _selected[i].toDouble(),
              sliderMin: 0,
              sliderMax: _cards[i].length.toDouble(),
              sliderStep: 1,
              sliderIncreasedValueLabel:
                  options[i][(_selected[i] + 1).clamp(0, _cards[i].length)]
                      .label,
              sliderDecreasedValueLabel:
                  options[i][(_selected[i] - 1).clamp(0, _cards[i].length)]
                      .label,
              onValueChanged: (value) {
                final n = double.tryParse('$value');
                if (n != null && n.isFinite) {
                  setState(
                    () => _selected[i] = n.round().clamp(0, _cards[i].length),
                  );
                }
              },
            ),
      _action('continue', t.t(empty ? 'searchWithoutCards' : 'search'), () {
        Navigator.of(context).pop([
          for (var i = 0; i < _selected.length; i++)
            if (_selected[i] > 0)
              <String, dynamic>{
                'passenger_index': i,
                'provider': _cards[i][_selected[i] - 1]['provider'],
                'code': _cards[i][_selected[i] - 1]['code'],
              },
        ]);
      }),
    ]);
  }
}

String _carrier(Map<String, dynamic> item) =>
    item['carrierCode']?.toString().trim() ?? '';

typedef _TravelPageHandler = bool Function(List<Map<String, dynamic>> items);

class _TravelCarrierFilterScreen extends StatefulWidget {
  const _TravelCarrierFilterScreen({
    required this.items,
    required this.selected,
    required this.loadPages,
  });

  final List<Map<String, dynamic>> items;
  final Set<String> selected;
  final Future<void> Function(_TravelPageHandler)? loadPages;

  @override
  State<_TravelCarrierFilterScreen> createState() =>
      _TravelCarrierFilterScreenState();
}

class _TravelCarrierFilterScreenState
    extends State<_TravelCarrierFilterScreen> {
  late final _selected = {...widget.selected};
  final _options = <String>{};
  bool _loading = false;
  Object? _loadError;

  @override
  void initState() {
    super.initState();
    _options.addAll(
      widget.items.map(_carrier).where((name) => name.isNotEmpty),
    );
    _options.addAll(widget.selected);
    if (widget.loadPages != null) {
      _loading = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) unawaited(_load());
      });
    }
  }

  Future<void> _load() async {
    try {
      await widget.loadPages!((items) {
        if (!mounted || ModalRoute.of(context)?.isCurrent != true) return false;
        // Append new names without moving the switch under VoiceOver focus.
        final before = _options.length;
        _options.addAll(items.map(_carrier).where((name) => name.isNotEmpty));
        if (_options.length != before) setState(() {});
        return true;
      });
    } catch (e) {
      _loadError = e;
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = _strings(context);
    return _page(t.t('filterByCarrier'), [
      for (final name in _options)
        AccessibleListRow(
          id: 'carrier-$name',
          title: name,
          kind: 'toggle',
          toggleValue: _selected.contains(name),
          onValueChanged: (value) => setState(() {
            if (value == true) {
              _selected.add(name);
            } else {
              _selected.remove(name);
            }
          }),
        ),
      if (_loading) _info('working', t.t('working')),
      if (_loadError != null) _info('error', _error(t, _loadError!)),
      if (!_loading && _loadError == null && _options.isEmpty)
        _info('empty', t.t('filterNoResults')),
      if (_options.isNotEmpty)
        _action(
          'apply-carriers',
          t.t('applyCarrierFilter'),
          () => Navigator.pop(context, _selected),
          enabled: !_loading && _loadError == null,
        ),
      _action(
        'all-carriers',
        t.t('allCarriers'),
        () => Navigator.pop(context, <String>{}),
        enabled: !_loading && _loadError == null,
      ),
    ]);
  }
}

class TravelResultsScreen extends StatefulWidget {
  const TravelResultsScreen({
    super.key,
    required this.service,
    required this.query,
    this.outbound,
  });
  final TravelService service;
  final TravelQuery query;
  final Map<String, dynamic>? outbound;
  @override
  State<TravelResultsScreen> createState() => _TravelResultsScreenState();
}

class _TravelResultsScreenState extends State<TravelResultsScreen> {
  Map<String, dynamic>? _data;
  String? _errorText;
  bool _busy = false;
  int _pageNumber = 1;
  List<Map<String, dynamic>>? _allItems;
  Set<String> _carriers = {};
  TravelTimeBand get _band => widget.outbound == null
      ? widget.query.outboundTime
      : widget.query.inboundTime;

  Future<void> _changeTime(TravelTimeBand band) async {
    if (_busy) return;
    setState(() {
      if (widget.outbound == null) {
        widget.query.outboundTime = band;
      } else {
        widget.query.inboundTime = band;
      }
      _pageNumber = 1;
    });
    if (_allItems == null) await _load(1, poll: true);
  }

  void _goPage(int page) {
    if (_allItems != null) {
      setState(() => _pageNumber = page);
    } else {
      unawaited(_load(page));
    }
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _load(1, poll: true);
    });
  }

  Future<void> _load(int page, {bool poll = false}) async {
    if (_busy) return;
    setState(() {
      _busy = true;
      _errorText = null;
    });
    final t = _strings(context);
    try {
      for (var i = 0; i < (poll ? 20 : 1); i++) {
        final data = await widget.service.results(
          page: page,
          outbound: widget.outbound?['choice_id'] as String?,
        );
        if (!mounted) return;
        setState(() {
          _data = data;
          _pageNumber = page;
        });
        if ((data['items'] as List).isNotEmpty ||
            data['status'] == 'complete') {
          break;
        }
        if (poll && i < 19) {
          await Future<void>.delayed(const Duration(seconds: 2));
        }
        if (!mounted) return;
      }
      if (_band != TravelTimeBand.all || _allItems != null) {
        await _collectPages();
      }
    } catch (e) {
      if (mounted) setState(() => _errorText = _error(t, e));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  // Both filters use every result page, preserving the original choice IDs.
  Future<void> _collectPages([_TravelPageHandler? onPage]) async {
    final collected = <String, Map<String, dynamic>>{};
    final current = _data!;
    final currentPage = _pageNumber;
    var complete = true;
    for (var page = 1; ; page++) {
      final data =
          page == currentPage &&
              (onPage == null || current['status'] == 'complete')
          ? current
          : await widget.service.results(
              page: page,
              outbound: widget.outbound?['choice_id'] as String?,
            );
      if (!mounted) return;
      final items = (data['items'] as List).cast<Map<String, dynamic>>();
      if (onPage != null && !onPage(items)) return;
      for (final item in items) {
        collected[item['choice_id'].toString()] = item;
      }
      complete = complete && data['status'] == 'complete';
      if (data['has_next'] != true) break;
    }
    setState(() {
      _allItems = collected.values.toList();
      _data = {...current, 'status': complete ? 'complete' : 'polling'};
    });
  }

  Future<void> _filterCarriers(List<Map<String, dynamic>> available) async {
    if (_busy) return;
    final result = await Navigator.of(context).push<Set<String>>(
      MaterialPageRoute(
        builder: (_) => _TravelCarrierFilterScreen(
          items: available,
          selected: _carriers,
          loadPages: _allItems == null ? _collectPages : null,
        ),
      ),
    );
    if (!mounted || result == null) return;
    setState(() {
      _carriers = result;
      _pageNumber = 1;
    });
  }

  Future<void> _select(Map<String, dynamic> item) async {
    if (_busy) return;
    if (widget.query.returnDate != null && widget.outbound == null) {
      await Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => TravelResultsScreen(
            service: widget.service,
            query: widget.query,
            outbound: item,
          ),
        ),
      );
      return;
    }
    setState(() {
      _busy = true;
      _errorText = null;
    });
    final t = _strings(context);
    try {
      final selection = await widget.service.request(
        '/v1/search/selection',
        body: {
          'outbound_choice': widget.outbound?['choice_id'] ?? item['choice_id'],
          if (widget.outbound != null) 'inbound_choice': item['choice_id'],
        },
      );
      if (!mounted) return;
      await Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => _TravelFaresScreen(
            service: widget.service,
            query: widget.query,
            groups: (selection['groups'] as List).cast<Map<String, dynamic>>(),
            journeys: [if (widget.outbound != null) widget.outbound!, item],
          ),
        ),
      );
    } catch (e) {
      if (mounted) setState(() => _errorText = _error(t, e));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = _strings(context), data = _data;
    final available =
        _allItems ??
        (data?['items'] as List? ?? []).cast<Map<String, dynamic>>();
    final filtered = available
        .where(
          (item) =>
              _band.matches(item['departureTime']) &&
              (_carriers.isEmpty || _carriers.contains(_carrier(item))),
        )
        .toList();
    final items = _allItems == null
        ? filtered
        : filtered.skip((_pageNumber - 1) * 10).take(10).toList();
    final count = _allItems == null ? (data?['count']) : filtered.length;
    final hasNext = _allItems == null
        ? (data?['has_next'] == true)
        : _pageNumber * 10 < filtered.length;
    return _page(
      '${t.t('results')} — ${t.t(widget.outbound == null ? 'outbound' : 'return')}',
      [
        _timeBandRow(
          'departure-time',
          t.t('departureTimeFilter'),
          _band,
          t,
          (v) => unawaited(_changeTime(v)),
          enabled: !_busy,
        ),
        if (_carriers.isNotEmpty ||
            available.any((item) => _carrier(item).isNotEmpty) ||
            data?['has_next'] == true ||
            _pageNumber > 1)
          _action(
            'filter-carriers',
            t.t('filterByCarrier'),
            () => _filterCarriers(available),
            subtitle: _carriers.isEmpty ? null : _carriers.join(', '),
            enabled: !_busy,
          ),
        if (_busy) _info('working', t.t('working')),
        if (_errorText != null) _info('error', _errorText!),
        if (data != null && data['status'] != 'complete')
          _info('partial', t.t(items.isEmpty ? 'waiting' : 'partial')),
        if (!_busy &&
            _errorText == null &&
            data?['status'] == 'complete' &&
            items.isEmpty)
          _info(
            'empty',
            _carriers.isNotEmpty
                ? t.t('filterNoResults')
                : t.t(_band == TravelTimeBand.all ? 'empty' : 'timeEmpty'),
          ),
        if (_band != TravelTimeBand.all)
          _action(
            'show-all-day',
            t.t('showAllDay'),
            () => _changeTime(TravelTimeBand.all),
            enabled: !_busy,
          ),
        if (items.isNotEmpty)
          _info(
            'page',
            '${t.t('page')} $_pageNumber — $count ${t.t('results').toLowerCase()}',
          ),
        for (final item in items)
          _action(
            'journey-${item['choice_id']}',
            _journey(item, widget.query.currency, t),
            () => _select(item),
            enabled: !_busy,
          ),
        if (_pageNumber > 1)
          _action(
            'previous',
            t.t('previous'),
            () => _goPage(_pageNumber - 1),
            enabled: !_busy,
          ),
        if (hasNext)
          _action(
            'next',
            t.t('next'),
            () => _goPage(_pageNumber + 1),
            enabled: !_busy,
          ),
        _action(
          'refresh',
          t.t('refresh'),
          () => _load(1, poll: true),
          enabled: !_busy,
        ),
      ],
    );
  }
}

class _TravelFaresScreen extends StatefulWidget {
  const _TravelFaresScreen({
    required this.service,
    required this.query,
    required this.groups,
    required this.journeys,
  });
  final TravelService service;
  final TravelQuery query;
  final List<Map<String, dynamic>> groups, journeys;
  @override
  State<_TravelFaresScreen> createState() => _TravelFaresScreenState();
}

class _TravelFaresScreenState extends State<_TravelFaresScreen> {
  Timer? _fareTransition;
  bool _changingFare = false;

  void _selectFare(Map<String, dynamic> offer) {
    if (_changingFare) return;
    setState(() => _changingFare = true);
    _fareTransition = Timer(const Duration(milliseconds: 700), () {
      if (!mounted) return;
      setState(() {
        _selected.add(offer);
        _changingFare = false;
      });
    });
  }

  @override
  void dispose() {
    _fareTransition?.cancel();
    super.dispose();
  }

  final List<Map<String, dynamic>> _selected = [];
  String? _url, _message;
  bool _onsite = false;
  final _passengerDraft = TravelPassengerDraft();
  bool _busy = false, _attempted = false;
  bool _choosingFerry = false;
  final String _idempotencyKey = const Uuid().v4();
  Future<void> _enterPassengers() async {
    final screen = TravelPassengersScreen(
      service: widget.service,
      query: widget.query,
      fallbackUrl: _url!,
      draft: _passengerDraft,
    );
    await Navigator.of(context).push(
      MaterialPageRoute<void>(maintainState: true, builder: (_) => screen),
    );
  }

  Future<void> _open() async {
    if (_url == null) return;
    try {
      final uri = Uri.parse(_url!);
      if (uri.scheme != 'https' ||
          !['www.omio.com', 'omio.com'].contains(uri.host) ||
          uri.userInfo.isNotEmpty) {
        throw const TravelException('link');
      }
      await openTravelBrowser(context, uri.toString());
      unawaited(AppLogger.log('[Travel] checkout_open_requested'));
    } catch (_) {
      unawaited(AppLogger.log('[Travel] checkout_open_failed'));
      if (mounted) setState(() => _message = _strings(context).t('linkError'));
    }
  }

  Future<void> _continue() async {
    if (_busy || _attempted || _choosingFerry) return;
    final accommodations = <String, String>{};
    if (widget.query.mode == 'ferry') {
      _choosingFerry = true;
      try {
        for (var i = 0; i < _selected.length; i++) {
          final offer = _selected[i]['offer_choice'] as String;
          final choice = await Navigator.of(context).push<Map<String, String>>(
            MaterialPageRoute(
              builder: (_) => TravelFerryScreen(
                service: widget.service,
                query: widget.query,
                offerChoice: offer,
                group: i + 1,
              ),
            ),
          );
          if (!mounted || choice == null) return;
          accommodations.addAll(choice);
        }
      } finally {
        _choosingFerry = false;
      }
    }
    if (!mounted) return;
    final t = _strings(context);
    setState(() {
      _busy = true;
      _attempted = true;
      _message = null;
    });
    try {
      final booking = await widget.service.request(
        '/v1/bookings',
        body: {
          'offers': _selected.map((o) => o['offer_choice']).toList(),
          if (widget.query.mode == 'ferry') 'accommodations': accommodations,
          'confirm': true,
        },
        idempotencyKey: _idempotencyKey,
      );
      final urls = booking['urls'] as List?;
      final url =
          booking['passenger_url'] ?? (urls?.length == 1 ? urls!.first : null);
      if (url is! String) throw const TravelException('link');
      if (!mounted) return;
      setState(() {
        _url = url;
        _onsite = booking['status'] != 'external_provider';
      });
      if (_onsite) {
        await _enterPassengers();
      } else {
        await _open();
      }
    } catch (e) {
      if (mounted) {
        setState(() => _message = '${t.t('bookingError')} ${_error(t, e)}');
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = _strings(context);
    if (_changingFare) {
      return Scaffold(
        appBar: SonarpadAppBar(title: Text(t.t('fares'))),
        body: SafeArea(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const ExcludeSemantics(child: LinearProgressIndicator()),
                  const SizedBox(height: 24),
                  Semantics(
                    liveRegion: true,
                    child: Text(t.t('passengerLoading')),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }
    if (_selected.length < widget.groups.length) {
      final group = widget.groups[_selected.length];
      final offers = (group['offers'] as List).cast<Map<String, dynamic>>();
      final heading =
          '${t.t('fares')} — ${t.t('group')} ${_selected.length + 1}';
      final focusId = 'fare-step-${_selected.length}';
      return _page(
        heading,
        [
          AccessibleListRow(
            id: focusId,
            title: heading,
            kind: 'header',
            accessibilityButtonTrait: false,
          ),
          for (final offer in offers)
            _action(
              'offer-${offer['offer_choice']}',
              '${(offer['fare'] as List? ?? []).map((f) => _plain(f['title'] ?? '')).join(', ')}. ${_money(offer['price'], widget.query.currency, t)}',
              () => _selectFare(offer),
              subtitle: _fareDetails(offer),
            ),
          if (_selected.isNotEmpty)
            _action(
              'previous',
              t.t('previous'),
              () => setState(() => _selected.removeLast()),
            ),
        ],
        initialFocusId: focusId,
        listKey: ValueKey(focusId),
      );
    }
    return _page(
      t.t('handoff'),
      [
        AccessibleListRow(
          id: 'fare-review-heading',
          title: t.t('handoff'),
          kind: 'header',
          accessibilityButtonTrait: false,
        ),
        for (var i = 0; i < widget.journeys.length; i++) ...[
          _info(
            'summary-$i',
            _journey(widget.journeys[i], widget.query.currency, t),
          ),
          if (travelJourneyDuration(widget.journeys[i], t) case final duration?)
            _info('duration-$i', duration),
        ],
        for (var i = 0; i < _selected.length; i++)
          _info(
            'fare-$i',
            '${t.t('fare')} ${i + 1}: ${_money(_selected[i]['price'], widget.query.currency, t)}\n${_fareDetails(_selected[i])}'
                .trim(),
          ),
        _info('notice', t.t('handoffInfo')),
        if (_message != null) _info('error', _message!),
        if (_url != null)
          _action(
            'open',
            t.t(_onsite ? 'continue' : 'open'),
            _onsite ? _enterPassengers : _open,
          )
        else
          _action(
            'continue',
            t.t(_busy ? 'working' : 'continue'),
            _continue,
            enabled: !_busy && !_attempted && _selected.isNotEmpty,
          ),
      ],
      initialFocusId: 'fare-review-heading',
      listKey: const ValueKey('fare-review'),
    );
  }
}

class _RecentTravelScreen extends StatefulWidget {
  const _RecentTravelScreen();
  @override
  State<_RecentTravelScreen> createState() => _RecentTravelScreenState();
}

class _RecentTravelScreenState extends State<_RecentTravelScreen> {
  List<TravelQuery>? _items;
  String? _message;
  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final items = await RecentTravelService().load();
      if (mounted) setState(() => _items = items);
    } catch (_) {
      if (mounted) setState(() => _message = _strings(context).t('error'));
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = _strings(context);
    return _page(t.t('recent'), [
      if (_message != null) _info('error', _message!),
      if (_items == null && _message == null) _info('working', t.t('working')),
      if (_items?.isEmpty == true) _info('empty', t.t('noRecent')),
      if (_items?.isNotEmpty == true) _info('notice', t.t('recentInfo')),
      for (var i = 0; i < (_items?.length ?? 0); i++)
        _action(
          'recent-$i',
          '${_items![i].from} — ${_items![i].to}. ${t.t(_items![i].mode)}. ${DateFormat.yMd(t.locale).format(_items![i].departure)}',
          () async {
            await Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => TravelSearchScreen(initial: _items![i]),
              ),
            );
            if (mounted) await _load();
          },
        ),
      if (_items?.isNotEmpty == true)
        _action('clear', t.t('clear'), () async {
          try {
            await RecentTravelService().clear();
            if (mounted) setState(() => _items = []);
          } catch (_) {
            if (context.mounted) showStatusMessage(context, t.t('error'));
          }
        }),
    ]);
  }
}
