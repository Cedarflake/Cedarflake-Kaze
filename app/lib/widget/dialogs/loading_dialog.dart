import 'dart:async';

import 'package:localsend_app/widget/animations/kaze_motion.dart';
import 'package:localsend_app/widget/loading_content.dart';
import 'package:material_ui/material_ui.dart';

class LoadingDialog extends StatelessWidget {
  const LoadingDialog({super.key});

  static Future<T> during<T>(NavigatorState? navigator, Future<T> work) async {
    DialogRoute<void>? route;
    final timer = Timer(loadingDelay, () {
      if (navigator == null || !navigator.mounted) return;
      final context = navigator.context;
      final dialog = DialogRoute<void>(
        context: context,
        animationStyle: KazeMotion.modal(context),
        barrierDismissible: false,
        builder: (_) => const LoadingDialog(),
      );
      route = dialog;
      unawaited(navigator.push(dialog));
    });
    try {
      return await work;
    } finally {
      timer.cancel();
      final dialog = route;
      if (dialog != null && dialog.isActive) {
        if (dialog.isCurrent) {
          dialog.navigator?.pop();
        } else {
          dialog.navigator?.removeRoute(dialog);
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) => PopScope(
    canPop: false,
    child: Center(
      child: TickerMode(enabled: !KazeMotion.reduced(context), child: const LoadingIndicator.contained()),
    ),
  );
}
