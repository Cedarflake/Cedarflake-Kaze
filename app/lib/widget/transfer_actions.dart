import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/model/state/send/send_session_state.dart';
import 'package:localsend_app/model/state/server/receive_session_state.dart';
import 'package:localsend_app/provider/network/send_provider.dart';
import 'package:localsend_app/widget/workspace_surface.dart';
import 'package:localsend_isolates/model/file_status.dart';
import 'package:localsend_isolates/model/session_status.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';
import 'package:refena_flutter/refena_flutter.dart';

IconButton transferRetryButton({required VoidCallback? onPressed}) => IconButton(
  tooltip: t.progressPage.retry,
  icon: const Icon(Symbols.refresh_rounded),
  onPressed: onPressed,
);

/// The sender keeps a token only if this file can still use the original request.
Widget? transferFileRetryButton(BuildContext context, {required SessionState session, required String fileId, required FileStatus fileStatus}) {
  if (fileStatus != FileStatus.failed ||
      session is! SendSessionState ||
      session.status != SessionStatus.finishedWithErrors ||
      session.sendingTasks?.isNotEmpty == true) {
    return null;
  }
  final file = session.files[fileId];
  if (file == null || file.token == null) return null;
  return transferRetryButton(
    onPressed: () => context.notifier(sendProvider).retryFile(sessionId: session.sessionId, file: file),
  );
}

/// A null recipient label means the next step is picking devices, never sending blindly.
class TransferActions extends StatelessWidget {
  const TransferActions({
    required this.recipientLabel,
    required this.onSubmit,
    required this.onLink,
    this.allowPicker = true,
    super.key,
  });

  final String? recipientLabel;
  final bool allowPicker;
  final VoidCallback? onSubmit;
  final VoidCallback? onLink;

  @override
  Widget build(BuildContext context) {
    final compact = WorkspaceSurface.isCompact(context);
    final short = WorkspaceSurface.hasCompactHeight(context);
    final choose = recipientLabel == null && allowPicker;
    final label = recipientLabel ?? (choose ? t.sendTab.chooseDevice : t.sendTab.title);
    final size = short ? ButtonSizeVariant.small : ButtonSizeVariant.medium;
    final button = FilledButton.icon(
      onPressed: choose || recipientLabel != null ? onSubmit : null,
      style: FilledButton.styleFrom(
        sizeVariant: size,
        padding: EdgeInsets.symmetric(horizontal: compact ? 12 : 20),
      ),
      icon: Icon(choose ? Symbols.devices_rounded : Symbols.send_rounded, fill: choose ? 0 : 1),
      label: TransferActionLabel(label: label, choosing: choose),
    );
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      spacing: 8,
      children: [
        IconButton.filledTonal(
          tooltip: t.sendTab.sendModes.link,
          style: IconButton.styleFrom(sizeVariant: size, shapeVariant: ButtonShapeVariant.square),
          icon: const Icon(Symbols.link_rounded),
          onPressed: onLink,
        ),
        if (compact)
          Expanded(child: button)
        else
          Flexible(
            child: ConstrainedBox(constraints: const BoxConstraints(maxWidth: 360), child: button),
          ),
      ],
    );
  }
}

class TransferActionLabel extends StatelessWidget {
  const TransferActionLabel({required this.label, this.choosing = false, super.key});

  final bool choosing;

  final String label;

  @override
  Widget build(BuildContext context) {
    final large = WorkspaceSurface.hasLargeText(context);
    return Tooltip(
      message: label,
      excludeFromSemantics: true,
      child: Text(
        large && !choosing ? t.sendTab.title : label,
        semanticsLabel: label,
        maxLines: large && choosing ? 2 : 1,
        overflow: TextOverflow.ellipsis,
        textAlign: TextAlign.center,
      ),
    );
  }
}
