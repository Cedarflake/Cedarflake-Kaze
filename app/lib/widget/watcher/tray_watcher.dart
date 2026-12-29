import 'package:collection/collection.dart';
import 'package:localsend_app/provider/tray_window_controller.dart';
import 'package:localsend_app/util/native/exit_helper.dart';
import 'package:localsend_app/util/native/platform_check.dart';
import 'package:localsend_app/util/native/tray_helper.dart';
import 'package:material_ui/material_ui.dart';
import 'package:refena_flutter/refena_flutter.dart';
import 'package:tray_manager/tray_manager.dart';

class TrayWatcher extends StatefulWidget {
  final Widget child;

  const TrayWatcher({required this.child, super.key});

  @override
  State<TrayWatcher> createState() => _TrayWatcherState();
}

class _TrayWatcherState extends State<TrayWatcher> with TrayListener {
  @override
  Widget build(BuildContext context) {
    return widget.child;
  }

  @override
  void initState() {
    super.initState();
    trayManager.addListener(this);
  }

  @override
  void dispose() {
    trayManager.removeListener(this);
    super.dispose();
  }

  @override
  void onTrayIconMouseDown() async {
    if (checkPlatform([TargetPlatform.macOS])) {
      await trayManager.popUpContextMenu();
    } else {
      await showDesktopWindow(context.ref);
    }
  }

  @override
  void onTrayIconRightMouseDown() async {
    // Win32 only dismisses a tray menu on outside clicks when its owner
    // is foreground. This does not show a hidden window.
    // ignore: deprecated_member_use
    await trayManager.popUpContextMenu(bringAppToFront: checkPlatform([TargetPlatform.windows]));
  }

  @override
  void onTrayMenuItemClick(MenuItem menuItem) async {
    final entry = TrayEntry.values.firstWhereOrNull((e) => e.name == menuItem.key);
    switch (entry) {
      case TrayEntry.open:
        await showDesktopWindow(context.ref);
        break;
      case TrayEntry.close:
        await exitApp();
      default:
    }
  }
}
