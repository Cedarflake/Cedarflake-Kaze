import 'package:flutter/widgets.dart';
import 'package:localsend_app/model/persistence/receive_history_entry.dart';
import 'package:localsend_app/util/system_date_time_formatter.dart';

extension ReceiveHistoryEntryPresentation on ReceiveHistoryEntry {
  /// Format string using the system date and time format.
  /// Because the raw timestamp is saved in UTC, we need to transform it to local time zone first.
  String timestampString(BuildContext context) {
    return SystemDateTimeFormatter.dateTime(context, timestamp.toLocal());
  }
}
