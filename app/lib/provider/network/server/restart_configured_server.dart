import 'dart:async';

import 'package:localsend_app/feature/transfer/application/bound_settings.dart';
import 'package:localsend_app/model/state/server/server_state.dart';
import 'package:localsend_app/provider/local_ip_provider.dart';
import 'package:localsend_app/provider/network/server/server_provider.dart';
import 'package:localsend_app/provider/settings_provider.dart';
import 'package:localsend_app/provider/transport_provider.dart';
import 'package:refena_flutter/refena_flutter.dart';

Future<void> restartConfiguredServer(Ref ref, {required void Function(ServerState) onBound}) async {
  final settings = ref.notifier(settingsProvider);
  final server = ref.notifier(serverProvider);
  final newServerState = await server.restartServer(
    alias: settings.state.alias,
    port: settings.state.port,
    https: settings.state.https,
  );
  if (newServerState == null) return;

  await applyBoundSettings(
    newServerState,
    ownsListener: (bound) => !ref.container.disposed && server.ownsListener(bound),
    onBound: onBound,
    saveAlias: settings.setAlias,
    savePort: settings.setPort,
    rediscover: () {
      ref.read(discoveryTransportProvider).restart();
      unawaited(ref.redux(localIpProvider).dispatchAsync(FetchLocalIpAction()));
    },
  );
}
