import 'package:localsend_app/feature/transfer/application/send_batch_workflow.dart';
import 'package:localsend_app/provider/network/nearby_devices_provider.dart';
import 'package:localsend_app/provider/network/send_provider.dart';
import 'package:localsend_app/provider/selection/selected_sending_files_provider.dart';
import 'package:refena_flutter/refena_flutter.dart';

final sendBatchWorkflowProvider = Provider(
  (ref) => SendBatchWorkflow(
    sender: () => ref.read(outgoingSessionsProvider),
    liveDevices: () => ref.read(nearbyDevicesProvider).allDevices.values,
    currentDraft: () => ref.read(selectedSendingFilesProvider),
    clearDraft: () => ref.redux(selectedSendingFilesProvider).dispatch(ClearSelectionAction.afterTransfer()),
  ),
);
