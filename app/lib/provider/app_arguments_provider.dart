// Modified by Cedarflake for Kaze: separate Explorer receive actions from outgoing files.
import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/pages/home_page.dart';
import 'package:localsend_app/pages/home_page_controller.dart';
import 'package:localsend_app/provider/next_receive_folder_provider.dart';
import 'package:localsend_app/provider/selection/selected_sending_files_provider.dart';
import 'package:localsend_app/util/ui/snackbar.dart';
import 'package:localsend_app/widget/dialogs/loading_dialog.dart';
import 'package:material_ui/material_ui.dart';
import 'package:refena_flutter/addons.dart';
import 'package:refena_flutter/refena_flutter.dart';

/// Contains the arguments with which the app was started.
final appArgumentsProvider = Provider(
  (ref) => <String>[],
  debugLabel: 'appArgumentsProvider',
);

class HandleAppStartArgumentsAction extends AsyncGlobalAction {
  final List<String> args;

  HandleAppStartArgumentsAction({required this.args});

  @override
  Future<void> reduce() async {
    if (args.isEmpty) {
      return;
    }
    if (args.first == receiveHereFlag) {
      if (args.length == 2 && await ref.notifier(nextReceiveFolderProvider).choose(args[1])) {
        ref.redux(homePageControllerProvider).dispatch(ChangeTabAction(HomeTab.send));
        final context = ref.read(navigationProvider).key.currentContext;
        if (context != null && context.mounted) {
          final folder = ref.notifier(nextReceiveFolderProvider);
          final selected = ref.read(nextReceiveFolderProvider);
          ScaffoldMessenger.maybeOf(context)?.showSnackBar(
            SnackBar(
              content: Text('${t.sendTab.nextBatch} $selected'),
              action: SnackBarAction(
                label: t.general.cancel,
                onPressed: () {
                  if (ref.read(nextReceiveFolderProvider) == selected) folder.clear();
                },
              ),
            ),
          );
        }
      } else {
        final context = ref.read(navigationProvider).key.currentContext;
        if (context != null && context.mounted) context.showSnackBar(t.sendTab.invalidFolder);
      }
      return;
    }

    DialogRoute<void>? progress;
    final timer = Timer(const Duration(milliseconds: 300), () {
      final navigator = ref.read(navigationProvider).key.currentState;
      if (navigator != null) {
        final route = DialogRoute<void>(context: navigator.context, builder: (_) => const LoadingDialog(), barrierDismissible: false);
        progress = route;
        unawaited(navigator.push(route));
      }
    });
    try {
      final filesAdded = await ref
          .redux(selectedSendingFilesProvider)
          .dispatchAsyncTakeResult(LoadSelectionFromArgsAction(args, replace: defaultTargetPlatform == TargetPlatform.windows));
      if (filesAdded) {
        ref.redux(homePageControllerProvider).dispatch(ChangeTabAction(HomeTab.send));
      }
    } finally {
      timer.cancel();
      final route = progress;
      if (route != null && route.isActive) {
        route.navigator!.removeRoute(route);
      }
    }
  }
}
