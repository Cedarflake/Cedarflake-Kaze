import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:localsend_app/feature/share/application/share_intake.dart';
import 'package:localsend_app/model/share/android_channel.dart';
import 'package:localsend_app/model/share/share_intake_port.dart';
import 'package:localsend_app/model/workspace/home_tab.dart';
import 'package:localsend_app/provider/app_arguments_provider.dart';
import 'package:localsend_app/provider/network/send_provider.dart';
import 'package:localsend_app/provider/network/server/server_provider.dart';
import 'package:localsend_app/provider/selection/picker_workflow_provider.dart';
import 'package:localsend_app/provider/selection/selected_sending_files_provider.dart';
import 'package:localsend_app/provider/tray_window_controller.dart';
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
  dispatchIos: (payload, current) async {
    if (dispatchIos == null) return ref.global.dispatchAsync(HandleIosShareAction(payload, whileActive: current));
    await dispatchIos(payload);
    return 0;
  },
  setOpening: (opening) => _setOpening(ref, opening),
);

void _setOpening(Ref ref, bool opening) {
  if (ref.container.disposed) return;
  ref.notifier(openingShareProvider).setState((_) => opening);
  if (opening) _retireExternalDraft(ref);
}

// A new intent supersedes the old sheet even if none of its attachments
// can be opened. The local draft and transfers have separate owners.
void _retireExternalDraft(Ref ref) {
  final home = ref.read(homePageControllerProvider);
  if (home.sharedFiles != null) home.changeTab(HomeTab.send);
}

Future<int> handleAndroidShareEvent(Ref ref, AndroidShareEvent event, {IntakeActive? whileActive}) async {
  if (ref.container.disposed || whileActive?.call() == false) return 0;
  var skipped = 0;
  switch (event) {
    case AndroidShareSignal.reading:
      _setOpening(ref, true);
      return 0;
    case AndroidShareSignal.home:
      final home = ref.read(homePageControllerProvider);
      final sending = ref
          .read(sendProvider)
          .values
          .any((session) => session.status == SessionStatus.waiting || session.status == SessionStatus.sending);
      final receiving = ref.read(serverProvider)?.session?.status == SessionStatus.sending;
      if (home.sharedFiles != null || sending || receiving) home.changeTab(HomeTab.send);
    case AndroidSharePayload():
      skipped = await ref.global.dispatchAsync(HandleAndroidShareAction(event, asSheet: !ref.read(tvProvider), whileActive: whileActive));
  }
  if (whileActive?.call() != false) _setOpening(ref, false);
  return skipped;
}

class HandleAndroidShareAction extends AsyncGlobalActionWithResult<int> {
  final AndroidSharePayload share;

  final bool asSheet;

  final IntakeActive? whileActive;
  HandleAndroidShareAction(this.share, {this.asSheet = true, this.whileActive});

  @override
  Future<int> reduce() async {
    bool current() => !ref.container.disposed && (whileActive?.call() ?? true);
    if (!current()) return 0;
    final draft = asSheet ? null : ref.notifier(selectedSendingFilesProvider).beginImport(replace: false, whileActive: current);
    if (asSheet) _retireExternalDraft(ref);
    final (:files, :skipped) = await sharedFiles(
      text: share.text,
      attachments: share.files,
      key: (file) => file.uri,
      read: CrossFileConverters.convertFileInfo,
      current: () => draft?.isCurrent ?? current(),
    );
    if (!current() || draft?.isCurrent == false) return 0;
    final missing = skipped + share.skipped;
    if (files.isEmpty) return missing;
    if (draft != null) {
      if (!draft.commit(files)) return 0;
      ref.redux(homePageControllerProvider).dispatch(ChangeTabAction(HomeTab.send));
      return missing;
    }
    ref.redux(homePageControllerProvider).dispatch(ChangeTabAction(HomeTab.send, sharedFiles: files, shareIncomplete: missing > 0));
    return 0;
  }
}

class HandleIosShareAction extends AsyncGlobalActionWithResult<int> {
  final IosSharePayload payload;

  final IntakeActive? whileActive;
  HandleIosShareAction(this.payload, {this.whileActive});

  @override
  Future<int> reduce() async {
    bool current() => !ref.container.disposed && (whileActive?.call() ?? true);
    if (!current()) return 0;
    _retireExternalDraft(ref);
    final (:files, :skipped) = await sharedFiles(
      text: payload.content,
      attachments: payload.attachmentPaths,
      key: (path) => path,
      read: CrossFileConverters.convertSharedPath,
      current: current,
    );
    if (!current()) return 0;
    if (files.isEmpty) return skipped;
    ref.redux(homePageControllerProvider).dispatch(ChangeTabAction(HomeTab.send, sharedFiles: files, shareIncomplete: skipped > 0));
    return 0;
  }
}
