// Modified by Cedarflake for Kaze: handle missing content URIs like missing files.
import 'package:flutter/services.dart';
import 'package:localsend_app/util/native/channel/android_channel.dart' as android_channel;
import 'package:localsend_app/util/native/platform_check.dart';
import 'package:localsend_app/widget/dialogs/cannot_open_file_dialog.dart';
import 'package:localsend_isolates/model/file_type.dart';
import 'package:material_ui/material_ui.dart';
import 'package:open_file/open_file.dart';
import 'package:permission_handler/permission_handler.dart';

/// Opens the selected file which is stored on the device.
Future<void> openFile(
  BuildContext context,
  FileType fileType,
  String filePath, {
  required String fileName,
  Future<void> Function()? onDeleteTap,
}) async {
  final isContentUri = filePath.startsWith('content://');
  if ((fileType == FileType.apk || filePath.toLowerCase().endsWith('.apk')) && checkPlatform([TargetPlatform.android])) {
    await Permission.requestInstallPackages.request();
  }

  try {
    if (isContentUri) {
      await android_channel.openContentUri(uri: filePath);
      return;
    }
    final result = await OpenFile.open(filePath);
    if (result.type == ResultType.done) return;
  } on PlatformException {
    // A document provider can revoke access after the receipt was saved.
  }

  if (context.mounted) {
    await CannotOpenFileDialog.open(context, isContentUri ? fileName : filePath, onDeleteTap);
  }
}
