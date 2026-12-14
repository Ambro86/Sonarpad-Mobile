import 'dart:convert';
import 'dart:math' as math;
import '../utils/app_logger.dart';
import '../utils/country_name_helper.dart';
import 'dart:developer' as developer;
import 'package:http/http.dart' as http;

import '../l10n/app_localizations.dart';
import '../l10n/localized_dynamic_labels.dart';
import '../l10n/app_localizations_lookup.dart';

enum RouteProfile {
  walking('foot-walking'),
  cycling('cycling-regular'),
  driving('driving-car'),
  wheelchair('wheelchair'),
  transit('transit');

  final String apiValue;
  const RouteProfile(this.apiValue);
}

enum RoutePreference {
  fastest('fastest'),
  shortest('shortest');

  final String apiValue;
  const RoutePreference(this.apiValue);
}

class GeocodeCandidate {
  final String label;
  final String name;
  final String country;
  final String region;
  final String locality;
  final String postalcode;
  final double latitude;
  final double longitude;
  final bool requiresConfirmation;

  const GeocodeCandidate({
    required this.label,
    required this.name,
    required this.country,
    required this.region,
    required this.locality,
    required this.postalcode,
    required this.latitude,
    required this.longitude,
    this.requiresConfirmation = false,
  });

  factory GeocodeCandidate.fromJson(Map<String, dynamic> json) {
    return GeocodeCandidate(
      label: (json['label'] ?? '').toString(),
      name: (json['name'] ?? '').toString(),
      country: (json['country'] ?? '').toString(),
      region: (json['region'] ?? '').toString(),
      locality: (json['locality'] ?? '').toString(),
      postalcode: (json['postalcode'] ?? '').toString(),
      latitude: (json['latitude'] as num?)?.toDouble() ?? 0.0,
      longitude: (json['longitude'] as num?)?.toDouble() ?? 0.0,
    );
  }

  String get displayLabel {
    if (label.trim().isNotEmpty) return label;
    final parts = <String>[];
    if (name.trim().isNotEmpty) parts.add(name);
    if (locality.trim().isNotEmpty) parts.add(locality);
    if (country.trim().isNotEmpty) parts.add(country);
    return parts.join(', ');
  }
}

class RouteMunicipalityChange {
  final String name;
  final double distanceMeters;

  const RouteMunicipalityChange({
    required this.name,
    required this.distanceMeters,
  });

  factory RouteMunicipalityChange.fromJson(Map<String, dynamic> json) {
    return RouteMunicipalityChange(
      name: (json['name'] ?? '').toString(),
      distanceMeters: (json['distance_meters'] as num?)?.toDouble() ?? 0.0,
    );
  }
}

class RouteStep {
  final String instruction;
  final double distanceMeters;
  final double durationSeconds;

  const RouteStep({
    required this.instruction,
    required this.distanceMeters,
    required this.durationSeconds,
  });

  factory RouteStep.fromJson(Map<String, dynamic> json) {
    return RouteStep(
      instruction: (json['instruction'] ?? '').toString(),
      distanceMeters: (json['distance_meters'] as num?)?.toDouble() ?? 0.0,
      durationSeconds: (json['duration_seconds'] as num?)?.toDouble() ?? 0.0,
    );
  }
}

class RoutePath {
  final List<String> notices;
  final List<String> transitDetails;
  final String? distanceText;
  final String? durationText;

  String distanceLabel(AppLocalizations l10n) =>
      distanceText ?? l10n.formatDistance(distanceMeters);
  String durationLabel(AppLocalizations l10n) =>
      durationText ?? l10n.formatDuration(durationSeconds);

  final double distanceMeters;
  final double durationSeconds;
  final List<RouteStep> steps;
  final List<RouteMunicipalityChange> municipalityChanges;

  const RoutePath({
    this.notices = const [],
    this.transitDetails = const [],
    this.distanceText,
    this.durationText,
    required this.distanceMeters,
    required this.durationSeconds,
    required this.steps,
    required this.municipalityChanges,
  });

  factory RoutePath.fromJson(Map<String, dynamic> json) {
    final stepsJson = json['steps'] as List<dynamic>? ?? [];
    final municipalitiesJson =
        json['municipality_changes'] as List<dynamic>? ?? [];
    return RoutePath(
      distanceMeters: (json['distance_meters'] as num?)?.toDouble() ?? 0.0,
      durationSeconds: (json['duration_seconds'] as num?)?.toDouble() ?? 0.0,
      steps: stepsJson.map((e) => RouteStep.fromJson(e)).toList(),
      municipalityChanges: municipalitiesJson
          .map((e) => RouteMunicipalityChange.fromJson(e))
          .toList(),
    );
  }
}

class RouteResult {
  final GeocodeCandidate from;
  final GeocodeCandidate to;
  final List<RoutePath> paths;
  final RouteProfile profile;
  final RoutePreference preference;

  const RouteResult({
    required this.from,
    required this.to,
    required this.paths,
    required this.profile,
    required this.preference,
  });
}

class RouteService {
  static const _baseUrl = 'https://sonarpad.com/api';
  static const _clientToken = String.fromEnvironment(
    'SONARPAD_ROUTE_CLIENT_TOKEN',
  );
  static const _unauthorizedClientError = 'Client non autorizzato.';

  final http.Client _client;

  RouteService({http.Client? client}) : _client = client ?? http.Client();

  Map<String, String> get _headers => {
    'User-Agent': 'Sonarpad/1.0.0',
    'Accept': 'application/json',
    'X-Sonarpad-Route-Token': _clientToken,
  };

  String _countryAlpha3(String countryCode) {
    switch (countryCode.toLowerCase()) {
      case 'it':
        return 'ITA';
      case 'fr':
        return 'FRA';
      case 'au':
        return 'AUS';
      case 'ca':
        return 'CAN';
      case 'de':
        return 'DEU';
      case 'es':
        return 'ESP';
      case 'pt':
        return 'PRT';
      case 'br':
        return 'BRA';
      case 'cn':
        return 'CHN';
      case 'pl':
        return 'POL';
      case 'ro':
        return 'ROU';
      case 'tr':
      case 'tur':
        return 'TUR';
      case 'cz':
      case 'cs':
        return 'CZE';
      case 'ua':
        return 'UKR';
      case 'us':
        return 'USA';
      case 'gb':
      case 'uk':
        return 'GBR';
      default:
        return countryCode.length == 2
            ? countryAlpha3Code(countryCode) ?? 'ITA'
            : 'ITA';
    }
  }

  Future<List<GeocodeCandidate>> geocode({
    required String query,
    required String language, // es: 'it'
    required String countryCode, // es: 'it'
    GeocodeCandidate? near,
  }) async {
    final q = query.trim();
    if (q.isEmpty) throw Exception(_invalidAddress(language));

    try {
      final suggestions = await _fetchGoogleGeocode(
        query: q,
        language: language,
        countryCode: countryCode,
      );
      if (suggestions.isNotEmpty) {
        await AppLogger.log('route_geocode: provider=google candidates=${suggestions.length} nearby=${near != null}');
        return _nearbyFirst(suggestions, near);
      }
    } catch (error) {
      developer.log('Route Google suggestions unavailable', error: error);
    }
    await AppLogger.log('route_geocode: provider=ors fallback=true');

    final results = await _fetchGeocode(
      query: q,
      language: language,
      countryCode: countryCode,
    );

    if (_isAllCityFallback(results, q)) {
      final simplified = _simplifyQuery(q);
      if (simplified != null) {
        try {
          final fallbackResults = await _fetchGeocode(
            query: simplified,
            language: language,
            countryCode: countryCode,
          );
          if (fallbackResults.isNotEmpty &&
              !_isAllCityFallback(fallbackResults, simplified)) {
            return _nearbyFirst(fallbackResults, near);
          }
        } catch (error) {
          developer.log('Route geocode fallback failed', error: error);
        }
      }

      final moreSimplified = _simplifyQueryMore(q);
      if (moreSimplified != null) {
        try {
          final fallbackResults = await _fetchGeocode(
            query: moreSimplified,
            language: language,
            countryCode: countryCode,
          );
          if (fallbackResults.isNotEmpty &&
              !_isAllCityFallback(fallbackResults, moreSimplified)) {
            return _nearbyFirst(fallbackResults, near);
          }
        } catch (error) {
          developer.log('Route geocode fallback failed', error: error);
        }
      }
    }

    return _nearbyFirst(results, near);
  }

  Future<List<GeocodeCandidate>> _fetchGoogleGeocode({
    required String query,
    required String language,
    required String countryCode,
  }) async {
    final response = await _client.post(
      Uri.parse('$_baseUrl/percorsi.php'),
      headers: {..._headers, 'Content-Type': 'application/json'},
      body: jsonEncode({
        'azione': 'indirizzi',
        'q': query,
        'paese': countryCode.toLowerCase(),
        'lingua': language,
      }),
    ).timeout(const Duration(seconds: 10));
    if (response.statusCode != 200) {
      throw Exception(_networkGeocodeError(language, response.statusCode));
    }
    final data = jsonDecode(response.body) as Map<String, dynamic>;
    if (data['ok'] != true) throw Exception(_serverGenericError(language));
    final alternatives = data['data']?['alternative'] as List<dynamic>? ?? [];
    // Preserve the existing house-number lookup if Google only recognized a street.
    if (alternatives.any((item) => item['civico_da_verificare'] == true)) {
      return [];
    }
    final candidates = <GeocodeCandidate>[];
    for (final item in alternatives) {
      final latitude = item['latitude'];
      final longitude = item['longitude'];
      final label = (item['indirizzo'] as String? ?? '').trim();
      // Ignore generic search suggestions and older servers without coordinates.
      if (label.isEmpty || latitude is! num || longitude is! num ||
          !latitude.isFinite || !longitude.isFinite ||
          latitude.abs() > 90 || longitude.abs() > 180) {
        continue;
      }
      candidates.add(GeocodeCandidate(
        label: label,
        name: item['nome'] as String? ?? label,
        country: countryCode,
        region: '',
        locality: '',
        postalcode: '',
        latitude: latitude.toDouble(),
        longitude: longitude.toDouble(),
        requiresConfirmation: item['tipo'] != 'indirizzo',
      ));
    }
    return candidates;
  }

  List<GeocodeCandidate> _nearbyFirst(
    List<GeocodeCandidate> candidates,
    GeocodeCandidate? near,
  ) {
    if (near == null || candidates.length < 2) return candidates;
    double distance(GeocodeCandidate candidate) {
      final latitude = candidate.latitude * math.pi / 180;
      final originLatitude = near.latitude * math.pi / 180;
      final lat = math.sin((latitude - originLatitude) / 2);
      final lon = math.sin((candidate.longitude - near.longitude) * math.pi / 360);
      return lat * lat + math.cos(latitude) * math.cos(originLatitude) * lon * lon;
    }
    final ordered = candidates.indexed.toList()..sort((a, b) {
      final result = distance(a.$2).compareTo(distance(b.$2));
      return result != 0 ? result : a.$1.compareTo(b.$1);
    });
    return ordered.map((item) => item.$2).toList();
  }

  Future<List<GeocodeCandidate>> _fetchGeocode({
    required String query,
    required String language,
    required String countryCode,
  }) async {
    final uri = Uri.parse('$_baseUrl/ors_geocode.php').replace(
      queryParameters: {
        'q': query,
        'size': '20',
        'layers': 'address,street,venue',
        'sources': 'osm,oa',
        'boundary.country': _countryAlpha3(countryCode),
        'language': language,
      },
    );

    final response = await _client
        .get(uri, headers: _headers)
        .timeout(const Duration(seconds: 10));
    if (response.statusCode != 200) {
      throw Exception(_networkGeocodeError(language, response.statusCode));
    }

    final data = jsonDecode(response.body);
    if (data['ok'] != true) {
      throw Exception(data['error'] ?? _serverGenericError(language));
    }

    final resultsJson = data['results'] as List<dynamic>? ?? [];
    return resultsJson.map((e) => GeocodeCandidate.fromJson(e)).toList();
  }

  bool _isAllCityFallback(
    List<GeocodeCandidate> results,
    String originalQuery,
  ) {
    if (results.isEmpty || _splitWords(originalQuery).length <= 1) {
      return false;
    }

    return results.every(
      (candidate) =>
          candidate.postalcode.isEmpty &&
          (candidate.name == candidate.locality ||
              candidate.name == candidate.region ||
              candidate.name == candidate.country),
    );
  }

  String? _simplifyQuery(String query) {
    final words = _splitWords(query);
    if (words.length <= 1) return null;

    const prefixes = {
      'via',
      'corso',
      'viale',
      'piazza',
      'vicolo',
      'largo',
      'strada',
      'v.',
      'c.so',
      'p.zza',
      'p.za',
    };
    if (prefixes.contains(words.first.toLowerCase())) {
      words.removeAt(0);
    }

    if (words.isEmpty) return null;
    return words.join(' ');
  }

  String? _simplifyQueryMore(String query) {
    final words = _splitWords(query);

    const prefixes = {
      'via',
      'corso',
      'viale',
      'piazza',
      'vicolo',
      'largo',
      'strada',
      'v.',
      'c.so',
      'p.zza',
      'p.za',
    };
    if (words.isNotEmpty && prefixes.contains(words.first.toLowerCase())) {
      words.removeAt(0);
    }

    if (words.length > 2) {
      words.removeAt(0);
      return words.join(' ');
    }

    return null;
  }

  List<String> _splitWords(String query) =>
      query.split(' ').where((word) => word.trim().isNotEmpty).toList();

  Uri _routeEndpointUri(Map<String, String> params) {
    final base = Uri.parse(_baseUrl);
    return base.replace(
      pathSegments: [
        ...base.pathSegments.where((segment) => segment.isNotEmpty),
        'ors_route.php',
      ],
      queryParameters: params,
    );
  }

  AppLocalizations _strings(String language) =>
      lookupSupportedAppLocalizations(language, fallbackLanguage: 'it');

  String _invalidAddress(String language) =>
      _strings(language).routeServiceInvalidAddress;

  String _networkGeocodeError(String language, int statusCode) =>
      _strings(language).routeServiceGeocodingNetworkError(statusCode);

  String _networkRouteError(String language, int statusCode) =>
      _strings(language).routeServiceNetworkError(statusCode);

  String _serverGenericError(String language) =>
      _strings(language).routeServiceServerError;

  String _routeCalculationServerError(String language) =>
      _strings(language).routeServiceCalculationError;

  String _unauthorizedError(String language) =>
      _strings(language).routeServiceUnauthorized;

  String _addressNotFound(String language, bool isStart) => isStart
      ? _strings(language).routeServiceStartNotFound
      : _strings(language).routeServiceDestinationNotFound;

  String _serverError(dynamic error, String fallback, String language) {
    final message = error?.toString();
    if (message == null || message.trim().isEmpty) {
      return fallback;
    }
    if (message.trim() == _unauthorizedClientError) {
      return _unauthorizedError(language);
    }
    return message;
  }

  Future<RouteResult> calculateRoute({
    required GeocodeCandidate from,
    required GeocodeCandidate to,
    required RouteProfile profile,
    required RoutePreference preference,
    required bool includeMunicipalities,
    required String language,
    required String countryCode,
    String? departureTime,
    String? departureTimeZone,
  }) async {
    if (profile != RouteProfile.wheelchair) {
      try {
        final result = await _primaryRoute(
          from: from,
          to: to,
          profile: profile,
          preference: preference,
          includeMunicipalities: includeMunicipalities,
          language: language,
          countryCode: countryCode,
          departureTime: departureTime,
          departureTimeZone: departureTimeZone,
        );
        await AppLogger.log(
          'route_result: provider=google fallback=false profile=${profile.apiValue} paths=${result.paths.length}',
        );
        return result;
      } catch (error) {
        if (profile == RouteProfile.transit) rethrow;
        await AppLogger.log('route_fallback: from=google to=ors reason=$error');
      }
    }
    final uri = _routeEndpointUri({
      'from_lat': from.latitude.toString(),
      'from_lon': from.longitude.toString(),
      'to_lat': to.latitude.toString(),
      'to_lon': to.longitude.toString(),
      'profile': profile.apiValue,
      'preference': preference.apiValue,
      'avoid': '',
      'include_municipalities': includeMunicipalities ? '1' : '0',
      'language': language,
      'boundary.country': _countryAlpha3(countryCode),
    });

    final response = await _client
        .get(uri, headers: _headers)
        .timeout(const Duration(seconds: 15));
    if (response.statusCode != 200) {
      throw Exception(_networkRouteError(language, response.statusCode));
    }

    final data = jsonDecode(response.body);
    if (data['ok'] != true) {
      throw Exception(
        _serverError(
          data['error'],
          _routeCalculationServerError(language),
          language,
        ),
      );
    }

    List<RoutePath> paths = [];
    if (data['routes'] != null && (data['routes'] as List).isNotEmpty) {
      paths = (data['routes'] as List)
          .map((e) => RoutePath.fromJson(e))
          .toList();
    } else {
      paths = [
        RoutePath(
          distanceMeters: (data['distance_meters'] as num?)?.toDouble() ?? 0.0,
          durationSeconds:
              (data['duration_seconds'] as num?)?.toDouble() ?? 0.0,
          steps: (data['steps'] as List<dynamic>? ?? [])
              .map((e) => RouteStep.fromJson(e))
              .toList(),
          municipalityChanges: const [],
        ),
      ];
    }

    await AppLogger.log(
      'route_result: provider=ors fallback=${profile != RouteProfile.wheelchair} profile=${profile.apiValue} paths=${paths.length}',
    );
    return RouteResult(
      from: from,
      to: to,
      paths: paths,
      profile: profile,
      preference: preference,
    );
  }

  Future<RouteResult> _primaryRoute({
    required GeocodeCandidate from,
    required GeocodeCandidate to,
    required RouteProfile profile,
    required RoutePreference preference,
    required bool includeMunicipalities,
    required String language,
    required String countryCode,
    String? departureTime,
    String? departureTimeZone,
  }) async {
    final response = await _client
        .post(
          Uri.parse('$_baseUrl/percorsi.php'),
          headers: {..._headers, 'Content-Type': 'application/json'},
          body: jsonEncode({
            'da': '${from.latitude},${from.longitude}',
            'a': '${to.latitude},${to.longitude}',
            'mezzo': profile == RouteProfile.driving
                ? 'auto'
                : profile == RouteProfile.walking
                ? 'piedi'
                : profile == RouteProfile.cycling
                ? 'bici'
                : 'pullman',
            'partenza': profile == RouteProfile.transit ? (departureTime ?? 'adesso') : 'adesso',
            if (profile == RouteProfile.transit && departureTime != null && departureTimeZone != null) 'fuso': departureTimeZone,
            'preferenza': profile == RouteProfile.transit
                ? 'fastest'
                : preference.apiValue,
            'evita': '',
            'includi_comuni': includeMunicipalities,
            'paese': countryCode.toLowerCase(),
            'lingua': language,
          }),
        )
        .timeout(const Duration(seconds: 60));
    if (response.statusCode != 200) {
      throw Exception(_networkRouteError(language, response.statusCode));
    }
    final data = jsonDecode(response.body) as Map<String, dynamic>;
    if (data['ok'] != true ||
        data['data']?['preferenza'] !=
            (profile == RouteProfile.transit
                ? 'fastest'
                : preference.apiValue) ||
        data['data']?['evita'] != '' ||
        (includeMunicipalities && data['data']?['includi_comuni'] != true)) {
      throw Exception(_routeCalculationServerError(language));
    }
    final routes = data['data']?['percorsi'] as List<dynamic>? ?? [];
    if (routes.isEmpty) throw Exception(_routeCalculationServerError(language));
    final paths = routes.map((route) {
      final instructions = (route['istruzioni'] as List).cast<String>();
      if (instructions.isEmpty || instructions.any((s) => s.trim().isEmpty)) {
        throw Exception(_routeCalculationServerError(language));
      }
      return RoutePath(
        distanceMeters: (route['distanza_metri'] as num).toDouble(),
        durationSeconds: (route['durata_secondi'] as num).toDouble(),
        distanceText: route['distanza'] as String,
        durationText: route['durata'] as String,
        notices: (route['avvisi'] as List<dynamic>? ?? []).cast<String>(),
        transitDetails: (route['mezzi'] as List<dynamic>? ?? []).cast<String>(),
        steps: instructions
            .map(
              (s) => RouteStep(
                instruction: s,
                distanceMeters: 0,
                durationSeconds: 0,
              ),
            )
            .toList(),
        municipalityChanges: const [],
      );
    }).toList();
    return RouteResult(
      from: from,
      to: to,
      paths: paths,
      profile: profile,
      preference: preference,
    );
  }

  Future<RouteResult> routeFromAddresses({
    required String fromAddress,
    required String toAddress,
    required RouteProfile profile,
    required RoutePreference preference,
    required bool includeMunicipalities,
    required String language,
    required String countryCode,
  }) async {
    final fromCandidates = await geocode(
      query: fromAddress,
      language: language,
      countryCode: countryCode,
    );
    if (fromCandidates.isEmpty) {
      throw Exception(_addressNotFound(language, true));
    }

    final toCandidates = await geocode(
      query: toAddress,
      language: language,
      countryCode: countryCode,
    );
    if (toCandidates.isEmpty) {
      throw Exception(_addressNotFound(language, false));
    }

    return calculateRoute(
      from: fromCandidates.first,
      to: toCandidates.first,
      profile: profile,
      preference: preference,
      includeMunicipalities: includeMunicipalities,
      language: language,
      countryCode: countryCode,
    );
  }
}
