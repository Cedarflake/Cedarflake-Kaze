import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:localsend_app/model/state/settings_state.dart';
import 'package:localsend_app/model/transport/server_transport.dart';
import 'package:localsend_app/model/transport/worker_configuration.dart';
import 'package:localsend_app/provider/network/server/server_provider.dart';
import 'package:localsend_app/provider/settings_provider.dart';
import 'package:localsend_app/provider/transport_provider.dart';
import 'package:localsend_isolates/server_events.dart';
import 'package:refena_flutter/refena_flutter.dart';

import '../../mocks.mocks.dart';

/// Refena 3.5 delivers onChanged only through an attached observer, as
/// production config does. Keep actual server-provider effects in this test.
class _Observer extends RefenaObserver {
  @override
  void handleEvent(RefenaEvent event) {}
}

class _Settings extends Fake implements SettingsState {
  @override
  String get alias => 'fixture';
  @override
  int get port => 53317;
  @override
  bool get https => true;
  @override
  String? get receivePin => 'pin';
  @override
  bool get verifyChecksums => true;
  @override
  String get showToken => 'fixture-show';
}

class _SettingsService extends SettingsService {
  _SettingsService() : super(MockPersistenceService());
  @override
  SettingsState init() => _Settings();
}

class _Config extends Fake implements WorkerConfiguration {
  _Config(this.events);
  final List<String> events;
  @override
  void updateServer({
    required String alias,
    required int port,
    required bool https,
    required bool serverRunning,
    required bool download,
    required bool ifChanged,
  }) {
    events.add('sync:$serverRunning:$ifChanged');
  }
}

class _Transport extends Fake implements ServerTransport {
  _Transport(this.events) {
    stream = StreamController<HttpServerEvent>(
      onListen: () {
        events.add('listen');
        listening.complete();
      },
      onCancel: () {
        events.add('cancel-subscription');
      },
    );
  }
  final List<String> events;
  late final StreamController<HttpServerEvent> stream;
  final listening = Completer<void>();
  @override
  Stream<HttpServerEvent> start(ServerStartOptions options) {
    expect((options.pin, options.verifyChecksums, options.showToken), ('pin', true, 'fixture-show'));
    events.add('start-worker');
    return stream.stream;
  }

  @override
  Future<void> stop() async {
    events.add('stop-worker');
  }
}

void main() {
  for (final fail in [false, true]) {
    test('server sync precedes listen; subscription cleanup precedes worker state transition (failed start: $fail)', () async {
      debugDefaultTargetPlatformOverride = TargetPlatform.android;
      addTearDown(() => debugDefaultTargetPlatformOverride = null);
      final events = <String>[];
      final transport = _Transport(events);
      addTearDown(transport.stream.close);
      final ref = RefenaContainer(
        observers: [_Observer()],
        overrides: [
          workerConfigurationProvider.overrideWithBuilder((_) => _Config(events)),
          serverTransportProvider.overrideWithBuilder((_) => transport),
          settingsProvider.overrideWithNotifier((_) => _SettingsService()),
        ],
      );
      addTearDown(ref.disposeContainer);
      final server = ref.notifier(serverProvider);
      final starting = server.startServer(alias: 'fixture', port: 53317, https: true);
      final check = fail ? expectLater(starting, throwsStateError) : starting;
      await transport.listening.future;
      expect(events, ['sync:true:false', 'start-worker', 'listen']);
      expect(ref.read(serverProvider), isNull);
      if (fail) {
        transport.stream.addError(StateError('fixture bind failed'));
        await check;
        expect(events, ['sync:true:false', 'start-worker', 'listen', 'cancel-subscription', 'sync:false:false']);
        expect(ref.read(serverProvider), isNull);
      } else {
        transport.stream.add(HttpServerStartedEvent());
        await check;
        expect(ref.read(serverProvider)?.port, 53317);
        await server.stopServer();
        expect(events, ['sync:true:false', 'start-worker', 'listen', 'sync:true:true', 'cancel-subscription', 'stop-worker', 'sync:false:true']);
        expect(ref.read(serverProvider), isNull);
      }
    });
  }
}
