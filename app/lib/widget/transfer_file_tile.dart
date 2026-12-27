import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/model/cross_file.dart';
import 'package:localsend_app/util/message_preview.dart';
import 'package:localsend_app/widget/file_thumbnail.dart';
import 'package:localsend_app/widget/transfer_controls.dart';
import 'package:localsend_app/widget/workspace_surface.dart';
import 'package:localsend_isolates/model/file_type.dart';
import 'package:localsend_isolates/util/file_size_helper.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

String transferSelectionSummary(List<CrossFile> files) {
  final size = files.fold<int>(0, (total, file) => total + file.size);
  return '${t.sendTab.mobile.selected(n: files.length)} · ${size.asReadableFileSize}';
}

/// A draft can be edited or removed. Only an external share can be unchecked and rechecked.
class TransferFileTile extends StatelessWidget {
  const TransferFileTile.draft({required this.file, required this.onRemove, this.number, this.onEdit, super.key}) : checked = null, onChanged = null;

  const TransferFileTile.share({required this.file, required this.checked, required this.onChanged, super.key})
    : number = null,
      onRemove = null,
      onEdit = null;

  final CrossFile file;
  final Widget? number;
  final VoidCallback? onRemove;
  final VoidCallback? onEdit;
  final bool? checked;
  final ValueChanged<bool?>? onChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final short = WorkspaceSurface.hasCompactHeight(context);
    final message = file.fileType == FileType.text && file.bytes != null;
    final label = message ? createMessageLabel(file.bytes!) : file.name;
    final title = transferItemTitle(label, style: theme.textTheme.bodyLargeEmphasized, isMessage: message, tooltip: true);
    final details = Text(
      transferFileDetails(file.name, file.size.asReadableFileSize, isMessage: message),
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant),
    );
    final thumbnail = SmartFileThumbnail.fromCrossFile(file);
    if (checked != null) {
      return CheckboxListTile(
        shape: transferTileShape,
        contentPadding: const EdgeInsetsDirectional.only(start: 16, end: 4),
        horizontalTitleGap: 12,
        dense: short,
        value: checked!,
        secondary: thumbnail,
        title: title,
        subtitle: details,
        onChanged: onChanged,
      );
    }
    return ListTile(
      contentPadding: EdgeInsetsDirectional.only(start: 12, end: number == null ? 0 : 8),
      titleAlignment: ListTileTitleAlignment.center,
      horizontalTitleGap: 12,
      dense: short,
      leading: number == null ? thumbnail : Row(mainAxisSize: MainAxisSize.min, spacing: 12, children: [number!, thumbnail]),
      title: title,
      subtitle: details,
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (message && onEdit != null) IconButton(tooltip: t.general.edit, icon: const Icon(Symbols.edit_rounded), onPressed: onEdit),
          IconButton(tooltip: t.sendTab.selection.remove, icon: const Icon(Symbols.remove_circle_outline_rounded), onPressed: onRemove),
        ],
      ),
    );
  }
}
