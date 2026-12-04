import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:xml/xml.dart';
import 'chromecast_local_file.dart';
import 'chromecast_session.dart';

String? _field(XmlElement element, String name) => element.childElements
    .where((e) => e.name.local == name)
    .firstOrNull
    ?.innerText
    .trim();

class DlnaService {
  const DlnaService(this.type, this.url);
  final String type;
  final Uri url;
}

class DlnaDevice extends ChromecastDevice {
  DlnaDevice(String id, String name, this.transport, this.rendering)
    : super('dlna:$id', name, transport.url.host, transport.url.port);
  final DlnaService transport;
  final DlnaService? rendering;

  static DlnaDevice? parse(Uri location, String xml) {
    final doc = XmlDocument.parse(xml);
    final base = location.resolve(_field(doc.rootElement, 'URLBase') ?? '');
    for (final dev in doc.descendants.whereType<XmlElement>().where(
      (e) => e.name.local == 'device',
    )) {
      if (_field(
            dev,
            'deviceType',
          )?.startsWith('urn:schemas-upnp-org:device:MediaRenderer:') !=
          true) {
        continue;
      }
      final list = dev.childElements
          .where((e) => e.name.local == 'serviceList')
          .firstOrNull;
      DlnaService? transport, rendering;
      for (final service in list?.childElements ?? <XmlElement>[]) {
        final type = _field(service, 'serviceType') ?? '';
        final path = _field(service, 'controlURL');
        if (path == null || path.isEmpty) continue;
        final url = base.resolve(path);
        if (!{'https', 'http'}.contains(url.scheme) ||
            url.host != location.host ||
            url.userInfo.isNotEmpty) {
          continue;
        }
        if (type.startsWith('urn:schemas-upnp-org:service:AVTransport:')) {
          transport = DlnaService(type, url);
        }
        if (type.startsWith('urn:schemas-upnp-org:service:RenderingControl:')) {
          rendering = DlnaService(type, url);
        }
      }
      if (transport != null) {
        return DlnaDevice(
          _field(dev, 'UDN') ?? location.toString(),
          _field(dev, 'friendlyName') ?? location.host,
          transport,
          rendering,
        );
      }
    }
    return null;
  }
}

Future<String> _body(HttpClientResponse response) async {
  final bytes = <int>[];
  await for (final chunk in response) {
    if (chunk.length + bytes.length > 512 * 1024) {
      throw const FormatException('Oversized UPnP response');
    }
    bytes.addAll(chunk);
  }
  return utf8.decode(bytes, allowMalformed: true);
}

class DlnaDiscovery {
  final _client = HttpClient()..connectionTimeout = const Duration(seconds: 4);
  RawDatagramSocket? _socket;
  Timer? _retry;
  bool _closed = false;
  final _seen = <Uri>{};

  Future<void> start(
    void Function(DlnaDevice) found, {
    InternetAddress? destination,
    int port = 1900,
  }) async {
    final s = await RawDatagramSocket.bind(InternetAddress.anyIPv4, 0);
    if (_closed) {
      s.close();
      return;
    }
    _socket = s;
    s.listen((event) {
      if (event != RawSocketEvent.read) return;
      final packet = s.receive();
      if (packet == null) return;
      final msg = latin1.decode(packet.data);
      final match = RegExp(
        r'^location:[ \t]*([^\r\n]+)',
        multiLine: true,
        caseSensitive: false,
      ).firstMatch(msg);
      final url = Uri.tryParse(match?.group(1)?.trim() ?? '');
      if (url == null ||
          !{'http', 'https'}.contains(url.scheme) ||
          url.userInfo.isNotEmpty ||
          url.host != packet.address.address ||
          !_seen.add(url)) {
        return;
      }
      unawaited(_describe(url, found));
    }, onError: (Object _) {});
    final bytes = ascii.encode(
      'M-SEARCH * HTTP/1.1\r\nHOST: 239.255.255.250:1900\r\nMAN: "ssdp:discover"\r\nMX: 2\r\nST: urn:schemas-upnp-org:device:MediaRenderer:1\r\n\r\n',
    );
    final group = destination ?? InternetAddress('239.255.255.250');
    s.send(bytes, group, port);
    _retry = Timer(const Duration(seconds: 3), () {
      try {
        s.send(bytes, group, port);
      } on SocketException {
        /* Network changed. */
      }
    });
  }

  Future<void> _describe(Uri url, void Function(DlnaDevice) found) async {
    try {
      final req = await _client.getUrl(url);
      req.followRedirects = false;
      final response = await req.close().timeout(const Duration(seconds: 5));
      final payload = await _body(response).timeout(const Duration(seconds: 5));
      if (response.statusCode != 200) return;
      final device = DlnaDevice.parse(url, payload);
      if (!_closed && device != null) found(device);
    } catch (_) {
      _seen.remove(url);
    }
  }

  void close() {
    _closed = true;
    _retry?.cancel();
    _socket?.close();
    _client.close(force: true);
  }
}

class DlnaFormatException implements Exception {}

class DlnaSession implements RemoteMediaSession {
  late DlnaDevice device;
  final _client = HttpClient()..connectionTimeout = const Duration(seconds: 4);
  final _events = StreamController<ChromecastStatus>.broadcast();
  @override
  Stream<ChromecastStatus> get updates => _events.stream;
  @override
  ChromecastStatus status = const ChromecastStatus();
  ChromecastLocalFile? _local;
  Timer? _timer;
  bool _closed = false, _playingMedia = false, _polling = false;
  int _generation = 0, _misses = 0;
  @override
  Future<void> connect(ChromecastDevice target) async {
    device = target as DlnaDevice;
  }

  Future<XmlElement> _action(
    DlnaService service,
    String name, [
    Map<String, String> args = const {},
  ]) async {
    final b = XmlBuilder();
    b.element(
      's:Envelope',
      attributes: {
        'xmlns:s': 'http://schemas.xmlsoap.org/soap/envelope/',
        's:encodingStyle': 'http://schemas.xmlsoap.org/soap/encoding/',
      },
      nest: () {
        b.element(
          's:Body',
          nest: () {
            b.element(
              'u:$name',
              attributes: {'xmlns:u': service.type},
              nest: () {
                b.element('InstanceID', nest: '0');
                args.forEach((k, v) => b.element(k, nest: v));
              },
            );
          },
        );
      },
    );
    final req = await _client.postUrl(service.url);
    req.followRedirects = false;
    req.headers.set('Content-Type', 'text/xml; charset="utf-8"');
    req.headers.set('SOAPAction', '"${service.type}#$name"');
    req.add(utf8.encode(b.buildDocument().toXmlString()));
    final response = await req.close().timeout(const Duration(seconds: 5));
    final xml = XmlDocument.parse(
      await _body(response).timeout(const Duration(seconds: 5)),
    );
    final elements = xml.descendants.whereType<XmlElement>();
    final fault = elements
        .where((e) => e.name.local == 'errorCode')
        .firstOrNull
        ?.innerText;
    if (fault == '714' || fault == '704') throw DlnaFormatException();
    if (response.statusCode != 200 || fault != null) {
      throw StateError('DLNA $name HTTP ${response.statusCode} code=$fault');
    }
    return elements.firstWhere((e) => e.name.local == '${name}Response');
  }

  static Duration _time(String? input) {
    final fields = input?.split(':');
    if (fields == null || fields.length != 3) return Duration.zero;
    return Duration(
      hours: int.tryParse(fields[0]) ?? 0,
      minutes: int.tryParse(fields[1]) ?? 0,
      milliseconds: ((double.tryParse(fields[2]) ?? 0) * 1000).round(),
    );
  }

  @override
  Future<void> load({
    required String url,
    required String mime,
    required String title,
    required Duration position,
    bool live = false,
    bool autoplay = true,
  }) async {
    _timer?.cancel();
    final generation = ++_generation;
    await _local?.close();
    _local = null;
    var source = Uri.parse(url);
    if (source.isScheme('file')) {
      final route = await Socket.connect(
        device.host,
        device.port,
        timeout: const Duration(seconds: 4),
      );
      final address = route.address;
      route.destroy();
      final local = await ChromecastLocalFile.open(
        File.fromUri(source),
        mime,
        address,
      );
      if (_closed) {
        await local.close();
        throw StateError('Closed');
      }
      _local = local;
      source = local.url;
    }
    final b = XmlBuilder();
    b.element(
      'DIDL-Lite',
      attributes: {
        'xmlns': 'urn:schemas-upnp-org:metadata-1-0/DIDL-Lite/',
        'xmlns:dc': 'http://purl.org/dc/elements/1.1/',
        'xmlns:upnp': 'urn:schemas-upnp-org:metadata-1-0/upnp/',
      },
      nest: () {
        b.element(
          'item',
          attributes: {'id': '0', 'parentID': '-1', 'restricted': '1'},
          nest: () {
            b.element('dc:title', nest: title);
            b.element(
              'upnp:class',
              nest: mime.startsWith('audio/')
                  ? 'object.item.audioItem'
                  : 'object.item.videoItem',
            );
            b.element(
              'res',
              attributes: {'protocolInfo': 'http-get:*:$mime:*'},
              nest: source.toString(),
            );
          },
        );
      },
    );
    await _action(device.transport, 'SetAVTransportURI', {
      'CurrentURI': source.toString(),
      'CurrentURIMetaData': b.buildDocument().toXmlString(),
    });
    _playingMedia = true;
    if (_closed) throw StateError('Closed');
    await command('PLAY');
    if (!live && position.inSeconds > 0) {
      try {
        await seek(position);
      } catch (_) {}
    }
    for (var attempt = 0; attempt < 8; attempt++) {
      if (_closed) throw StateError('Closed');
      final state = await _action(device.transport, 'GetTransportInfo');
      if (_field(state, 'CurrentTransportState') == 'PLAYING') break;
      if (attempt == 7) throw StateError('DLNA playback unconfirmed');
      await Future<void>.delayed(const Duration(milliseconds: 500));
    }
    final rendering = device.rendering;
    if (rendering != null) {
      try {
        final response = await _action(rendering, 'GetVolume', {
          'Channel': 'Master',
        });
        final current = int.tryParse(_field(response, 'CurrentVolume') ?? '');
        if (current != null) _volume = (current / 100).clamp(0, 1);
      } catch (_) {}
    }
    if (!autoplay) await command('PAUSE');
    status = ChromecastStatus(
      state: autoplay ? 'PLAYING' : 'PAUSED',
      sessionId: generation,
    );
    await refresh();
    if (!_closed) {
      _timer = Timer.periodic(
        const Duration(seconds: 2),
        (_) => unawaited(refresh()),
      );
    }
  }

  @override
  Future<void> refresh() async {
    if (_closed || _polling) return;
    final generation = _generation;
    _polling = true;
    try {
      final result = await _action(device.transport, 'GetTransportInfo');
      final state = _field(result, 'CurrentTransportState');
      var pos = status.position, duration = status.duration;
      try {
        final info = await _action(device.transport, 'GetPositionInfo');
        pos = _time(_field(info, 'RelTime'));
        duration = _time(_field(info, 'TrackDuration'));
      } catch (_) {}
      if (_closed || generation != _generation) return;
      final lastDuration = duration > Duration.zero
          ? duration
          : status.duration;
      final lastPosition = pos > Duration.zero ? pos : status.position;
      final ended =
          state == 'STOPPED' &&
          lastDuration > Duration.zero &&
          (lastDuration - lastPosition).abs() <= const Duration(seconds: 4);
      status = ChromecastStatus(
        state: state == 'PLAYING'
            ? 'PLAYING'
            : state == 'PAUSED_PLAYBACK'
            ? 'PAUSED'
            : state == 'TRANSITIONING'
            ? 'BUFFERING'
            : 'IDLE',
        idleReason: ended ? 'FINISHED' : null,
        position: pos,
        duration: duration,
        volume: _volume,
        sessionId: generation,
      );
      _misses = 0;
      _events.add(status);
    } catch (_) {
      if (!_closed && generation == _generation && ++_misses >= 3) {
        status = ChromecastStatus(
          disconnected: true,
          position: status.position,
        );
        _events.add(status);
        _timer?.cancel();
      }
    } finally {
      _polling = false;
    }
  }

  @override
  Future<void> command(
    String type, [
    Map<String, dynamic> extra = const {},
  ]) async {
    await _action(
      device.transport,
      {'PLAY': 'Play', 'PAUSE': 'Pause', 'STOP': 'Stop'}[type]!,
      type == 'PLAY' ? {'Speed': '1'} : {},
    );
  }

  @override
  Future<void> seek(Duration target) async {
    String pad(int n) => n.toString().padLeft(2, '0');
    await _action(device.transport, 'Seek', {
      'Unit': 'REL_TIME',
      'Target':
          '${pad(target.inHours)}:${pad(target.inMinutes % 60)}:${pad(target.inSeconds % 60)}',
    });
  }

  double _volume = 1;
  @override
  Future<void> setVolume(double volume) async {
    await _action(device.rendering!, 'SetVolume', {
      'Channel': 'Master',
      'DesiredVolume': (volume * 100).round().toString(),
    });
    _volume = volume;
    await refresh();
  }

  @override
  Future<void> setPlaybackRate(double rate) =>
      throw UnsupportedError('DLNA playback rate');
  @override
  Future<void> close({bool stop = true}) async {
    if (_closed) return;
    _closed = true;
    _timer?.cancel();
    try {
      if (stop && _playingMedia) await command('STOP');
    } catch (_) {}
    _client.close(force: true);
    await _local?.close();
    await _events.close();
  }
}
