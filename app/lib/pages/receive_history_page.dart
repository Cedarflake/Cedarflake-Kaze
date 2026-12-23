// Modified by Cedarflake for Kaze: keep the navigation rail stable on the history tab.
import 'dart:io';

import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/model/persistence/receive_history_entry.dart';
import 'package:localsend_app/pages/home_page.dart';
import 'package:localsend_app/pages/receive_page.dart';
import 'package:localsend_app/provider/receive_history_provider.dart';
import 'package:localsend_app/provider/settings_provider.dart';
import 'package:localsend_app/util/native/directories.dart';
import 'package:localsend_app/util/native/open_file.dart';
import 'package:localsend_app/util/native/open_folder.dart';
import 'package:localsend_app/util/native/platform_check.dart';
import 'package:localsend_app/util/ui/snackbar.dart';
import 'package:localsend_app/widget/animations/kaze_motion.dart';
import 'package:localsend_app/widget/dialogs/file_info_dialog.dart';
import 'package:localsend_app/widget/dialogs/history_clear_dialog.dart';
import 'package:localsend_app/widget/file_thumbnail.dart';
import 'package:localsend_app/widget/tv_focus_ring.dart';
import 'package:localsend_app/widget/workspace_surface.dart';
import 'package:localsend_isolates/model/device.dart';
import 'package:localsend_isolates/model/session_status.dart';
import 'package:localsend_isolates/util/content_uri_helper.dart';
import 'package:localsend_isolates/util/file_size_helper.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path/path.dart' as path;
import 'package:refena_flutter/refena_flutter.dart';
import 'package:routerino/routerino.dart';

enum _EntryOption {
  open,
  showInFolder,
  info,
  delete;

  String get label {
    return switch (this) {
      _EntryOption.open => t.receiveHistoryPage.entryActions.open,
      _EntryOption.showInFolder => t.receiveHistoryPage.entryActions.showInFolder,
      _EntryOption.info => t.receiveHistoryPage.entryActions.info,
      _EntryOption.delete => t.receiveHistoryPage.entryActions.deleteFromHistory,
    };
  }
}

const _optionsAll = _EntryOption.values;
final _optionsWithoutOpen = [_EntryOption.info, _EntryOption.delete];

class ReceiveHistoryPage extends StatelessWidget {
  final bool embedded;

  const ReceiveHistoryPage({this.embedded = false, super.key});

  Future<void> _openFile(
    BuildContext context,
    ReceiveHistoryEntry entry,
    Dispatcher<ReceiveHistoryService, List<ReceiveHistoryEntry>> dispatcher,
  ) async {
    if (entry.path != null) {
      await openFile(
        context,
        entry.fileType,
        entry.path!,
        onDeleteTap: () => dispatcher.dispatchAsync(RemoveHistoryEntryAction(entry.id, batchId: entry.batchId)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final entries = context.watch(receiveHistoryProvider);
    final batches = historyBatches(entries).toList();
    final canOpenFolder = !checkPlatform([TargetPlatform.iOS]);
    Future<void> openDestination() async {
      try {
        final destination = context.read(settingsProvider).destination ?? await getDefaultDestinationDirectory();
        await openFolder(folderPath: destination);
      } on Exception {
        if (context.mounted) context.showSnackBar('${t.receiveHistoryPage.openFolder} · ${t.general.error}');
      }
    }

    final theme = Theme.of(context);
    final actions = [
      if (canOpenFolder)
        IconButton(tooltip: t.receiveHistoryPage.openFolder, onPressed: openDestination, icon: const Icon(Symbols.folder_open_rounded)),
      if (entries.isNotEmpty)
        IconButton(
          tooltip: t.receiveHistoryPage.deleteHistory,
          icon: const Icon(Symbols.delete_rounded),
          onPressed: () async {
            final clear = await showDialog<bool>(
              context: context,
              animationStyle: KazeMotion.modal(context),
              builder: (_) => const HistoryClearDialog(),
            );
            if (clear == true && context.mounted) {
              await context.redux(receiveHistoryProvider).dispatchAsync(RemoveAllHistoryEntriesAction());
            }
          },
        ),
    ];
    final content = entries.isEmpty
        ? const _EmptyHistory()
        : Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 2,
            children: [
              for (final (index, batch) in batches.indexed)
                Material(
                  key: PageStorageKey(batch.first.batchId ?? (batch.first.id, batch.first.timestamp, index)),
                  color: theme.colorScheme.surfaceContainerLow,
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(index == 0 ? 16 : 4),
                    bottom: Radius.circular(index == batches.length - 1 ? 16 : 4),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: _batch(context, batch),
                ),
            ],
          );
    if (embedded) {
      return WorkspaceSurface(
        name: 'history',
        child: WorkspaceBody(
          key: const PageStorageKey('history'),
          icon: Symbols.history_rounded,
          title: t.receiveHistoryPage.title,
          actions: actions,
          fill: entries.isEmpty,
          child: content,
        ),
      );
    }
    return Scaffold(
      appBar: AppBar(title: Text(t.receiveHistoryPage.title), actions: actions),
      body: SingleChildScrollView(padding: const EdgeInsets.all(16), child: content),
    );
  }

  Widget _batch(BuildContext context, List<ReceiveHistoryEntry> batch) {
    final latest = batch.first;
    final total = batch.fold<int>(0, (sum, item) => sum + item.fileSize);
    final kind = latest.isMessage ? t.sendTab.picker.text : t.progressPage.fileCount(n: batch.length);
    final theme = Theme.of(context);
    return ExpansionTile(
      shape: const Border(),
      collapsedShape: const Border(),
      expansionAnimationStyle: KazeMotion.reveal(context),
      leading: Icon(latest.isMessage ? Symbols.chat_rounded : Symbols.south_west_rounded),
      title: Text(latest.senderAlias, maxLines: 1, overflow: TextOverflow.ellipsis, style: theme.textTheme.titleMedium),
      subtitle: Text(
        [kind, total.asReadableFileSize, latest.timestampString(context)].join(' · '),
        style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant),
      ),
      children: [
        Builder(
          builder: (context) => ConstrainedBox(
            constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(context).height * .55),
            child: ListView.builder(
              key: const PageStorageKey('items'),
              primary: false,
              shrinkWrap: true,
              padding: EdgeInsets.zero,
              itemCount: batch.length,
              itemBuilder: (context, index) => _entry(context, batch[index]),
            ),
          ),
        ),
      ],
    );
  }

  Widget _entry(BuildContext context, ReceiveHistoryEntry entry) {
    final filePath = entry.path;
    final parent = filePath == null
        ? null
        : filePath.startsWith('content://')
        ? path.posix.dirname(filePath)
        : File(filePath).parent.path;
    final canReveal =
        filePath != null &&
        parent != null &&
        !checkPlatform([TargetPlatform.iOS]) &&
        (!filePath.startsWith('content://') || ContentUriHelper.isDownloadsCollection(parent));
    final caption = Theme.of(context).textTheme.bodySmall?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant);
    // The same corners as the thumbnail, which the focus highlight and ring hug.
    const borderRadius = BorderRadius.all(Radius.circular(10));
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: InkWell(
        borderRadius: borderRadius,
        onTap: entry.path != null || entry.isMessage
            ? () async {
                if (entry.isMessage) {
                  final vm = ViewProvider((ref) {
                    return ReceivePageVm(
                      status: SessionStatus.waiting,
                      sender: Device(
                        signalingId: null,
                        ip: '0.0.0.0',
                        version: '1.0.0',
                        port: 8080,
                        https: false,
                        fingerprint: 'fingerprint',
                        alias: entry.senderAlias,
                        deviceModel: 'deviceModel',
                        deviceType: DeviceType.web,
                        download: true,
                        channels: const [],
                      ),
                      showSenderInfo: false,
                      files: [],
                      message: entry.fileName,
                      onAccept: () {},
                      onDecline: () {},
                      onClose: () {},
                    );
                  });

                  if (useTransferWorkspace(context)) {
                    await showReceiveRequest(context, vm, desktop: Theme.of(context).platform.isKazeDesktop);
                  } else {
                    await context.push(() => ReceivePage(vm));
                  }
                  return;
                }

                await _openFile(context, entry, context.redux(receiveHistoryProvider));
              }
            : null,
        child: TvFocusRing(
          shape: const RoundedRectangleBorder(borderRadius: borderRadius),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              FilePathThumbnail(
                path: entry.path,
                fileType: entry.fileType,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 3),
                    Text(
                      entry.fileName,
                      style: Theme.of(context).textTheme.titleMedium,
                      maxLines: 1,
                      overflow: TextOverflow.fade,
                      softWrap: false,
                    ),
                    Text(entry.fileSize.asReadableFileSize, style: caption),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              PopupMenuButton<_EntryOption>(
                onSelected: (_EntryOption item) async {
                  switch (item) {
                    case _EntryOption.open:
                      await _openFile(context, entry, context.redux(receiveHistoryProvider));
                      break;
                    case _EntryOption.showInFolder:
                      if (canReveal) {
                        await openFolder(folderPath: parent, fileName: path.basename(filePath));
                      }
                      break;
                    case _EntryOption.info:
                      // ignore: use_build_context_synchronously
                      await showDialog(
                        context: context,
                        animationStyle: KazeMotion.modal(context),
                        builder: (_) => FileInfoDialog(entry: entry),
                      );
                      break;
                    case _EntryOption.delete:
                      // ignore: use_build_context_synchronously
                      await context.redux(receiveHistoryProvider).dispatchAsync(RemoveHistoryEntryAction(entry.id, batchId: entry.batchId));
                      break;
                  }
                },
                itemBuilder: (BuildContext context) {
                  return (entry.path != null ? _optionsAll : _optionsWithoutOpen).where((e) => e != _EntryOption.showInFolder || canReveal).map((e) {
                    return PopupMenuItem<_EntryOption>(
                      value: e,
                      child: Text(e.label),
                    );
                  }).toList();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _EmptyHistory extends StatelessWidget {
  const _EmptyHistory();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final enabled = context.watch(settingsProvider.select((settings) => settings.saveToHistory));
    return Align(
      alignment: const Alignment(0, -.24),
      child: Padding(
        padding: const EdgeInsets.only(bottom: 32),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Symbols.history_rounded, size: 64, color: theme.colorScheme.primary),
              const SizedBox(height: 20),
              Text(
                t.receiveHistoryPage.empty,
                textAlign: TextAlign.center,
                style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 12),
              Text(
                enabled ? t.receiveHistoryPage.hint : t.receiveHistoryPage.disabledHint,
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
