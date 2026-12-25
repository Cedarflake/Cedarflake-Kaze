import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/model/workspace/home_tab.dart';
import 'package:localsend_app/provider/tv_provider.dart';
import 'package:localsend_app/util/native/platform_check.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';
import 'package:refena_flutter/refena_flutter.dart';

bool useTransferWorkspace(BuildContext context) {
  final platform = Theme.of(context).platform;
  return !context.read(tvProvider) && (platform.isKazeDesktop || platform.isKazeMobile);
}

/// Localized destination chrome belongs to the presentation, not the state model.
extension HomeTabPresentation on HomeTab {
  IconData get icon => switch (this) {
    HomeTab.receive => Symbols.wifi_rounded,
    HomeTab.send => Symbols.send_rounded,
    HomeTab.settings => Symbols.settings_rounded,
    HomeTab.history => Symbols.history_rounded,
  };

  String get label {
    switch (this) {
      case HomeTab.receive:
        return t.receiveTab.title;
      case HomeTab.send:
        return t.sendTab.title;
      case HomeTab.settings:
        return t.settingsTab.title;
      case HomeTab.history:
        return t.receiveHistoryPage.title;
    }
  }
}
