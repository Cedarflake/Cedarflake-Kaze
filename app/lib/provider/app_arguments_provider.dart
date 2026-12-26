// Modified by Cedarflake for Kaze: separate Explorer receive actions from outgoing files.
import 'package:localsend_app/feature/transfer/transfer_presentation.dart';
import 'package:localsend_app/model/receive_here_intent.dart';
import 'package:localsend_app/provider/next_receive_folder_provider.dart' hide receiveHereFlag;
import 'package:localsend_app/provider/selection/selected_sending_files_provider.dart';
import 'package:localsend_app/util/native/platform_check.dart';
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
      final folder = ref.notifier(nextReceiveFolderProvider);
      final choice = await folder.choose(args.length == 2 ? args[1] : null);
      if (!folder.isCurrent(choice)) return;
      final presentation = ref.read(transferPresentationProvider);
      if (choice.path case final selected?) {
        presentation.showNextReceiveFolder(
          selected,
          onCancel: () {
            if (folder.isCurrent(choice)) folder.clear();
          },
        );
      } else {
        presentation.showInvalidReceiveFolder();
      }
      return;
    }

    final presentation = ref.read(transferPresentationProvider);
    final filesAdded = await presentation.withSelectionLoading(
      () => ref.redux(selectedSendingFilesProvider).dispatchAsyncTakeResult(LoadSelectionFromArgsAction(args, replace: checkPlatformIsDesktop())),
    );
    if (filesAdded) {
      presentation.selectSendWorkspace();
    }
  }
}
