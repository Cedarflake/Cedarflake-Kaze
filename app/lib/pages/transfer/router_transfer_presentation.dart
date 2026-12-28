import 'dart:async';

import 'package:localsend_app/feature/transfer/application/receive_prompt.dart';
import 'package:localsend_app/feature/transfer/application/session_commands.dart';
import 'package:localsend_app/feature/transfer/application/transfer_feedback.dart';
import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/model/selection_picker.dart';
import 'package:localsend_app/model/workspace/home_tab.dart';
import 'package:localsend_app/pages/progress_page.dart';
import 'package:localsend_app/pages/receive_page.dart' hide ReceivePageVm;
import 'package:localsend_app/pages/send_page.dart';
import 'package:localsend_app/provider/favorites_provider.dart';
import 'package:localsend_app/provider/network/send_provider.dart';
import 'package:localsend_app/provider/transfer_presentation_provider.dart';
import 'package:localsend_app/provider/workspace_provider.dart';
import 'package:localsend_app/util/native/platform_check.dart';
import 'package:localsend_app/util/ui/open_file.dart';
import 'package:localsend_app/util/ui/snackbar.dart';
import 'package:localsend_app/util/ui/transfer_prompt_routes.dart';
import 'package:localsend_app/widget/dialogs/loading_dialog.dart';
import 'package:localsend_app/widget/dialogs/open_file_dialog.dart';
import 'package:localsend_app/widget/dialogs/pin_dialog.dart';
import 'package:localsend_app/widget/dialogs/transfer_sheet.dart';
import 'package:localsend_app/widget/picker_feedback.dart';
import 'package:localsend_isolates/model/session_status.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path/path.dart' as p;
import 'package:refena_flutter/addons.dart';
import 'package:refena_flutter/refena_flutter.dart';
import 'package:routerino/routerino.dart';

/// Translates transfer effects into the existing navigation surfaces. This
/// adapter never accepts an upload, modifies a transfer or persists history.
class RouterTransferPresentation implements TransferPresentation {
  final Ref _ref;

  RouterTransferPresentation(this._ref);

  Future<void>? _pinPrompt;

  @override
  void showClipboardUnavailable() {
    Routerino.navigatorKey.currentContext?.showSnackBar('${t.failures.clipboardWrite} · ${t.failures.clipboardWriteHint}');
  }

  @override
  void showClipboardRevoked({required bool reenabled}) {
    Routerino.navigatorKey.currentContext?.showSnackBar(reenabled ? t.failures.sendHint : t.failures.clipboardRevoked);
  }

  @override
  void showMissingClipboardFile() {
    Routerino.navigatorKey.currentContext?.showSnackBar(t.failures.clipboardMissing);
  }

  @override
  void showReceiveDestinationError() {
    Routerino.navigatorKey.currentContext?.showSnackBar(t.failures.destination);
  }

  @override
  void showReceiveConfirmationFailure() {
    Routerino.navigatorKey.currentContext?.showSnackBar(t.receivePage.confirmationFailed);
  }

  @override
  void showInvalidReceiveSelection() {
    Routerino.navigatorKey.currentContext?.showSnackBar(t.sendTab.selectFiles);
  }

  @override
  void showQuickReceiveProgress(String sessionId) {
    _showIncomingProgress(sessionId);
  }

  void _showIncomingProgress(String sessionId) {
    unawaited(
      _ref
          .read(transferPromptRoutesProvider)
          .push(
            Routerino.context,
            (direction: ProgressDirection.incoming, sessionId: sessionId),
            TransferPromptRole.progress,
            () => ProgressPage(showAppBar: false, closeSessionOnClose: true, sessionId: sessionId, direction: ProgressDirection.incoming),
            transition: RouterinoTransition.noTransition,
          ),
    );
  }

  @override
  bool showReceivePrompt(ViewProvider<ReceivePageVm> prompt, {required bool inWorkspace}) {
    final context = Routerino.context;
    if (!context.mounted) return false;
    if (inWorkspace) {
      unawaited(showReceiveRequest(context, prompt, desktop: Theme.of(context).platform.isKazeDesktop));
    } else {
      _showReceiveWaiting(context, prompt);
    }
    return true;
  }

  @override
  void showStandaloneReceivePrompt(ViewProvider<ReceivePageVm> prompt) {
    _showReceiveWaiting(Routerino.context, prompt);
  }

  void _showReceiveWaiting(BuildContext context, ViewProvider<ReceivePageVm> prompt) {
    final sessionId = _ref.read(prompt).sessionId;
    unawaited(
      _ref
          .read(transferPromptRoutesProvider)
          .push(
            context,
            sessionId == null ? null : (direction: ProgressDirection.incoming, sessionId: sessionId),
            TransferPromptRole.waiting,
            () => ReceivePage(prompt),
          ),
    );
  }

  @override
  void showAcceptedReceiveProgress(String sessionId, {required bool inWorkspace}) {
    if (inWorkspace) {
      _ref.read(homePageControllerProvider).changeTab(HomeTab.send);
    } else {
      final identity = (direction: ProgressDirection.incoming, sessionId: sessionId);
      _showIncomingProgress(sessionId);
      final prompts = _ref.read(transferPromptRoutesProvider);
      prompts.retire(identity, TransferPromptRole.receiveOptions);
      prompts.retire(identity, TransferPromptRole.waiting);
    }
  }

  @override
  void closeReceiveOptions(String sessionId) {
    _ref.read(transferPromptRoutesProvider).retire(
      (direction: ProgressDirection.incoming, sessionId: sessionId),
      TransferPromptRole.receiveOptions,
    );
  }

  @override
  void showReceiveCompletion(ReceiveCompletion completion) {
    // The native receipt can complete while another transfer owns the screen.
    // Retire only A's incoming progress route and never recreate HomePage or
    // pop the unrelated upper route. A dropped/covered A gets a passive action.
    final wasCurrent =
        !completion.inline &&
        _ref.read(transferPromptRoutesProvider).retire(
          (direction: ProgressDirection.incoming, sessionId: completion.sessionId),
          TransferPromptRole.progress,
        );
    final context = Routerino.navigatorKey.currentContext;
    if (context == null || !context.mounted) return;
    final filePath = completion.filePath;
    if (wasCurrent && filePath != null && filePath.isNotEmpty) {
      unawaited(
        OpenFileDialog.open(
          context,
          filePath: filePath,
          fileName: completion.fileName,
          fileType: completion.fileType,
          openGallery: completion.savedToGallery,
        ),
      );
      return;
    }

    final openGallery = completion.savedToGallery && filePath == null && checkPlatform([TargetPlatform.android]);
    final folder = completion.fileCount > 1 && !completion.savedToGallery && checkPlatformIsDesktop();
    context.showSnackBar(
      // Keep the existing completion caption and explicitly offered open action.
      [t.progressPage.received, completion.senderAlias].join(' · '),
      action: !openGallery && (filePath == null || filePath.isEmpty)
          ? null
          : SnackBarAction(
              label: folder ? t.receiveHistoryPage.openFolder : t.general.open,
              onPressed: () async {
                if (openGallery) {
                  await openTransferGallery(context);
                } else if (folder) {
                  await openTransferFolder(context, completion.destinationDirectory);
                } else if (context.mounted && filePath != null) {
                  await openFile(context, completion.fileType, filePath, fileName: completion.fileName);
                }
              },
            ),
    );
  }

  @override
  void showSendWaiting(String sessionId) {
    unawaited(
      _ref
          .read(transferPromptRoutesProvider)
          .push(
            Routerino.context,
            (direction: ProgressDirection.outgoing, sessionId: sessionId),
            TransferPromptRole.waiting,
            () => SendPage(showAppBar: false, closeSessionOnClose: true, sessionId: sessionId),
            transition: RouterinoTransition.fade(),
          ),
    );
  }

  @override
  Future<String?> promptSendPin({required String sessionId, required bool showInvalidPin}) async {
    // Several recipients can ask simultaneously. Wait for the previous
    // surface to leave the overlay, without retaining its PIN.
    final previous = _pinPrompt;
    final dismissed = Completer<void>();
    _pinPrompt = dismissed.future;
    try {
      if (previous != null) await previous;
      final context = Routerino.navigatorKey.currentContext;
      if (_ref.container.disposed || context == null || !context.mounted) return null;
      final session = _ref.read(sendProvider)[sessionId];
      if (session == null || session.status != SessionStatus.waiting) return null;
      final recipient = session.target;
      return await openTransferPanel<String>(
        context,
        Builder(
          builder: (context) {
            final waiting = context.watch(sendProvider.select((s) => s[sessionId]?.status == SessionStatus.waiting));
            final nickname = context.watch(deviceNicknamesProvider.select((s) => s[recipient.fingerprint]));
            return PinDialog(
              obscureText: true,
              showInvalidPin: showInvalidPin,
              recipient: recipient,
              nickname: nickname,
              closeWhenCurrent: !waiting,
            );
          },
        ),
      );
    } finally {
      if (identical(_pinPrompt, dismissed.future)) _pinPrompt = null;
      dismissed.complete();
    }
  }

  @override
  void returnToSendHome(String sessionId) {
    // Keep the existing HomePage/PageController; do not pop another transfer.
    selectSendWorkspace();
    _ref.read(transferPromptRoutesProvider).retire(
      (direction: ProgressDirection.outgoing, sessionId: sessionId),
      TransferPromptRole.waiting,
    );
  }

  @override
  void showSendProgress(String sessionId, {required bool background, required void Function() onClosed}) {
    unawaited(
      Routerino.context
          .push(
            () => ProgressPage(
              showAppBar: background,
              closeSessionOnClose: !background,
              sessionId: sessionId,
              direction: ProgressDirection.outgoing,
            ),
            transition: RouterinoTransition.fade(),
          )
          .then((_) => onClosed()),
    );
    _ref.read(transferPromptRoutesProvider).retire(
      (direction: ProgressDirection.outgoing, sessionId: sessionId),
      TransferPromptRole.waiting,
    );
  }

  @override
  void selectSendWorkspace() {
    _ref.redux(homePageControllerProvider).dispatch(ChangeTabAction(HomeTab.send));
  }

  @override
  void showNextReceiveFolder(String selected, {required void Function() onCancel}) {
    final context = _ref.read(navigationProvider).key.currentContext;
    if (context != null && context.mounted) {
      context.showSnackBar(
        '${t.sendTab.nextBatch} ${p.basename(selected)}',
        maxLines: 1,
        action: SnackBarAction(label: t.sendTab.mobile.undo, onPressed: onCancel),
      );
    }
  }

  @override
  void showInvalidReceiveFolder() {
    final context = _ref.read(navigationProvider).key.currentContext;
    if (context != null && context.mounted) context.showSnackBar(t.sendTab.invalidFolder);
  }

  @override
  void showSelectionFeedback(PickerFeedback feedback) {
    final context = _ref.read(navigationProvider).key.currentContext;
    if (context != null && context.mounted) context.showSnackBar(feedback.message);
  }

  @override
  Future<PickerFeedback?> withSelectionLoading(Future<PickerFeedback?> Function() work) {
    return LoadingDialog.during(_ref.read(navigationProvider).key.currentState, work());
  }
}
