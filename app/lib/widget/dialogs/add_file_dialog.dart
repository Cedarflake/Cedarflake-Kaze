// Modified by Cedarflake for Kaze: keep picker errors with the current draft.
import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/model/cross_file.dart';
import 'package:localsend_app/provider/selection/selected_sending_files_provider.dart';
import 'package:localsend_app/util/ui/file_picker.dart';
import 'package:localsend_app/widget/dialogs/transfer_sheet.dart';
import 'package:localsend_app/widget/dialogs/transfer_steps.dart';
import 'package:localsend_app/widget/picker_feedback.dart';
import 'package:localsend_app/widget/transfer_controls.dart';
import 'package:material_ui/material_ui.dart';
import 'package:refena_flutter/refena_flutter.dart';

class AddFileDialog extends StatelessWidget {
  const AddFileDialog({required this.options, super.key});

  final List<FilePickerOption> options;

  static Future<List<CrossFile>?> open({required BuildContext context, required List<FilePickerOption> options}) async {
    final files = await openTransferPanel<List<CrossFile>>(context, AddFileDialog(options: options));
    return files != null && context.mounted && identical(files, context.read(selectedSendingFilesProvider)) ? files : null;
  }

  @override
  Widget build(BuildContext context) {
    return TransferForm(
      constraints: TransferForm.deviceConstraints(context),
      title: Text(t.dialogs.addFile.title),
      content: PickerFeedbackArea(
        inForm: true,
        child: Builder(
          builder: (picker) => Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 16,
            children: [
              Text(t.dialogs.addFile.content),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final option in options)
                    TransferSourceButton(
                      option: option,
                      primary: option == FilePickerOption.file,
                      onPick: (option) async {
                        final ref = picker.ref;
                        final files = await ref.global.dispatchAsync(PickFileAction(option: option, context: picker));
                        if (files == null || !picker.mounted || PickerFeedbackArea.maybeOf(picker)?.hasFeedback == true) return;
                        if (identical(files, ref.read(selectedSendingFilesProvider))) TransferSteps.finish(picker, files);
                      },
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(onPressed: () => TransferSteps.finish(context), child: Text(t.general.close)),
      ],
    );
  }
}
