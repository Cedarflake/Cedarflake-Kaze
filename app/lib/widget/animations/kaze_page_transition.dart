// Modified by Cedarflake for Kaze: use the app's Material page transitions.
import 'package:material_ui/material_ui.dart';
import 'package:routerino/routerino.dart';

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
