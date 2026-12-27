import 'dart:async';

import 'package:localsend_app/model/state/server/receive_session_state.dart';
import 'package:localsend_app/provider/file_transfer_provider.dart';
import 'package:localsend_app/util/notification_strings.dart';
import 'package:localsend_isolates/model/session_status.dart';
import 'package:localsend_isolates/util/file_speed_helper.dart';
import 'package:material_ui/material_ui.dart';

/// Only the estimate needs to rebuild when progress events stop.
class TransferEstimate extends StatefulWidget {
  TransferEstimate({
    required this.sessionId,
    required this.session,
    required this.progress,
    required this.bytes,
    required this.totalBytes,
    required this.builder,
  }) : super(key: ValueKey((session.runtimeType, sessionId, session.attemptId)));

  final String sessionId;
  final SessionState session;
  final FileTransferNotifier progress;
  final int bytes;
  final int totalBytes;
  final Widget Function(int? speed, String? remaining) builder;

  @override
  State<TransferEstimate> createState() => _TransferEstimateState();
}

class _TransferEstimateState extends State<TransferEstimate> {
  Timer? _expiry;
  int? _speed;
  String? _remaining;
  int _lastEtaUpdate = 0;

  Duration get _lifetimeLeft {
    final idle = widget.progress.timeSinceProgress(widget.sessionId);
    return idle == null ? Duration.zero : transferEstimateLifetime - idle;
  }

  @override
  void initState() {
    super.initState();
    _update();
  }

  @override
  void didUpdateWidget(TransferEstimate oldWidget) {
    super.didUpdateWidget(oldWidget);
    // A retry can leave a different file's earlier deadline in force.
    if (widget.bytes < oldWidget.bytes) {
      _expiry?.cancel();
      _expiry = null;
      _remaining = null;
    }
    _update();
  }

  void _update() {
    final session = widget.session;
    final live = session.status == SessionStatus.sending;
    final left = live ? _lifetimeLeft : Duration.zero;
    final speed = live && left <= Duration.zero
        ? null
        : measureSpeed(startTime: session.startTime, endTime: live ? null : session.endTime, bytes: widget.bytes);
    _speed = speed;
    if (!live || speed == null || speed <= 0) {
      _expiry?.cancel();
      _expiry = null;
      _remaining = null;
      return;
    }
    _expiry ??= Timer(left, _checkExpiry);
    final now = DateTime.now().millisecondsSinceEpoch;
    if (widget.totalBytes <= widget.bytes) {
      _remaining = null;
    } else if (_remaining == null || now - _lastEtaUpdate >= 1000) {
      _remaining = getRemainingTime(bytesPerSeconds: speed, remainingBytes: widget.totalBytes - widget.bytes, strings: notificationStrings);
      _lastEtaUpdate = now;
    }
  }

  // Consult the latest progress only when the deadline fires. Busy transfers
  // need no timer cancellation or allocation for each progress event.
  void _checkExpiry() {
    final left = _lifetimeLeft;
    if (left > Duration.zero) {
      _expiry = Timer(left, _checkExpiry);
      return;
    }
    _expiry = null;
    setState(() {
      _speed = null;
      _remaining = null;
    });
  }

  @override
  void dispose() {
    _expiry?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.builder(_speed, _remaining);
}
