import 'dart:convert';

import 'package:localsend_app/model/cross_file.dart';
import 'package:localsend_app/provider/selection/selected_sending_files_provider.dart';
import 'package:localsend_app/util/native/platform_check.dart';
import 'package:localsend_app/widget/dialogs/message_input_dialog.dart';
import 'package:localsend_app/widget/dialogs/transfer_sheet.dart';
import 'package:localsend_app/widget/kaze_list_item.dart';
import 'package:localsend_app/widget/transfer_file_tile.dart';
import 'package:material_ui/material_ui.dart';
import 'package:refena_flutter/refena_flutter.dart';

class PendingFileList extends StatelessWidget {
  const PendingFileList({required this.files, super.key});

  final List<CrossFile> files;

  Future<void> _edit(BuildContext context, CrossFile file) async {
    // The route and draft survive a pane change, but a visible list row may not.
    final route = ModalRoute.of(context);
    final owner = context.ref.container;
    final original = utf8.decode(file.bytes!, allowMalformed: true);
    final text = await openTransferPanel<String>(context, MessageInputDialog(initialText: original));
    if (text == null || text == original || route?.isCurrent != true || owner.disposed) return;
    final index = owner.read(selectedSendingFilesProvider).indexWhere((candidate) => identical(candidate, file));
    if (index != -1) owner.redux(selectedSendingFilesProvider).dispatch(UpdateMessageAction(message: text, index: index));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final numberStyle = theme.textTheme.labelLarge!.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
      fontWeight: MediaQuery.boldTextOf(context) ? FontWeight.bold : null,
      fontFeatures: const [FontFeature.tabularFigures()],
    );
    final numbered = theme.platform.isKazeDesktop;
    final numberWidth = numbered
        ? TextPainter.computeWidth(
            text: TextSpan(text: files.length.toString(), style: numberStyle),
            textDirection: Directionality.of(context),
            locale: Localizations.maybeLocaleOf(context),
            textScaler: MediaQuery.textScalerOf(context),
          ).ceilToDouble()
        : null;
    return SliverList.builder(
      itemCount: files.length,
      itemBuilder: (context, index) {
        final file = files[index];
        return KazeListItem(
          key: ObjectKey(file),
          index: index,
          count: files.length,
          child: TransferFileTile.draft(
            file: file,
            number: numberWidth == null
                ? null
                : SizedBox(
                    width: numberWidth,
                    child: Text('${index + 1}', style: numberStyle, textAlign: TextAlign.end, maxLines: 1),
                  ),
            onEdit: () => _edit(context, file),
            onRemove: () {
              final current = context.read(selectedSendingFilesProvider);
              final position = identical(current, files) ? index : current.indexWhere((candidate) => identical(candidate, file));
              if (position >= 0) context.redux(selectedSendingFilesProvider).dispatch(RemoveSelectedFileAction(position));
            },
          ),
        );
      },
    );
  }
}
