import 'package:flutter/foundation.dart';
import 'package:localsend_app/feature/selection/selection_picker_workflow.dart';
import 'package:localsend_app/model/selection_picker.dart';
import 'package:localsend_app/provider/device_info_provider.dart';
import 'package:localsend_app/provider/selection/selected_sending_files_provider.dart';
import 'package:localsend_app/util/native/platform_check.dart';
import 'package:localsend_app/util/native/selection_picker_host.dart';
import 'package:localsend_isolates/model/file_type.dart';
import 'package:refena_flutter/refena_flutter.dart';

final selectionPickerHostProvider = Provider<SelectionPickerHost>((_) => const NativeSelectionPickerHost());

final selectionPickerWorkflowProvider = Provider(
  (ref) => SelectionPickerWorkflow(
    host: ref.read(selectionPickerHostProvider),
    isAndroid: () => defaultTargetPlatform == TargetPlatform.android,
    replaceDesktop: checkPlatformIsDesktop,
    derivedAndroidSdk: () => ref.read(deviceInfoProvider).androidSdkInt,
    rawAndroidSdk: () => ref.read(deviceRawInfoProvider).androidSdkInt,
    commitFiles: (files, {required replace}) async {
      await ref
          .redux(selectedSendingFilesProvider)
          .dispatchAsync(
            AddFilesAction(files: files, converter: (file) => file(), replace: replace),
          );
    },
    commitDirectory: (path, {required replace}) async {
      await ref.redux(selectedSendingFilesProvider).dispatchAsync(AddDirectoryAction(path, replace: replace));
    },
    commitText: (text, {required replace, required fromClipboard}) =>
        ref.redux(selectedSendingFilesProvider).dispatch(AddMessageAction(message: text, replace: replace, fromClipboard: fromClipboard)),
    commitClipboardImage: (bytes, name, {required replace}) => ref
        .redux(selectedSendingFilesProvider)
        .dispatch(AddBinaryAction(fromClipboard: true, bytes: bytes, fileType: FileType.image, fileName: name, replace: replace)),
  ),
);
