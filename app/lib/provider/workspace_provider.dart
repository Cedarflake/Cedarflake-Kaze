// Modified by Cedarflake for Kaze: keep a single source of truth for the visible tab.
import 'package:localsend_app/feature/selection/application/source_references.dart';
import 'package:localsend_app/model/cross_file.dart';
import 'package:localsend_app/model/workspace/home_tab.dart';
import 'package:localsend_app/provider/selection/selection_services_provider.dart';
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
  (ref) => HomePageController(references: ref.read(sourceReferencesProvider)),
);

class HomePageController extends ReduxNotifier<HomePageVm> {
  HomePageController({required this._references, this.initialTab = HomeTab.send});

  final SourceReferences _references;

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
  HomePageVm reduce() {
    if (state.currentTab == tab && state.sharedFiles == sharedFiles) return state;
    notifier._references.replaceSharedDraft(sharedFiles ?? const []);
    return HomePageVm(currentTab: tab, sharedFiles: sharedFiles, changeTab: state.changeTab);
  }
}
