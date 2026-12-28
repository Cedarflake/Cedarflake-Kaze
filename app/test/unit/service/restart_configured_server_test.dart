import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:localsend_app/model/state/server/server_state.dart';
import 'package:localsend_app/model/state/server/web_share_state.dart';
import 'package:localsend_app/model/state/settings_state.dart';
import 'package:localsend_app/provider/local_ip_provider.dart';
import 'package:localsend_app/provider/network/server/restart_configured_server.dart';
import 'package:localsend_app/provider/network/server/server_provider.dart';
import 'package:localsend_app/provider/settings_provider.dart';
import 'package:localsend_isolates/isolate.dart';
import 'package:refena_flutter/refena_flutter.dart';

import '../../mocks.mocks.dart';

class _Settings extends Fake implements SettingsState {
  @override
  String get alias => 'requested';
  @override
  int get port => 1234;
  @override
  bool get https => true;
}

class _SettingsService extends SettingsService {
  _SettingsService(this.events, this.failAlias) : super(MockPersistenceService());
  final List<String> events;
  final bool failAlias;

  @override
  SettingsState init() => _Settings();

  @override
  Future<void> setAlias(String alias) async {
    events.add('persist-alias:$alias');
    if (failAlias) throw StateError('preference unavailable');
  }

  @override
  Future<void> setPort(int port) async => events.add('persist-port:$port');
}

class _Server extends ServerService {
  _Server(this.events, this.bound);
  final List<String> events;
  final ServerState? bound;
  ServerState? active;

  @override
  Future<ServerState?> restartServer({required String alias, required int port, required bool https, WebShareState? web}) async {
    events.add('restart:$alias:$port:$https');
    return active = bound;
  }

  void unbind() => active = null;

  @override
  bool ownsListener(ServerState bound) => identical(active, bound);
}

class _Ips extends LocalIpService {
  _Ips(super.settingsService);

  @override
  get initialAction => null;
}

class _SyncState extends Fake implements SyncState {}

class _Observer extends RefenaObserver {
  _Observer(this.events);
  final List<String> events;

  @override
  void handleEvent(RefenaEvent event) {
    if (event case ActionDispatchedEvent(action: IsolateDiscoveryRestartAction())) {
      events.add('rediscover');
    }
    if (event case ActionDispatchedEvent(action: FetchLocalIpAction())) {
      events.add('refresh-ips');
    }
  }
}

RefenaContainer fixture(List<String> events, ServerState? bound, {bool failAlias = false}) => RefenaContainer(
  observers: [_Observer(events)],
  overrides: [
    settingsProvider.overrideWithNotifier((_) => _SettingsService(events, failAlias)),
    serverProvider.overrideWithNotifier((_) => _Server(events, bound)),
    parentIsolateProvider.overrideWithReducer(
      notifier: (_) => IsolateController(initialState: ParentIsolateState.initial(_SyncState())),
      reducer: {IsolateDiscoveryRestartAction: null},
    ),
    localIpProvider.overrideWithReducer(
      notifier: (ref) => _Ips(ref.notifier(settingsProvider)),
      reducer: {FetchLocalIpAction: null},
    ),
  ],
);

void main() {
  const bound = ServerState(alias: 'bound', port: 5678, https: true, session: null, web: null);

  test('restart reports bound values before persistence and refreshes discovery only after writes', () async {
    final events = <String>[];
    final ref = fixture(events, bound);
    addTearDown(ref.disposeContainer);
    await restartConfiguredServer(
      ref,
      onBound: (state) {
        expect(state, same(bound));
        events.add('form');
      },
    );
    await Future<void>.delayed(Duration.zero);
    expect(events, ['restart:requested:1234:true', 'form', 'persist-alias:bound', 'persist-port:5678', 'rediscover', 'refresh-ips']);
  });

  test('a retired listener cannot overwrite the port or refresh discovery after a pending alias write', () async {
    final events = <String>[];
    final ref = fixture(events, bound);
    addTearDown(ref.disposeContainer);
    final server = ref.notifier(serverProvider) as _Server;
    await restartConfiguredServer(ref, onBound: (_) => scheduleMicrotask(server.unbind));
    await Future<void>.delayed(Duration.zero);
    expect(events, ['restart:requested:1234:true', 'persist-alias:bound']);
  });

  test('no listener result does not repair settings or start discovery', () async {
    final events = <String>[];
    final ref = fixture(events, null);
    addTearDown(ref.disposeContainer);
    await restartConfiguredServer(ref, onBound: (_) => fail('No bound result'));
    expect(events, ['restart:requested:1234:true']);
  });

  test('preference failure follows the existing form notification without refreshing discovery', () async {
    final events = <String>[];
    final ref = fixture(events, bound, failAlias: true);
    addTearDown(ref.disposeContainer);
    await expectLater(restartConfiguredServer(ref, onBound: (_) => events.add('form')), throwsStateError);
    expect(events, ['restart:requested:1234:true', 'form', 'persist-alias:bound']);
  });
}
