import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/model/send_mode.dart';
import 'package:localsend_app/model/workspace/home_tab.dart';
import 'package:localsend_app/pages/tabs/mobile_transfer.dart';
import 'package:localsend_app/pages/tabs/pending_file_list.dart';
import 'package:localsend_app/pages/tabs/send_tab_vm.dart';
import 'package:localsend_app/pages/tabs/transfer_device_pane.dart';
import 'package:localsend_app/provider/network/send_provider.dart';
import 'package:localsend_app/provider/receive_history_provider.dart';
import 'package:localsend_app/provider/selection/desktop_recipient_provider.dart';
import 'package:localsend_app/provider/selection/selected_sending_files_provider.dart';
import 'package:localsend_app/provider/workspace_provider.dart';
import 'package:localsend_app/util/file_type_ext.dart';
import 'package:localsend_app/util/native/open_folder.dart';
import 'package:localsend_app/util/native/platform_check.dart';
import 'package:localsend_app/util/ui/file_picker.dart';
import 'package:localsend_app/util/ui/history_entry_presentation.dart';
import 'package:localsend_app/util/ui/open_file.dart';
import 'package:localsend_app/widget/animations/kaze_motion.dart';
import 'package:localsend_app/widget/dialogs/recipient_picker.dart';
import 'package:localsend_app/widget/transfer_actions.dart';
import 'package:localsend_app/widget/transfer_activity.dart';
import 'package:localsend_app/widget/transfer_controls.dart';
import 'package:localsend_app/widget/transfer_file_tile.dart';
import 'package:localsend_app/widget/transfer_menu_button.dart';
import 'package:localsend_app/widget/workspace_surface.dart';
import 'package:localsend_isolates/model/device.dart';
import 'package:localsend_isolates/util/file_size_helper.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';
import 'package:refena_flutter/refena_flutter.dart';

class TransferWorkspace extends StatelessWidget {
  final SendTabVm vm;
  final List<Device> recipients;
  final Widget Function(Device) deviceTile;
  final Widget scanButton;

  const TransferWorkspace({required this.vm, required this.recipients, required this.deviceTile, required this.scanButton});

  Future<void> _send(BuildContext context) async {
    Future<void> sendTo(List<Device> targets) =>
        targets.length == 1 ? vm.onTapDevice(context, targets.single) : sendBatch(context, vm.selectedFiles, targets);
    final now = context.read(sendTabVmProvider);
    final selection = context.read(desktopRecipientProvider);
    if (!identical(now.selectedFiles, vm.selectedFiles)) return;
    if (recipients.isNotEmpty) {
      final active = selection.recheck(recipients, now.nearbyDevices);
      if (active.isNotEmpty) await sendTo(active);
      return;
    }
    if (selection.resolve(now.nearbyDevices).isNotEmpty ||
        now.favoriteDevices.any((favorite) => selection.fingerprints.contains(favorite.fingerprint))) {
      return;
    }
    final picked = await chooseRecipients(context, files: vm.selectedFiles, scanButton: scanButton);
    if (!context.mounted || picked == null) return;
    await Future.wait([
      context.notifier(desktopRecipientProvider).replace(picked.draft.selection),
      if (picked.targets.isNotEmpty) sendTo(picked.targets),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    if (Theme.of(context).platform.isKazeMobile) {
      return MobileDevicesPage(vm: vm, scanButton: scanButton);
    }
    final selected = vm.selectedFiles.isNotEmpty;
    final selection = context.watch(desktopRecipientProvider);
    final hasRemembered = vm.favoriteDevices.any((favorite) => selection.fingerprints.contains(favorite.fingerprint));
    final receiving = workspaceReceiveSession(context);
    final sending = context.watch(sendProvider).values;
    final busy = receiving != null || sending.isNotEmpty;
    final files = vm.selectedFiles;
    final batch = context.watch(currentReceiveBatchProvider);
    void pick(FilePickerOption option) => context.global.dispatchAsync(PickFileAction(option: option, context: context));
    final content = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (!busy)
          Padding(
            padding: transferPaneHeaderPadding,
            child: TransferSectionHeader(
              title: selected ? t.sendTab.selection.pending : t.sendTab.chooseContent,
              actions: [
                if (selected)
                  Flexible(
                    flex: 2,
                    fit: FlexFit.tight,
                    child: OverflowBar(
                      alignment: MainAxisAlignment.end,
                      overflowAlignment: OverflowBarAlignment.end,
                      children: [
                        _ReplaceContentButton(onPick: pick),
                        if (files.length > 1)
                          TextButton(
                            onPressed: () => context.redux(selectedSendingFilesProvider).dispatch(ClearSelectionAction()),
                            child: Text(t.sendTab.selection.clear),
                          ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        Expanded(
          child: CustomScrollView(
            key: busy ? ValueKey((receiving?.sessionId, sending.firstOrNull?.sessionId)) : const ValueKey('transfer-content'),
            slivers: [
              SliverPadding(
                padding: EdgeInsets.fromLTRB(20, busy ? 12 : 0, 20, 16),
                sliver: SliverMainAxisGroup(
                  slivers: [
                    if (receiving != null) TransferSection(key: ValueKey(receiving.sessionId), receive: receiving),
                    for (final session in sending) TransferSection(key: ValueKey(session.sessionId), send: session),
                    if (!busy) ...[
                      SliverToBoxAdapter(
                        child: FileSources(showDropArea: !selected, hasReceipts: batch.isNotEmpty, onPick: pick),
                      ),
                      if (selected) PendingFileList(files: files) else if (batch.isNotEmpty) const _DesktopActivity(),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
        if (selected && !busy)
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
            child: Row(
              spacing: 12,
              children: [
                Expanded(
                  child: Text(
                    transferSelectionSummary(files),
                    style: Theme.of(context).textTheme.titleSmallEmphasized,
                  ),
                ),
                Flexible(
                  flex: 2,
                  child: TransferActions(
                    submitKey: SendActionKey(files, recipients),
                    recipientLabel: recipients.isEmpty ? null : sendLabel(vm, recipients),
                    allowPicker: !hasRemembered,
                    onSubmit: () => _send(context),
                    onLink: () => vm.onTapSendMode(context, SendMode.link),
                  ),
                ),
              ],
            ),
          ),
      ],
    );

    return TransferPanes(
      devices: TransferDevicePane(
        vm: vm,
        busy: busy,
        deviceTile: deviceTile,
        scanButton: scanButton,
        wasSelected: selection.fingerprints.contains,
        onAddress: () => vm.onTapAddress(context),
      ),
      content: content,
    );
  }
}

const _sources = [FilePickerOption.file, FilePickerOption.folder, FilePickerOption.text, FilePickerOption.clipboard];

class _ReplaceContentButton extends StatelessWidget {
  const _ReplaceContentButton({required this.onPick});
  final ValueChanged<FilePickerOption> onPick;

  @override
  Widget build(BuildContext context) => TransferMenuButton(
    label: t.sendTab.replaceContent,
    menuChildren: [
      for (final option in _sources)
        MenuItemButton(
          onPressed: () => onPick(option),
          leadingIcon: Icon(option.icon),
          child: Text(option.label),
        ),
    ],
    button: (focus, toggle, _) => TextButton.icon(
      focusNode: focus,
      onPressed: toggle,
      icon: const Icon(Symbols.swap_horiz_rounded),
      label: Text(t.sendTab.replaceContent),
    ),
  );
}

class FileSources extends StatelessWidget {
  final bool showDropArea;
  final bool hasReceipts;
  final ValueChanged<FilePickerOption> onPick;

  const FileSources({required this.onPick, this.showDropArea = true, this.hasReceipts = false});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SpringProgress(
      active: showDropArea,
      builder: (context, value, child) {
        if (value <= 0) return const SizedBox.shrink();
        return SizeTransition(
          alignment: Alignment.topCenter,
          sizeFactor: AlwaysStoppedAnimation(value.clamp(0, 1)),
          child: ExcludeFocus(
            excluding: !showDropArea,
            child: IgnorePointer(ignoring: !showDropArea, child: child),
          ),
        );
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ConstrainedBox(
            constraints: BoxConstraints(minHeight: hasReceipts ? 168 : (MediaQuery.sizeOf(context).height * .4).clamp(220.0, 400.0)),
            child: TransferBanner(
              title: t.sendTab.dropHere,
              icon: Symbols.upload_file_rounded,
              subtitle: Text(
                t.sendTab.selection.pasteHint(shortcut: theme.platform == TargetPlatform.macOS ? '⌘ V' : 'Ctrl + V'),
                style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onPrimaryContainer),
                textAlign: TextAlign.center,
              ),
              onTap: () => onPick(FilePickerOption.file),
            ),
          ),
          const SizedBox(height: 16),
          TransferSourceGroup.files(options: _sources, onPick: onPick),
        ],
      ),
    );
  }
}

class _DesktopActivity extends StatelessWidget {
  const _DesktopActivity();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final batch = context.watch(currentReceiveBatchProvider);
    return SliverToBoxAdapter(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: 20),
          Text(t.sendTab.currentBatch, style: theme.textTheme.titleMediumEmphasized),
          for (final entry in batch)
            ListTile(
              shape: transferTileShape,
              // IconButton's own 4 dp inset makes the actual trailing control
              // align with the 12 dp leading content inset.
              contentPadding: const EdgeInsetsDirectional.fromSTEB(12, 0, 8, 0),
              titleAlignment: ListTileTitleAlignment.center,
              leading: Icon(entry.fileType.icon, color: theme.colorScheme.primary),
              title: transferItemTitle(entry.itemName, style: theme.textTheme.bodyLarge, isMessage: entry.isMessage),
              subtitle: Text(
                transferFileDetails(entry.fileName, '${entry.senderAlias} · ${entry.fileSize.asReadableFileSize}', isMessage: entry.isMessage),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              onTap: () => context.read(homePageControllerProvider).changeTab(HomeTab.history),
              trailing: switch (StoredFileRevealTarget.fromPath(entry.path)) {
                final target? => IconButton(
                  tooltip: t.receiveHistoryPage.entryActions.showInFolder,
                  icon: const Icon(Symbols.folder_open_rounded),
                  onPressed: () => revealTransferFile(context, target),
                ),
                null => null,
              },
            ),
        ],
      ),
    );
  }
}
