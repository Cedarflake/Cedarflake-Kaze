// Modified by Cedarflake for Kaze: dismiss the timed prompt before opening a received document.
import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/util/native/channel/android_channel.dart' as android_channel;
import 'package:localsend_app/util/native/open_file.dart';
import 'package:localsend_app/util/native/open_folder.dart';
import 'package:localsend_isolates/model/file_type.dart';
import 'package:localsend_isolates/util/content_uri_helper.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path/path.dart' as path;

enum _FileAction { open, reveal }

class OpenFileDialog extends StatefulWidget {
  final bool canReveal;

  const OpenFileDialog({
    super.key,
    required this.canReveal,
  });

  static Future<void> open(
    BuildContext context, {
    required String filePath,
    required String fileName,
    required FileType fileType,
    required bool openGallery,
  }) async {
    final isContentUri = filePath.startsWith('content://');
    final parent = isContentUri ? path.posix.dirname(filePath) : File(filePath).parent.path;
    final action = await showDialog<_FileAction>(
      context: context,
      builder: (_) => OpenFileDialog(
        canReveal: !openGallery && (!isContentUri || ContentUriHelper.isDownloadsCollection(parent)),
      ),
    );
    if (!context.mounted || action == null) return;
    if (action == _FileAction.reveal) {
      await openFolder(folderPath: parent, fileName: path.basename(filePath));
    } else if (openGallery && defaultTargetPlatform == TargetPlatform.android) {
      await android_channel.openGallery();
    } else {
      await openFile(context, fileType, filePath, fileName: fileName);
    }
  }

  @override
  State<OpenFileDialog> createState() => _OpenFileDialogState();
}

class _OpenFileDialogState extends State<OpenFileDialog> {
  late Timer _timer;
  int _countdown = 5; // Starting countdown value

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_countdown > 1) {
        setState(() {
          _countdown--;
        });
      } else {
        _dismiss();
      }
    });
  }

  void _dismiss([_FileAction? action]) {
    _timer.cancel();
    if (ModalRoute.isCurrentOf(context) == true) Navigator.of(context).pop(action);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(t.dialogs.openFile.title),
      content: Text(t.dialogs.openFile.content),
      actions: [
        TextButton(
          onPressed: () => _dismiss(_FileAction.open),
          child: Text(t.general.open),
        ),
        if (widget.canReveal)
          TextButton(
            onPressed: () => _dismiss(_FileAction.reveal),
            child: Text(t.receiveHistoryPage.entryActions.showInFolder),
          ),
        TextButton(
          onPressed: _dismiss,
          child: Text('${t.general.close} ($_countdown)'),
        ),
      ],
    );
  }
}
