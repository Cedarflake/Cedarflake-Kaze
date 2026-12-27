// Modified by Cedarflake for Kaze: dismiss the timed prompt before opening a received document.
import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/util/native/open_folder.dart';
import 'package:localsend_app/util/ui/open_file.dart';
import 'package:localsend_app/widget/dialogs/transfer_sheet.dart';
import 'package:localsend_app/widget/dialogs/transfer_steps.dart';
import 'package:localsend_isolates/model/file_type.dart';
import 'package:material_ui/material_ui.dart';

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
    final revealTarget = StoredFileRevealTarget.fromPath(filePath);
    final action = await openTransferPanel<_FileAction>(context, OpenFileDialog(canReveal: !openGallery && revealTarget != null));
    if (!context.mounted || action == null) return;
    if (action == _FileAction.reveal) {
      if (revealTarget != null) await revealTransferFile(context, revealTarget);
    } else if (openGallery && defaultTargetPlatform == TargetPlatform.android) {
      await openTransferGallery(context);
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
    if (!mounted) return;
    if (!TransferSteps.isCurrent(context)) {
      // An incoming request can cover the prompt during its final tick.
      // Never dismiss that request or replay an old open action.
      if (action == null) {
        _timer.cancel();
        setState(() => _countdown = 0);
      }
      return;
    }
    _timer.cancel();
    TransferSteps.finish(context, action);
  }

  @override
  Widget build(BuildContext context) {
    return TransferForm(
      closeWhenCurrent: _countdown == 0,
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
          child: Text(_countdown == 0 ? t.general.close : '${t.general.close} ($_countdown)'),
        ),
      ],
    );
  }
}
