import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/model/persistence/favorite_device.dart';
import 'package:localsend_app/model/state/settings_state.dart';
import 'package:localsend_app/provider/device_info_provider.dart';
import 'package:localsend_app/provider/favorites_provider.dart';
import 'package:localsend_app/provider/http_provider.dart';
import 'package:localsend_app/provider/last_devices.provider.dart';
import 'package:localsend_app/provider/local_ip_provider.dart';
import 'package:localsend_app/provider/persistence_provider.dart';
import 'package:localsend_app/provider/settings_provider.dart';
import 'package:localsend_app/service/transport/native_peer_transport.dart';
import 'package:localsend_app/widget/dialogs/address_input_dialog.dart';
import 'package:localsend_app/widget/dialogs/favorite_delete_dialog.dart';
import 'package:localsend_app/widget/dialogs/favorite_edit_dialog.dart';
import 'package:localsend_app/widget/dialogs/transfer_steps.dart';
import 'package:localsend_isolates/model/device.dart';
import 'package:localsend_isolates/rust/api/http.dart';
import 'package:localsend_isolates/rust/api/model.dart' as rust;
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mockito/mockito.dart';
import 'package:refena_flutter/refena_flutter.dart';

import '../mocks.mocks.dart';

class _Settings extends Fake implements SettingsState {
  @override
  bool get https => false;

  @override
  int get port => 53317;
}

class _TestSettingsService extends SettingsService {
  _TestSettingsService(super.persistence, this.testState);

  final SettingsState testState;

  @override
  SettingsState init() => testState;
}

/// Answers every register request with [certFingerprint] as the presented certificate and [claimedFingerprint] in the body.
class _AnsweringClient extends Mock implements RsHttpClient {
  _AnsweringClient({required this.certFingerprint, required this.claimedFingerprint, this.gate});

  final Future<void>? gate;
  final String? certFingerprint;
  final String claimedFingerprint;

  @override
  Future<ResultWithPublicKeyRegisterResponseDto> register({
    required rust.ProtocolType protocol,
    required String ip,
    required int port,
    required rust.RegisterDto payload,
  }) async {
    await gate;
    return ResultWithPublicKeyRegisterResponseDto(
      certFingerprint: certFingerprint,
      body: rust.RegisterResponseDto(alias: 'Answering device', version: '2.1', token: claimedFingerprint, hasWebInterface: false),
    );
  }
}

class _LocalIps extends LocalIpService {
  _LocalIps(super.settings);

  @override
  get initialAction => null;
}

/// Hands out the same client pinned and unpinned and records the pins, as the real clients need the native library.
class _Http extends HttpClientCollection {
  _Http(RsHttpClient client) : super(privateKey: '', certificate: '', discovery: client);

  final pins = <String>[];

  @override
  RsHttpClient pinnedTo(String fingerprint) {
    pins.add(fingerprint);
    return discovery;
  }
}

Device _device(String fingerprint) {
  return Device(
    signalingId: null,
    ip: '192.168.1.2',
    version: '2.1',
    port: 53317,
    alias: 'Nearby device',
    https: false,
    fingerprint: fingerprint,
    deviceModel: null,
    deviceType: DeviceType.desktop,
    download: false,
    channels: const [],
  );
}

const _favorite = FavoriteDevice(
  id: 'device-id',
  fingerprint: 'fingerprint',
  ip: '192.168.1.2',
  port: 53317,
  alias: 'Nearby device',
);

void main() {
  late MockPersistenceService persistence;

  setUp(() {
    persistence = MockPersistenceService();
    when(persistence.getFavorites()).thenReturn([_favorite]);
    when(persistence.setFavorites(any)).thenAnswer((_) async {});
  });

  Future<void> pumpEditor(WidgetTester tester) async {
    await tester.pumpWidget(
      RefenaScope(
        overrides: [persistenceProvider.overrideWithValue(persistence)],
        child: MaterialApp(
          home: Builder(
            builder: (context) => TextButton(
              onPressed: () => TransferSteps.open<void>(context, FavoriteEditDialog(favorite: context.read(favoritesProvider).single)),
              child: const Text('Edit favorite'),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> openEditor(WidgetTester tester) async {
    await tester.tap(find.text('Edit favorite'));
    await tester.pumpAndSettle();
  }

  Future<void> coverEditor(WidgetTester tester) async {
    unawaited(
      showDialog<void>(
        context: tester.element(find.byType(TextFormField).first),
        builder: (_) => const AlertDialog(title: Text('Incoming request')),
      ),
    );
    await tester.pump();
  }

  testWidgets('canceling deletion restores edits and a failed delete can be retried in the same dialog', (tester) async {
    final gate = Completer<void>();
    when(persistence.setFavorites(any)).thenAnswer((_) => gate.future);
    await pumpEditor(tester);
    await openEditor(tester);
    final editor = find.byType(FavoriteEditDialog);
    final route = ModalRoute.of(tester.element(editor));
    await tester.enterText(find.byType(TextFormField).first, 'Unsaved name');
    Future<void> askDelete() async {
      await tester.ensureVisible(find.text(t.favoriteDevices.removeFavorite));
      await tester.tap(find.text(t.favoriteDevices.removeFavorite));
      await tester.pumpAndSettle();
      expect(ModalRoute.of(tester.element(find.byType(FavoriteDeleteDialog))), same(route));
      expect(find.byType(AlertDialog), findsOneWidget);
    }

    await askDelete();
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.text('Unsaved name'), findsOneWidget);
    verifyNever(persistence.setFavorites(any));
    await askDelete();
    await tester.tap(find.widgetWithText(FilledButton, t.favoriteDevices.removeFavorite));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 510));
    expect(tester.widget<FilledButton>(find.byType(FilledButton)).onPressed, isNull);
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    verify(persistence.setFavorites([])).called(1);

    gate.completeError(StateError('fixture_persistence_failure'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(find.textContaining('fixture_persistence_failure'), findsNothing);
    expect(find.descendant(of: editor, matching: find.text(t.failures.favorite)), findsOneWidget);
    expect(find.text('Unsaved name'), findsOneWidget);
    expect(find.byType(CircularProgressIndicator), findsNothing);
    when(persistence.setFavorites(any)).thenAnswer((_) async {});
    await askDelete();
    await tester.tap(find.widgetWithText(FilledButton, t.favoriteDevices.removeFavorite));
    await tester.pumpAndSettle();
    verify(persistence.setFavorites([])).called(1);
    verifyNever(persistence.setDeviceNicknames(any));
    expect(editor, findsNothing);
  });

  testWidgets('a favorite committed under a covering request closes once without saving again', (tester) async {
    final gate = Completer<void>();
    when(persistence.setFavorites(any)).thenAnswer((_) => gate.future);
    await pumpEditor(tester);
    await openEditor(tester);
    await tester.enterText(find.byType(TextFormField).last, '4567');
    final save = tester.widget<FilledButton>(find.byType(FilledButton)).onPressed!;
    save();
    save();
    await tester.pump();
    await coverEditor(tester);
    gate.complete();
    await tester.pumpAndSettle();
    expect(find.text('Incoming request'), findsOneWidget);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.byType(FavoriteEditDialog), findsNothing);
    verify(persistence.setFavorites([_favorite.copyWith(port: 4567)])).called(1);
  });

  testWidgets('rejects invalid ports and saves a corrected port', (tester) async {
    await pumpEditor(tester);
    await openEditor(tester);

    final portField = find.byType(TextFormField).at(2);
    final confirm = find.byType(FilledButton);
    final error = find.text(t.dialogs.favoriteEditDialog.invalidPort);
    for (final port in ['abc', '0', '65536', '']) {
      await tester.enterText(portField, port);
      await tester.tap(confirm);
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(error, findsOneWidget);
      verifyNever(persistence.setFavorites(any));
    }

    for (final port in [1, 65535]) {
      await tester.enterText(portField, '$port');
      await tester.tap(confirm);
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(find.byType(FavoriteEditDialog), findsNothing);
      verify(persistence.setFavorites([_favorite.copyWith(port: port)])).called(1);
      await openEditor(tester);
      expect(error, findsNothing);
    }
  });

  testWidgets('editing a nickname leaves the reported device name and address intact', (tester) async {
    await pumpEditor(tester);
    await openEditor(tester);

    await tester.enterText(find.byType(TextFormField).first, 'Changed');
    await tester.tap(find.widgetWithText(FilledButton, t.general.save));
    await tester.pumpAndSettle();

    verify(persistence.setDeviceNicknames({_favorite.fingerprint: 'Changed'})).called(1);
    verifyNever(persistence.setFavorites(any));
    expect(find.byType(FavoriteEditDialog), findsNothing);
    expect(find.text('Edit favorite'), findsOneWidget);
  });

  Future<void> startLookup(WidgetTester tester, Completer<void> gate, {required bool manual}) async {
    final client = _AnsweringClient(certFingerprint: 'CERT', claimedFingerprint: 'CERT', gate: gate.future);
    await tester.pumpWidget(
      RefenaScope(
        overrides: [
          persistenceProvider.overrideWithValue(persistence),
          settingsProvider.overrideWithNotifier((ref) => _TestSettingsService(persistence, _Settings())),
          localIpProvider.overrideWithNotifier((ref) => _LocalIps(ref.notifier(settingsProvider))),
          deviceFullInfoProvider.overrideWithBuilder((ref) => _device('TEST')),
          httpProvider.overrideWithBuilder((ref) => NativePeerTransport(_Http(client))),
        ],
        child: MaterialApp(
          home: Builder(
            builder: (context) => TextButton(
              onPressed: () => showDialog<Object?>(
                context: context,
                builder: (_) => manual ? const AddressInputDialog(preferIp: true) : const FavoriteEditDialog(),
              ),
              child: const Text('Connect'),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Connect'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField).at(manual ? 0 : 1), '192.168.1.2');
    await tester.pump();
  }

  for (final manual in [true, false]) {
    final action = manual ? 'IP connection' : 'favorite registration';
    testWidgets('a covered $action can retry without committing a stale result', (tester) async {
      final gate = Completer<void>();
      await startLookup(tester, gate, manual: manual);
      final ref = tester.element(find.byType(MaterialApp)).ref;
      final confirm = find.byType(FilledButton).last;
      await tester.tap(confirm);
      await tester.pump();
      await coverEditor(tester);
      gate.complete();
      await tester.pumpAndSettle();
      expect(find.text('Incoming request'), findsOneWidget);
      expect(ref.read(lastDevicesProvider), isEmpty);
      verifyNever(persistence.setFavorites(any));

      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(find.text('192.168.1.2'), findsOneWidget);
      expect(tester.widget<FilledButton>(confirm).onPressed, isNotNull);
      expect(find.byType(CircularProgressIndicator), findsNothing);
      await tester.tap(confirm);
      await tester.pumpAndSettle();
      expect(find.byType(TextFormField), findsNothing);
      if (manual) {
        expect(ref.read(lastDevicesProvider).single.ip, '192.168.1.2');
        verifyNever(persistence.setFavorites(any));
      } else {
        verify(persistence.setFavorites(any)).called(1);
      }
    });

    testWidgets('delayed $action stays in its button and respects cancellation', (tester) async {
      final gate = Completer<void>();
      await startLookup(tester, gate, manual: manual);
      final confirm = find.byType(FilledButton).last;
      final before = tester.getRect(confirm);
      await tester.tap(confirm);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 499));
      expect(find.byType(CircularProgressIndicator), findsNothing);
      await tester.pump(const Duration(milliseconds: 1));
      final ring = find.descendant(of: confirm, matching: find.byType(CircularProgressIndicator));
      expect(find.byType(LoadingIndicator), findsNothing);
      expect(tester.widget<CircularProgressIndicator>(ring).semanticsLabel, t.sendTab.connecting);
      expect(tester.getCenter(ring).dx, closeTo(before.center.dx, .5));
      expect(tester.getRect(confirm), before);
      addTearDown(tester.platformDispatcher.clearAccessibilityFeaturesTestValue);
      tester.platformDispatcher.accessibilityFeaturesTestValue = const FakeAccessibilityFeatures(reduceMotion: true);
      await tester.pump();
      expect(ring, findsNothing);
      expect(find.descendant(of: confirm, matching: find.byIcon(Symbols.hourglass_empty_rounded)), findsOneWidget);
      expect(tester.getRect(confirm), before);
      await tester.tap(find.text(t.general.cancel));
      await tester.pump();
      gate.complete();
      await tester.pumpAndSettle();
      expect(find.text('Connect'), findsOneWidget);
      expect(find.byType(CircularProgressIndicator), findsNothing);
      verifyNever(persistence.setFavorites(any));
    });
  }

  group('adding a favorite', () {
    Future<void> addFavorite(WidgetTester tester, _Http http, {Device? prefilledDevice}) async {
      when(persistence.getFavorites()).thenReturn([]);
      await tester.pumpWidget(
        RefenaScope(
          overrides: [
            persistenceProvider.overrideWithValue(persistence),
            settingsProvider.overrideWithNotifier((ref) => _TestSettingsService(persistence, _Settings())),
            deviceFullInfoProvider.overrideWithBuilder((ref) => _device('TEST')),
            httpProvider.overrideWithBuilder((ref) => NativePeerTransport(http)),
          ],
          child: MaterialApp(
            home: Builder(
              builder: (context) => TextButton(
                onPressed: () => showDialog<void>(
                  context: context,
                  builder: (_) => FavoriteEditDialog(prefilledDevice: prefilledDevice),
                ),
                child: const Text('Edit favorite'),
              ),
            ),
          ),
        ),
      );
      await openEditor(tester);
      await tester.enterText(find.byType(TextFormField).at(1), '192.168.1.2');
      await tester.tap(find.text(t.general.confirm));
      await tester.pumpAndSettle();
    }

    testWidgets('a typed address saves the fingerprint of the certificate, not the claimed one', (tester) async {
      final http = _Http(_AnsweringClient(certFingerprint: 'CERT', claimedFingerprint: 'CLAIMED'));

      await addFavorite(tester, http);

      expect(http.pins, isEmpty);
      verify(persistence.setFavorites(argThat(predicate<List<FavoriteDevice>>((devices) => devices.single.fingerprint == 'CERT')))).called(1);
    });

    testWidgets('a picked device is contacted with a client pinned to its fingerprint', (tester) async {
      final http = _Http(_AnsweringClient(certFingerprint: 'KNOWN', claimedFingerprint: 'KNOWN'));

      await addFavorite(tester, http, prefilledDevice: _device('KNOWN'));

      expect(http.pins, ['KNOWN']);
      verify(persistence.setFavorites(argThat(predicate<List<FavoriteDevice>>((devices) => devices.single.fingerprint == 'KNOWN')))).called(1);
    });

    testWidgets('a picked device is not saved when another device answers on its address', (tester) async {
      final http = _Http(_AnsweringClient(certFingerprint: null, claimedFingerprint: 'ATTACKER'));

      await addFavorite(tester, http, prefilledDevice: _device('KNOWN'));

      verifyNever(persistence.setFavorites(any));
      expect(find.byType(FavoriteEditDialog), findsOneWidget);
      expect(find.text(t.failures.identity), findsOneWidget);
    });
  });
}
