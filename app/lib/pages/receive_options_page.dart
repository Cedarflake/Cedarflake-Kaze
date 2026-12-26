// Modified by Cedarflake for Kaze: show the system destination label.
import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/pages/receive_page.dart';
import 'package:localsend_app/provider/network/server/server_provider.dart';
import 'package:localsend_app/provider/selection/selected_receiving_files_provider.dart';
import 'package:localsend_app/util/file_type_ext.dart';
import 'package:localsend_app/util/native/directories.dart';
import 'package:localsend_app/util/native/platform_check.dart';
import 'package:localsend_app/util/ui/directory_picker.dart';
import 'package:localsend_app/util/ui/transfer_prompt_routes.dart';
import 'package:localsend_app/widget/custom_checkbox.dart';
import 'package:localsend_app/widget/dialogs/file_name_input_dialog.dart';
import 'package:localsend_app/widget/dialogs/quick_actions_dialog.dart';
import 'package:localsend_app/widget/kaze_list_item.dart';
import 'package:localsend_app/widget/responsive_list_view.dart';
import 'package:localsend_app/widget/settings_section.dart';
import 'package:localsend_app/widget/transfer_controls.dart';
import 'package:localsend_isolates/model/session_status.dart';
import 'package:localsend_isolates/util/file_size_helper.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';
import 'package:refena_flutter/refena_flutter.dart';

class ReceiveOptionsPage extends StatelessWidget {
  final ReceivePageVm vm;

  const ReceiveOptionsPage(this.vm);

  @override
  Widget build(BuildContext context) {
    final ref = context.ref;
    final receiveSession = ref.watch(serverProvider.select((s) => s?.session));
    if (!vm.isCurrentRequest ||
        receiveSession == null ||
        receiveSession.sessionId != vm.sessionId ||
        receiveSession.status != SessionStatus.waiting) {
      return const SizedBox.shrink();
    }
    final selectState = ref.watch(selectedReceivingFilesProvider);
    final route = ModalRoute.of(context);
    bool isLive() {
      if (!context.mounted || route?.isActive != true || !vm.isCurrentRequest) return false;
      final current = ref.read(serverProvider)?.session;
      return current?.sessionId == vm.sessionId && current?.status == SessionStatus.waiting;
    }

    bool isCurrent() => route?.isCurrent == true && isLive();

    final selection = ref.notifier(selectedReceivingFilesProvider);
    final sessionId = receiveSession.sessionId;
    final allowsGallery = !receiveSession.containsDirectories;
    final canPick = checkPlatformWithFileSystem();
    final largeText = MediaQuery.textScalerOf(context).scale(16) > 22;
    final insets = EdgeInsetsDirectional.only(start: SettingsRowLayout.padding(context).left, end: 4);

    Future<void> pickFolder() async {
      if (!isCurrent()) return;
      final directory = await pickDirectoryForApp(ref);
      if (directory != null && isCurrent()) ref.notifier(serverProvider).setSessionDestinationDir(sessionId, directory);
    }

    Future<void> rename(String id, String original) async {
      if (!isCurrent()) return;
      final name = ref.read(selectedReceivingFilesProvider)[id];
      if (name == null) return;
      final result = await showReceiveEditor<String>(
        context,
        sessionId,
        (_) => FileNameInputDialog(originalName: original, initialName: name),
      );
      if (result != null && isCurrent() && ref.read(selectedReceivingFilesProvider)[id] == name) selection.rename(id, result);
    }

    return Scaffold(
      appBar: AppBar(title: Text(t.receiveOptionsPage.title)),
      body: ResponsiveListView.builder(
        maxWidth: 720,
        padding: transferDetailPadding,
        tabletPadding: transferWideDetailPadding,
        itemCount: vm.files.length + 1,
        itemBuilder: (context, index) {
          if (index == 0) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                KazeListGroup(
                  children: [
                    DestinationFolderSetting(
                      label: t.receiveOptionsPage.destination,
                      description: canPick ? destinationLabel(receiveSession.destinationDirectory) : t.receiveOptionsPage.appDirectory,
                      onChoose: canPick ? pickFolder : null,
                    ),
                    if (checkPlatformWithGallery())
                      SettingsSwitch(
                        icon: Symbols.photo_library_rounded,
                        label: t.receiveOptionsPage.saveToGallery,
                        description: allowsGallery ? null : t.receiveOptionsPage.saveToGalleryOff,
                        value: allowsGallery && receiveSession.saveToGallery,
                        onChanged: !allowsGallery
                            ? null
                            : (enabled) {
                                if (isCurrent()) ref.notifier(serverProvider).setSessionSaveToGallery(sessionId, enabled);
                              },
                      ),
                  ],
                ),
                const SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsetsDirectional.only(start: 4, end: 4, bottom: 8),
                  child: TransferSectionHeader(
                    title: t.general.files,
                    detail: t.receiveOptionsPage.selected(selected: selectState.length, total: vm.files.length),
                    actions: [
                      TransferTileSlot(
                        child: IconButton(
                          tooltip: t.dialogs.quickActions.title,
                          onPressed: selectState.isEmpty
                              ? null
                              : () async {
                                  if (!isCurrent()) return;
                                  await showReceiveEditor<void>(context, sessionId, (_) => QuickActionsDialog(canApply: isLive));
                                },
                          icon: const Icon(Symbols.format_list_numbered_rounded),
                        ),
                      ),
                      TransferTileSlot(
                        child: IconButton(
                          tooltip: t.general.reset,
                          onPressed: () {
                            if (isCurrent()) selection.setFiles(vm.files);
                          },
                          icon: const Icon(Symbols.undo_rounded),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            );
          }
          final file = vm.files[index - 1];
          final name = selectState[file.id];
          final renamed = name != null && name != file.fileName;
          final details = [
            if (name == null) t.receiveOptionsPage.skipped,
            file.size.asReadableFileSize,
            if (renamed) t.dialogs.fileNameInput.original(original: file.fileName),
          ];
          final theme = Theme.of(context);
          return KazeListItem(
            index: index - 1,
            count: vm.files.length,
            child: ListTile(
              shape: transferTileShape,
              titleAlignment: ListTileTitleAlignment.center,
              contentPadding: insets,
              minLeadingWidth: 24,
              horizontalTitleGap: SettingsRowLayout.gap(context),
              leading: SettingsRowLayout.hideLeading(context) ? null : Icon(file.fileType.icon),
              title: TransferFileName(name ?? file.fileName),
              subtitle: Text(
                details.join(' · '),
                style: renamed ? theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.primary) : null,
                maxLines: largeText ? 2 : 1,
                overflow: TextOverflow.ellipsis,
              ),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TransferTileSlot(
                    child: IconButton(
                      tooltip: t.dialogs.fileNameInput.title,
                      icon: const Icon(Symbols.edit_rounded),
                      onPressed: name == null ? null : () => rename(file.id, file.fileName),
                    ),
                  ),
                  TransferTileSlot(
                    child: Semantics(
                      label: name ?? file.fileName,
                      child: CustomCheckbox(
                        value: name != null,
                        onChanged: (selected) {
                          if (!isCurrent()) return;
                          if (selected == true) {
                            selection.select(file);
                          } else {
                            selection.unselect(file.id);
                          }
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
