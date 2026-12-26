import 'package:flutter/widgets.dart';
import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/model/persistence/receive_history_entry.dart';
import 'package:localsend_app/model/received_content.dart';
import 'package:localsend_app/util/native/directories.dart';
import 'package:localsend_app/util/native/open_folder.dart';
import 'package:localsend_app/util/system_date_time_formatter.dart';

extension ReceiveHistoryEntryPresentation on ReceiveHistoryEntry {
  String get itemName {
    if (isMessage && (incomingOutcome != null || isOutgoing && fileName.isEmpty)) return t.sendTab.picker.text;
    return isOutgoing || isMessage || savedToGallery ? fileName : ReceivedContent.publishedName(fileName, path);
  }

  String get receiveResult => switch (incomingOutcome) {
    ReceiveOutcome.failed => t.receiveHistoryPage.failed,
    ReceiveOutcome.expired => t.receiveHistoryPage.timedOut,
    ReceiveOutcome.declined => t.receiveHistoryPage.declined,
    ReceiveOutcome.canceledBySender => t.receiveHistoryPage.withdrawn,
    ReceiveOutcome.canceledByReceiver => t.receiveHistoryPage.canceled,
    ReceiveOutcome.interrupted => t.failures.interrupted,
    null when clipboardFile => path == null ? t.receiveHistoryPage.clipboardExpired : t.receiveHistoryPage.clipboardFile,
    null => t.progressPage.received,
  };

  String? get locationLabel {
    if (isOutgoing || isMessage) return null;
    if (savedToGallery) return t.progressPage.savedToGallery;

    final value = path;
    if (value == null || value.isEmpty) return null;
    if (!value.startsWith('content://')) return destinationLabel(value);

    // A document provider's ID is not a path. Only show a known collection.
    final target = StoredFileRevealTarget.fromPath(value);
    return target == null ? null : destinationLabel(target.parent);
  }

  /// Format string using the system date and time format.
  /// Because the raw timestamp is saved in UTC, we need to transform it to local time zone first.
  String timestampString(BuildContext context) {
    return SystemDateTimeFormatter.dateTime(context, timestamp.toLocal());
  }
}
