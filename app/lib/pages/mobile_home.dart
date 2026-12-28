import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/pages/home_page.dart';
import 'package:localsend_app/pages/receive_history_page.dart';
import 'package:localsend_app/pages/tabs/send_tab.dart';
import 'package:localsend_app/pages/tabs/settings_tab.dart';
import 'package:localsend_app/provider/workspace_provider.dart';
import 'package:localsend_app/widget/loading_content.dart';
import 'package:localsend_app/widget/workspace_surface.dart';
import 'package:material_ui/material_ui.dart';
import 'package:refena_flutter/refena_flutter.dart';

class MobileHome extends StatefulWidget {
  const MobileHome({required this.vm, super.key});
  final HomePageVm vm;

  @override
  State<MobileHome> createState() => _MobileHomeState();
}

class _MobileHomeState extends State<MobileHome> {
  final _navigator = GlobalKey<NavigatorState>();
  final _heroController = HeroController();

  @override
  Widget build(BuildContext context) {
    final vm = widget.vm;
    final preparing = context.watch(openingShareProvider) && vm.sharedFiles == null;
    final transparent = vm.sharedFiles != null && Theme.of(context).platform == TargetPlatform.android;
    final rail = !transparent && !WorkspaceSurface.isCompact(context);
    final colors = Theme.of(context).colorScheme;
    final background = transparent ? Colors.transparent : (rail ? WorkspaceSurface.background(colors) : colors.surface);

    MaterialPage<void> destination(HomeTab tab, Widget child) {
      final page = Scaffold(
        backgroundColor: background,
        body: SafeArea(
          top: rail,
          bottom: rail,
          left: rail,
          right: rail,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Share one rail during page transitions while sheets cover the full window.
              if (rail)
                Hero(
                  tag: WorkspaceRail,
                  transitionOnUserGestures: true,
                  child: WorkspaceRail(vm: vm),
                ),
              Expanded(
                child: Padding(
                  padding: rail && tab != HomeTab.send ? const EdgeInsetsDirectional.only(top: 16, end: 16, bottom: 16) : EdgeInsets.zero,
                  child: child,
                ),
              ),
            ],
          ),
        ),
      );
      return MaterialPage<void>(
        key: ValueKey(tab),
        // Editors live in separate sheet routes. Keep the covered workspace
        // out of their keyboard animation without hiding insets from the editor.
        child: tab == HomeTab.send
            ? Builder(
                builder: (context) => MediaQuery.removeViewInsets(context: context, removeBottom: true, child: page),
              )
            : page,
      );
    }

    final home = NavigatorPopHandler<Object?>(
      enabled: !preparing,
      onPopWithResult: (result) => _navigator.currentState?.maybePop(result),
      child: Navigator(
        key: _navigator,
        observers: [_heroController],
        pages: [
          destination(HomeTab.send, const SendTab()),
          if (vm.currentTab == HomeTab.settings) destination(HomeTab.settings, const SettingsTab(mobile: true)),
          if (vm.currentTab == HomeTab.history) destination(HomeTab.history, const ReceiveHistoryPage(embedded: true)),
        ],
        onDidRemovePage: (page) {
          if (mounted && page.key == ValueKey(widget.vm.currentTab)) widget.vm.changeTab(HomeTab.send);
        },
      ),
    );
    // A warm share can interrupt an existing draft. Keep its navigation and
    // recipient selection alive while the Android window shows the source app.
    return Stack(
      fit: StackFit.expand,
      children: [
        Visibility(visible: !preparing, maintainState: true, child: home),
        if (preparing) LoadingContent.overlay(semanticsLabel: t.sendTab.preparingShare),
      ],
    );
  }
}
