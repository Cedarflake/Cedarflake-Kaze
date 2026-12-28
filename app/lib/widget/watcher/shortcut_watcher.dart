import 'package:flutter/services.dart';
import 'package:localsend_app/model/workspace/home_tab.dart';
import 'package:localsend_app/provider/selection/selected_sending_files_provider.dart';
import 'package:localsend_app/provider/workspace_provider.dart';
import 'package:localsend_app/util/native/exit_helper.dart';
import 'package:localsend_app/util/native/platform_check.dart';
import 'package:localsend_app/util/ui/file_picker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:refena_flutter/refena_flutter.dart';
import 'package:routerino/routerino.dart';

class ShortcutWatcher extends StatelessWidget {
  final Widget child;

  const ShortcutWatcher({required this.child});

  @override
  Widget build(BuildContext context) {
    return Shortcuts(
      shortcuts: {
        // LogicalKeySet requires an exact pressed-key match, which fails with Num Lock enabled on Linux.
        // https://github.com/localsend/localsend/issues/3481
        // The select button on AndroidTV needs this to work
        SingleActivator(LogicalKeyboardKey.select): const ActivateIntent(),

        // Add Control+Q binding for Linux
        // https://github.com/localsend/localsend/issues/194
        if (checkPlatform([TargetPlatform.linux])) SingleActivator(LogicalKeyboardKey.keyQ, control: true): _ExitAppIntent(),
        // Add Control+, to open settings for macOS
        if (checkPlatform([TargetPlatform.macOS])) SingleActivator(LogicalKeyboardKey.comma, meta: true): _OpenSettingsIntent(),

        SingleActivator(LogicalKeyboardKey.escape): _PopPageIntent(),

        // Control+V and Command+V
        SingleActivator(LogicalKeyboardKey.keyV, control: true): _PasteIntent(),
        SingleActivator(LogicalKeyboardKey.keyV, meta: true): _PasteIntent(),
      },
      child: Actions(
        actions: {
          _ExitAppIntent: CallbackAction(onInvoke: (_) => exitApp()),
          _PopPageIntent: CallbackAction(onInvoke: (_) async => Navigator.of(Routerino.context).maybePop()),
          _PasteIntent: CallbackAction(
            onInvoke: (_) async {
              // ShortcutWatcher is above MaterialApp. Resolve the current
              // messenger inside the app and leave dialogs to handle paste.
              final navigator = Routerino.navigatorKey.currentState;
              if (navigator == null || navigator.canPop()) return null;
              final ref = context.ref;
              final home = ref.read(homePageControllerProvider);
              if (home.sharedFiles != null) return null;
              bool active() => context.mounted && navigator.mounted && !navigator.canPop() && identical(ref.read(homePageControllerProvider), home);
              final files = await ref.global.dispatchAsync(
                PickFileAction(option: FilePickerOption.clipboard, context: navigator.context, whileActive: active),
              );
              if (files != null && active() && identical(ref.read(selectedSendingFilesProvider), files)) {
                ref.redux(homePageControllerProvider).dispatch(ChangeTabAction(HomeTab.send));
              }
              return null;
            },
          ),
          _OpenSettingsIntent: CallbackAction(
            onInvoke: (_) async {
              context.redux(homePageControllerProvider).dispatch(ChangeTabAction(HomeTab.settings));
              return null;
            },
          ),
        },
        child: child,
      ),
    );
  }
}

class _ExitAppIntent extends Intent {}

class _PopPageIntent extends Intent {}

class _PasteIntent extends Intent {}

class _OpenSettingsIntent extends Intent {}
