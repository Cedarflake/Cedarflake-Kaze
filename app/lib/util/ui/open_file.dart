import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/util/native/channel/android_channel.dart' as android;
import 'package:localsend_app/util/native/directories.dart';
import 'package:localsend_app/util/native/open_file.dart';
import 'package:localsend_app/util/native/open_folder.dart';
import 'package:localsend_app/util/native/platform_check.dart';
import 'package:localsend_app/util/ui/snackbar.dart';
import 'package:localsend_app/widget/dialogs/cannot_open_file_dialog.dart';
import 'package:localsend_app/widget/dialogs/transfer_sheet.dart';
import 'package:localsend_app/widget/dialogs/transfer_steps.dart';
import 'package:localsend_isolates/model/file_type.dart';
import 'package:logging/logging.dart';
import 'package:material_ui/material_ui.dart';

final _logger = Logger('ReceivedFile');

Future<void> openTransferFolder(BuildContext context, String? directory) =>
    _openLocation(context, t.failures.folder, () async => openFolder(folderPath: directory ?? await getDefaultDestinationDirectory()));

Future<void> revealTransferFile(BuildContext context, StoredFileRevealTarget target) => _openLocation(context, t.failures.folder, target.open);

Future<void> openTransferGallery(BuildContext context) => _openLocation(context, t.failures.gallery, android.openGallery);

Future<void> _openLocation(BuildContext context, String failure, Future<void> Function() open) async {
  if (!context.mounted) return;
  try {
    await open();
  } on Exception catch (error, stackTrace) {
    _logger.warning('Failed to open a transfer location', error, stackTrace);
    if (context.mounted) context.showSnackBar(failure);
  }
}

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
    final reveal = await openTransferPanel<bool>(
      context,
      Builder(
        builder: (panel) => TransferForm(
          constraints: TransferForm.deviceConstraints(panel),
          title: Text(t.safety.manual),
          content: Text(t.safety.manualHint),
          actions: [
            TextButton(onPressed: () => TransferSteps.finish(panel, false), child: Text(t.general.close)),
            if (target != null)
              FilledButton.tonal(onPressed: () => TransferSteps.finish(panel, true), child: Text(t.receiveHistoryPage.entryActions.showInFolder)),
          ],
        ),
      ),
    );
    if (reveal == true && target != null && context.mounted) await revealTransferFile(context, target);
    return;
  }
  if (outcome == FileOpenOutcome.unavailable) {
    await CannotOpenFileDialog.open(context, filePath.startsWith('content://') ? fileName : filePath, onDeleteTap);
  }
}
