// Modified by Cedarflake for Kaze: identify inaccessible documents by their selected name.
import 'dart:convert';

import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/provider/selection/selected_sending_files_provider.dart';
import 'package:localsend_app/util/message_preview.dart';
import 'package:localsend_app/util/ui/nav_bar_padding.dart';
import 'package:localsend_app/util/ui/open_file.dart';
import 'package:localsend_app/widget/dialogs/message_input_dialog.dart';
import 'package:localsend_app/widget/file_thumbnail.dart';
import 'package:localsend_app/widget/responsive_list_view.dart';
import 'package:localsend_isolates/model/file_type.dart';
import 'package:localsend_isolates/util/file_size_helper.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';
import 'package:refena_flutter/refena_flutter.dart';
import 'package:routerino/routerino.dart';

class SelectedFilesPage extends StatelessWidget {
  const SelectedFilesPage();

  @override
  Widget build(BuildContext context) {
    final ref = context.ref;
    final selectedFiles = ref.watch(selectedSendingFilesProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(t.sendTab.selection.title),
      ),
      body: ResponsiveListView.single(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        tabletPadding: const EdgeInsets.symmetric(horizontal: 15),
        child: CustomScrollView(
          slivers: [
            const SliverToBoxAdapter(
              child: SizedBox(height: 15),
            ),
            SliverToBoxAdapter(
              child: Row(
                children: [
                  const SizedBox(width: 5),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(t.sendTab.selection.files(files: selectedFiles.length)),
                        Text(t.sendTab.selection.size(size: selectedFiles.fold(0, (prev, curr) => prev + curr.size).asReadableFileSize)),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Align(
                      alignment: AlignmentDirectional.centerEnd,
                      child: FilledButton(
                        onPressed: () {
                          if (!identical(ref.read(selectedSendingFilesProvider), selectedFiles)) return;
                          ref.redux(selectedSendingFilesProvider).dispatch(ClearSelectionAction());
                          context.popUntilRoot();
                        },
                        child: Text(t.sendTab.selection.clear, textAlign: TextAlign.center),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SliverToBoxAdapter(
              child: SizedBox(height: 10),
            ),
            SliverList(
              delegate: SliverChildBuilderDelegate(
                childCount: selectedFiles.length,
                (context, index) {
                  final file = selectedFiles[index];

                  // In-memory text is a message typed or pasted by the user.
                  // Only its start is decoded for the label, so large text stays cheap to lay out.
                  final messageBytes = file.fileType == FileType.text ? file.bytes : null;

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(16),
                      splashColor: Colors.transparent,
                      splashFactory: NoSplash.splashFactory,
                      highlightColor: Colors.transparent,
                      hoverColor: Colors.transparent,
                      onTap: file.path != null ? () => openFile(context, file.fileType, file.path!, fileName: file.name, received: false) : null,
                      child: Card(
                        child: Padding(
                          padding: const EdgeInsets.all(10),
                          child: Row(
                            children: [
                              SmartFileThumbnail.fromCrossFile(file),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      messageBytes != null ? '"${createMessageLabel(messageBytes)}"' : file.name,
                                      maxLines: 1,
                                      overflow: TextOverflow.fade,
                                      softWrap: false,
                                    ),
                                    Text(file.size.asReadableFileSize, style: Theme.of(context).textTheme.bodySmall),
                                  ],
                                ),
                              ),
                              if (messageBytes != null)
                                IconButton(
                                  tooltip: t.general.edit,
                                  onPressed: () async {
                                    final owner = ref.container;
                                    final route = ModalRoute.of(context);
                                    final original = utf8.decode(messageBytes, allowMalformed: true);
                                    final result = await showDialog<String>(
                                      context: context,
                                      builder: (_) => MessageInputDialog(initialText: original),
                                    );
                                    if (result == null || result == original || owner.disposed || route?.isCurrent != true) return;
                                    owner.redux(selectedSendingFilesProvider).dispatch(UpdateMessageAction(message: result, original: file));
                                  },
                                  icon: const Icon(Symbols.edit_rounded),
                                ),
                              IconButton(
                                tooltip: t.sendTab.selection.remove,
                                onPressed: () {
                                  ref.redux(selectedSendingFilesProvider).dispatch(RemoveSelectedFileAction(file));
                                  if (ref.read(selectedSendingFilesProvider).isEmpty) {
                                    context.popUntilRoot();
                                  }
                                },
                                icon: const Icon(Symbols.remove_circle_outline_rounded),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            SliverToBoxAdapter(
              child: SizedBox(height: 15 + getNavBarPadding(context)),
            ),
          ],
        ),
      ),
    );
  }
}
