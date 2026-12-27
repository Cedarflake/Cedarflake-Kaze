import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_isolates/util/notification_strings.dart';

// TransferNotification keeps this object across in-app and system language changes.
const NotificationStrings notificationStrings = _LocalizedNotifications();

class _LocalizedNotifications implements NotificationStrings {
  const _LocalizedNotifications();

  @override
  String get titleReceiving => t.progressPage.titleReceiving;

  @override
  String get titleSending => t.progressPage.titleSending;

  @override
  String Function({required Object m, required Object ss}) get remainingTimeMinutes => t.progressPage.remainingTime.minutes;

  @override
  String Function({required num h, required num m}) get remainingTimeLong => _remainingTimeLong;

  static String _remainingTimeLong({required num h, required num m}) {
    final remainingTime = t.progressPage.remainingTime;
    if (m == 0) return remainingTime.hoursUnit(h: h);
    return remainingTime.hours(h: h, m: m);
  }
}
