import 'package:localsend_app/model/transfer_notifications.dart';
import 'package:localsend_isolates/util/transfer_notification.dart';

class NativeTransferNotifications implements TransferNotifications {
  const NativeTransferNotifications();

  @override
  bool get shouldUpdate => TransferNotification.shouldUpdate;

  @override
  void start({required String sessionId, required bool receiving}) => TransferNotification.start(sessionId: sessionId, receiving: receiving);

  @override
  void stop(String sessionId) => TransferNotification.stop(sessionId);

  @override
  void update({
    required String sessionId,
    required int currentBytes,
    required int totalBytes,
    required int? startTime,
    required int? endTime,
  }) => TransferNotification.update(
    sessionId: sessionId,
    currentBytes: currentBytes,
    totalBytes: totalBytes,
    startTime: startTime,
    endTime: endTime,
  );
}
