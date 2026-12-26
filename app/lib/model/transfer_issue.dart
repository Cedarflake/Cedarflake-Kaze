import 'dart:async';

import 'package:dart_mappable/dart_mappable.dart';
import 'package:localsend_app/model/file_access_issue.dart';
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
    final detail = cause is PeerTransportFailure ? cause.message : cause;
    final text = (detail?.toString() ?? '').split('\nReceive work retained at:').first.toLowerCase();
    // An HTTP failure describes the peer's response. Do not treat the
    // response body as a diagnostic from the local filesystem.
    if (fallback == send && text.startsWith('[')) {
      if (text.startsWith('[422]')) return checksum;
      if (text.startsWith('[408]')) return timeout;
      if (text.startsWith('[410]')) return expired;
      if (text.startsWith('[500]') || text == '[503] upload target event delivery timed out') return unconfirmed;
      return send;
    }
    if (fallback == receive || fallback == send) {
      final fileIssue = FileAccessIssue.identify(detail);
      if (fileIssue == FileAccessIssue.storage) return storage;
      if (fileIssue != null) return fallback == receive ? save : unreadable;
    }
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
    if (text.contains('connection reset') ||
        text.contains('broken pipe') ||
        text.contains('connection closed') ||
        text.contains('upload aborted') ||
        (text.startsWith('expected ') && text.contains(' bytes, received '))) {
      return interrupted;
    }
    if (text.contains('not found')) {
      if (fallback == receive) return save;
      if (fallback == send) return unreadable;
    }
    return fallback;
  }
}
