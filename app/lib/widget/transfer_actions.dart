import 'package:flutter/foundation.dart' show setEquals;
import 'package:localsend_app/feature/selection/domain/recipient_selection.dart';
import 'package:localsend_app/feature/transfer/application/upload_attempt.dart';
import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/model/cross_file.dart';
import 'package:localsend_app/model/state/send/send_session_state.dart';
import 'package:localsend_app/model/state/server/receive_session_state.dart';
import 'package:localsend_app/provider/network/send_provider.dart';
import 'package:localsend_app/widget/workspace_surface.dart';
import 'package:localsend_isolates/model/device.dart';
import 'package:localsend_isolates/model/file_status.dart';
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
  if (session is! SendSessionState) return null;
  final file = session.retryableFile(fileId, fileStatus);
  if (file == null) return null;
  return transferRetryButton(
    onPressed: () => context.read(outgoingSessionsProvider).retryFile(sessionId: session.sessionId, file: file),
  );
}

/// InkWell uses the current callback on pointer up. Cancel a pending press when
/// the draft or the destinations change, but not when a peer moves or is renamed.
class SendActionKey extends LocalKey {
  SendActionKey(this._files, Iterable<Device> targets) {
    final selection = RecipientSelection.fromDevices(targets);
    _identities = {...selection.fingerprints, ...selection.temporary.map(ObjectKey.new)};
  }

  final List<CrossFile> _files;
  late final Set<Object> _identities;

  @override
  bool operator ==(Object other) => other is SendActionKey && identical(_files, other._files) && setEquals(_identities, other._identities);

  @override
  int get hashCode => Object.hash(identityHashCode(_files), Object.hashAllUnordered(_identities));
}

/// A null recipient label means the next step is picking devices, never sending blindly.
class TransferActions extends StatelessWidget {
  const TransferActions({
    required this.submitKey,
    required this.recipientLabel,
    required this.onSubmit,
    required this.onLink,
    this.allowPicker = true,
    super.key,
  });

  final SendActionKey submitKey;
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
      key: submitKey,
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
