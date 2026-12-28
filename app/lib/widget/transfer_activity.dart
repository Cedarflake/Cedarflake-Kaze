import 'dart:async';

import 'package:localsend_app/feature/transfer/application/session_commands.dart';
import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/model/received_content.dart';
import 'package:localsend_app/model/state/send/send_session_state.dart';
import 'package:localsend_app/model/state/send/sending_file.dart';
import 'package:localsend_app/model/state/server/receive_session_state.dart';
import 'package:localsend_app/model/state/server/receiving_file.dart';
import 'package:localsend_app/pages/verify_page.dart';
import 'package:localsend_app/provider/favorites_provider.dart';
import 'package:localsend_app/provider/file_transfer_provider.dart';
import 'package:localsend_app/provider/network/send_provider.dart';
import 'package:localsend_app/provider/network/server/server_provider.dart';
import 'package:localsend_app/provider/settings_provider.dart';
import 'package:localsend_app/provider/transfer_session_commands_provider.dart';
import 'package:localsend_app/util/message_preview.dart';
import 'package:localsend_app/util/native/directories.dart';
import 'package:localsend_app/util/native/platform_check.dart';
import 'package:localsend_app/util/native/taskbar_helper.dart';
import 'package:localsend_app/util/ui/open_file.dart';
import 'package:localsend_app/util/ui/transfer_feedback.dart';
import 'package:localsend_app/widget/dialogs/cancel_session_dialog.dart';
import 'package:localsend_app/widget/dialogs/error_dialog.dart';
import 'package:localsend_app/widget/dialogs/transfer_steps.dart';
import 'package:localsend_app/widget/file_thumbnail.dart';
import 'package:localsend_app/widget/kaze_list_item.dart';
import 'package:localsend_app/widget/transfer_actions.dart';
import 'package:localsend_app/widget/transfer_controls.dart';
import 'package:localsend_app/widget/transfer_estimate.dart';
import 'package:localsend_app/widget/transfer_notice.dart';
import 'package:localsend_app/widget/workspace_surface.dart';
import 'package:localsend_isolates/model/file_status.dart';
import 'package:localsend_isolates/model/file_type.dart';
import 'package:localsend_isolates/model/session_status.dart';
import 'package:localsend_isolates/util/file_size_helper.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path/path.dart' as p;
import 'package:refena_flutter/refena_flutter.dart';
import 'package:routerino/routerino.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

export 'package:localsend_app/feature/transfer/application/session_commands.dart' show canDismissSend;

ReceiveSessionState? workspaceReceiveSession(BuildContext context, {bool listen = true}) {
  final server = listen ? context.watch(serverProvider) : context.read(serverProvider);
  final session = server?.session;
  if (server == null || server.webUpload || session == null || session.message != null || session.status == SessionStatus.waiting) return null;
  return session;
}

enum TransferCompletionPlacement { header, sectionEnd, external }

void _closeCompletedSend(BuildContext context, SendSessionState send) {
  context.read(transferSessionCommandsProvider).retireOutgoing(send);
}

/// A session-scoped completion action, outside the scrolling file list when possible.
class TransferCompletionButton extends StatelessWidget {
  const TransferCompletionButton({required this.send, super.key});

  final SendSessionState send;

  @override
  Widget build(BuildContext context) {
    final button = SizedBox(
      width: double.infinity,
      child: FilledButton(
        style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(52)),
        onPressed: () => _closeCompletedSend(context, send),
        child: Text(send.status == SessionStatus.finished ? t.general.done : t.general.close),
      ),
    );
    // Match the phone's full-width send action and the tablet's bounded,
    // trailing action without stretching across a wide content pane.
    if (MediaQuery.sizeOf(context).shortestSide < 600) return button;
    return Align(
      alignment: AlignmentDirectional.centerEnd,
      child: ConstrainedBox(constraints: const BoxConstraints(maxWidth: 280), child: button),
    );
  }
}

/// One section per session, in the workspace's existing scroll view.
class TransferSection extends StatelessWidget {
  const TransferSection({
    this.send,
    this.receive,
    this.showSummary = true,
    this.completionPlacement = TransferCompletionPlacement.header,
    this.onCancel,
    super.key,
  }) : assert((send == null) != (receive == null));
  final bool showSummary;
  final TransferCompletionPlacement completionPlacement;
  final VoidCallback? onCancel;
  final SendSessionState? send;
  final ReceiveSessionState? receive;

  @override
  Widget build(BuildContext context) {
    final incoming = receive;
    final outgoing = send;
    final files = incoming?.files.values.toList(growable: false);
    final sent = outgoing?.files.values.toList(growable: false);
    final count = files?.length ?? sent!.length;
    final SessionState session = incoming ?? outgoing!;
    final summary = TransferSummary(
      send: outgoing,
      receive: incoming,
      showCompletionAction: completionPlacement == TransferCompletionPlacement.header,
      onCancel: onCancel,
    );
    final pin =
        (session.status == SessionStatus.sending || completionPlacement == TransferCompletionPlacement.header) &&
        count > 1 &&
        !TransferSteps.inSheetOf(context) &&
        MediaQuery.sizeOf(context).height >= 600 &&
        !WorkspaceSurface.hasLargeText(context);
    return SliverPadding(
      padding: const EdgeInsets.only(bottom: 16),
      sliver: SliverMainAxisGroup(
        slivers: [
          if (showSummary)
            if (pin)
              PinnedHeaderSliver(
                child: Material(
                  color: WorkspaceSurface.isCompact(context)
                      ? Theme.of(context).colorScheme.surface
                      : WorkspaceSurface.panel(Theme.of(context).colorScheme),
                  child: summary,
                ),
              )
            else
              SliverToBoxAdapter(child: summary),
          SliverList.builder(
            itemCount: count,
            itemBuilder: (context, i) => KazeListItem(
              index: i,
              count: count,
              child: _FileRow(
                id: incoming?.sessionId ?? outgoing!.sessionId,
                showIssue: count > 1,
                receive: files?[i],
                send: sent?[i],
                session: session,
              ),
            ),
          ),
          if (completionPlacement == TransferCompletionPlacement.sectionEnd && canDismissSend(outgoing))
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.only(top: 12),
                child: TransferCompletionButton(send: outgoing!),
              ),
            ),
        ],
      ),
    );
  }
}

class TransferSummary extends StatelessWidget {
  const TransferSummary({this.send, this.receive, this.showCompletionAction = true, this.onCancel, super.key})
    : assert((send == null) != (receive == null));
  final bool showCompletionAction;
  final SendSessionState? send;
  final ReceiveSessionState? receive;
  final VoidCallback? onCancel;

  Future<void> _stop(BuildContext context, String name) async {
    final SessionState snapshot = receive ?? send!;
    if (snapshot.status == SessionStatus.sending) {
      final cancel = await TransferSteps.open<bool>(
        context,
        CancelSessionGuard(
          session: snapshot,
          child: Builder(
            builder: (context) => TransferForm(
              title: Text(t.dialogs.cancelSession.title),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 8,
                children: [
                  Text(name, maxLines: 2, overflow: TextOverflow.ellipsis, style: Theme.of(context).textTheme.titleMediumEmphasized),
                  Text(t.dialogs.cancelSession.content),
                ],
              ),
              actions: [
                TextButton(onPressed: () => TransferSteps.finish(context, false), child: Text(t.general.continueStr)),
                FilledButton(onPressed: () => TransferSteps.finish(context, true), child: Text(t.general.stop)),
              ],
            ),
          ),
        ),
      );
      if (!context.mounted || cancel != true) return;
    }
    context.read(transferSessionCommandsProvider).stopFromSummary(snapshot, onCancelOutgoing: onCancel);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final incoming = receive;
    final outgoing = send;
    final SessionState session = incoming ?? outgoing!;
    final id = incoming?.sessionId ?? outgoing!.sessionId;
    final device = incoming?.sender ?? outgoing!.target;
    final name = incoming?.senderAlias ?? context.watch(deviceNicknamesProvider)[device.fingerprint] ?? device.alias;
    final status = session.status;
    final active = status == SessionStatus.sending || status == SessionStatus.waiting;
    final hashing = status == SessionStatus.waiting && outgoing != null && outgoing.hashedFileCount < outgoing.files.length;
    final singleError = incoming?.files.values.singleOrNull?.errorMessage ?? outgoing?.files.values.singleOrNull?.errorMessage;
    final problem = status == SessionStatus.finishedWithErrors
        ? (outgoing?.issue ??
                  (singleError == null
                      ? null
                      : TransferIssue.identify(singleError, fallback: incoming == null ? TransferIssue.send : TransferIssue.receive)))
              ?.feedback
        : null;
    final title = switch (status) {
      SessionStatus.waiting when hashing => t.sendPage.calculatingChecksum(curr: outgoing.hashedFileCount, n: outgoing.files.length),
      SessionStatus.waiting => t.sendPage.waiting,
      SessionStatus.sending => incoming != null ? t.progressPage.titleReceiving : t.progressPage.titleSending,
      SessionStatus.finished => incoming == null ? t.progressPage.sent : t.progressPage.received,
      SessionStatus.recipientBusy => t.sendPage.busy,
      SessionStatus.declined => t.sendPage.rejected,
      SessionStatus.tooManyAttempts => t.sendPage.tooManyAttempts,
      SessionStatus.canceledBySender => t.progressPage.total.title.canceledSender,
      SessionStatus.canceledByReceiver => t.progressPage.total.title.canceledReceiver,
      SessionStatus.finishedWithErrors => problem?.title ?? t.failures.summary,
    };
    final files = incoming?.files.values.map((f) => f.file) ?? outgoing!.files.values.map((f) => f.file);
    final transfer = context.read(fileTransferProvider);
    final selected = files.where((f) => transfer.getStatus(sessionId: id, fileId: f.id) != FileStatus.skipped).toList(growable: false);
    final fileCount = !active && outgoing != null && selected.isEmpty ? outgoing.files.length : selected.length;
    final size = selected.fold<int>(0, (total, f) => total + f.size);
    final showFolder =
        incoming != null &&
        checkPlatformWithFileSystem() &&
        selected.any((file) {
          final entry = incoming.files[file.id]!;
          if (entry.path != null || entry.savedToGallery) return !entry.savedToGallery;
          return !incoming.saveToGallery || (file.fileType != FileType.image && file.fileType != FileType.video);
        });
    final showProgress = status == SessionStatus.sending || hashing;
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TransferSectionHeader(
            title: title,
            actions: [
              if (active)
                TextButton(onPressed: () => _stop(context, name), child: Text(t.general.cancel))
              else if (incoming != null || showCompletionAction)
                FilledButton.tonal(
                  onPressed: () => _stop(context, name),
                  child: Text(status == SessionStatus.finished ? t.general.done : t.general.close),
                ),
            ],
          ),
          ListTile(
            key: ValueKey('transfer-summary-device-$id'),
            shape: transferTileShape,
            contentPadding: const EdgeInsets.symmetric(horizontal: 16),
            titleAlignment: ListTileTitleAlignment.center,
            leading: CircleAvatar(child: Icon(incoming == null ? Symbols.north_east_rounded : Symbols.south_west_rounded)),
            title: Text(name, maxLines: 1, overflow: TextOverflow.ellipsis),
            subtitle: Wrap(
              spacing: 12,
              runSpacing: 4,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Text([t.progressPage.fileCount(n: fileCount), if (!showProgress && selected.length > 1) size.asReadableFileSize].join(' · ')),
                if (showFolder)
                  Tooltip(
                    message: destinationLabel(incoming.destinationDirectory),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      spacing: 4,
                      children: [
                        Icon(Symbols.folder_open_rounded, size: 18, color: theme.colorScheme.primary, semanticLabel: t.receiveHistoryPage.openFolder),
                        Flexible(
                          child: Text(
                            theme.platform.isKazeMobile && !incoming.destinationDirectory.startsWith('content://')
                                ? p.posix.basename(incoming.destinationDirectory)
                                : destinationLabel(incoming.destinationDirectory),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(color: theme.colorScheme.primary),
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
            onTap: showFolder ? () => openTransferFolder(context, incoming.destinationDirectory) : null,
            trailing: status == SessionStatus.waiting && device.https && device.fingerprint.isNotEmpty
                ? IconButton(
                    tooltip: t.verifyPage.title,
                    onPressed: () => context.push(() => VerifyPage(fingerprint: CombinedFingerprint.load(context, device.fingerprint))),
                    icon: const Icon(Symbols.verified_user_rounded),
                  )
                : null,
          ),
          if (problem != null || status == SessionStatus.tooManyAttempts)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: TransferNotice(message: problem?.hint ?? t.failures.pinLimit),
            ),
          if (showProgress)
            Consumer(
              builder: (context, ref) {
                final notifier = ref.watch(fileTransferProvider);
                var bytes = 0;
                var finished = 0;
                for (final file in selected) {
                  if (notifier.getStatus(sessionId: id, fileId: file.id) == FileStatus.finished) {
                    bytes += file.size;
                    finished++;
                  } else {
                    bytes += (notifier.getProgress(sessionId: id, fileId: file.id) * file.size).round();
                  }
                }
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(height: 8),
                    LinearProgressIndicator(value: size > 0 ? (bytes / size).clamp(0, 1) : null, semanticsLabel: title),
                    const SizedBox(height: 8),
                    TransferEstimate(
                      sessionId: id,
                      session: session,
                      progress: notifier,
                      bytes: bytes,
                      totalBytes: size,
                      builder: (speed, remaining) => Text(
                        [
                          if (selected.length > 1 && !hashing) '$finished / ${selected.length}',
                          '${bytes.asReadableFileSize} / ${size.asReadableFileSize}',
                          if (speed != null && speed > 0) '${speed.asReadableFileSize}/s',
                          if (remaining != null && remaining.isNotEmpty) remaining,
                        ].join(' · '),
                        style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant),
                      ),
                    ),
                  ],
                );
              },
            ),
        ],
      ),
    );
  }
}

class _FileRow extends StatelessWidget {
  const _FileRow({required this.id, required this.session, required this.send, required this.receive, required this.showIssue});
  final String id;
  final bool showIssue;
  final SessionState session;
  final SendingFile? send;
  final ReceivingFile? receive;

  @override
  Widget build(BuildContext context) {
    final file = receive?.file ?? send!.file;
    final notifier = context.watch(fileTransferProvider);
    final state = notifier.getStatus(sessionId: id, fileId: file.id);
    final status = session.status;
    final retry = transferFileRetryButton(context, session: session, fileId: file.id, fileStatus: state);
    final name = receive?.desiredName ?? file.fileName;
    final message = file.fileType == FileType.text ? send?.bytes : null;
    final gallery = receive?.savedToGallery == true;
    final path = state == FileStatus.finished ? receive?.path : null;
    final error = receive?.errorMessage ?? send?.errorMessage;
    final failed = state == FileStatus.failed;
    final running = status == SessionStatus.sending;
    final label = switch (state) {
      FileStatus.skipped => t.general.skipped,
      FileStatus.finished when gallery => t.progressPage.savedToGallery,
      FileStatus.failed => send != null ? t.failures.notSent : t.failures.notReceived,
      FileStatus.canceled =>
        status == SessionStatus.canceledByReceiver ? t.progressPage.total.title.canceledReceiver : t.progressPage.total.title.canceledSender,
      FileStatus.sending when running => '${(notifier.getProgress(sessionId: id, fileId: file.id) * 100).floor()}%',
      FileStatus.queue when running => t.general.queue,
      _ => null,
    };
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      titleAlignment: ListTileTitleAlignment.center,
      leading: SmartFileThumbnail(bytes: send?.thumbnail, asset: send?.asset, path: path ?? send?.path, fileType: file.fileType),
      title: message == null
          ? TransferFileName(ReceivedContent.publishedName(name, gallery ? null : path))
          : transferItemTitle(createMessageLabel(message), style: null, isMessage: true),
      subtitle: Text(
        transferFileDetails(name, [file.size.asReadableFileSize, ?label].join(' · ')),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: failed ? TextStyle(color: Theme.of(context).colorScheme.error) : null,
      ),
      onTap: path == null ? null : () => openFile(context, file.fileType, path, fileName: name),
      trailing: failed && ((showIssue && error != null) || retry != null)
          ? Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (showIssue && error != null)
                  ErrorInfoButton(issue: TransferIssue.identify(error, fallback: send != null ? TransferIssue.send : TransferIssue.receive)),
                ?retry,
              ],
            )
          : state == FileStatus.finished
          ? Icon(Symbols.check_circle_rounded, color: Theme.of(context).colorScheme.primary, semanticLabel: t.general.finished)
          : null,
    );
  }
}

/// Native progress and auto-finish outlive a tab switch. Neither owns or pops a route.
class TransferMonitor extends StatefulWidget {
  const TransferMonitor({required this.child, super.key});
  final Widget child;

  @override
  State<TransferMonitor> createState() => _TransferMonitorState();
}

class _TransferMonitorState extends State<TransferMonitor> {
  final _timers = Map<SessionState, Timer>.identity();
  bool _awake = false;
  SessionStatus? _lastStatus;

  Future<void> _setAwake(bool value) async {
    if (_awake == value || checkPlatform([TargetPlatform.android])) return;
    _awake = value;
    try {
      await WakelockPlus.toggle(enable: value);
    } on Exception {
      // Some desktop hosts do not provide a screen-saver service.
    }
  }

  @override
  void dispose() {
    for (final timer in _timers.values) {
      timer.cancel();
    }
    if (_lastStatus != null) unawaited(TaskbarHelper.clearProgressBar());
    unawaited(_setAwake(false));
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final incoming = workspaceReceiveSession(context);
    // Multi-send owns its own completion, but each active upload still
    // contributes to native progress and keeps the device awake.
    final outgoing = context.watch(sendProvider).values.where((s) => !s.background || s.status == SessionStatus.sending);
    final sessions = <String, SessionState>{
      ?incoming?.sessionId: ?incoming,
      for (final s in outgoing) s.sessionId: s,
    };
    final autoFinish = sessions.isNotEmpty && context.watch(settingsProvider.select((s) => s.autoFinish));
    final finished = Set<SessionState>.identity();
    if (autoFinish) finished.addAll(sessions.values.where((session) => session.status == SessionStatus.finished));
    _timers.removeWhere((session, timer) {
      if (finished.contains(session)) return false;
      timer.cancel();
      return true;
    });
    for (final session in finished) {
      _timers.putIfAbsent(
        session,
        () => Timer(const Duration(seconds: 3), () {
          _timers.remove(session);
          context.read(transferSessionCommandsProvider).stopFromSummary(session);
        }),
      );
    }
    final active = sessions.values.where((s) => s.status == SessionStatus.sending);
    unawaited(_setAwake(active.isNotEmpty));
    if (Theme.of(context).platform.isKazeDesktop) {
      final status = active.isNotEmpty ? SessionStatus.sending : sessions.values.firstOrNull?.status;
      if (status == SessionStatus.sending) {
        final progress = context.watch(fileTransferProvider);
        var total = 0;
        var bytes = 0;
        for (final MapEntry(:key, :value) in sessions.entries) {
          if (value.status != SessionStatus.sending) continue;
          final files = value is ReceiveSessionState
              ? value.files.values.map((f) => f.file)
              : (value as SendSessionState).files.values.map((f) => f.file);
          for (final file in files) {
            final state = progress.getStatus(sessionId: key, fileId: file.id);
            if (state == FileStatus.skipped) continue;
            total += file.size;
            bytes += state == FileStatus.finished ? file.size : (file.size * progress.getProgress(sessionId: key, fileId: file.id)).round();
          }
        }
        unawaited(TaskbarHelper.setProgressBar(bytes, total));
      } else if (status != _lastStatus) {
        unawaited(status == null ? TaskbarHelper.clearProgressBar() : TaskbarHelper.visualizeStatus(status));
      }
      _lastStatus = status;
    }
    return widget.child;
  }
}
