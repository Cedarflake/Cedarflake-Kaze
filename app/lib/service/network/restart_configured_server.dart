import 'dart:async';

import 'package:localsend_app/model/state/server/server_state.dart';
import 'package:localsend_app/provider/local_ip_provider.dart';
import 'package:localsend_app/provider/network/server/server_provider.dart';
import 'package:localsend_app/provider/settings_provider.dart';
import 'package:localsend_isolates/isolate.dart';
import 'package:refena_flutter/refena_flutter.dart';

/// Restart the listener with user settings, then reconcile those settings with
/// its actual bound identity and port. Report the bound values before the
/// potentially slow preference writes so the settings form can repair its text.
/// Rediscover peers and refresh addresses only after those writes succeed.
Future<void> restartConfiguredServer(Ref ref, {required void Function(ServerState) onBound}) async {
  final settings = ref.notifier(settingsProvider);
  final server = ref.notifier(serverProvider);
  final newServerState = await server.restartServer(
    alias: settings.state.alias,
    port: settings.state.port,
    https: settings.state.https,
  );
  if (newServerState == null) return;

  onBound(newServerState);
  await settings.setAlias(newServerState.alias);
  await settings.setPort(newServerState.port);
  ref.redux(parentIsolateProvider).dispatch(IsolateDiscoveryRestartAction());
  unawaited(ref.redux(localIpProvider).dispatchAsync(FetchLocalIpAction()));
}
