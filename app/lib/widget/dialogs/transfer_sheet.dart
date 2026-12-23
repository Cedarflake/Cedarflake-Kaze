import 'package:localsend_app/widget/animations/kaze_motion.dart';
import 'package:material_ui/material_ui.dart';

// Keep a tappable strip of the scrim above the sheet, even after rotation.
const transferSheetMaxHeightRatio = .9;

Future<T?> showTransferSheet<T>(BuildContext context, Widget child, {double minimumBottom = 0}) async {
  // A pop resolves before the exit animation. Keep the sheet's inputs until its overlay is gone.
  Future<T?>? dismissed;
  final result = await showModalBottomSheet<T>(
    context: context,
    useSafeArea: true,
    scrollControlDisabledMaxHeightRatio: transferSheetMaxHeightRatio,
    showDragHandle: true,
    sheetAnimationStyle: KazeMotion.modal(context),
    builder: (context) {
      dismissed ??= ModalRoute.of<T>(context)?.completed;
      return SafeArea(
        top: false,
        minimum: EdgeInsets.only(bottom: minimumBottom),
        child: child,
      );
    },
  );
  await dismissed;
  return result;
}
