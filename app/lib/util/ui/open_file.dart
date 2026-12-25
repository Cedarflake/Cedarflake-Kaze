import 'package:localsend_app/util/native/open_file.dart';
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
}) async {
  final outcome = await openStoredFile(fileType, filePath);
  if (outcome == FileOpenOutcome.unavailable && context.mounted) {
    await CannotOpenFileDialog.open(context, filePath.startsWith('content://') ? fileName : filePath, onDeleteTap);
  }
}
