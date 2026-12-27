import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/model/persistence/receive_history_entry.dart';
import 'package:localsend_app/model/received_content.dart';
import 'package:localsend_app/util/ui/history_entry_presentation.dart';
import 'package:localsend_app/widget/dialogs/transfer_steps.dart';
import 'package:localsend_isolates/util/file_size_helper.dart';
import 'package:material_ui/material_ui.dart';

class FileInfoDialog extends StatelessWidget {
  final ReceiveHistoryEntry entry;

  const FileInfoDialog({required this.entry, super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final labels = t.dialogs.fileInfo;
    final labelStyle = theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant);
    final stacked = MediaQuery.textScalerOf(context).scale(14) > 20;
    final fields = [
      if (!entry.isMessage) (labels.fileName, ReceivedContent.displayName(entry.itemName)),
      if (entry.locationLabel case final location?) (labels.path, location),
      (labels.size, entry.fileSize.asReadableFileSize),
      (entry.isOutgoing ? t.settingsTab.network.alias : labels.sender, ReceivedContent.displayName(entry.senderAlias)),
      (labels.time, entry.timestampString(context)),
    ];
    TableRow row(String label, String value) => TableRow(
      children: [
        Padding(
          padding: const EdgeInsetsDirectional.only(end: 12, bottom: 8),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 120),
            child: Text(label, style: labelStyle),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: SelectableText(value, style: theme.textTheme.bodyMedium),
        ),
      ],
    );

    return TransferForm(
      constraints: TransferForm.deviceConstraints(context),
      title: Text(labels.title),
      content: SizedBox(
        width: 400,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (stacked)
              for (final (label, value) in fields) ...[
                Text(label, style: labelStyle),
                Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: SelectableText(value, style: theme.textTheme.bodyLarge),
                ),
              ]
            else
              Table(
                columnWidths: const {0: IntrinsicColumnWidth()},
                children: [for (final (label, value) in fields) row(label, value)],
              ),
            if (entry.isMessage && (entry.isOutgoing || entry.received)) SelectableText(entry.fileName),
            if (entry.incomingOutcome != null || entry.clipboardFile) Text(entry.receiveResult, style: labelStyle),
          ],
        ),
      ),
      actions: [TextButton(onPressed: () => TransferSteps.finish(context), child: Text(t.general.close))],
    );
  }
}
