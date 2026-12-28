import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:localsend_app/feature/workspace/application/workspace_startup.dart';
import 'package:localsend_app/gen/assets.gen.dart';
import 'package:localsend_app/model/state/server/server_state.dart';
import 'package:localsend_app/model/transport/discovery_transport.dart';
import 'package:localsend_app/provider/app_arguments_provider.dart';
import 'package:localsend_app/provider/favorites_provider.dart';
import 'package:localsend_app/provider/logging/discovery_logs_provider.dart';
import 'package:localsend_app/provider/network/nearby_devices_provider.dart';
import 'package:localsend_app/provider/network/scan_facade.dart';
import 'package:localsend_app/provider/network/server/server_provider.dart';
import 'package:localsend_app/provider/persistence_provider.dart';
import 'package:localsend_app/provider/share_intake_provider.dart';
import 'package:localsend_app/provider/tv_provider.dart';
import 'package:localsend_app/provider/version_provider.dart';
import 'package:localsend_app/provider/whats_new_provider.dart';
import 'package:localsend_app/provider/workspace_lifecycle_provider.dart';
import 'package:localsend_app/provider/workspace_provider.dart';
import 'package:localsend_app/util/native/channel/android_channel.dart';
import 'package:localsend_app/util/native/share_intake.dart';
import 'package:mockito/mockito.dart';
import 'package:refena_flutter/refena_flutter.dart';

import '../../mocks.mocks.dart';

class _Discovery extends Fake implements DiscoveryTransport {}

class _BundledNotes extends Fake implements AssetBundle {
  String? version;

  @override
  Future<String> loadString(String key, {bool cache = true}) async {
    expect(key, Assets.changelog);
    if (version == null) throw StateError('Missing bundled notes');
    return '# Cedarflake Kaze $version\n- New layout';
  }
}

class _Server extends ServerService {
  _Server(this.events);
  final List<String> events;

  @override
  Future<ServerState?> startServerFromSettings() async {
    events.add('server');
    throw StateError('fixture listener failed');
  }
}

class _Effects implements WorkspaceLifecycleEffects {
  _Effects(this.events, this.permissionAck, {this.closed = false});
  final bool closed;
  final List<String> events;
  final Completer<void> permissionAck;

  @override
  Future<void> updateSystemOverlay() async => events.add('overlay');

  @override
  Future<void> showLocalNetworkPermissionDenied() async {
    if (closed) fail('permission dialog after container disposal');
    events.add('permission-dialog');
    await permissionAck.future;
  }

  @override
  void showServerStartError(Object error) => events.add('server-feedback');

  @override
  void showShareFailed() => events.add('share-feedback');
}

class _Observer extends RefenaObserver {
  _Observer(this.events);
  final List<String> events;

  @override
  void handleEvent(RefenaEvent event) {
    if (event case ActionDispatchedEvent(action: StartDiscoveryListener())) events.add('discovery');
    if (event case ActionDispatchedEvent(action: StartSmartScan())) events.add('scan');
    if (event case ActionDispatchedEvent(action: HandleAppStartArgumentsAction())) events.add('args');
  }
}

void main() {
  final messenger = TestWidgetsFlutterBinding.ensureInitialized().defaultBinaryMessenger;
  const android = MethodChannel('org.localsend.localsend_app/localsend');
  const display = MethodChannel('flutter_display_mode');

  tearDown(() {
    debugDefaultTargetPlatformOverride = null;
    messenger.setMockMethodCallHandler(android, null);
    messenger.setMockMethodCallHandler(display, null);
  });

  test('only a newer installed preview shows a banner and a missing asset can be retried', () async {
    final persistence = MockPersistenceService();
    final ref = RefenaContainer(
      overrides: [
        persistenceProvider.overrideWithValue(persistence),
        versionProvider.overrideWithFuture((_) async => VersionData(version: '0.1.0', buildNumber: '74')),
      ],
    );
    addTearDown(ref.disposeContainer);
    final notes = _BundledNotes()..version = '0.1.0-alpha.7';
    String? previous;
    when(persistence.isFirstAppStart).thenReturn(true);
    when(persistence.getWhatsNew()).thenAnswer((_) => previous);
    when(persistence.setWhatsNew(any)).thenAnswer((call) async {
      previous = call.positionalArguments.single as String;
    });
    await checkInstalledRelease(ref, notes);
    expect(previous, '0.1.0-alpha.7');
    expect(ref.read(whatsNewBannerProvider), isNull);

    when(persistence.isFirstAppStart).thenReturn(false);
    previous = '0.1.0';
    await checkInstalledRelease(ref, notes);
    expect(previous, '0.1.0-alpha.7');
    expect(ref.read(whatsNewBannerProvider), isNull);
    notes.version = null;
    await checkInstalledRelease(ref, notes);
    expect(previous, '0.1.0-alpha.7');
    expect(ref.read(whatsNewBannerProvider), isNull);

    notes.version = '0.1.0-alpha.8';
    await checkInstalledRelease(ref, notes);
    expect(previous, notes.version);
    expect(ref.read(whatsNewBannerProvider)?.version, notes.version);
    ref.notifier(whatsNewBannerProvider).setState((_) => null);
    await checkInstalledRelease(ref, notes);
    expect(ref.read(whatsNewBannerProvider), isNull);
  });

  test('a permission reply cannot start services or show feedback after the workspace container closes', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    final events = <String>[];
    final requested = Completer<void>();
    final reply = Completer<bool>();
    messenger.setMockMethodCallHandler(android, (call) async {
      expect(call.method, 'requestLocalNetworkPermission');
      requested.complete();
      return reply.future;
    });
    final ref = RefenaContainer(overrides: [tvProvider.overrideWithValue(true)]);
    final starting = initializeWorkspace(ref, appStart: true, effects: _Effects(events, Completer<void>()..complete(), closed: true));
    await requested.future;
    ref.disposeContainer();
    reply.complete(false);
    await starting;
    expect(events, ['overlay']);
  });

  test('startup awaits Android permission before listener; feedback does not suppress discovery, scan or share intake', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    final events = <String>[];
    final dialog = Completer<void>();
    final persistence = MockPersistenceService();
    when(persistence.isFirstAppStart).thenReturn(true);
    when(persistence.setWhatsNew(any)).thenAnswer((_) async => events.add('version-written'));
    final stream = StreamController<AndroidShareEvent>(onListen: () => events.add('share-listen'));
    messenger.setMockMethodCallHandler(display, (call) async {
      events.add('display-request');
      throw PlatformException(code: 'fixture');
    });
    messenger.setMockMethodCallHandler(android, (call) async {
      expect(call.method, 'requestLocalNetworkPermission');
      events.add('permission');
      return false;
    });
    final ref = RefenaContainer(
      observers: [_Observer(events)],
      overrides: [
        persistenceProvider.overrideWithValue(persistence),
        tvProvider.overrideWithValue(false),
        transferStartupProvider.overrideWithInitialState((_) => TransferStartup.starting),
        serverProvider.overrideWithNotifier((_) => _Server(events)),
        nearbyDevicesProvider.overrideWithReducer(
          notifier: (_) => NearbyDevicesService(
            discovery: _Discovery(),
            favoriteService: FavoritesService(persistence),
            discoveryLogs: DiscoveryLogger(),
          ),
          reducer: {StartDiscoveryListener: null},
        ),
        globalReduxProvider.overrideWithGlobalReducer(
          reducer: {
            HandleAppStartArgumentsAction: null,
            StartSmartScan: null,
          },
        ),
        workspaceShareIntakeProvider.overrideWithNotifier(
          (ref) => ShareIntakeOwner(
            bindShareIntake(
              ref,
              intake: NativeShareIntake(listenAndroid: () => stream.stream),
              restoreCamera: (_) async {
                events.add('camera');
                return false;
              },
            ),
          ),
        ),
        versionProvider.overrideWithFuture((_) async => VersionData(version: '1.2.3', buildNumber: '1')),
      ],
    );
    addTearDown(() async {
      if (!dialog.isCompleted) dialog.complete();
      await ref.read(workspaceShareIntakeProvider).close();
      if (events.contains('share-listen')) {
        await stream.close();
      } else {
        unawaited(stream.close());
      }
      ref.disposeContainer();
    });

    final starting = initializeWorkspace(ref, appStart: true, effects: _Effects(events, dialog));
    for (var i = 0; i < 50 && !events.contains('permission-dialog'); i++) {
      await Future<void>.delayed(Duration.zero);
    }
    expect(events, ['overlay', 'display-request', 'permission', 'permission-dialog']);
    dialog.complete();
    await starting;
    expect(events, [
      'overlay',
      'display-request',
      'permission',
      'permission-dialog',
      'server',
      'server-feedback',
      'discovery',
      'scan',
      'args',
      'camera',
      'share-listen',
      'version-written',
    ]);
    expect(ref.read(transferStartupProvider), TransferStartup.ready);
  });
}
