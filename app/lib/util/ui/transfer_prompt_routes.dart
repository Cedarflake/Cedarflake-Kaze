import 'package:localsend_app/feature/transfer/application/session_commands.dart';
import 'package:localsend_app/util/native/platform_check.dart';
import 'package:localsend_app/widget/animations/kaze_motion.dart';
import 'package:localsend_app/widget/dialogs/transfer_sheet.dart';
import 'package:localsend_app/widget/dialogs/transfer_steps.dart';
import 'package:material_ui/material_ui.dart';
import 'package:refena_flutter/refena_flutter.dart';
import 'package:routerino/routerino.dart';

enum TransferPromptRole { waiting, receiveOptions, progress }

/// Presentation-only navigation handles. No transfer state is changed by
/// retiring a route; never pop through another session's page or dialog.
class TransferPromptRoutes {
  // Each detail remembers its original prompt, including nested editors.
  // An incoming session ID can be reused before the old prompt leaves the stack.
  final _routes = <(ProgressSessionRef, TransferPromptRole), Map<Route<dynamic>, Route<dynamic>?>>{};

  Future<void> push<W extends Widget>(
    BuildContext context,
    ProgressSessionRef? session,
    TransferPromptRole role,
    W Function() builder, {
    RouterinoTransition? transition,
  }) => _push<void>(context, session, role, (transition ?? Routerino.transition).getRoute<void, W>(builder));

  Future<T?> _push<T>(BuildContext context, ProgressSessionRef? session, TransferPromptRole role, Route<T> route) async {
    final navigator = Navigator.of(context);
    if (session == null) return navigator.push(route);
    final key = (session, role);
    final owned = _routes.putIfAbsent(key, () => {});
    final parent = role == TransferPromptRole.receiveOptions ? ModalRoute.of(context) : null;
    owned[route] = owned[parent] ?? parent;
    try {
      return await navigator.push(route);
    } finally {
      owned.remove(route);
      if (owned.isEmpty && identical(_routes[key], owned)) _routes.remove(key);
    }
  }

  /// Returns whether this exact route owned the foreground before retirement.
  /// An unrelated route, even above an older matching route, is never popped.
  bool retire(ProgressSessionRef session, TransferPromptRole role, {Route<dynamic>? owner}) {
    final key = (session, role);
    final owned = _routes[key];
    if (owned == null) return false;
    final routes = owned.keys.where((route) => owner == null || identical(owned[route], owner)).toList();
    for (final route in routes) {
      owned.remove(route);
    }
    if (owned.isEmpty) _routes.remove(key);
    final wasCurrent = routes.any((route) => route.isCurrent && !route.isFirst);
    for (final route in routes.reversed) {
      if (route.isActive && !route.isFirst) route.navigator?.removeRoute(route);
    }
    return wasCurrent;
  }
}

final transferPromptRoutesProvider = Provider((_) => TransferPromptRoutes());

Future<void> pushReceiveDetail<W extends Widget>(BuildContext context, String? sessionId, W Function() builder) => context
    .read(transferPromptRoutesProvider)
    .push(
      context,
      sessionId == null ? null : (direction: ProgressDirection.incoming, sessionId: sessionId),
      TransferPromptRole.receiveOptions,
      builder,
    );

Future<T?> showReceiveEditor<T>(BuildContext context, String sessionId, WidgetBuilder builder) async {
  final editor = Builder(builder: builder);
  final route = Theme.of(context).platform.isKazeMobile
      ? transferSheetRoute<T>(context, editor)
      : DialogRoute<T>(
          context: context,
          builder: (_) => TransferSteps(child: editor),
          themes: InheritedTheme.capture(from: context, to: Navigator.of(context).context),
          animationStyle: KazeMotion.modal(context),
        );
  final result = await context
      .read(transferPromptRoutesProvider)
      ._push<T>(
        context,
        (direction: ProgressDirection.incoming, sessionId: sessionId),
        TransferPromptRole.receiveOptions,
        route,
      );
  await route.completed;
  return result;
}

/// A replacement can mount before the old prompt rebuilds. Remove only the
/// exact chain after the frame, without submitting a second user decision.
void retireReceivePrompt(BuildContext context, String sessionId) {
  final route = ModalRoute.of(context);
  if (route == null || route.isFirst) return;
  final prompts = context.read(transferPromptRoutesProvider);
  WidgetsBinding.instance.addPostFrameCallback((_) {
    prompts.retire((direction: ProgressDirection.incoming, sessionId: sessionId), TransferPromptRole.receiveOptions, owner: route);
    if (route.isActive && !route.isFirst) route.navigator?.removeRoute(route);
  });
}
