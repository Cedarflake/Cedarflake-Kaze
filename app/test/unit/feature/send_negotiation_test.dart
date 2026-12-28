import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:localsend_app/feature/transfer/application/remote_send_retirement.dart';
import 'package:localsend_app/feature/transfer/application/send_negotiation.dart';
import 'package:localsend_app/feature/transfer/domain/prepare_upload_outcome.dart';
import 'package:localsend_app/model/transport/peer_transport.dart';
import 'package:localsend_isolates/model/device.dart';
import 'package:localsend_isolates/model/dto/file_dto.dart';
import 'package:localsend_isolates/model/file_type.dart';
import 'package:localsend_isolates/model/session_status.dart';

class _Cancellation implements TransferCancellation {
  bool canceled = false;

  @override
  void cancel() => canceled = true;
}

class _PinPeer extends Fake implements PinnedPeerTransport {
  final attempts = <(PrepareOffer, String?, TransferCancellation)>[];

  @override
  Future<PrepareResult> prepareUpload({required PrepareOffer offer, required String? pin, required TransferCancellation cancellation}) async {
    attempts.add((offer, pin, cancellation));
    if (pin != '1234') throw const PeerStatusFailure('PIN', 'PIN', 401);
    return PrepareResult(
      statusCode: 200,
      response: AcceptedUpload(sessionId: 'remote', files: {'f': 'token'}),
    );
  }
}

void main() {
  final peer = Device.empty.copyWith(fingerprint: 'peer', https: true, ip: '192.0.2.1');
  final offer = PrepareOffer(
    sender: Device.empty,
    files: const {
      'f': FileDto(id: 'f', fileName: 'example', size: 1, fileType: FileType.other, hash: null, preview: null, metadata: null),
    },
  );

  for (final action in ['retry', 'revoke', 'cancel', 'dispose', 'dismiss']) {
    test('PIN prompt keeps the same offer and rechecks the session and consent on $action', () async {
      final client = _PinPeer();
      final token = _Cancellation();
      final retirement = RemoteSendRetirement(
        cancelRemote: (_, _) => fail('no abandoned remote'),
        timeout: const Duration(seconds: 1),
      );
      final prompt = Completer<String?>();
      final opened = Completer<void>();
      final upload = Completer<void>();
      final started = Completer<PrepareUploadOutcome>();
      final prompts = <(String, bool)>[];
      final reports = <Device>[];
      final results = <SessionStatus>[];
      var current = SessionStatus.waiting;
      var allowed = true;
      final workflow = SendNegotiation(
        retirement: retirement,
        status: (id) => id == 'A' ? current : null,
        reportOutbound: (target, {error}) => reports.add(target),
        promptPin: (id, invalid) {
          prompts.add((id, invalid));
          if (!opened.isCompleted) opened.complete();
          return invalid ? Future.value('1234') : prompt.future;
        },
        finish: (_, status, {issue}) => results.add(status),
      );
      final pending = workflow.prepare(
        sessionId: 'A',
        target: peer,
        client: client,
        offer: offer,
        createCancellation: () => token,
        authorize: () => allowed,
        onResponse: (result) {
          started.complete(result);
          return upload.future;
        },
      );
      await opened.future.timeout(const Duration(seconds: 1));
      if (action == 'cancel' || action == 'dispose') {
        current = SessionStatus.canceledBySender;
        retirement.abandonPrepare('A');
        if (action == 'dispose') {
          workflow.cancelAll();
        } else {
          workflow.cancel('A');
        }
        // A's prompt may be queued behind an unrelated recipient. No reply
        // is in flight and B must not wait for that dialog to be dismissed.
        try {
          await pending.timeout(const Duration(seconds: 1));
          expect(retirement.beginPrepareWhenReady('B', peer), isNull);
          retirement.finishPrepare('B');
        } finally {
          prompt.complete('late');
        }
      } else {
        if (action == 'revoke') allowed = false;
        prompt.complete(action == 'dismiss' ? null : '0000');
      }
      if (action == 'retry') {
        final result = await started.future.timeout(const Duration(seconds: 1));
        expect(result, isA<PreparedUpload>());
        expect(prompts, [('A', false), ('A', true)]);
        expect(client.attempts, [(offer, null, token), (offer, '0000', token), (offer, '1234', token)]);
        // An active upload must not hold its old PIN/prepare lease.
        retirement.abandonPrepare('A');
        expect(retirement.beginPrepareWhenReady('B', peer), isNull);
        retirement.finishPrepare('B');
        upload.complete();
      }
      await pending.timeout(const Duration(seconds: 1));
      if (action != 'retry') {
        expect(started.isCompleted, isFalse);
        expect(prompts, [('A', false)]);
        expect(client.attempts, [(offer, null, token)]);
      }
      expect(token.canceled, action == 'cancel' || action == 'dispose');
      expect(results, [if (action == 'dismiss') SessionStatus.canceledBySender]);
      expect(reports, List.filled(client.attempts.length, peer));
    });
  }
}
