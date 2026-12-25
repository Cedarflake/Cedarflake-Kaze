import 'package:localsend_app/feature/transfer/transfer_history_recorder.dart';
import 'package:localsend_app/feature/transfer/transfer_progress_reporter.dart';
import 'package:localsend_app/model/transfer_notifications.dart';
import 'package:localsend_app/provider/file_transfer_provider.dart';
import 'package:localsend_app/provider/persistence_provider.dart';
import 'package:localsend_app/provider/receive_history_provider.dart';
import 'package:localsend_app/util/native/transfer_notifications.dart';
import 'package:refena_flutter/refena_flutter.dart';

final transferNotificationsProvider = Provider<TransferNotifications>((_) => const NativeTransferNotifications());

final transferHistoryRecorderProvider = Provider(
  (ref) => TransferHistoryRecorder(
    persistIncoming: (action) async {
      await ref.redux(receiveHistoryProvider).dispatchAsync(action);
    },
    persistOutgoing: (action) async {
      await ref.redux(receiveHistoryProvider).dispatchAsync(action);
    },
    recordingEnabled: () => ref.read(persistenceProvider).isSaveToHistory(),
    isOutgoingSettled: (batchId, generation) => ref.notifier(receiveHistoryProvider).isOutgoingSettled(batchId, generation),
    beginBatch: (sessionId, localBatchId) => ref.notifier(currentReceiveBatchProvider).beginSession(sessionId: sessionId, localBatchId: localBatchId),
    progress: () => ref.read(fileTransferProvider),
  ),
);

final transferProgressReporterProvider = Provider(
  (ref) => TransferProgressReporter(progress: () => ref.read(fileTransferProvider), notifications: () => ref.read(transferNotificationsProvider)),
);
