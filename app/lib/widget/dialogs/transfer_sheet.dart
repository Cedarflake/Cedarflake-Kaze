import 'package:localsend_app/util/native/platform_check.dart';
import 'package:localsend_app/widget/animations/kaze_motion.dart';
import 'package:localsend_app/widget/dialogs/transfer_steps.dart';
import 'package:material_ui/material_ui.dart';

// Keep a tappable strip of the scrim above the sheet, even after rotation.
const transferSheetMaxHeightRatio = .9;

/// Keep the current panel when a form is reached from another transfer step.
Future<T?> openTransferPanel<T>(BuildContext context, Widget child) {
  if (!Theme.of(context).platform.isKazeMobile) return TransferSteps.open<T>(context, child);
  return TransferSteps.push<T>(context, child) ?? showTransferSheet<T>(context, child);
}

Future<T?> showTransferSheet<T>(BuildContext context, Widget child, {double minimumBottom = 0}) async {
  final route = transferSheetRoute<T>(context, child, minimumBottom: minimumBottom);
  final result = await Navigator.of(context).push(route);
  // A pop resolves before the exit animation. Keep the sheet's inputs until its overlay is gone.
  await route.completed;
  return result;
}

/// A receive editor needs its route before the first frame so the originating
/// request can retire that editor even when another request has taken focus.
ModalBottomSheetRoute<T> transferSheetRoute<T>(BuildContext context, Widget child, {double minimumBottom = 0}) {
  final labels = MaterialLocalizations.of(context);
  final theme = Theme.of(context);
  return ModalBottomSheetRoute<T>(
    capturedThemes: InheritedTheme.capture(from: context, to: Navigator.of(context).context),
    barrierLabel: labels.scrimLabel,
    barrierOnTapHint: labels.scrimOnTapHint(labels.bottomSheetLabel),
    modalBarrierColor: theme.bottomSheetTheme.modalBarrierColor ?? theme.colorScheme.scrim.withValues(alpha: .32),
    isScrollControlled: false,
    useSafeArea: true,
    scrollControlDisabledMaxHeightRatio: transferSheetMaxHeightRatio,
    showDragHandle: true,
    sheetAnimationStyle: KazeMotion.modal(context),
    builder: (_) => SafeArea(
      top: false,
      minimum: EdgeInsets.only(bottom: minimumBottom),
      child: TransferSteps(inSheet: true, child: child),
    ),
  );
}
