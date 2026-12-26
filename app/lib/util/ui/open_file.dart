import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/util/native/open_file.dart';
import 'package:localsend_app/util/native/open_folder.dart';
import 'package:localsend_app/util/native/platform_check.dart';
import 'package:localsend_app/util/ui/snackbar.dart';
import 'package:localsend_app/widget/animations/kaze_motion.dart';
import 'package:localsend_app/widget/dialogs/cannot_open_file_dialog.dart';
import 'package:localsend_isolates/model/file_type.dart';
import 'package:material_ui/material_ui.dart';

/// Presentation of a host file-open operation; keep a stale/unavailable
/// receipt visible unless the user explicitly chooses to delete the receipt.
Future<void> openFile(
  BuildContext context,
  FileType fileType,
  String filePath, {
  required String fileName,
  Future<void> Function()? onDeleteTap,
  bool received = true,
}) async {
  final outcome = await openStoredFile(fileType, filePath, receivedName: received ? fileName : null);
  if (!context.mounted) return;
  if (outcome == FileOpenOutcome.manual) {
    final target = checkPlatform([TargetPlatform.iOS]) ? null : StoredFileRevealTarget.fromPath(filePath);
    final reveal = await showDialog<bool>(
      context: context,
      animationStyle: KazeMotion.modal(context),
      builder: (context) => AlertDialog(
        scrollable: true,
        title: Text(t.safety.manual),
        content: Text(t.safety.manualHint),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: Text(t.general.close)),
          if (target != null)
            FilledButton.tonal(onPressed: () => Navigator.pop(context, true), child: Text(t.receiveHistoryPage.entryActions.showInFolder)),
        ],
      ),
    );
    if (reveal == true && target != null && context.mounted) {
      try {
        await target.open();
      } catch (_) {
        if (context.mounted) context.showSnackBar(t.failures.folder);
      }
    }
    return;
  }
  if (outcome == FileOpenOutcome.unavailable) {
    await CannotOpenFileDialog.open(context, filePath.startsWith('content://') ? fileName : filePath, onDeleteTap);
  }
}
