import 'package:localsend_app/model/state/server/server_state.dart';

/// Publish the bound configuration to the form first. Each later effect
/// still belongs to that listener, even if the same port is reused.
Future<void> applyBoundSettings(
  ServerState bound, {
  required bool Function(ServerState) ownsListener,
  required void Function(ServerState) onBound,
  required Future<void> Function(String) saveAlias,
  required Future<void> Function(int) savePort,
  required void Function() rediscover,
}) async {
  if (!ownsListener(bound)) return;
  onBound(bound);
  if (!ownsListener(bound)) return;
  await saveAlias(bound.alias);
  if (!ownsListener(bound)) return;
  await savePort(bound.port);
  if (ownsListener(bound)) rediscover();
}
