import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:localsend_app/main.dart' show disposeAppNetwork, handleAppLifecycleState;
import 'package:localsend_app/provider/network/server/server_provider.dart';
import 'package:localsend_isolates/isolate.dart';
import 'package:refena_flutter/refena_flutter.dart';

class _SyncState extends Fake implements SyncState {}

class _StoppingServer extends ServerService {
  final stopped = Completer<void>();

  @override
  Future<void> stopServer() => stopped.future;
}

void main() {
  for (final stopFails in [false, true]) {
    test('explicit engine release disposes workers after network stop (server stop fails: $stopFails)', () async {
      final server = _StoppingServer();
      var discoveryStops = 0;
      var disposals = 0;
      final ref = RefenaContainer(
        overrides: [
          serverProvider.overrideWithNotifier((_) => server),
          parentIsolateProvider.overrideWithReducer(
            notifier: (_) => IsolateController(initialState: ParentIsolateState.initial(_SyncState())),
            reducer: {
              IsolateDiscoveryStopAction: (state) {
                discoveryStops++;
                return state;
              },
              IsolateDisposeAction: (state) {
                disposals++;
                return state;
              },
            },
          ),
        ],
      );
      addTearDown(ref.disposeContainer);

      final releasing = disposeAppNetwork(ref);
      expect(disposals, 0);
      expect(discoveryStops, 1);
      final result = stopFails ? expectLater(releasing, throwsStateError) : releasing;
      if (stopFails) {
        server.stopped.completeError(StateError('server stop failed'));
      } else {
        server.stopped.complete();
      }
      await result;
      expect(disposals, 1);
    });
  }

  testWidgets('real release allows four seconds for cleanup before forcing worker disposal', (tester) async {
    final server = _StoppingServer();
    var disposals = 0;
    final ref = RefenaContainer(
      overrides: [
        serverProvider.overrideWithNotifier((_) => server),
        parentIsolateProvider.overrideWithReducer(
          notifier: (_) => IsolateController(initialState: ParentIsolateState.initial(_SyncState())),
          reducer: {
            IsolateDiscoveryStopAction: null,
            IsolateDisposeAction: (state) {
              disposals++;
              return state;
            },
          },
        ),
      ],
    );
    addTearDown(ref.disposeContainer);

    final timedOut = expectLater(disposeAppNetwork(ref), throwsA(isA<TimeoutException>()));
    await tester.pump(const Duration(seconds: 3));
    expect(disposals, 0);
    await tester.pump(const Duration(seconds: 1));
    await timedOut;
    expect(disposals, 1);
    server.stopped.complete();
    await tester.pump();
  });

  for (final (platform, expectedDisposals) in [(TargetPlatform.android, 0), (TargetPlatform.windows, 1)]) {
    test('$platform detached disposes network workers only on real app exit', () {
      debugDefaultTargetPlatformOverride = platform;
      addTearDown(() => debugDefaultTargetPlatformOverride = null);
      var disposals = 0;
      final ref = RefenaContainer(
        overrides: [
          parentIsolateProvider.overrideWithReducer(
            notifier: (_) => IsolateController(initialState: ParentIsolateState.initial(_SyncState())),
            reducer: {
              IsolateDisposeAction: (state) {
                disposals++;
                return state;
              },
            },
          ),
        ],
      );
      addTearDown(ref.disposeContainer);

      handleAppLifecycleState(ref, AppLifecycleState.detached);

      expect(disposals, expectedDisposals);
    });
  }
}
