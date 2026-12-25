import 'package:localsend_app/feature/transfer/session_commands.dart';
import 'package:material_ui/material_ui.dart';
import 'package:refena_flutter/refena_flutter.dart';
import 'package:routerino/routerino.dart';

enum TransferPromptRole { waiting, receiveOptions, progress }

/// Presentation-only navigation handles. No transfer state is changed by
/// retiring a route; never pop through another session's page or dialog.
class TransferPromptRoutes {
  final _routes = <(ProgressSessionRef, TransferPromptRole), Set<Route<dynamic>>>{};

  Future<void> push<W extends Widget>(
    BuildContext context,
    ProgressSessionRef? session,
    TransferPromptRole role,
    W Function() builder, {
    RouterinoTransition? transition,
  }) async {
    final route = (transition ?? Routerino.transition).getRoute<void, W>(builder);
    final navigator = Navigator.of(context);
    if (session == null) {
      await navigator.push(route);
      return;
    }
    final key = (session, role);
    final owned = _routes.putIfAbsent(key, () => {});
    owned.add(route);
    try {
      await navigator.push(route);
    } finally {
      owned.remove(route);
      if (owned.isEmpty && identical(_routes[key], owned)) _routes.remove(key);
    }
  }

  /// Returns whether this exact route owned the foreground before retirement.
  /// An unrelated route, even above an older matching route, is never popped.
  bool retire(ProgressSessionRef session, TransferPromptRole role) {
    final routes = _routes.remove((session, role));
    if (routes == null) return false;
    final wasCurrent = routes.any((route) => route.isCurrent && !route.isFirst);
    for (final route in routes.toList()) {
      if (route.isActive && !route.isFirst) route.navigator?.removeRoute(route);
    }
    return wasCurrent;
  }
}

final transferPromptRoutesProvider = Provider((_) => TransferPromptRoutes());

Future<void> pushReceiveOptions<W extends Widget>(BuildContext context, String? sessionId, W Function() builder) => context
    .read(transferPromptRoutesProvider)
    .push(
      context,
      sessionId == null ? null : (direction: ProgressDirection.incoming, sessionId: sessionId),
      TransferPromptRole.receiveOptions,
      builder,
    );
