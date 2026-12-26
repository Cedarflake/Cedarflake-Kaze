// Modified by Cedarflake for Kaze: keep the navigation rail stable on the history tab.
import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/model/persistence/receive_history_entry.dart';
import 'package:localsend_app/pages/receive_page.dart';
import 'package:localsend_app/provider/receive_history_provider.dart';
import 'package:localsend_app/provider/settings_provider.dart';
import 'package:localsend_app/util/native/directories.dart';
import 'package:localsend_app/util/native/open_folder.dart';
import 'package:localsend_app/util/native/platform_check.dart';
import 'package:localsend_app/util/ui/history_entry_presentation.dart';
import 'package:localsend_app/util/ui/open_file.dart';
import 'package:localsend_app/util/ui/snackbar.dart';
import 'package:localsend_app/util/ui/workspace_presentation.dart';
import 'package:localsend_app/widget/animations/kaze_motion.dart';
import 'package:localsend_app/widget/dialogs/file_info_dialog.dart';
import 'package:localsend_app/widget/dialogs/history_clear_dialog.dart';
import 'package:localsend_app/widget/file_thumbnail.dart';
import 'package:localsend_app/widget/transfer_controls.dart';
import 'package:localsend_app/widget/tv_focus_ring.dart';
import 'package:localsend_app/widget/workspace_surface.dart';
import 'package:localsend_isolates/model/device.dart';
import 'package:localsend_isolates/model/session_status.dart';
import 'package:localsend_isolates/util/file_size_helper.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';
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

  final VoidCallback? onExit;
  const ReceiveHistoryPage({this.embedded = false, this.onExit, super.key});

  @override
  Widget build(BuildContext context) {
    final list = _HistoryList(embedded: embedded);
    if (!embedded) return list;
    if (Theme.of(context).platform.isKazeMobile) return WorkspaceSurface(name: 'history', child: list);
    return WorkspaceNavigator(name: 'history', onExit: onExit, child: list);
  }
}

class _HistoryList extends StatelessWidget {
  const _HistoryList({required this.embedded});
  final bool embedded;

  @override
  Widget build(BuildContext context) {
    Translations.of(context);
    final entries = context.watch(receiveHistoryProvider);
    final batches = historyBatches(entries).toList();
    final earlier = entries.where((entry) => entry.batchId == null).toList();
    final groups = [...batches, if (earlier.isNotEmpty) earlier];
    final canOpenFolder = !checkPlatform([TargetPlatform.iOS]);
    Future<void> openDestination() async {
      try {
        final destination = context.read(settingsProvider).destination ?? await getDefaultDestinationDirectory();
        await openFolder(folderPath: destination);
      } on Exception {
        if (context.mounted) context.showSnackBar(t.failures.folder);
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
              for (final (index, batch) in groups.indexed)
                Material(
                  key: PageStorageKey(batch.first.batchId ?? 'earlier'),
                  color: theme.colorScheme.surfaceContainerLow,
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(index == 0 ? 16 : 4),
                    bottom: Radius.circular(index == groups.length - 1 ? 16 : 4),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: _batch(context, batch),
                ),
            ],
          );
    if (embedded) {
      return WorkspaceBody(
        key: const PageStorageKey('history'),
        icon: Symbols.history_rounded,
        title: t.receiveHistoryPage.title,
        summary: batches.isEmpty ? null : t.receiveHistoryPage.batchCount(n: batches.length),
        actions: actions,
        fill: entries.isEmpty,
        child: content,
      );
    }
    return Scaffold(
      appBar: AppBar(title: Text(t.receiveHistoryPage.title), actions: actions),
      body: SingleChildScrollView(padding: const EdgeInsets.all(16), child: content),
    );
  }

  Widget _batch(BuildContext context, List<ReceiveHistoryEntry> batch) {
    final latest = batch.first;
    final earlier = latest.batchId == null;
    final theme = Theme.of(context);
    return ListTile(
      leading: Icon(
        earlier
            ? Symbols.history_rounded
            : latest.isOutgoing
            ? Symbols.north_east_rounded
            : latest.isMessage
            ? Symbols.chat_rounded
            : Symbols.south_west_rounded,
      ),
      title: Text(
        earlier ? t.receiveHistoryPage.earlier : latest.senderAlias,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: theme.textTheme.titleMedium,
      ),
      subtitle: Text(
        _batchSummary(context, batch),
        style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant),
      ),
      trailing: const Icon(Symbols.chevron_right_rounded),
      onTap: () => Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => _HistoryDetail(receipt: latest))),
    );
  }
}

String _batchSummary(BuildContext context, List<ReceiveHistoryEntry> batch) {
  final latest = batch.first;
  final total = batch.fold<int>(0, (sum, item) => sum + item.fileSize);
  if (latest.batchId == null) return '${t.receiveHistoryPage.itemCount(n: batch.length)} · ${total.asReadableFileSize}';
  final kind = latest.isMessage ? t.sendTab.picker.text : t.progressPage.fileCount(n: batch.length);
  return [kind, total.asReadableFileSize, _batchResult(batch), latest.timestampString(context)].join(' · ');
}

String _batchResult(List<ReceiveHistoryEntry> batch) {
  final first = batch.first;
  if (first.isOutgoing) {
    if (batch.any((e) => e.outgoingFileStatus == 'finished') && batch.any((e) => e.outgoingFileStatus != 'finished')) {
      return t.receiveHistoryPage.partial;
    }
    return _outgoingStatus(first.outgoingStatus);
  }
  final failed = batch.where((entry) => !entry.received);
  if (failed.isEmpty) return t.progressPage.received;
  if (batch.any((entry) => entry.received)) return t.receiveHistoryPage.partial;
  return failed.first.receiveResult;
}

String _outgoingStatus(String? status) => switch (status) {
  'finished' => t.progressPage.sent,
  'expired' => t.receiveHistoryPage.timedOut,
  'canceledBySender' => t.progressPage.total.title.canceledSender,
  'canceledByReceiver' => t.progressPage.total.title.canceledReceiver,
  'declined' => t.sendPage.rejected,
  'recipientBusy' => t.sendPage.busy,
  'tooManyAttempts' => t.sendPage.tooManyAttempts,
  'finishedWithErrors' => t.failures.send,
  _ => t.general.unknown,
};

String _outgoingFileStatus(ReceiveHistoryEntry entry) => switch (entry.outgoingFileStatus) {
  'finished' => t.general.finished,
  'skipped' => t.general.skipped,
  'failed' => t.failures.notSent,
  _ => _outgoingStatus(entry.outgoingStatus),
};

class _HistoryDetail extends StatelessWidget {
  const _HistoryDetail({required this.receipt});
  final ReceiveHistoryEntry receipt;

  void _closeAfterFrame(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (context.mounted && ModalRoute.isCurrentOf(context) == true) Navigator.of(context).pop();
    });
  }

  // A dialog or popup route outlives the row snapshot that opened it.
  ReceiveHistoryEntry _watchEntry(BuildContext context, ReceiveHistoryEntry entry, {bool requirePath = false}) {
    if (!entry.clipboardFile) return entry;
    final current = context.watch(
      receiveHistoryProvider.select((entries) => entries.where((e) => e.batchId == entry.batchId && e.id == entry.id).firstOrNull),
    );
    if (current == null || requirePath && current.path != entry.path) _closeAfterFrame(context);
    return current ?? entry;
  }

  @override
  Widget build(BuildContext context) {
    Translations.of(context);
    final entries = context.watch(receiveHistoryProvider);
    final batch = entries.where((item) => item.batchId == receipt.batchId).toList();
    if (batch.isEmpty) _closeAfterFrame(context);
    final theme = Theme.of(context);
    final compact = WorkspaceSurface.isCompact(context);
    return Scaffold(
      appBar: AppBar(
        leading: const BackButton(),
        title: Text(receipt.batchId == null ? t.receiveHistoryPage.earlier : receipt.senderAlias, maxLines: 1, overflow: TextOverflow.ellipsis),
      ),
      body: SafeArea(
        top: false,
        child: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: WorkspaceSurface.usesTwoPanes(context) ? 1044 : 600),
            child: ListView.builder(
              padding: EdgeInsets.fromLTRB(compact ? 16 : 32, 8, compact ? 16 : 32, 24),
              itemCount: batch.isEmpty ? 0 : batch.length + 1,
              itemBuilder: (context, index) {
                if (index == 0) {
                  return Padding(
                    padding: const EdgeInsetsDirectional.only(start: 4, bottom: 16),
                    child: Text(
                      _batchSummary(context, batch),
                      style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant),
                    ),
                  );
                }
                return Material(
                  color: theme.colorScheme.surfaceContainerLow,
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(index == 1 ? 16 : 0),
                    bottom: Radius.circular(index == batch.length ? 16 : 0),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: _entry(context, batch[index - 1]),
                );
              },
            ),
          ),
        ),
      ),
    );
  }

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
        fileName: entry.fileName,
        onDeleteTap: () => dispatcher.dispatchAsync(RemoveHistoryEntryAction(entry.id, batchId: entry.batchId)),
      );
    }
  }

  Widget _entry(BuildContext context, ReceiveHistoryEntry entry) {
    final revealTarget = StoredFileRevealTarget.fromPath(entry.path);
    final canReveal = revealTarget != null && !checkPlatform([TargetPlatform.iOS]);
    final caption = Theme.of(context).textTheme.bodySmall?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant);
    return InkWell(
      onTap: entry.received && (entry.path != null || entry.isMessage)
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
      child: Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(16, 12, 4, 12),
        child: TvFocusRing(
          shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(10))),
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
                    transferItemTitle(entry.itemName, style: Theme.of(context).textTheme.titleMedium, isMessage: entry.isMessage),
                    Text(
                      transferFileDetails(
                        entry.fileName,
                        [
                          if (entry.batchId == null) entry.senderAlias,
                          entry.fileSize.asReadableFileSize,
                          if (entry.isOutgoing) _outgoingFileStatus(entry) else if (entry.batchId != null) entry.receiveResult,
                          if (entry.batchId == null) entry.timestampString(context),
                        ].join(' · '),
                        isMessage: entry.isMessage,
                      ),
                      maxLines: entry.batchId == null ? null : 1,
                      overflow: TextOverflow.ellipsis,
                      style: caption,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              PopupMenuButton<_EntryOption>(
                key: ValueKey((entry.batchId, entry.id)),
                onSelected: (_EntryOption item) async {
                  switch (item) {
                    case _EntryOption.open:
                      await _openFile(context, entry, context.redux(receiveHistoryProvider));
                      break;
                    case _EntryOption.showInFolder:
                      if (canReveal) {
                        await revealTarget.open();
                      }
                      break;
                    case _EntryOption.info:
                      // ignore: use_build_context_synchronously
                      await showDialog(
                        context: context,
                        animationStyle: KazeMotion.modal(context),
                        builder: (context) => FileInfoDialog(entry: _watchEntry(context, entry)),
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
                      child: entry.clipboardFile && e == _EntryOption.open
                          ? Builder(
                              builder: (context) {
                                _watchEntry(context, entry, requirePath: true);
                                return Text(e.label);
                              },
                            )
                          : Text(e.label),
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
