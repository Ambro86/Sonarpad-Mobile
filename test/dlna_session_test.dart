import 'dart:convert';
import 'dart:async';
import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:xml/xml.dart';
import 'package:sonarpad_mobile_starter/services/dlna_session.dart';

void main() {
  test(
    'renderer discovery resolves relative services and excludes unrelated hosts',
    () {
      final xml =
          '<root><device><deviceType>urn:schemas-upnp-org:device:MediaRenderer:1</deviceType><friendlyName>Cassa</friendlyName><UDN>uuid:123</UDN><serviceList><service><serviceType>urn:schemas-upnp-org:service:AVTransport:1</serviceType><controlURL>control</controlURL></service></serviceList></device></root>';
      final url = Uri.parse('http://127.0.0.1:8000/upnp/desc');
      final device = DlnaDevice.parse(url, xml)!;
      expect(device.name, 'Cassa');
      expect(device.transport.url, url.resolve('control'));
      expect(device.rendering, isNull);
      expect(
        DlnaDevice.parse(
          url,
          xml.replaceFirst('>control<', '>http://example.org/control<'),
        ),
        isNull,
      );
    },
  );
  test(
    'SSDP finds a renderer through a real UDP response and HTTP description',
    () async {
      final address = InternetAddress.loopbackIPv4;
      final http = await HttpServer.bind(address, 0);
      addTearDown(() => http.close(force: true));
      http.listen((request) async {
        request.response.write(
          '<root><device><deviceType>urn:schemas-upnp-org:device:MediaRenderer:1</deviceType><friendlyName>Living room</friendlyName><serviceList><service><serviceType>urn:schemas-upnp-org:service:AVTransport:1</serviceType><controlURL>/transport</controlURL></service></serviceList></device></root>',
        );
        await request.response.close();
      });
      final ssdp = await RawDatagramSocket.bind(address, 0);
      addTearDown(ssdp.close);
      ssdp.listen((event) {
        if (event != RawSocketEvent.read) return;
        final packet = ssdp.receive()!;
        expect(ascii.decode(packet.data), contains('M-SEARCH * HTTP/1.1'));
        ssdp.send(
          ascii.encode(
            'HTTP/1.1 200 OK\r\nLOCATION: http://127.0.0.1:${http.port}/device.xml\r\n\r\n',
          ),
          packet.address,
          packet.port,
        );
      });
      final discovery = DlnaDiscovery();
      addTearDown(discovery.close);
      final found = Completer<DlnaDevice>();
      await discovery.start(
        found.complete,
        destination: address,
        port: ssdp.port,
      );
      expect(
        (await found.future.timeout(const Duration(seconds: 5))).name,
        'Living room',
      );
    },
  );
  test(
    'renderer receives a playable file, seek, volume, pause and stop; format fault propagates',
    () async {
      final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
      addTearDown(() => server.close(force: true));
      final dir = await Directory.systemTemp.createTemp();
      addTearDown(() => dir.delete(recursive: true));
      final file = await File('${dir.path}/cast.mp3').writeAsBytes([1, 2, 3]);
      final url = Uri.parse('http://127.0.0.1:${server.port}/control');
      final session = DlnaSession();
      await session.connect(
        DlnaDevice(
          'test',
          'test',
          DlnaService('urn:schemas-upnp-org:service:AVTransport:1', url),
          DlnaService('urn:schemas-upnp-org:service:RenderingControl:1', url),
        ),
      );
      addTearDown(session.close);
      var state = 'STOPPED', reject = false;
      final actions = <String>[];
      server.listen((r) async {
        final doc = XmlDocument.parse(await utf8.decoder.bind(r).join());
        final action =
            doc.rootElement.childElements.single.childElements.single;
        final name = action.name.local;
        actions.add(name);
        var fields = '';
        switch (name) {
          case 'SetAVTransportURI':
            if (reject) {
              r.response.statusCode = 500;
              r.response.write('<Fault><errorCode>714</errorCode></Fault>');
              await r.response.close();
              return;
            }
            final uri = Uri.parse(action.getElement('CurrentURI')!.innerText);
            final client = HttpClient();
            try {
              final req = await client.getUrl(uri);
              final res = await req.close();
              expect(await res.expand((e) => e).toList(), [1, 2, 3]);
              expect(
                action.getElement('CurrentURIMetaData')!.innerText,
                contains('Libro &amp; musica'),
              );
            } finally {
              client.close(force: true);
            }
          case 'GetPositionInfo':
            fields =
                '<RelTime>00:00:12</RelTime><TrackDuration>00:10:00</TrackDuration>';
          case 'GetTransportInfo':
            fields = '<CurrentTransportState>$state</CurrentTransportState>';
          case 'Play':
            state = 'PLAYING';
          case 'Pause':
            state = 'PAUSED_PLAYBACK';
          case 'Seek':
            expect(action.getElement('Target')!.innerText, '00:00:12');
          case 'SetVolume':
            expect(action.getElement('DesiredVolume')!.innerText, '40');
        }
        r.response.write(
          '<Envelope><Body><${name}Response>$fields</${name}Response></Body></Envelope>',
        );
        await r.response.close();
      });
      await session.load(
        url: file.uri.toString(),
        mime: 'audio/mpeg',
        title: 'Libro & musica',
        position: const Duration(seconds: 12),
      );
      expect(session.status.playing, isTrue);
      expect(session.status.position.inSeconds, 12);
      await session.command('PAUSE');
      await session.setVolume(.4);
      expect(session.status.state, 'PAUSED');
      expect(session.status.volume, .4);
      reject = true;
      await expectLater(
        session.load(
          url: 'https://example.org/test',
          mime: 'video/mp4',
          title: 'test',
          position: Duration.zero,
        ),
        throwsA(isA<DlnaFormatException>()),
      );
      await session.close();
      expect(
        actions,
        containsAllInOrder([
          'SetAVTransportURI',
          'Play',
          'Seek',
          'Pause',
          'SetVolume',
          'Stop',
        ]),
      );
    },
  );
}
