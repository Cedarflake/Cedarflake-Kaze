// Modified by Cedarflake for Kaze: keep the receiver available from the transfer workspace.
import 'dart:math' as math;

import 'package:desktop_drop/desktop_drop.dart';
import 'package:localsend_app/config/theme.dart';
import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/model/workspace/home_tab.dart';
import 'package:localsend_app/pages/mobile_home.dart';
import 'package:localsend_app/pages/receive_history_page.dart';
import 'package:localsend_app/pages/tabs/receive_tab.dart';
import 'package:localsend_app/pages/tabs/send_tab.dart';
import 'package:localsend_app/pages/tabs/send_tab_vm.dart';
import 'package:localsend_app/pages/tabs/settings_tab.dart';
import 'package:localsend_app/provider/selection/selected_sending_files_provider.dart';
import 'package:localsend_app/provider/tv_provider.dart';
import 'package:localsend_app/provider/workspace_provider.dart';
import 'package:localsend_app/util/native/platform_check.dart';
import 'package:localsend_app/util/native/selection_source.dart';
import 'package:localsend_app/util/ui/snackbar.dart';
import 'package:localsend_app/util/ui/workspace_mount.dart';
import 'package:localsend_app/util/ui/workspace_presentation.dart';
import 'package:localsend_app/widget/animations/kaze_motion.dart';
import 'package:localsend_app/widget/kaze_logo.dart';
import 'package:localsend_app/widget/picker_feedback.dart';
import 'package:localsend_app/widget/responsive_builder.dart';
import 'package:localsend_app/widget/transfer_activity.dart';
import 'package:localsend_app/widget/tv_focus_ring.dart';
import 'package:localsend_app/widget/tv_side_menu_focus.dart';
import 'package:localsend_app/widget/workspace_surface.dart';
import 'package:material_navigation/material_navigation.dart' as nav;
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';
import 'package:refena_flutter/refena_flutter.dart';

export 'package:localsend_app/model/workspace/home_tab.dart';
export 'package:localsend_app/util/ui/workspace_presentation.dart';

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
        final draft = ref
            .notifier(selectedSendingFilesProvider)
            .beginImport(replace: Theme.of(context).platform.isKazeDesktop, whileActive: () => mounted);
        final feedback = await draft.drop(captureDroppedSources(event.files));
        if (!context.mounted || !draft.ownsResult(ref.read(selectedSendingFilesProvider))) return;
        if (draft.committed != null) vm.changeTab(HomeTab.send);
        if (feedback != null) context.showSnackBar(feedback.message);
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
        final tabs = workspace ? WorkspaceRail.tabs : const [HomeTab.receive, HomeTab.send, HomeTab.settings];
        final colors = Theme.of(context).colorScheme;
        final panel = vm.currentTab == HomeTab.settings || vm.currentTab == HomeTab.history;
        final background = compact ? colors.surface : WorkspaceSurface.background(colors);
        final selectedIndex = vm.currentTab == HomeTab.receive ? 0 : tabs.indexOf(vm.currentTab);
        void select(int index) => vm.changeTab(tabs[index]);
        final content = Column(
          children: [
            if (workspace && !panel)
              SizedBox(
                height: TransferAppBar.height(context),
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
                          ? ReceiveHistoryPage(embedded: true, onExit: workspace ? () => vm.changeTab(HomeTab.send) : null)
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
                          Text(
                            workspace && context.watch(sendTabVmProvider.select((vm) => vm.selectedFiles.isNotEmpty))
                                ? t.sendTab.dropToReplace
                                : t.sendTab.placeItems,
                            style: Theme.of(context).textTheme.titleLarge,
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ],
        );
        return Scaffold(
          backgroundColor: workspace ? background : null,
          body: TvSideMenuFocus(
            selectedIndex: selectedIndex,
            menu: compact
                ? null
                : workspace
                ? WorkspaceRail(vm: vm)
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
                        icon: _RailIcon(icon: tab.icon, autofocus: tab == initialTab),
                        label: Text(tab.label),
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
              : NavigationBar(
                  selectedIndex: selectedIndex,
                  onDestinationSelected: select,
                  destinations: [for (final tab in tabs) NavigationDestination(icon: Icon(tab.icon), label: tab.label)],
                ),
        );
      },
    );
    return workspace ? TransferMonitor(child: layout) : layout;
  }
}

class WorkspaceRail extends StatelessWidget {
  const WorkspaceRail({required this.vm, super.key});

  static const tabs = [HomeTab.send, HomeTab.history, HomeTab.settings];
  final HomePageVm vm;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final labels = [for (final tab in tabs) tab == HomeTab.send ? t.sendTab.transfer : tab.label];
    final labelWidth = labels
        .map(
          (label) => TextPainter.computeWidth(
            text: TextSpan(text: label, style: Theme.of(context).textTheme.labelMediumEmphasized),
            textDirection: Directionality.of(context),
            textScaler: MediaQuery.textScalerOf(context),
            locale: Localizations.maybeLocaleOf(context),
          ),
        )
        .reduce(math.max);
    // Let translated labels use a little more space, then retain the built-in tooltips and semantics.
    final fits = labelWidth <= 104;
    return nav.NavigationRail(
      labelBehavior: fits ? nav.NavigationLabelBehavior.all : nav.NavigationLabelBehavior.none,
      selectedIndex: vm.currentTab == HomeTab.receive ? 0 : tabs.indexOf(vm.currentTab),
      onDestinationSelected: (index) => vm.changeTab(tabs[index]),
      motion: KazeMotion.reduced(context) ? const nav.NavigationMotion.standard(duration: Duration.zero) : const nav.NavigationMotion.expressive(),
      minWidth: fits ? (labelWidth + 8).clamp(80, 112) : 80,
      backgroundColor: WorkspaceSurface.background(colors),
      style: const nav.NavigationRailStyle(topSpace: 0, fabSpace: 0, headerSpace: 8),
      leading: SizedBox(
        height: TransferAppBar.height(context),
        child: const Center(child: KazeLogo(size: 40)),
      ),
      destinations: [
        for (final (index, tab) in tabs.indexed)
          nav.NavigationDestination(
            icon: Icon(tab == HomeTab.send ? Symbols.swap_horiz_rounded : tab.icon),
            label: labels[index],
          ),
      ],
    );
  }
}

class TransferAppBar extends StatelessWidget {
  final HomePageVm vm;
  final bool compact;

  const TransferAppBar(this.vm, {required this.compact});

  static double height(BuildContext context) {
    if (WorkspaceSurface.isCompact(context)) return WorkspaceSurface.hasCompactHeight(context) ? kMinInteractiveDimension : 64;
    final scaler = MediaQuery.textScalerOf(context);
    return (scaler.scale(20) + scaler.scale(16) + 20).clamp(64, double.infinity);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final phone = compact && theme.platform.isKazeMobile;
    final title = Text(
      'Kaze',
      overflow: TextOverflow.ellipsis,
      style: theme.textTheme.titleLargeEmphasized?.copyWith(fontWeight: FontWeight.w600),
    );
    return AppBar(
      automaticallyImplyLeading: false,
      primary: phone,
      backgroundColor: compact ? theme.colorScheme.surface : WorkspaceSurface.background(theme.colorScheme),
      surfaceTintColor: Colors.transparent,
      scrolledUnderElevation: 0,
      toolbarHeight: height(context),
      centerTitle: false,
      titleSpacing: 0,
      leadingWidth: phone ? 68 : 52,
      leading: compact ? const Center(child: KazeLogo(size: 34)) : null,
      title: phone ? FittedBox(fit: BoxFit.scaleDown, child: title) : title,
      actions: [
        ReceiverStatusButton(onSettings: () => vm.changeTab(HomeTab.settings)),
        if (phone) ...[
          IconButton(tooltip: t.receiveHistoryPage.title, onPressed: () => vm.changeTab(HomeTab.history), icon: const Icon(Symbols.history_rounded)),
          IconButton(tooltip: t.settingsTab.title, onPressed: () => vm.changeTab(HomeTab.settings), icon: const Icon(Symbols.settings_rounded)),
        ],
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
