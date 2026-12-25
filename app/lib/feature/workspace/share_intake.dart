import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:localsend_app/feature/selection/restore_camera_selection.dart';
import 'package:localsend_app/feature/window/tray_window_controller.dart';
import 'package:localsend_app/feature/workspace/cache_maintenance.dart';
import 'package:localsend_app/model/cross_file.dart';
import 'package:localsend_app/model/workspace/home_tab.dart';
import 'package:localsend_app/provider/app_arguments_provider.dart';
import 'package:localsend_app/provider/network/send_provider.dart';
import 'package:localsend_app/provider/network/server/server_provider.dart';
import 'package:localsend_app/provider/selection/selected_sending_files_provider.dart';
import 'package:localsend_app/provider/tv_provider.dart';
import 'package:localsend_app/provider/workspace_provider.dart';
import 'package:localsend_app/util/native/channel/android_channel.dart';
import 'package:localsend_app/util/native/cross_file_converters.dart';
import 'package:localsend_app/util/native/macos_channel.dart';
import 'package:localsend_app/util/native/platform_check.dart';
import 'package:localsend_isolates/model/session_status.dart';
import 'package:logging/logging.dart';
import 'package:refena_flutter/refena_flutter.dart';
import 'package:share_handler/share_handler.dart';

final _logger = Logger('Init');

final workspaceShareIntakeProvider = Provider<WorkspaceShareIntake>((ref) => WorkspaceShareIntake(ref));

/// One share-intake owner per app container/engine, not per HomePage or
/// transient Android share Activity. Reopening the workspace replaces the
/// mobile subscription in the existing order; a page unmount is not an engine
/// retirement.
class WorkspaceShareIntake {
  WorkspaceShareIntake(
    Ref ref, {
    Stream<AndroidShareEvent> Function()? listenAndroid,
    Future<bool> Function(Ref)? restoreCamera,
    ShareHandlerPlatform Function()? iosHandler,
    Future<void> Function(SharedMedia)? dispatchIos,
  }) : _ref = ref,
       _listenAndroid = listenAndroid ?? AndroidShare.listen,
       _restoreCamera = restoreCamera ?? restoreCameraSelection,
       _iosHandler = iosHandler ?? (() => ShareHandlerPlatform.instance),
       _dispatchIos = dispatchIos ?? ((payload) => ref.global.dispatchAsync(HandleIosShareAction(payload)));

  final Ref _ref;
  final Stream<AndroidShareEvent> Function() _listenAndroid;
  final Future<bool> Function(Ref) _restoreCamera;
  final ShareHandlerPlatform Function() _iosHandler;
  final Future<void> Function(SharedMedia) _dispatchIos;
  StreamSubscription<void>? _sharedMediaSubscription;
  StreamSubscription<List<String>>? _macFiles;
  StreamSubscription<List<String>>? _macStrings;

  Future<void> start({required bool appStart, required void Function() onShareFailed}) async {
    final ref = _ref;
    if (appStart) {
      if (defaultTargetPlatform == TargetPlatform.macOS) {
        // handle dropped files
        _macFiles ??= pendingFilesStream.listen((files) async {
          await ref.global.dispatchAsync(
            HandleAppStartArgumentsAction(
              args: files,
            ),
          );
        });

        // handle dropped strings
        _macStrings ??= pendingStringsStream.listen((pendingStrings) {
          for (final string in pendingStrings) {
            ref.redux(selectedSendingFilesProvider).dispatch(AddMessageAction(message: string));
          }
          ref.redux(homePageControllerProvider).dispatch(ChangeTabAction(HomeTab.send));
        });

        await setupMethodCallHandler(onShowWindow: () => showDesktopWindow(ref));
      } else {
        final args = ref.read(appArgumentsProvider);
        await ref.global.dispatchAsync(
          HandleAppStartArgumentsAction(
            args: args,
          ),
        );
      }
    }

    if (checkPlatform([TargetPlatform.android])) {
      if (appStart) {
        // A restored camera result or an unsized shared stream may live in the cache.
        // Finish cleaning old files before allowing the first incoming share through.
        if (!await _restoreCamera(ref)) {
          await ref.global.dispatchAsync(ClearCacheAction());
        }
      }
      await _sharedMediaSubscription?.cancel();
      _sharedMediaSubscription = _listenAndroid()
          .asyncMap((event) async {
            await handleAndroidShareEvent(ref, event);
            if (event is AndroidShare && event.skipped > 0) {
              onShareFailed();
            }
          })
          .listen(
            null,
            onError: (Object error, StackTrace stack) {
              ref.notifier(openingShareProvider).setState((_) => false);
              _logger.warning('Could not read shared items', error, stack);
              onShareFailed();
            },
          );
    } else if (checkPlatformCanReceiveShareIntent()) {
      final shareHandler = _iosHandler();

      await _sharedMediaSubscription?.cancel();
      final initial = appStart ? await shareHandler.getInitialSharedMedia() : null;
      if (appStart && initial == null) await ref.global.dispatchAsync(ClearCacheAction());
      void reportFailure(Object error, StackTrace stack) {
        _logger.warning('Could not read shared items', error, stack);
        onShareFailed();
      }

      Future<void> readAttachments(SharedMedia payload) async {
        ref.notifier(openingShareProvider).setState((_) => true);
        try {
          await _dispatchIos(payload);
        } finally {
          ref.notifier(openingShareProvider).setState((_) => false);
        }
      }

      // Subscribe while the initial attachments are being read, but preserve delivery order.
      final first = initial == null ? null : readAttachments(initial).catchError(reportFailure);
      _sharedMediaSubscription = shareHandler.sharedMediaStream
          .asyncMap((payload) async {
            await first;
            await readAttachments(payload);
          })
          .listen(null, onError: reportFailure);
    }
  }

  /// Explicit owner cleanup for a disposed container or test fixture; the
  /// HomePage mount hook never cancels on a mere route/Activity change.
  Future<void> close() async {
    await _sharedMediaSubscription?.cancel();
    _sharedMediaSubscription = null;
    await _macFiles?.cancel();
    _macFiles = null;
    await _macStrings?.cancel();
    _macStrings = null;
  }
}

Future<void> handleAndroidShareEvent(Ref ref, AndroidShareEvent event) async {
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
    case AndroidShare():
      await ref.global.dispatchAsync(HandleAndroidShareAction(event, asSheet: !ref.read(tvProvider)));
  }
  ref.notifier(openingShareProvider).setState((_) => false);
}

class HandleAndroidShareAction extends AsyncGlobalAction {
  final AndroidShare share;

  final bool asSheet;

  HandleAndroidShareAction(this.share, {this.asSheet = true});

  @override
  Future<void> reduce() async {
    final text = share.text;
    if (asSheet) {
      // Android can deliver a new share while another draft is open.
      final seen = <String>{};
      final files = [
        if (text != null && text.trim().isNotEmpty) messageFile(text),
        for (final file in share.files)
          if (seen.add(file.uri)) await CrossFileConverters.convertFileInfo(file),
      ];
      if (files.isNotEmpty) {
        ref.redux(homePageControllerProvider).dispatch(ChangeTabAction(HomeTab.send, sharedFiles: List.unmodifiable(files)));
      }
      return;
    }
    if (text != null && text.trim().isNotEmpty) {
      ref.redux(selectedSendingFilesProvider).dispatch(AddMessageAction(message: text));
    } else if (share.files.isEmpty) {
      return;
    }
    if (share.files.isNotEmpty) {
      await ref.redux(selectedSendingFilesProvider).dispatchAsync(AddFilesAction(files: share.files, converter: CrossFileConverters.convertFileInfo));
    }
    ref.redux(homePageControllerProvider).dispatch(ChangeTabAction(HomeTab.send));
  }
}

class HandleIosShareAction extends AsyncGlobalAction {
  final SharedMedia payload;

  HandleIosShareAction(this.payload);

  @override
  Future<void> reduce() async {
    final message = payload.content;
    final seen = <String>{};
    final files = <CrossFile>[
      if (message != null && message.trim().isNotEmpty) messageFile(message),
      for (final attachment in payload.attachments?.whereType<SharedAttachment>() ?? const <SharedAttachment>[])
        if (seen.add(attachment.path)) await CrossFileConverters.convertSharedAttachment(attachment),
    ];
    if (files.isNotEmpty) {
      ref.redux(homePageControllerProvider).dispatch(ChangeTabAction(HomeTab.send, sharedFiles: List.unmodifiable(files)));
    }
  }
}
