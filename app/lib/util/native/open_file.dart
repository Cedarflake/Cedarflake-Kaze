// Modified by Cedarflake for Kaze: handle missing content URIs like missing files.
import 'package:flutter/services.dart';
import 'package:localsend_app/model/received_content.dart';
import 'package:localsend_app/util/native/channel/android_channel.dart' as android_channel;
import 'package:localsend_app/util/native/platform_check.dart';
import 'package:localsend_isolates/model/file_type.dart';
import 'package:open_file/open_file.dart';
import 'package:permission_handler/permission_handler.dart';

enum FileOpenOutcome { opened, unavailable, manual }

/// Ask the host to open a stored file. The presentation may report an
/// unavailable result, but no widget or dialog is involved at this layer.
Future<FileOpenOutcome> openStoredFile(FileType fileType, String filePath, {String? receivedName}) async {
  if (receivedName != null && !ReceivedContent.canOpen(receivedName, filePath, fileType)) return FileOpenOutcome.manual;
  final isContentUri = filePath.startsWith('content://');
  if ((fileType == FileType.apk || filePath.toLowerCase().endsWith('.apk')) && checkPlatform([TargetPlatform.android])) {
    await Permission.requestInstallPackages.request();
  }

  try {
    if (isContentUri) {
      await android_channel.openContentUri(uri: filePath);
      return FileOpenOutcome.opened;
    }
    final result = await OpenFile.open(filePath);
    if (result.type == ResultType.done) return FileOpenOutcome.opened;
  } on PlatformException {
    // A document provider can revoke access after the receipt was saved.
  }
  return FileOpenOutcome.unavailable;
}
