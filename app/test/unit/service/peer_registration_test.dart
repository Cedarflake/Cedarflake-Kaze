import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:localsend_app/model/persistence/favorite_device.dart';
import 'package:localsend_app/model/state/settings_state.dart';
import 'package:localsend_app/model/transfer_issue.dart';
import 'package:localsend_app/model/transport/peer_transport.dart';
import 'package:localsend_app/provider/device_info_provider.dart';
import 'package:localsend_app/provider/http_provider.dart';
import 'package:localsend_app/provider/peer_registration_provider.dart';
import 'package:localsend_app/provider/settings_provider.dart';
import 'package:localsend_app/service/transport/native_peer_transport.dart';
import 'package:localsend_isolates/model/device.dart';
import 'package:localsend_isolates/rust/api/http.dart';
import 'package:localsend_isolates/rust/api/model.dart' as rust;
import 'package:refena_flutter/refena_flutter.dart';

import '../../mocks.mocks.dart';

class _Settings extends Fake implements SettingsState {
  @override
  final bool https;
  _Settings(this.https);
}

class _SettingsService extends SettingsService {
  _SettingsService(super.persistence, this.https);
  final bool https;
  @override
  SettingsState init() => _Settings(https);
}

class _RegistrationClient extends Fake implements RsHttpClient {
  final pending = <String, Completer<ResultWithPublicKeyRegisterResponseDto>>{};
  final calls = <({String ip, int port, rust.ProtocolType protocol, rust.RegisterDto payload})>[];

  @override
  Future<ResultWithPublicKeyRegisterResponseDto> register({
    required rust.ProtocolType protocol,
    required String ip,
    required int port,
    required rust.RegisterDto payload,
  }) {
    calls.add((ip: ip, port: port, protocol: protocol, payload: payload));
    return pending.putIfAbsent(ip, Completer.new).future;
  }
}

class _Clients extends Fake implements HttpClientCollection {
  @override
  final _RegistrationClient discovery = _RegistrationClient();
  final pinned = _RegistrationClient();
  final fingerprints = <String>[];

  @override
  RsHttpClient pinnedTo(String fingerprint) {
    fingerprints.add(fingerprint);
    return pinned;
  }
}

const _favorite = FavoriteDevice(id: 'a', fingerprint: 'known', ip: '192.0.2.1', port: 53317, alias: 'saved');

ResultWithPublicKeyRegisterResponseDto response({String? certificate, String claim = 'claimed'}) => ResultWithPublicKeyRegisterResponseDto(
  certFingerprint: certificate,
  body: rust.RegisterResponseDto(alias: 'actual alias', version: '2.1', token: claim, hasWebInterface: false),
);

RefenaContainer _container(_Clients clients, {required bool https}) => RefenaContainer(
  overrides: [
    settingsProvider.overrideWithNotifier((_) => _SettingsService(MockPersistenceService(), https)),
    httpProvider.overrideWithBuilder((_) => NativePeerTransport(clients)),
    deviceFullInfoProvider.overrideWithBuilder((_) => Device.empty.copyWith(fingerprint: 'self', alias: 'origin')),
  ],
);

void main() {
  test('an unsuccessful candidate does not prevent a later successful discovery response', () async {
    final clients = _Clients();
    final ref = _container(clients, https: true);
    addTearDown(ref.disposeContainer);
    final result = ref.read(peerRegistrationProvider).findCandidates(['192.0.2.1', '192.0.2.2'], 53317);
    expect(clients.discovery.calls.map((call) => call.ip), ['192.0.2.1', '192.0.2.2']);
    clients.discovery.pending['192.0.2.1']!.completeError(StateError('offline'));
    clients.discovery.pending['192.0.2.2']!.complete(response(certificate: 'actual-cert'));
    final found = (await result).device!;
    expect(found.fingerprint, 'actual-cert');
    expect(found.alias, 'actual alias');
    expect(found.ip, '192.0.2.2');
    expect(found.https, true);
    expect(clients.fingerprints, isEmpty);
  });

  test('a forwarded address resolving to this certificate cannot win discovery or become a favorite', () async {
    final clients = _Clients();
    final ref = _container(clients, https: true);
    addTearDown(ref.disposeContainer);
    final service = ref.read(peerRegistrationProvider);
    const local = '192.0.2.1';
    const other = '192.0.2.2';
    final first = service.findCandidates([local, other], 53317);
    clients.discovery.pending.remove(local)!.complete(response(certificate: 'self'));
    clients.discovery.pending[other]!.complete(response(certificate: 'other', claim: 'self'));
    expect((await first).device?.fingerprint, 'other');

    final loop = service.findCandidates([local], 53317);
    clients.discovery.pending.remove(local)!.complete(response(certificate: 'self'));
    expect(await loop, (device: null, error: TransferIssue.localAddress));

    final favorite = service.identifyForFavorite(ip: local, port: 53317);
    final check = expectLater(favorite, throwsA(isA<LocalPeerException>()));
    clients.discovery.pending.remove(local)!.complete(response(certificate: 'self'));
    await check;
  });

  test('known favorites use a pinned client and the certificate identity rather than a body claim', () async {
    final clients = _Clients();
    final ref = _container(clients, https: true);
    addTearDown(ref.disposeContainer);
    final result = ref.read(peerRegistrationProvider).connectFavorite(_favorite);
    expect(clients.fingerprints, ['known']);
    expect(clients.discovery.calls, isEmpty);
    expect(clients.pinned.calls.single.protocol, rust.ProtocolType.https);
    clients.pinned.pending[_favorite.ip]!.complete(response(certificate: 'known', claim: 'spoofed'));
    expect((await result).fingerprint, 'known');
  });

  test('a known proposed favorite cannot be replaced by a different plaintext identity', () async {
    final clients = _Clients();
    final ref = _container(clients, https: false);
    addTearDown(ref.disposeContainer);
    final result = ref.read(peerRegistrationProvider).identifyForFavorite(ip: _favorite.ip, port: _favorite.port, expectedFingerprint: 'known');
    final check = expectLater(result, throwsA(isA<StateError>()));
    expect(clients.fingerprints, ['known']);
    expect(clients.pinned.calls.single.protocol, rust.ProtocolType.http);
    clients.pinned.pending[_favorite.ip]!.complete(response(claim: 'somebody-else'));
    await check;
  });

  test('a manually typed favorite uses discovery and reports the identified device', () async {
    final clients = _Clients();
    final ref = _container(clients, https: true);
    addTearDown(ref.disposeContainer);
    final result = ref.read(peerRegistrationProvider).identifyForFavorite(ip: _favorite.ip, port: _favorite.port);
    clients.discovery.pending[_favorite.ip]!.complete(response(certificate: 'first-use'));
    final device = await result;
    expect(device.fingerprint, 'first-use');
    expect(device.alias, 'actual alias');
    expect(clients.fingerprints, isEmpty);
  });
}
