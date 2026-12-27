// Modified by Cedarflake for Kaze: expire estimates independently of transport timeouts.
import 'dart:async';

import 'package:localsend_isolates/model/notification_progress.dart';
import 'package:localsend_isolates/util/file_size_helper.dart';
import 'package:localsend_isolates/util/file_speed_helper.dart';
import 'package:localsend_isolates/util/foreground_service.dart';
import 'package:localsend_isolates/util/notification_strings.dart';

/// Drives the single foreground service notification on behalf of all running transfers.
///
/// There is one notification but there can be several transfers: receiving is limited to one
/// session, sending is not, and both directions can run at the same time. So the service is
/// reference counted here - it starts with the first transfer, ends with the last one, and the
/// notification shows the sum of everything in flight.
class TransferNotification {
  TransferNotification._();

  static final _transfers = <String, _Transfer>{};
  static NotificationStrings? _strings;

  /// Injects the translated strings. Must be called before the first transfer starts.
  /// The supplied strings resolve the active app language when read.
  static void init(NotificationStrings strings) {
    _strings = strings;
  }

  // Sample each session once per refresh, including the final event inside
  // the throttle window. Do not walk a large file list for every chunk.
  static const _interval = Duration(milliseconds: 500);
  static Timer? _throttle;
  static bool get shouldUpdate => _transfers.isNotEmpty;

  /// Android requires the service to start while the app is in the foreground.
  static void start({required String sessionId, required bool receiving}) {
    if (!ForegroundService.isSupported || _transfers.containsKey(sessionId)) return;
    _transfers[sessionId] = _Transfer(receiving: receiving);
    if (_transfers.length == 1) {
      ForegroundService.start(channelName: _requiredStrings.titleReceiving, title: _title(), text: _text());
      unawaited(_flushOnStart());
    }
  }

  static Future<void> _flushOnStart() async {
    if (await ForegroundService.settleStart() && _throttle == null) _flushPending();
  }

  static void update({required String sessionId, required NotificationProgress Function() read}) {
    final transfer = _transfers[sessionId];
    if (transfer == null) return;
    transfer.pending = read;
    if (_throttle == null && ForegroundService.isRunning) _publish();
  }

  static void _flushPending() {
    _throttle = null;
    if (_transfers.values.any((transfer) => transfer.pending != null)) _publish();
  }

  static void _publish() {
    _throttle?.cancel();
    for (final transfer in _transfers.values) {
      final read = transfer.pending;
      if (read == null) continue;
      transfer.pending = null;
      final sample = read();
      transfer.currentBytes = sample.currentBytes;
      transfer.totalBytes = sample.totalBytes;
      transfer.expiry?.cancel();
      transfer.speedInBytes = null;
      final idle = sample.idle;
      if (idle == null || idle >= transferEstimateLifetime || sample.currentBytes >= sample.totalBytes) continue;
      final speed = measureSpeed(startTime: sample.startTime, endTime: sample.endTime, bytes: sample.currentBytes);
      if (speed == null || speed <= 0) continue;
      transfer.speedInBytes = speed;
      transfer.expiry = Timer(transferEstimateLifetime - idle, () {
        transfer.speedInBytes = null;
        _publish();
      });
    }
    ForegroundService.updateNotification(title: _title(), text: _text());
    _throttle = Timer(_interval, _flushPending);
  }

  static void stop(String sessionId) {
    final transfer = _transfers.remove(sessionId);
    if (transfer == null) return;
    transfer.expiry?.cancel();
    if (_transfers.isEmpty) {
      _throttle?.cancel();
      _throttle = null;
      ForegroundService.stop();
    } else if (ForegroundService.isRunning) {
      _publish();
    }
  }

  static NotificationStrings get _requiredStrings {
    final strings = _strings;
    if (strings == null) {
      throw StateError('TransferNotification.init() must be called before a transfer starts');
    }
    return strings;
  }

  static String _title() {
    final receiving = _transfers.values.any((transfer) => transfer.receiving);
    final sending = _transfers.values.any((transfer) => !transfer.receiving);
    final strings = _requiredStrings;

    if (receiving && sending) {
      return '${strings.titleReceiving} · ${strings.titleSending}';
    }
    return receiving ? strings.titleReceiving : strings.titleSending;
  }

  /// The combined progress of all running transfers:
  /// 42% (1.2 MB / 3.4 MB)
  /// 0:45 · 1.2 MB/s
  static String _text() {
    int currentBytes = 0;
    int totalBytes = 0;
    int? speedInBytes;
    for (final transfer in _transfers.values) {
      currentBytes += transfer.currentBytes;
      totalBytes += transfer.totalBytes;
      final speed = transfer.speedInBytes;
      if (speed != null) {
        speedInBytes = (speedInBytes ?? 0) + speed;
      }
    }

    final percentage = totalBytes == 0 ? 0 : (100 * currentBytes / totalBytes).floor();
    final text = StringBuffer('$percentage% (${currentBytes.asReadableFileSize} / ${totalBytes.asReadableFileSize})');

    if (speedInBytes != null) {
      text.write('\n${getRemainingTime(bytesPerSeconds: speedInBytes, remainingBytes: totalBytes - currentBytes, strings: _requiredStrings)}');
      text.write(' · ${speedInBytes.asReadableFileSize}/s');
    }

    return text.toString();
  }
}

class _Transfer {
  final bool receiving;
  int currentBytes = 0;
  int totalBytes = 0;
  int? speedInBytes;
  NotificationProgress Function()? pending;
  Timer? expiry;

  _Transfer({required this.receiving});
}
