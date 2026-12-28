import 'package:flutter/foundation.dart';
import 'package:localsend_app/feature/selection/application/selection_picker_workflow.dart';
import 'package:localsend_app/model/selection_picker.dart';
import 'package:localsend_app/provider/device_info_provider.dart';
import 'package:localsend_app/provider/selection/selected_sending_files_provider.dart';
import 'package:localsend_app/util/native/platform_check.dart';
import 'package:localsend_app/util/native/selection_picker_host.dart';
import 'package:refena_flutter/refena_flutter.dart';

final selectionPickerHostProvider = Provider<SelectionPickerHost>((_) => const NativeSelectionPickerHost());

final selectionPickerWorkflowProvider = Provider(
  (ref) => SelectionPickerWorkflow(
    host: ref.read(selectionPickerHostProvider),
    isAndroid: () => defaultTargetPlatform == TargetPlatform.android,
    replaceDesktop: checkPlatformIsDesktop,
    derivedAndroidSdk: () => ref.read(deviceInfoProvider).androidSdkInt,
    rawAndroidSdk: () => ref.read(deviceRawInfoProvider).androidSdkInt,
    beginImport: ({required replace, whileActive}) =>
        ref.notifier(selectedSendingFilesProvider).beginImport(replace: replace, whileActive: whileActive),
  ),
);
