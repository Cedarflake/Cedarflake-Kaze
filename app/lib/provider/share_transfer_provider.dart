import 'package:localsend_app/feature/share/application/share_transfer_coordinator.dart';
import 'package:localsend_app/model/share/share_handoff_port.dart';
import 'package:localsend_app/model/workspace/home_tab.dart';
import 'package:localsend_app/provider/network/send_batch_provider.dart';
import 'package:localsend_app/provider/network/send_provider.dart';
import 'package:localsend_app/provider/workspace_provider.dart';
import 'package:localsend_app/util/native/share_handoff.dart';
import 'package:refena_flutter/refena_flutter.dart';

final shareHandoffProvider = Provider<ShareHandoffPort>((_) => const NativeShareHandoff());

final shareTransferCoordinatorProvider = Provider(
  (ref) => ShareTransferCoordinator(
    handoff: () => ref.read(shareHandoffProvider),
    batch: () => ref.read(sendBatchWorkflowProvider),
    currentShare: () => ref.read(homePageControllerProvider).sharedFiles,
    sessions: () => ref.read(sendProvider),
    archiveCompleted: () => ref.notifier(sendProvider).archiveCompletedSessions(),
    clearShare: () => ref.read(homePageControllerProvider).changeTab(HomeTab.send),
  ),
);
