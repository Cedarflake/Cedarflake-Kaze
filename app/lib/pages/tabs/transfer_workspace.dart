import 'dart:convert';

import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/model/cross_file.dart';
import 'package:localsend_app/model/send_mode.dart';
import 'package:localsend_app/pages/home_page.dart';
import 'package:localsend_app/pages/home_page_controller.dart';
import 'package:localsend_app/pages/tabs/mobile_transfer.dart';
import 'package:localsend_app/pages/tabs/send_tab_vm.dart';
import 'package:localsend_app/pages/troubleshoot_page.dart';
import 'package:localsend_app/provider/network/send_provider.dart';
import 'package:localsend_app/provider/receive_history_provider.dart';
import 'package:localsend_app/provider/selection/desktop_recipient_provider.dart';
import 'package:localsend_app/provider/selection/selected_sending_files_provider.dart';
import 'package:localsend_app/util/favorites.dart';
import 'package:localsend_app/util/file_type_ext.dart';
import 'package:localsend_app/util/message_preview.dart';
import 'package:localsend_app/util/native/file_picker.dart';
import 'package:localsend_app/util/native/open_folder.dart';
import 'package:localsend_app/util/native/platform_check.dart';
import 'package:localsend_app/widget/animations/kaze_motion.dart';
import 'package:localsend_app/widget/dialogs/desktop_recipient_dialog.dart';
import 'package:localsend_app/widget/dialogs/message_input_dialog.dart';
import 'package:localsend_app/widget/file_thumbnail.dart';
import 'package:localsend_app/widget/loading_content.dart';
import 'package:localsend_app/widget/transfer_activity.dart';
import 'package:localsend_app/widget/transfer_controls.dart';
import 'package:localsend_app/widget/workspace_surface.dart';
import 'package:localsend_isolates/model/device.dart';
import 'package:localsend_isolates/model/file_type.dart';
import 'package:localsend_isolates/util/file_size_helper.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path/path.dart' as p;
import 'package:refena_flutter/refena_flutter.dart';
import 'package:routerino/routerino.dart';

class TransferWorkspace extends StatelessWidget {
  final SendTabVm vm;
  final List<Device> recipients;
  final Widget Function(Device) deviceTile;
  final Widget scanButton;

  const TransferWorkspace({required this.vm, required this.recipients, required this.deviceTile, required this.scanButton});

  Future<void> _send(BuildContext context) async {
    Future<void> sendTo(List<Device> targets) =>
        targets.length == 1 ? vm.onTapDevice(context, targets.single) : sendBatch(context, vm.selectedFiles, targets);
    if (recipients.isNotEmpty) return sendTo(recipients);
    final picked = await showDialog<List<Device>>(
      context: context,
      animationStyle: KazeMotion.modal(context),
      builder: (_) => DesktopRecipientDialog(files: vm.selectedFiles, scanButton: scanButton),
    );
    if (!context.mounted || picked == null || picked.isEmpty) return;
    final selection = DesktopRecipients.fromDevices(picked);
    final current = context.read(sendTabVmProvider);
    if (!identical(current.selectedFiles, vm.selectedFiles) || context.read(sendProvider).isNotEmpty) return;
    final targets = selection.resolve(current.nearbyDevices);
    if (targets.length != picked.length) return;
    await Future.wait([context.notifier(desktopRecipientProvider).replace(selection), sendTo(targets)]);
  }

  @override
  Widget build(BuildContext context) {
    if (Theme.of(context).platform.isKazeMobile) {
      return MobileDevicesPage(vm: vm);
    }
    final selected = vm.selectedFiles.isNotEmpty;
    final receiving = workspaceReceiveSession(context);
    final sending = context.watch(sendProvider).values;
    final busy = receiving != null || sending.isNotEmpty;
    final picker = FileSources(
      showDropArea: !selected,
      onPick: (option) => context.global.dispatchAsync(PickFileAction(option: option, context: context)),
    );
    final pickContent = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TransferSectionHeader(
          title: selected ? t.sendTab.selection.pending : t.sendTab.chooseContent,
          actions: [
            if (selected) ...[
              IconButton(
                tooltip: t.sendTab.sendModes.link,
                onPressed: () => vm.onTapSendMode(context, SendMode.link),
                icon: const Icon(Symbols.link_rounded),
              ),
              const SizedBox(width: 8),
              _DesktopSendButton(vm, recipients, onSend: () => _send(context)),
            ],
          ],
        ),
        const SizedBox(height: 12),
        picker,
      ],
    );
    final content = CustomScrollView(
      key: busy ? ValueKey((receiving?.sessionId, sending.firstOrNull?.sessionId)) : const ValueKey('transfer-content'),
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
          sliver: SliverMainAxisGroup(
            slivers: [
              if (receiving != null) TransferSection(key: ValueKey(receiving.sessionId), receive: receiving),
              for (final session in sending) TransferSection(key: ValueKey(session.sessionId), send: session),
              if (!busy) ...[
                SliverToBoxAdapter(child: pickContent),
                if (selected) PendingFileList(files: vm.selectedFiles) else const _DesktopActivity(),
              ],
            ],
          ),
        ),
      ],
    );

    return TransferPanes(
      devices: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(8, 12, 8, 16),
              children: [
                _devices(context, busy: busy),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(8, 0, 20, 12),
            child: _deviceTools(context, busy: busy),
          ),
        ],
      ),
      content: content,
    );
  }

  Widget _deviceTools(BuildContext context, {required bool busy}) {
    return Row(
      children: [
        Expanded(
          child: Align(
            alignment: AlignmentDirectional.centerStart,
            child: TextButton.icon(
              onPressed: busy ? null : () => vm.onTapAddress(context),
              icon: const Icon(Symbols.add_rounded),
              label: Text(t.sendTab.connectByIp, overflow: TextOverflow.ellipsis),
            ),
          ),
        ),
        IconButton(
          tooltip: t.troubleshootPage.title,
          onPressed: () => context.push(() => const TroubleshootPage()),
          icon: const Icon(Symbols.help_rounded, size: 22),
        ),
      ],
    );
  }

  Widget _devices(BuildContext context, {required bool busy}) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final favorites = vm.nearbyDevices.where(vm.favoriteDevices.containsDevice).toList();
    final others = vm.nearbyDevices.where((device) => !vm.favoriteDevices.containsDevice(device)).toList();
    Widget heading(String label) => Padding(
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 6),
      child: Text(label, style: theme.textTheme.labelLarge?.copyWith(color: colors.primary)),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: TransferSectionHeader(
            title: busy || vm.selectedFiles.isEmpty ? t.sendTab.nearbyDevices : t.sendTab.chooseDevice,
            actions: [
              IconButton(
                tooltip: t.dialogs.favoriteDialog.title,
                icon: const Icon(Symbols.star_rounded),
                onPressed: busy ? null : () => vm.onTapFavorite(context),
              ),
              scanButton,
            ],
          ),
        ),
        const SizedBox(height: 12),
        if (favorites.isNotEmpty) ...[
          heading(t.dialogs.favoriteDialog.title),
          ...favorites.map(deviceTile),
          if (others.isNotEmpty) heading(t.sendTab.nearbyDevices),
        ],
        ...others.map(deviceTile),
        if (vm.nearbyDevices.isEmpty) ...[
          const SizedBox(height: 72),
          if (context.watch(transferStartupProvider) != TransferStartup.ready)
            SizedBox(height: 80, child: LoadingContent(semanticsLabel: t.sendTab.scanning))
          else
            _TransferPlaceholder(icon: Symbols.devices_rounded, title: t.sendTab.noDevices, hint: t.sendTab.help),
          const SizedBox(height: 16),
        ],
      ],
    );
  }
}

class _TransferPlaceholder extends StatelessWidget {
  const _TransferPlaceholder({required this.icon, required this.title, required this.hint});

  final IconData icon;
  final String title;
  final String hint;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        CircleAvatar(
          radius: 32,
          backgroundColor: colors.surfaceContainerHigh,
          foregroundColor: colors.onSurfaceVariant,
          child: Icon(icon, size: 30),
        ),
        const SizedBox(height: 16),
        Text(title, textAlign: TextAlign.center, style: theme.textTheme.titleMedium),
        const SizedBox(height: 8),
        Text(
          hint,
          textAlign: TextAlign.center,
          style: theme.textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
        ),
      ],
    );
  }
}

class FileSources extends StatelessWidget {
  final bool showDropArea;
  final ValueChanged<FilePickerOption> onPick;

  const FileSources({required this.onPick, this.showDropArea = true});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SpringProgress(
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
          child: Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: SizedBox(
              width: double.infinity,
              child: TransferBanner(title: t.sendTab.dropHere, onTap: () => onPick(FilePickerOption.file)),
            ),
          ),
        ),
        Wrap(
          spacing: 8,
          runSpacing: 4,
          children: [
            TransferSourceButton(
              option: FilePickerOption.file,
              primary: showDropArea,
              icon: Symbols.file_open_rounded,
              label: t.sendTab.selectFiles,
              onPick: onPick,
            ),
            for (final option in [FilePickerOption.folder, FilePickerOption.text, FilePickerOption.clipboard])
              TransferSourceButton(option: option, onPick: onPick),
          ],
        ),
      ],
    );
  }
}

class PendingFileList extends StatelessWidget {
  const PendingFileList({required this.files, super.key});

  final List<CrossFile> files;

  String _name(CrossFile file) {
    final bytes = file.bytes;
    if (file.fileType == FileType.text && bytes != null) return createMessageLabel(bytes).replaceAll('\n', ' ');
    return file.name;
  }

  Future<void> _edit(BuildContext context, CrossFile file) async {
    final text = await showDialog<String>(
      context: context,
      animationStyle: KazeMotion.modal(context),
      builder: (_) => MessageInputDialog(initialText: utf8.decode(file.bytes!, allowMalformed: true)),
    );
    if (text == null || !context.mounted) return;
    final index = context.read(selectedSendingFilesProvider).indexWhere((candidate) => identical(candidate, file));
    if (index != -1) context.redux(selectedSendingFilesProvider).dispatch(UpdateMessageAction(message: text, index: index));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final labels = t.sendTab.selection;
    final numberStyle = theme.textTheme.labelLarge!.copyWith(
      color: colors.onSurfaceVariant,
      fontWeight: MediaQuery.boldTextOf(context) ? FontWeight.bold : null,
      fontFeatures: const [FontFeature.tabularFigures()],
    );
    final numberWidth = TextPainter.computeWidth(
      text: TextSpan(text: files.length.toString(), style: numberStyle),
      textDirection: Directionality.of(context),
      locale: Localizations.maybeLocaleOf(context),
      textScaler: MediaQuery.textScalerOf(context),
    ).ceilToDouble();
    return SliverMainAxisGroup(
      slivers: [
        SliverToBoxAdapter(
          child: files.length == 1
              ? const SizedBox(height: 16)
              : Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          '${labels.files(files: files.length)} · ${files.fold<int>(0, (n, file) => n + file.size).asReadableFileSize}',
                          style: theme.textTheme.titleSmall,
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          context.redux(selectedSendingFilesProvider).dispatch(ClearSelectionAction());
                        },
                        child: Text(labels.clear),
                      ),
                    ],
                  ),
                ),
        ),
        SliverList.builder(
          itemCount: files.length,
          itemBuilder: (context, index) {
            final file = files[index];
            final message = file.fileType == FileType.text && file.bytes != null;
            final name = _name(file);
            return Padding(
              padding: EdgeInsets.only(top: index == 0 ? 0 : 2),
              child: Material(
                color: colors.surfaceContainerLow,
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(index == 0 ? 16 : 4),
                  bottom: Radius.circular(index == files.length - 1 ? 16 : 4),
                ),
                clipBehavior: Clip.antiAlias,
                child: ListTile(
                  contentPadding: const EdgeInsetsDirectional.fromSTEB(16, 4, 8, 4),
                  titleAlignment: ListTileTitleAlignment.center,
                  leading: Row(
                    mainAxisSize: MainAxisSize.min,
                    spacing: 12,
                    children: [
                      SizedBox(
                        width: numberWidth,
                        child: Text('${index + 1}', style: numberStyle, textAlign: TextAlign.end, maxLines: 1),
                      ),
                      SmartFileThumbnail.fromCrossFile(file),
                    ],
                  ),
                  title: transferItemTitle(name, style: theme.textTheme.titleMedium, isMessage: message, tooltip: true),
                  subtitle: Text(
                    transferFileDetails(file.name, file.size.asReadableFileSize),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (message) IconButton(tooltip: t.general.edit, icon: const Icon(Symbols.edit_rounded), onPressed: () => _edit(context, file)),
                      IconButton(
                        tooltip: labels.remove,
                        icon: const Icon(Symbols.close_rounded),
                        onPressed: () {
                          context.redux(selectedSendingFilesProvider).dispatch(RemoveSelectedFileAction(index));
                        },
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}

class _DesktopSendButton extends StatelessWidget {
  const _DesktopSendButton(this.vm, this.targets, {required this.onSend});
  final SendTabVm vm;
  final List<Device> targets;
  final VoidCallback onSend;

  @override
  Widget build(BuildContext context) {
    final label = targets.isEmpty ? t.sendTab.title : sendLabel(vm, targets);
    return Tooltip(
      message: targets.isEmpty ? t.sendTab.chooseDevice : targets.map(vm.displayName).join('\n'),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 252),
        child: FilledButton.icon(
          onPressed: onSend,
          icon: const Icon(Symbols.send_rounded, size: 18, fill: 1),
          label: Text(label, overflow: TextOverflow.ellipsis, maxLines: 1),
        ),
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
    if (batch.isEmpty) {
      return SliverFillRemaining(
        hasScrollBody: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 24),
          child: Center(
            child: _TransferPlaceholder(
              icon: Symbols.outbox_rounded,
              title: t.sendTab.selection.empty,
              hint: t.sendTab.selection.pasteHint,
            ),
          ),
        ),
      );
    }
    return SliverToBoxAdapter(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: 20),
          Text(t.sendTab.currentBatch, style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600)),
          for (final entry in batch)
            ListTile(
              shape: transferTileShape,
              contentPadding: const EdgeInsetsDirectional.only(start: 12),
              leading: Icon(entry.fileType.icon, color: theme.colorScheme.primary),
              title: transferItemTitle(entry.fileName, style: theme.textTheme.bodyLarge, isMessage: entry.isMessage),
              subtitle: Text(
                transferFileDetails(entry.fileName, '${entry.senderAlias} · ${entry.fileSize.asReadableFileSize}', isMessage: entry.isMessage),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              onTap: () => context.read(homePageControllerProvider).changeTab(HomeTab.history),
              trailing: entry.path == null
                  ? null
                  : IconButton(
                      tooltip: t.receiveHistoryPage.entryActions.showInFolder,
                      icon: const Icon(Symbols.folder_open_rounded),
                      onPressed: () => openFolder(folderPath: p.dirname(entry.path!), fileName: p.basename(entry.path!)),
                    ),
            ),
        ],
      ),
    );
  }
}
