import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:localsend_app/feature/share/application/share_intake.dart';
import 'package:localsend_app/feature/window/tray_window_controller.dart';
import 'package:localsend_app/model/share/android_channel.dart';
import 'package:localsend_app/model/share/share_intake_port.dart';
import 'package:localsend_app/model/workspace/home_tab.dart';
import 'package:localsend_app/provider/app_arguments_provider.dart';
import 'package:localsend_app/provider/network/send_provider.dart';
import 'package:localsend_app/provider/network/server/server_provider.dart';
import 'package:localsend_app/provider/selection/picker_workflow_provider.dart';
import 'package:localsend_app/provider/selection/selected_sending_files_provider.dart';
import 'package:localsend_app/provider/tv_provider.dart';
import 'package:localsend_app/provider/workspace_provider.dart';
import 'package:localsend_app/util/native/cross_file_converters.dart';
import 'package:localsend_app/util/native/share_intake.dart';
import 'package:localsend_isolates/model/session_status.dart';
import 'package:refena_flutter/refena_flutter.dart';

final workspaceShareIntakeProvider = NotifierProvider<ShareIntakeOwner, WorkspaceShareIntake>((ref) => ShareIntakeOwner(bindShareIntake(ref)));

class ShareIntakeOwner extends Notifier<WorkspaceShareIntake> {
  ShareIntakeOwner(this._intake);
  final WorkspaceShareIntake _intake;

  @override
  WorkspaceShareIntake init() => _intake;

  @override
  void dispose() {
    unawaited(_intake.close());
    super.dispose();
  }
}

WorkspaceShareIntake bindShareIntake(
  Ref ref, {
  ShareIntakePort? intake,
  Future<bool> Function(IntakeActive)? restoreCamera,
  Future<void> Function(IosSharePayload)? dispatchIos,
}) => WorkspaceShareIntake(
  platform: switch (defaultTargetPlatform) {
    TargetPlatform.android => SharePlatform.android,
    TargetPlatform.iOS => SharePlatform.ios,
    TargetPlatform.macOS => SharePlatform.macos,
    _ => SharePlatform.other,
  },
  intake: intake ?? NativeShareIntake(),
  openFiles: (paths, current) => ref.global.dispatchAsync(
    HandleAppStartArgumentsAction(args: paths ?? ref.read(appArgumentsProvider), whileActive: current),
  ),
  insertText: (items) {
    for (final text in items) {
      ref.redux(selectedSendingFilesProvider).dispatch(AddMessageAction(message: text));
    }
    ref.redux(homePageControllerProvider).dispatch(ChangeTabAction(HomeTab.send));
  },
  showWindow: () => showDesktopWindow(ref),
  restoreCamera: restoreCamera ?? (current) => ref.read(selectionPickerWorkflowProvider).restoreCameraSelection(whileActive: current),
  dispatchAndroid: (event, current) => handleAndroidShareEvent(ref, event, whileActive: current),
  dispatchIos: (payload, current) => dispatchIos?.call(payload) ?? ref.global.dispatchAsync(HandleIosShareAction(payload, whileActive: current)),
  setOpening: (opening) {
    if (!ref.container.disposed) ref.notifier(openingShareProvider).setState((_) => opening);
  },
);

Future<void> handleAndroidShareEvent(Ref ref, AndroidShareEvent event, {IntakeActive? whileActive}) async {
  if (whileActive?.call() == false) return;
  switch (event) {
    case AndroidShareSignal.reading:
      ref.notifier(openingShareProvider).setState((_) => true);
      return;
    case AndroidShareSignal.home:
      final home = ref.read(homePageControllerProvider);
      final sending = ref
          .read(sendProvider)
          .values
          .any((session) => session.status == SessionStatus.waiting || session.status == SessionStatus.sending);
      final receiving = ref.read(serverProvider)?.session?.status == SessionStatus.sending;
      if (home.sharedFiles != null || sending || receiving) home.changeTab(HomeTab.send);
    case AndroidSharePayload():
      await ref.global.dispatchAsync(HandleAndroidShareAction(event, asSheet: !ref.read(tvProvider), whileActive: whileActive));
  }
  if (!ref.container.disposed && whileActive?.call() != false) ref.notifier(openingShareProvider).setState((_) => false);
}

class HandleAndroidShareAction extends AsyncGlobalAction {
  final AndroidSharePayload share;

  final bool asSheet;

  final IntakeActive? whileActive;
  HandleAndroidShareAction(this.share, {this.asSheet = true, this.whileActive});

  @override
  Future<void> reduce() async {
    bool current() => !ref.container.disposed && (whileActive?.call() ?? true);
    if (!current()) return;
    final text = share.text;
    if (asSheet) {
      final files = await sharedFiles(
        text: text,
        attachments: share.files,
        key: (file) => file.uri,
        read: CrossFileConverters.convertFileInfo,
        current: current,
      );
      if (current() && files.isNotEmpty) ref.redux(homePageControllerProvider).dispatch(ChangeTabAction(HomeTab.send, sharedFiles: files));
      return;
    }
    if (text != null && text.trim().isNotEmpty) {
      ref.redux(selectedSendingFilesProvider).dispatch(AddMessageAction(message: text));
    } else if (share.files.isEmpty) {
      return;
    }
    if (share.files.isNotEmpty) {
      final draft = ref.notifier(selectedSendingFilesProvider).beginImport(replace: false, whileActive: current);
      final readers = [for (final file in share.files) () => CrossFileConverters.convertFileInfo(file)];
      if (!await draft.files(readers)) return;
    }
    if (current()) ref.redux(homePageControllerProvider).dispatch(ChangeTabAction(HomeTab.send));
  }
}

class HandleIosShareAction extends AsyncGlobalAction {
  final IosSharePayload payload;

  final IntakeActive? whileActive;
  HandleIosShareAction(this.payload, {this.whileActive});

  @override
  Future<void> reduce() async {
    bool current() => !ref.container.disposed && (whileActive?.call() ?? true);
    final files = await sharedFiles(
      text: payload.content,
      attachments: payload.attachmentPaths,
      key: (path) => path,
      read: CrossFileConverters.convertSharedPath,
      current: current,
    );
    if (current() && files.isNotEmpty) ref.redux(homePageControllerProvider).dispatch(ChangeTabAction(HomeTab.send, sharedFiles: files));
  }
}
