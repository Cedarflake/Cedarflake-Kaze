import 'package:localsend_app/feature/history/application/incoming_history_recorder.dart';
import 'package:localsend_app/feature/transfer/application/transfer_progress_reporter.dart';
import 'package:localsend_app/model/transfer_notifications.dart';
import 'package:localsend_app/provider/file_transfer_provider.dart';
import 'package:localsend_app/provider/persistence_provider.dart';
import 'package:localsend_app/provider/receive_history_provider.dart';
import 'package:localsend_app/util/native/transfer_notifications.dart';
import 'package:refena_flutter/refena_flutter.dart';

final transferNotificationsProvider = Provider<TransferNotifications>((_) => const NativeTransferNotifications());

final incomingHistoryProvider = Provider(
  (ref) => IncomingHistoryRecorder(
    publish: (session, entry) async {
      await ref.redux(receiveHistoryProvider).dispatchAsync(AddHistoryEntryAction(entry, sessionId: session));
    },
    reportIncomplete: (entries, interruptedFileIds) async {
      await ref.redux(receiveHistoryProvider).dispatchAsync(AddUnreceivedItemsAction(entries, interruptedFileIds: interruptedFileIds));
    },
    recordingEnabled: () => ref.read(persistenceProvider).isSaveToHistory(),
    progress: () => ref.read(fileTransferProvider),
    beginBatch: (sessionId, localBatchId) => ref.notifier(currentReceiveBatchProvider).beginSession(sessionId: sessionId, localBatchId: localBatchId),
  ),
);

final transferProgressReporterProvider = Provider(
  (ref) => TransferProgressReporter(progress: () => ref.read(fileTransferProvider), notifications: () => ref.read(transferNotificationsProvider)),
);
