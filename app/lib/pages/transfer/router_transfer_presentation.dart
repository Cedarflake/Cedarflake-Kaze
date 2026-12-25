import 'dart:async';

import 'package:localsend_app/feature/transfer/receive_prompt.dart';
import 'package:localsend_app/feature/transfer/session_commands.dart';
import 'package:localsend_app/feature/transfer/transfer_presentation.dart';
import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/pages/home_page.dart';
import 'package:localsend_app/pages/progress_page.dart';
import 'package:localsend_app/pages/receive_page.dart' hide ReceivePageVm;
import 'package:localsend_app/pages/send_page.dart';
import 'package:localsend_app/provider/workspace_provider.dart';
import 'package:localsend_app/util/native/channel/android_channel.dart' as android;
import 'package:localsend_app/util/native/open_folder.dart';
import 'package:localsend_app/util/native/platform_check.dart';
import 'package:localsend_app/util/ui/open_file.dart';
import 'package:localsend_app/util/ui/snackbar.dart';
import 'package:localsend_app/util/ui/transfer_prompt_routes.dart';
import 'package:localsend_app/widget/dialogs/loading_dialog.dart';
import 'package:localsend_app/widget/dialogs/open_file_dialog.dart';
import 'package:localsend_app/widget/dialogs/pin_dialog.dart';
import 'package:material_ui/material_ui.dart';
import 'package:refena_flutter/addons.dart';
import 'package:refena_flutter/refena_flutter.dart';
import 'package:routerino/routerino.dart';

/// Translates transfer effects into the existing navigation surfaces. This
/// adapter never accepts an upload, modifies a transfer or persists history.
class RouterTransferPresentation implements TransferPresentation {
  final Ref _ref;

  RouterTransferPresentation(this._ref);

  @override
  void showReceiveDestinationError() {
    Routerino.navigatorKey.currentContext?.showSnackBar('${t.settingsTab.receive.destination} · ${t.general.error}');
  }

  @override
  void showQuickReceiveProgress(String sessionId) {
    unawaited(
      Routerino.context.pushImmediately(
        () => ProgressPage(showAppBar: false, closeSessionOnClose: true, sessionId: sessionId, direction: ProgressDirection.incoming),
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
      unawaited(
        Routerino.context.pushImmediately(
          () => ProgressPage(showAppBar: false, closeSessionOnClose: true, sessionId: sessionId, direction: ProgressDirection.incoming),
        ),
      );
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
    final filePath = completion.filePath;
    if (completion.inline) {
      final context = Routerino.context;
      if (!context.mounted) return;
      final openGallery = completion.savedToGallery && filePath == null && checkPlatform([TargetPlatform.android]);
      final folder = completion.fileCount > 1 && !completion.savedToGallery && checkPlatformIsDesktop();
      context.showSnackBar(
        '${t.progressPage.received} · ${completion.senderAlias}',
        action: !openGallery && (filePath == null || filePath.isEmpty)
            ? null
            : SnackBarAction(
                label: folder ? t.receiveHistoryPage.openFolder : t.general.open,
                onPressed: () async {
                  if (openGallery) {
                    await android.openGallery();
                  } else if (folder) {
                    await openFolder(folderPath: completion.destinationDirectory);
                  } else if (context.mounted && filePath != null) {
                    await openFile(context, completion.fileType, filePath, fileName: completion.fileName);
                  }
                },
              ),
      );
      return;
    }

    unawaited(Routerino.context.pushRootImmediately(() => const HomePage(initialTab: HomeTab.send, appStart: false)));
    if (filePath != null && filePath.isNotEmpty) {
      unawaited(
        OpenFileDialog.open(
          Routerino.context,
          filePath: filePath,
          fileName: completion.fileName,
          fileType: completion.fileType,
          openGallery: completion.savedToGallery,
        ),
      );
    }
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
  Future<String?> promptSendPin({required bool showInvalidPin}) {
    return showDialog<String>(
      context: Routerino.context,
      builder: (_) => PinDialog(obscureText: true, showInvalidPin: showInvalidPin),
    );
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
  void showNextReceiveFolder(String? selected, {required void Function() onCancel}) {
    final context = _ref.read(navigationProvider).key.currentContext;
    if (context != null && context.mounted) {
      context.showSnackBar(
        '${t.sendTab.nextBatch} $selected',
        action: SnackBarAction(label: t.general.cancel, onPressed: onCancel),
      );
    }
  }

  @override
  void showInvalidReceiveFolder() {
    final context = _ref.read(navigationProvider).key.currentContext;
    if (context != null && context.mounted) context.showSnackBar(t.sendTab.invalidFolder);
  }

  @override
  Future<bool> withSelectionLoading(Future<bool> Function() work) {
    return LoadingDialog.during(_ref.read(navigationProvider).key.currentState, work());
  }
}
