import 'dart:async';

import 'package:dart_mappable/dart_mappable.dart';
import 'package:localsend_app/model/transport/peer_transport.dart';

part 'transfer_issue.mapper.dart';

/// Safe to store in a session. Native messages remain diagnostics, not UI text.
@MappableEnum()
enum TransferIssue {
  unreachable,
  address,
  localAddress,
  identity,
  timeout,
  interrupted,
  previousTransfer,
  expired,
  checksum,
  storage,
  save,
  unreadable,
  send,
  receive,
  unconfirmed;

  static TransferIssue identify(Object? cause, {required TransferIssue fallback}) {
    if (cause is LocalPeerException) return localAddress;
    if (cause is TimeoutException) return timeout;
    if (cause is PeerResponseFailure || cause is PeerInvalidPrepareFailure) return unconfirmed;
    if (cause is PeerStatusFailure) return fallback;

    // File events and some platform channels only supply a diagnostic string.
    // Recognize known categories, never splice the diagnostic into the message.
    final text = (cause is PeerTransportFailure ? cause.message : cause?.toString() ?? '').toLowerCase();
    if (text.contains('fingerprint') ||
        text.contains('certificate') ||
        text.contains('is not the saved favorite') ||
        text.contains('is not the selected device')) {
      return identity;
    }
    if (text.contains('request expired') || text.contains('session expired')) return expired;
    if (text.contains('timed out') || text.contains('timeout') || text.contains('upload stalled')) return timeout;
    if (cause is PeerUnreachableFailure ||
        text.contains('connection refused') ||
        text.contains('network is unreachable') ||
        text.contains('no route to host') ||
        text.contains('tcp connect error') ||
        text.contains('failed host lookup')) {
      return fallback == address ? address : unreachable;
    }
    if (text.contains('checksum mismatch') || text.contains('hash mismatch')) return checksum;
    if (text.contains('no space left') || text.contains('disk full') || text.contains('enospc')) return storage;
    if (text.contains('connection reset') ||
        text.contains('broken pipe') ||
        text.contains('connection closed') ||
        text.contains('upload aborted') ||
        (text.startsWith('expected ') && text.contains(' bytes, received '))) {
      return interrupted;
    }
    if (text.contains('no such file') ||
        text.contains('not found') ||
        text.contains('permission denied') ||
        text.contains('access is denied') ||
        text.contains('read-only file system')) {
      if (fallback == receive) return save;
      if (fallback == send) return unreadable;
    }
    return fallback;
  }
}
