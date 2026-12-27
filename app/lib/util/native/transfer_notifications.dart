import 'package:localsend_app/model/transfer_notifications.dart';
import 'package:localsend_isolates/model/notification_progress.dart';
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
  void update({required String sessionId, required NotificationProgress Function() read}) =>
      TransferNotification.update(sessionId: sessionId, read: read);
}
