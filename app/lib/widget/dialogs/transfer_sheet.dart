import 'package:localsend_app/widget/animations/kaze_motion.dart';
import 'package:material_ui/material_ui.dart';

Future<T?> showTransferSheet<T>(BuildContext context, Widget child) async {
  // A pop resolves before the exit animation. Keep the sheet's inputs until its overlay is gone.
  Future<T?>? dismissed;
  final result = await showModalBottomSheet<T>(
    context: context,
    useSafeArea: true,
    isScrollControlled: true,
    showDragHandle: true,
    sheetAnimationStyle: KazeMotion.modal(context),
    builder: (context) {
      dismissed ??= ModalRoute.of<T>(context)?.completed;
      return SafeArea(top: false, child: child);
    },
  );
  await dismissed;
  return result;
}
