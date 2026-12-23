// Modified by Cedarflake for Kaze: keep the receiver available from the transfer workspace.
import 'dart:io';

import 'package:desktop_drop/desktop_drop.dart';
import 'package:localsend_app/config/init.dart';
import 'package:localsend_app/config/theme.dart';
import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/pages/home_page_controller.dart';
import 'package:localsend_app/pages/mobile_home.dart';
import 'package:localsend_app/pages/receive_history_page.dart';
import 'package:localsend_app/pages/tabs/receive_tab.dart';
import 'package:localsend_app/pages/tabs/send_tab.dart';
import 'package:localsend_app/pages/tabs/settings_tab.dart';
import 'package:localsend_app/provider/selection/selected_sending_files_provider.dart';
import 'package:localsend_app/provider/tv_provider.dart';
import 'package:localsend_app/util/native/cross_file_converters.dart';
import 'package:localsend_app/util/native/platform_check.dart';
import 'package:localsend_app/widget/animations/kaze_motion.dart';
import 'package:localsend_app/widget/responsive_builder.dart';
import 'package:localsend_app/widget/transfer_activity.dart';
import 'package:localsend_app/widget/tv_focus_ring.dart';
import 'package:localsend_app/widget/tv_side_menu_focus.dart';
import 'package:localsend_app/widget/workspace_surface.dart';
import 'package:material_navigation/material_navigation.dart' as nav;
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';
import 'package:refena_flutter/refena_flutter.dart';

bool useTransferWorkspace(BuildContext context) {
  final platform = Theme.of(context).platform;
  return !context.read(tvProvider) && (platform.isKazeDesktop || platform.isKazeMobile);
}

enum HomeTab {
  receive(Symbols.wifi_rounded),
  send(Symbols.send_rounded),
  settings(Symbols.settings_rounded),
  history(Symbols.history_rounded);

  const HomeTab(this.icon);

  final IconData icon;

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

class HomePage extends StatefulWidget {
  final HomeTab initialTab;

  /// It is important for the initializing step
  /// because the first init clears the cache
  final bool appStart;

  const HomePage({
    required this.initialTab,
    required this.appStart,
    super.key,
  });

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with Refena {
  bool _dragAndDropIndicator = false;

  @override
  void initState() {
    super.initState();

    ensureRef((ref) async {
      if (!widget.appStart) ref.redux(homePageControllerProvider).dispatch(ChangeTabAction(widget.initialTab));
      await postInit(context, ref, widget.appStart);
    });
  }

  @override
  Widget build(BuildContext context) {
    Translations.of(context); // rebuild on locale change
    final vm = context.watch(homePageControllerProvider);

    return DropTarget(
      onDragEntered: (_) {
        setState(() {
          _dragAndDropIndicator = true;
        });
      },
      onDragExited: (_) {
        setState(() {
          _dragAndDropIndicator = false;
        });
      },
      onDragDone: (event) async {
        if (Theme.of(context).platform.isKazeDesktop) {
          final paths = event.files.map((file) => file.path).toList();
          final picked = await ref.redux(selectedSendingFilesProvider).dispatchAsyncTakeResult(LoadSelectionFromArgsAction(paths, replace: true));
          if (picked) vm.changeTab(HomeTab.send);
          return;
        }
        // the drop may contain a mix of files and directories
        final droppedDirectories = event.files.where((file) => Directory(file.path).existsSync()).toList();
        final droppedFiles = event.files.where((file) => !Directory(file.path).existsSync()).toList();

        for (final directory in droppedDirectories) {
          await ref.redux(selectedSendingFilesProvider).dispatchAsync(AddDirectoryAction(directory.path));
        }

        if (droppedFiles.isNotEmpty) {
          await ref
              .redux(selectedSendingFilesProvider)
              .dispatchAsync(
                AddFilesAction(
                  files: droppedFiles,
                  converter: CrossFileConverters.convertXFile,
                ),
              );
        }
        vm.changeTab(HomeTab.send);
      },
      child: HomeShell(vm: vm, initialTab: widget.initialTab, dragging: _dragAndDropIndicator),
    );
  }
}

class HomeShell extends StatelessWidget {
  final HomePageVm vm;
  final HomeTab initialTab;
  final bool dragging;

  const HomeShell({required this.vm, required this.initialTab, required this.dragging});

  @override
  Widget build(BuildContext context) {
    final workspace = useTransferWorkspace(context);
    if (workspace && Theme.of(context).platform.isKazeMobile) return TransferMonitor(child: MobileHome(vm: vm));
    final layout = ResponsiveBuilder(
      builder: (sizingInformation) {
        final compact = workspace ? WorkspaceSurface.isCompact(context) : sizingInformation.isMobile;
        final tabs = workspace ? const [HomeTab.send, HomeTab.history, HomeTab.settings] : const [HomeTab.receive, HomeTab.send, HomeTab.settings];
        final colors = Theme.of(context).colorScheme;
        final panel = vm.currentTab == HomeTab.settings || vm.currentTab == HomeTab.history;
        final background = compact ? colors.surface : colors.surfaceDim;
        final selectedIndex = vm.currentTab == HomeTab.receive ? 0 : tabs.indexOf(vm.currentTab);
        void select(int index) => vm.changeTab(tabs[index]);
        String label(HomeTab tab) => workspace && tab == HomeTab.send ? t.sendTab.transfer : tab.label;
        IconData icon(HomeTab tab) => workspace && tab == HomeTab.send ? Symbols.swap_horiz_rounded : tab.icon;
        final motion = KazeMotion.reduced(context)
            ? const nav.NavigationMotion.standard(duration: Duration.zero)
            : const nav.NavigationMotion.expressive();
        final destinations = [for (final tab in tabs) nav.NavigationDestination(icon: Icon(icon(tab)), label: label(tab))];
        final content = Column(
          children: [
            if (workspace && !panel)
              SizedBox(
                height: 64,
                child: Builder(builder: (context) => DestinationTransition.content(context, TransferAppBar(vm, compact: compact))),
              ),
            Expanded(
              child: Stack(
                fit: StackFit.expand,
                children: [
                  switch (vm.currentTab) {
                    HomeTab.receive when !workspace => const ReceiveTab(),
                    HomeTab.send || HomeTab.receive => const SendTab(),
                    HomeTab.settings || HomeTab.history => Padding(
                      padding: compact ? EdgeInsets.zero : const EdgeInsetsDirectional.only(top: 16, end: 16, bottom: 16),
                      child: vm.currentTab == HomeTab.history
                          ? const ReceiveHistoryPage(embedded: true)
                          : SettingsTab(onExit: workspace ? () => vm.changeTab(HomeTab.send) : null),
                    ),
                  },
                  if (dragging)
                    Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Theme.of(context).scaffoldBackgroundColor,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Symbols.download_rounded, size: 128),
                          const SizedBox(height: 30),
                          Text(t.sendTab.placeItems, style: Theme.of(context).textTheme.titleLarge),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ],
        );
        return PopScope(
          canPop: !workspace || vm.currentTab != HomeTab.history,
          onPopInvokedWithResult: (didPop, _) {
            if (!didPop && workspace && vm.currentTab == HomeTab.history) vm.changeTab(HomeTab.send);
          },
          child: Scaffold(
            backgroundColor: workspace ? background : null,
            body: TvSideMenuFocus(
              selectedIndex: selectedIndex,
              menu: compact
                  ? null
                  : workspace
                  ? nav.NavigationRail(
                      selectedIndex: selectedIndex,
                      onDestinationSelected: select,
                      motion: motion,
                      minWidth: 80,
                      backgroundColor: background,
                      style: const nav.NavigationRailStyle(topSpace: 0, fabSpace: 0, headerSpace: 8),
                      leading: SizedBox(
                        height: 64,
                        child: Center(child: Icon(Symbols.air_rounded, size: 32, color: colors.primary)),
                      ),
                      destinations: destinations,
                    )
                  : NavigationRail(
                      selectedIndex: selectedIndex,
                      onDestinationSelected: select,
                      extended: sizingInformation.isDesktop,
                      backgroundColor: Theme.of(context).cardColorWithElevation,
                      leading: sizingInformation.isDesktop
                          ? const Column(
                              children: [
                                SizedBox(height: 20),
                                Text(
                                  'Kaze',
                                  style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
                                  textAlign: TextAlign.center,
                                ),
                                SizedBox(height: 20),
                              ],
                            )
                          : null,
                      destinations: tabs.map((tab) {
                        return NavigationRailDestination(
                          icon: _RailIcon(icon: icon(tab), autofocus: tab == initialTab),
                          label: Text(label(tab)),
                        );
                      }).toList(),
                    ),
              page: SafeArea(
                left: compact,
                child: workspace ? DestinationTransition(destination: vm.currentTab, child: content) : content,
              ),
            ),
            bottomNavigationBar: !compact
                ? null
                : workspace
                ? nav.NavigationBar(
                    selectedIndex: selectedIndex,
                    onDestinationSelected: select,
                    motion: motion,
                    destinations: destinations,
                  )
                : NavigationBar(
                    selectedIndex: selectedIndex,
                    onDestinationSelected: select,
                    destinations: [for (final tab in tabs) NavigationDestination(icon: Icon(icon(tab)), label: label(tab))],
                  ),
          ),
        );
      },
    );
    return workspace ? TransferMonitor(child: layout) : layout;
  }
}

class TransferAppBar extends StatelessWidget {
  final HomePageVm vm;
  final bool compact;

  const TransferAppBar(this.vm, {required this.compact});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final phone = theme.platform.isKazeMobile;
    return AppBar(
      automaticallyImplyLeading: false,
      primary: phone,
      backgroundColor: compact ? theme.colorScheme.surface : theme.colorScheme.surfaceDim,
      surfaceTintColor: Colors.transparent,
      scrolledUnderElevation: 0,
      toolbarHeight: 64,
      centerTitle: false,
      titleSpacing: 0,
      leadingWidth: phone ? 68 : 52,
      leading: compact ? Icon(Symbols.air_rounded, color: theme.colorScheme.primary, size: 26) : null,
      title: Text(
        'Kaze',
        overflow: TextOverflow.ellipsis,
        style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w600),
      ),
      actions: [
        if (phone) ...[
          IconButton(tooltip: t.receiveHistoryPage.title, onPressed: () => vm.changeTab(HomeTab.history), icon: const Icon(Symbols.history_rounded)),
          IconButton(tooltip: t.settingsTab.title, onPressed: () => vm.changeTab(HomeTab.settings), icon: const Icon(Symbols.settings_rounded)),
        ] else
          ReceiverStatusButton(onSettings: () => vm.changeTab(HomeTab.settings)),
        SizedBox(width: compact && !phone ? 8 : 16),
      ],
    );
  }
}

/// [NavigationRail] has no focus style, so on TV the icon draws the ring around the indicator it is centered in.
class _RailIcon extends StatefulWidget {
  final IconData icon;

  /// On TV, focuses this item when the page opens with nothing focused, so that the first key press starts from the menu.
  /// Otherwise the first Down goes to the topmost control, such as the History button of the Receive tab.
  final bool autofocus;

  const _RailIcon({required this.icon, required this.autofocus});

  @override
  State<_RailIcon> createState() => _RailIconState();
}

class _RailIconState extends State<_RailIcon> {
  bool _didAutofocus = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (widget.autofocus && !_didAutofocus && context.ref.read(tvProvider)) {
      _didAutofocus = true;
      // The destination's ink well owns the focus node; like Focus.autofocus, this only applies if nothing else has focus.
      FocusScope.of(context).autofocus(Focus.of(context));
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      // The size of the Material 3 rail indicator, which is laid out the same size around the icon anyway.
      width: 56,
      height: 32,
      child: TvFocusRing(
        shape: const StadiumBorder(),
        child: Center(child: Icon(widget.icon)),
      ),
    );
  }
}
