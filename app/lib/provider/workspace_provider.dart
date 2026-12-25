// Modified by Cedarflake for Kaze: keep a single source of truth for the visible tab.
import 'package:localsend_app/model/cross_file.dart';
import 'package:localsend_app/model/workspace/home_tab.dart';
import 'package:refena_flutter/refena_flutter.dart';

enum TransferStartup { starting, discovering, ready }

final transferStartupProvider = StateProvider<TransferStartup>((_) => TransferStartup.ready);
final openingShareProvider = StateProvider<bool>((_) => false);

class HomePageVm {
  final HomeTab currentTab;
  final List<CrossFile>? sharedFiles;
  final void Function(HomeTab) changeTab;

  const HomePageVm({required this.currentTab, required this.changeTab, this.sharedFiles});
}

final homePageControllerProvider = ReduxProvider<HomePageController, HomePageVm>(
  (ref) => HomePageController(),
);

class HomePageController extends ReduxNotifier<HomePageVm> {
  HomePageController({this.initialTab = HomeTab.send});

  final HomeTab initialTab;

  @override
  HomePageVm init() => HomePageVm(
    currentTab: initialTab,
    changeTab: (tab) => redux.dispatch(ChangeTabAction(tab)),
  );
}

class ChangeTabAction extends ReduxAction<HomePageController, HomePageVm> {
  final HomeTab tab;
  final List<CrossFile>? sharedFiles;

  ChangeTabAction(this.tab, {this.sharedFiles});

  @override
  HomePageVm reduce() => state.currentTab == tab && state.sharedFiles == sharedFiles
      ? state
      : HomePageVm(currentTab: tab, sharedFiles: sharedFiles, changeTab: state.changeTab);
}
