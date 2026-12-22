import 'dart:convert';

import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/model/cross_file.dart';
import 'package:localsend_app/pages/home_page.dart';
import 'package:localsend_app/pages/home_page_controller.dart';
import 'package:localsend_app/pages/tabs/mobile_transfer.dart';
import 'package:localsend_app/pages/tabs/send_tab_vm.dart';
import 'package:localsend_app/pages/troubleshoot_page.dart';
import 'package:localsend_app/provider/file_transfer_provider.dart';
import 'package:localsend_app/provider/network/send_provider.dart';
import 'package:localsend_app/provider/receive_history_provider.dart';
import 'package:localsend_app/provider/selection/selected_sending_files_provider.dart';
import 'package:localsend_app/util/favorites.dart';
import 'package:localsend_app/util/file_type_ext.dart';
import 'package:localsend_app/util/message_preview.dart';
import 'package:localsend_app/util/native/file_picker.dart';
import 'package:localsend_app/util/native/open_folder.dart';
import 'package:localsend_app/util/native/platform_check.dart';
import 'package:localsend_app/widget/animations/kaze_motion.dart';
import 'package:localsend_app/widget/dialogs/message_input_dialog.dart';
import 'package:localsend_app/widget/file_thumbnail.dart';
import 'package:localsend_app/widget/transfer_controls.dart';
import 'package:localsend_app/widget/workspace_surface.dart';
import 'package:localsend_isolates/model/device.dart';
import 'package:localsend_isolates/model/file_type.dart';
import 'package:localsend_isolates/model/session_status.dart';
import 'package:localsend_isolates/util/file_size_helper.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path/path.dart' as p;
import 'package:refena_flutter/refena_flutter.dart';
import 'package:routerino/routerino.dart';

class TransferWorkspace extends StatelessWidget {
  final SendTabVm vm;
  final Widget Function(Device) deviceTile;
  final Widget scanButton;
  final Widget modeButton;

  const TransferWorkspace({required this.vm, required this.deviceTile, required this.scanButton, required this.modeButton});

  @override
  Widget build(BuildContext context) {
    if (Theme.of(context).platform.isKazeMobile) {
      return MobileDevicesPage(vm: vm);
    }
    final selected = vm.selectedFiles.isNotEmpty;
    final picker = FileSources(
      showDropArea: !selected,
      onPick: (option) => context.global.dispatchAsync(PickFileAction(option: option, context: context)),
    );
    final pickContent = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TransferSectionHeader(
          title: selected ? t.sendTab.selection.pending : t.sendTab.chooseContent,
          actions: [modeButton],
        ),
        const SizedBox(height: 12),
        picker,
      ],
    );
    final content = CustomScrollView(
      key: const ValueKey('transfer-content'),
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
          sliver: SliverMainAxisGroup(
            slivers: [
              SliverToBoxAdapter(child: pickContent),
              if (selected) PendingFileList(files: vm.selectedFiles),
              _DesktopActivity(hasSelection: selected),
            ],
          ),
        ),
      ],
    );

    return LayoutBuilder(
      builder: (context, bounds) {
        return Padding(
          padding: const EdgeInsetsDirectional.only(end: 16, bottom: 16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(
                width: (bounds.maxWidth * .35).clamp(288.0, 372.0),
                child: WorkspaceSurface(
                  name: 'devices',
                  child: Column(
                    children: [
                      Expanded(
                        child: ListView(padding: const EdgeInsets.fromLTRB(20, 12, 20, 16), children: [_devices(context)]),
                      ),
                      Padding(padding: const EdgeInsets.fromLTRB(8, 0, 20, 12), child: _deviceTools(context)),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: WorkspaceSurface(name: 'transfer', child: content),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _deviceTools(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Align(
            alignment: AlignmentDirectional.centerStart,
            child: TextButton.icon(
              onPressed: () => vm.onTapAddress(context),
              icon: const Icon(Symbols.add_rounded),
              label: Text(t.sendTab.manualSending, overflow: TextOverflow.ellipsis),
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

  Widget _devices(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final favorites = vm.nearbyDevices.where(vm.favoriteDevices.containsDevice).toList();
    final others = vm.nearbyDevices.where((device) => !vm.favoriteDevices.containsDevice(device)).toList();
    Widget heading(String label) => Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Text(label, style: theme.textTheme.labelLarge?.copyWith(color: colors.primary)),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TransferSectionHeader(
          title: vm.selectedFiles.isEmpty ? t.sendTab.nearbyDevices : t.sendTab.chooseDevice,
          actions: [
            IconButton(
              tooltip: t.dialogs.favoriteDialog.title,
              icon: const Icon(Symbols.star_rounded),
              onPressed: () => vm.onTapFavorite(context),
            ),
            scanButton,
          ],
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
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AnimatedSize(
          alignment: Alignment.topCenter,
          duration: KazeMotion.reduced(context) ? Duration.zero : Durations.medium1,
          curve: KazeMotion.effects,
          child: !showDropArea
              ? const SizedBox(width: double.infinity)
              : Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: TransferBanner(
                    icon: Transform.rotate(angle: -0.55, child: Icon(Symbols.send_rounded, fill: 1, color: colors.primary, size: 48)),
                    title: t.sendTab.dropHere,
                    onTap: () => onPick(FilePickerOption.file),
                  ),
                ),
        ),
        Wrap(
          spacing: 8,
          runSpacing: 4,
          children: [
            TransferSourceButton(
              option: FilePickerOption.file,
              primary: true,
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
                  title: Tooltip(
                    message: name,
                    child: Text(name, maxLines: 1, overflow: TextOverflow.ellipsis, style: theme.textTheme.titleMedium),
                  ),
                  subtitle: Text(file.size.asReadableFileSize, style: theme.textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant)),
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

class _DesktopActivity extends StatelessWidget {
  const _DesktopActivity({required this.hasSelection});

  final bool hasSelection;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final batch = context.watch(currentReceiveBatchProvider);
    final sessions = context
        .watch(sendProvider)
        .values
        .where((s) => s.background && (s.status == SessionStatus.waiting || s.status == SessionStatus.sending));
    if (!hasSelection && batch.isEmpty && sessions.isEmpty) {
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
          if (sessions.isNotEmpty) ...[
            const SizedBox(height: 16),
            Text(t.sendTab.transfers, style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600)),
            for (final session in sessions)
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Symbols.north_east_rounded),
                title: Text(session.target.alias, overflow: TextOverflow.ellipsis),
                subtitle: session.status == SessionStatus.waiting
                    ? Text(t.sendPage.waiting)
                    : Consumer(
                        builder: (context, ref) {
                          final progress = ref.watch(fileTransferProvider);
                          final files = session.files.values.where((f) => f.token != null);
                          final total = files.fold<int>(0, (sum, f) => sum + f.file.size);
                          final sent = files.fold<double>(
                            0,
                            (sum, f) => sum + f.file.size * progress.getProgress(sessionId: session.sessionId, fileId: f.file.id),
                          );
                          return LinearProgressIndicator(value: total == 0 ? null : (sent / total).clamp(0, 1));
                        },
                      ),
              ),
          ],
          if (batch.isNotEmpty) ...[
            const SizedBox(height: 20),
            Text(t.sendTab.currentBatch, style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600)),
          ],
          for (final entry in batch)
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(entry.fileType.icon, color: theme.colorScheme.primary),
              title: Text(entry.fileName, maxLines: 1, overflow: TextOverflow.ellipsis, style: theme.textTheme.bodyLarge),
              subtitle: Text('${entry.senderAlias} · ${entry.fileSize.asReadableFileSize}', maxLines: 1, overflow: TextOverflow.ellipsis),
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
