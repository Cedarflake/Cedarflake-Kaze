// Modified by Cedarflake for Kaze: separate Explorer receive actions from outgoing files.
import 'package:localsend_app/model/receive_here_intent.dart';
import 'package:localsend_app/provider/next_receive_folder_provider.dart' hide receiveHereFlag;
import 'package:localsend_app/provider/selection/selected_sending_files_provider.dart';
import 'package:localsend_app/provider/transfer_presentation_provider.dart';
import 'package:localsend_app/util/native/platform_check.dart';
import 'package:refena_flutter/refena_flutter.dart';

/// Contains the arguments with which the app was started.
final appArgumentsProvider = Provider(
  (ref) => <String>[],
  debugLabel: 'appArgumentsProvider',
);

class HandleAppStartArgumentsAction extends AsyncGlobalAction {
  final List<String> args;

  final bool Function()? whileActive;
  HandleAppStartArgumentsAction({required this.args, this.whileActive});

  @override
  Future<void> reduce() async {
    if (args.isEmpty || whileActive?.call() == false) {
      return;
    }
    if (args.first == receiveHereFlag) {
      final folder = ref.notifier(nextReceiveFolderProvider);
      final choice = await folder.choose(args.length == 2 ? args[1] : null);
      if (!folder.isCurrent(choice) || whileActive?.call() == false) return;
      final presentation = ref.read(transferPresentationProvider);
      if (choice.path case final selected?) {
        presentation.showNextReceiveFolder(selected, onCancel: () => folder.undo(choice));
      } else {
        presentation.showInvalidReceiveFolder();
      }
      return;
    }

    final presentation = ref.read(transferPresentationProvider);
    final draft = ref.notifier(selectedSendingFilesProvider).beginImport(replace: checkPlatformIsDesktop(), whileActive: whileActive);
    final feedback = await presentation.withSelectionLoading(() => draft.arguments(args));
    if (ref.container.disposed || whileActive?.call() == false || !draft.ownsResult(ref.read(selectedSendingFilesProvider))) return;
    if (draft.committed != null) presentation.selectSendWorkspace();
    if (feedback != null) presentation.showSelectionFeedback(feedback);
  }
}
