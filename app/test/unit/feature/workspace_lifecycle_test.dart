import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:localsend_app/feature/workspace/cache_maintenance.dart';
import 'package:localsend_app/feature/workspace/share_intake.dart';
import 'package:localsend_app/feature/workspace/workspace_lifecycle.dart';
import 'package:localsend_app/model/state/server/server_state.dart';
import 'package:localsend_app/model/transport/discovery_transport.dart';
import 'package:localsend_app/provider/app_arguments_provider.dart';
import 'package:localsend_app/provider/favorites_provider.dart';
import 'package:localsend_app/provider/logging/discovery_logs_provider.dart';
import 'package:localsend_app/provider/network/nearby_devices_provider.dart';
import 'package:localsend_app/provider/network/scan_facade.dart';
import 'package:localsend_app/provider/network/server/server_provider.dart';
import 'package:localsend_app/provider/persistence_provider.dart';
import 'package:localsend_app/provider/tv_provider.dart';
import 'package:localsend_app/provider/version_provider.dart';
import 'package:localsend_app/provider/workspace_provider.dart';
import 'package:localsend_app/util/native/channel/android_channel.dart';
import 'package:localsend_app/util/native/share_intake.dart';
import 'package:mockito/mockito.dart';
import 'package:refena_flutter/refena_flutter.dart';

import '../../mocks.mocks.dart';

class _Discovery extends Fake implements DiscoveryTransport {}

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
  _Effects(this.events, this.permissionAck);
  final List<String> events;
  final Completer<void> permissionAck;

  @override
  Future<void> updateSystemOverlay() async => events.add('overlay');

  @override
  Future<void> showLocalNetworkPermissionDenied() async {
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
    if (event case ActionDispatchedEvent(action: ClearCacheAction())) events.add('cache');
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
            ClearCacheAction: null,
            StartSmartScan: null,
          },
        ),
        workspaceShareIntakeProvider.overrideWithBuilder(
          (ref) => WorkspaceShareIntake(
            ref,
            intake: NativeShareIntake(listenAndroid: () => stream.stream),
            restoreCamera: (_) async {
              events.add('camera');
              return false;
            },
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
      'cache',
      'share-listen',
      'version-written',
    ]);
    expect(ref.read(transferStartupProvider), TransferStartup.ready);
  });
}
