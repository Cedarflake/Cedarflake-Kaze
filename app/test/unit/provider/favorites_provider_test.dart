import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:localsend_app/model/persistence/favorite_device.dart';
import 'package:localsend_app/provider/favorites_provider.dart';
import 'package:localsend_app/provider/persistence_provider.dart';
import 'package:mockito/mockito.dart';
import 'package:refena_flutter/refena_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../mocks.mocks.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late MockPersistenceService persistenceService;

  setUp(() {
    persistenceService = MockPersistenceService();
  });

  test('keeps local nicknames after unfavoriting and follows the system name until edited', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.linux;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
    final old = _createDevice('one', alias: 'Study').copyWith(customAlias: true);
    SharedPreferences.setMockInitialValues({
      'ls_security_context': '{}',
      'ls_locale': 'en',
      'ls_alias': 'Kaze Linux · B8C0',
      'ls_favorites': [jsonEncode(old.toJson()), jsonEncode(_createDevice('two', fingerprint: 'two').toJson())],
    });
    Future<PersistenceService> load() => PersistenceService.initialize(supportsDynamicColors: false);
    final service = await load();
    expect(service.getAlias(), Platform.localHostname);
    expect(service.getDeviceNicknames(), {'123': 'Study'});
    await service.setFavorites([]);
    await service.setAlias('Kaze Linux · 1234');
    final restored = await load();
    expect(restored.getAlias(), 'Kaze Linux · 1234');
    expect(restored.getFavorites(), isEmpty);
    expect(restored.getDeviceNicknames(), {'123': 'Study'});
    await restored.setDeviceNicknames({});
    expect((await load()).getDeviceNicknames(), isEmpty);
  });

  test('Should add a favorite device', () async {
    final service = ReduxNotifier.test(
      redux: FavoritesService(persistenceService),
    );

    expect(service.state, []);

    final device = _createDevice('1');

    await service.dispatchAsync(AddFavoriteAction(device));

    expect(service.state, [device]);
    verify(persistenceService.setFavorites([device]));
  });

  test('legacy addresses for one identity lose automatic acceptance together without changing other devices', () async {
    final first = _createDevice('1');
    final duplicate = _createDevice('2').copyWith(ip: '1.2.3.5');
    final other = _createDevice('3', fingerprint: 'different');
    when(persistenceService.getFavorites()).thenReturn([first, duplicate, other]);
    final service = ReduxNotifier.test(redux: FavoritesService(persistenceService));
    expect(service.state, [first, other]);
    await service.dispatchAsync(AddFavoriteAction(duplicate));
    await service.dispatchAsync(RemoveFavoriteAction(deviceFingerprint: first.fingerprint, deviceId: duplicate.id));
    expect(service.state, [first, other]);
    verifyNever(persistenceService.setFavorites(any));
    await service.dispatchAsync(RemoveFavoriteAction(deviceFingerprint: first.fingerprint, deviceId: first.id));
    expect(service.state, [other]);
    verify(persistenceService.setFavorites([other])).called(1);
  });

  test('a delayed unfavorite cannot be overwritten by a discovery update queued against the old id', () async {
    final original = _createDevice('1');
    final service = ReduxNotifier.test(redux: FavoritesService(persistenceService), initialState: [original]);
    final gate = Completer<void>();
    when(persistenceService.setFavorites(any)).thenAnswer((_) => gate.future);
    final remove = service.dispatchAsync(RemoveFavoriteAction(deviceFingerprint: original.fingerprint));
    final refresh = service.dispatchAsync(UpdateFavoriteAction(original.copyWith(ip: '10.0.1.3')));
    gate.complete();
    await Future.wait([remove, refresh]);
    expect(service.state, isEmpty);
    verify(persistenceService.setFavorites([])).called(1);
  });

  test('a queued address edit preserves the discovered name and rejects later edits to an outdated address', () async {
    final original = _createDevice('1', alias: 'Old');
    final service = ReduxNotifier.test(redux: FavoritesService(persistenceService), initialState: [original]);
    final refresh = service.dispatchAsync(RefreshFavoriteNames({(id: original.id, fingerprint: original.fingerprint): 'New'}));
    final edit = service.dispatchAsync(UpdateFavoriteAction.address(original, ip: '192.0.2.8', port: 54969));
    await Future.wait([refresh, edit]);
    final updated = original.copyWith(alias: 'New', ip: '192.0.2.8', port: 54969);
    expect(service.state, [updated]);
    await expectLater(service.dispatchAsync(UpdateFavoriteAction.address(original, ip: '192.0.2.9', port: 53318)), throwsStateError);
    expect(service.state, [updated]);
  });

  test('Should update a favorite device', () async {
    final initialDevice = _createDevice('1', alias: 'A');
    final service = ReduxNotifier.test(
      redux: FavoritesService(persistenceService),
      initialState: [initialDevice],
    );

    // Sanity check
    expect(service.state, [initialDevice]);
    expect(service.state.first.alias, 'A');

    final updatedDevice = _createDevice('1', alias: 'B');
    await service.dispatchAsync(UpdateFavoriteAction(updatedDevice));

    expect(service.state, [updatedDevice]);
    expect(service.state.first.alias, 'B');
    verify(persistenceService.setFavorites([updatedDevice]));
  });

  test('Should not update a favorite device if unknown id', () async {
    final initialDevice = _createDevice('1', alias: 'A');
    final service = ReduxNotifier.test(
      redux: FavoritesService(persistenceService),
      initialState: [initialDevice],
    );

    // Sanity check
    expect(service.state, [initialDevice]);
    expect(service.state.first.alias, 'A');

    final updatedDevice = _createDevice('2', alias: 'B');
    await service.dispatchAsync(UpdateFavoriteAction(updatedDevice));

    expect(service.state, [initialDevice]);
    expect(service.state.first.alias, 'A');
    verifyNever(persistenceService.setFavorites(any));
  });

  test('Should delete favorite device', () async {
    final initialDevice = _createDevice('1', fingerprint: '111');
    final service = ReduxNotifier.test(
      redux: FavoritesService(persistenceService),
      initialState: [initialDevice],
    );

    // Sanity check
    expect(service.state, [initialDevice]);

    await service.dispatchAsync(RemoveFavoriteAction(deviceFingerprint: '111'));

    expect(service.state, []);
    verify(persistenceService.setFavorites([]));
  });

  test('Should not delete favorite device if unknown fingerprint', () async {
    final initialDevice = _createDevice('1', fingerprint: '111');
    final service = ReduxNotifier.test(
      redux: FavoritesService(persistenceService),
      initialState: [initialDevice],
    );

    // Sanity check
    expect(service.state, [initialDevice]);

    await service.dispatchAsync(RemoveFavoriteAction(deviceFingerprint: '222'));

    expect(service.state, [initialDevice]);
    verifyNever(persistenceService.setFavorites(any));
  });
}

FavoriteDevice _createDevice(
  String id, {
  String fingerprint = '123',
  String alias = 'A',
}) {
  return FavoriteDevice(
    id: id,
    fingerprint: fingerprint,
    ip: '1.2.3.4',
    port: 123,
    alias: alias,
  );
}
