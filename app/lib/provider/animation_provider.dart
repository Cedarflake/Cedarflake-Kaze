// Modified by Cedarflake for Kaze: use the app's Material page transitions.
import 'package:localsend_app/provider/settings_provider.dart';
import 'package:material_ui/material_ui.dart';
import 'package:refena_flutter/refena_flutter.dart';
import 'package:routerino/routerino.dart';

/// If true, then animations are disabled.
/// Used when the app is in the background.
final sleepProvider = StateProvider<bool>((ref) {
  return false;
}, debugLabel: 'sleepProvider');

/// If false, then animations are disabled.
final animationProvider = ViewProvider<bool>((ref) {
  final sleeping = ref.watch(sleepProvider);
  final enableAnimations = ref.watch(settingsProvider.select((s) => s.enableAnimations));
  return enableAnimations && !sleeping;
}, debugLabel: 'animationProvider');

void setDefaultRouteTransition() {
  Routerino.transition = const _KazePageTransition();
}

// Routerino's built-in Material route reads Flutter's legacy theme. Use the
// same material_ui route as history so KazeMotionScope controls both directions.
class _KazePageTransition extends RouterinoTransition {
  const _KazePageTransition();

  @override
  PageRoute<T> getRoute<T, W extends Widget>(SimpleWidgetBuilder<W> builder) => MaterialPageRoute<T>(
    builder: (_) => builder(),
    settings: RouteSettings(name: W.toString()),
  );
}
