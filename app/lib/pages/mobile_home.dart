import 'package:localsend_app/pages/home_page.dart';
import 'package:localsend_app/pages/home_page_controller.dart';
import 'package:localsend_app/pages/receive_history_page.dart';
import 'package:localsend_app/pages/tabs/send_tab.dart';
import 'package:localsend_app/pages/tabs/settings_tab.dart';
import 'package:material_ui/material_ui.dart';

class MobileHome extends StatefulWidget {
  const MobileHome({required this.vm, super.key});
  final HomePageVm vm;

  @override
  State<MobileHome> createState() => _MobileHomeState();
}

class _MobileHomeState extends State<MobileHome> {
  final _navigator = GlobalKey<NavigatorState>();

  @override
  Widget build(BuildContext context) {
    final vm = widget.vm;
    return NavigatorPopHandler<Object?>(
      onPopWithResult: (result) => _navigator.currentState?.maybePop(result),
      child: Navigator(
        key: _navigator,
        pages: [
          MaterialPage<void>(
            key: const ValueKey(HomeTab.send),
            child: Scaffold(
              backgroundColor: vm.sharedFiles != null && Theme.of(context).platform == TargetPlatform.android ? Colors.transparent : null,
              body: const SendTab(),
            ),
          ),
          if (vm.currentTab == HomeTab.settings) const MaterialPage<void>(key: ValueKey(HomeTab.settings), child: SettingsTab(mobile: true)),
          if (vm.currentTab == HomeTab.history) const MaterialPage<void>(key: ValueKey(HomeTab.history), child: ReceiveHistoryPage(embedded: true)),
        ],
        onDidRemovePage: (page) {
          if (mounted && page.key == ValueKey(widget.vm.currentTab)) widget.vm.changeTab(HomeTab.send);
        },
      ),
    );
  }
}
