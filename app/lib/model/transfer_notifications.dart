import 'package:localsend_isolates/model/notification_progress.dart';

/// Application-facing transfer notification lifetime and progress sink.
/// The platform adapter owns service aggregation and throttling.
abstract interface class TransferNotifications {
  bool get shouldUpdate;
  void start({required String sessionId, required bool receiving});
  void stop(String sessionId);
  void update({required String sessionId, required NotificationProgress Function() read});
}
