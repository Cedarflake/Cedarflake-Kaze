import 'dart:async';

import 'package:localsend_app/feature/transfer/application/remote_send_retirement.dart';
import 'package:localsend_app/feature/transfer/domain/prepare_upload_outcome.dart';
import 'package:localsend_app/feature/transfer/domain/send_result.dart';
import 'package:localsend_app/model/transfer_issue.dart';
import 'package:localsend_app/model/transport/peer_transport.dart';
import 'package:localsend_isolates/model/device.dart';
import 'package:localsend_isolates/model/session_status.dart';
import 'package:logging/logging.dart';

final _logger = Logger('Send');

/// A prepare lease covers PIN retries and the synchronous handoff of the
/// response. A new send to this peer must see any late cancellation first.
class SendNegotiation {
  SendNegotiation({
    required this._retirement,
    required this._status,
    required this._reportOutbound,
    required this._promptPin,
    required this._finish,
  });

  final RemoteSendRetirement _retirement;
  final SessionStatus? Function(String id) _status;
  final void Function(Device target, {String? error}) _reportOutbound;
  final Future<String?> Function(String id, bool invalid) _promptPin;
  final void Function(String id, SessionStatus status, {TransferIssue? issue}) _finish;
  final _requests = <String, void Function()>{};

  void cancel(String id) => _requests.remove(id)?.call();

  void cancelAll() {
    for (final id in _requests.keys.toList()) {
      cancel(id);
    }
  }

  Future<void> prepare({
    required String sessionId,
    required Device target,
    required PinnedPeerTransport client,
    required PrepareOffer offer,
    required TransferCancellation Function() createCancellation,
    required bool Function() authorize,
    required Future<void> Function(PrepareUploadOutcome result) onResponse,
  }) async {
    bool waiting() => _status(sessionId) == SessionStatus.waiting;
    void retire(String remoteId) {
      if (remoteId.trim().isEmpty) return;
      unawaited(_retirement.retire(localId: sessionId, peer: target, remoteId: remoteId, detached: true));
    }

    if (!waiting()) return;
    final barrier = _retirement.beginPrepareWhenReady(sessionId, target);
    if (barrier != null && !await barrier) {
      if (waiting()) _finish(sessionId, SessionStatus.finishedWithErrors, issue: TransferIssue.previousTransfer);
      return;
    }

    Future<void>? delivery;
    try {
      if (!waiting()) return;
      final cancellation = createCancellation();
      Completer<String?>? dismissPin;
      _requests[sessionId] = () {
        dismissPin?.complete(null);
        cancellation.cancel();
      };
      String? pin;
      while (waiting()) {
        // A checksum calculation or PIN prompt may outlive clipboard consent.
        if (!authorize()) return;
        final PrepareResult reply;
        try {
          reply = await client.prepareUpload(offer: offer, pin: pin, cancellation: cancellation);
        } on PeerInvalidPrepareFailure catch (error) {
          // Native code already tried to release this exact peer-issued ID.
          if (!error.cancellationAcknowledged) retire(error.remoteSessionId);
          if (!waiting()) return;
          _reportOutbound(target);
          _finish(sessionId, SessionStatus.finishedWithErrors, issue: TransferIssue.unconfirmed);
          return;
        } on PeerStatusFailure catch (error) {
          if (!waiting()) return;
          _reportOutbound(target);
          if (error.statusCode != 401) {
            final result = prepareRejection(error.statusCode);
            _finish(sessionId, result, issue: result == SessionStatus.finishedWithErrors ? TransferIssue.send : null);
            return;
          }
          // Only a local prompt can be detached. Await a real HTTP request
          // until it yields any remote ID that must be retired.
          final dismissed = dismissPin = Completer<String?>();
          pin = await Future.any([_promptPin(sessionId, pin != null), dismissed.future]);
          dismissPin = null;
          if (!waiting()) return;
          if (pin == null) {
            _finish(sessionId, SessionStatus.canceledBySender);
            return;
          }
          continue;
        } catch (error) {
          if (!waiting()) return;
          _logger.warning('Could not prepare the transfer', error);
          if (error is PeerUnreachableFailure) {
            _reportOutbound(target, error: error.reason);
          } else if (error is PeerResponseFailure) {
            _reportOutbound(target);
          }
          _finish(sessionId, SessionStatus.finishedWithErrors, issue: TransferIssue.identify(error, fallback: TransferIssue.send));
          return;
        }

        _requests.remove(sessionId);
        _reportOutbound(target);
        final current = _status(sessionId);
        if (current == SessionStatus.waiting) {
          // Hand off synchronously, but release the prepare lease before
          // waiting for the subsequent upload to finish.
          delivery = onResponse(classifyPrepareOutcome(offer, reply));
          break;
        } else if (current == null || current == SessionStatus.canceledBySender) {
          final id = reply.response?.sessionId;
          if (id != null) retire(id);
        }
        return;
      }
    } finally {
      _requests.remove(sessionId);
      _retirement.finishPrepare(sessionId);
    }
    if (delivery != null) await delivery;
  }
}
