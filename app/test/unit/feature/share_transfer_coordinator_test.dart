import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:localsend_app/feature/transfer/send_batch_workflow.dart';
import 'package:localsend_app/feature/workspace/share_transfer_coordinator.dart';
import 'package:localsend_app/model/cross_file.dart';
import 'package:localsend_app/model/share/share_handoff_port.dart';
import 'package:localsend_app/model/state/send/send_session_state.dart';
import 'package:localsend_app/provider/network/send_provider.dart';
import 'package:localsend_isolates/model/device.dart';
import 'package:localsend_isolates/model/file_type.dart';
import 'package:localsend_isolates/model/session_status.dart';

const _file = CrossFile(
  name: 'fixture',
  fileType: FileType.other,
  size: 1,
  thumbnail: null,
  asset: null,
  path: 'content://fixture/item',
  bytes: null,
  lastModified: null,
  lastAccessed: null,
);

final _device = Device.empty.copyWith(fingerprint: 'peer', ip: '192.0.2.2');

class _Host extends Fake implements ShareHandoffPort {
  final events = <String>[];
  bool reserveAllowed = true;
  bool promoteAllowed = true;
  bool foreground = true;
  Completer<bool>? reserveGate;
  Completer<bool>? promoteGate;
  Completer<void>? returnGate;

  @override
  Future<bool> reserve() async {
    events.add('reserve');
    return reserveGate == null ? reserveAllowed : await reserveGate!.future;
  }

  @override
  Future<bool> promote() async {
    events.add('promote');
    return promoteGate == null ? promoteAllowed : await promoteGate!.future;
  }

  @override
  Future<void> release() async {
    events.add('release');
  }

  @override
  Future<void> returnToSource() async {
    events.add('return');
    if (returnGate != null) await returnGate!.future;
  }

  @override
  Future<void> backgroundTransfer() async {
    events.add('background');
  }

  @override
  Future<bool> settleForeground() async {
    events.add('settle');
    return foreground;
  }
}

class _Sender extends SendNotifier {
  final started = <(Device, List<CrossFile>, bool)>[];
  final states = <String, SendSessionState>{};
  Completer<void>? gate;
  final created = Completer<void>();
  int nextId = 1;

  @override
  Future<void> startSession({
    required Device target,
    required List<CrossFile> files,
    required bool background,
    ValueChanged<String>? onSessionCreated,
    ValueChanged<String>? onDelivered,
  }) async {
    final number = nextId++;
    final id = 'session-$number';
    started.add((target, files, background));
    states[id] = SendSessionState(
      sessionId: id,
      remoteSessionId: 'remote',
      background: background,
      status: SessionStatus.sending,
      target: target,
      files: {},
      hashedFileCount: 1,
      startTime: null,
      endTime: null,
      sendingTasks: [],
      errorMessage: null,
    );
    onSessionCreated?.call(id);
    if (!created.isCompleted) created.complete();
    if (gate != null) await gate!.future;
    onDelivered?.call(id);
  }
}

class _Fixture {
  final host = _Host();
  final sender = _Sender();
  final draft = <CrossFile>[_file];
  late List<CrossFile>? current = draft;
  int archived = 0;
  int cleared = 0;
  late final coordinator = ShareTransferCoordinator(
    handoff: () => host,
    batch: () => SendBatchWorkflow(
      sender: () => sender,
      currentDraft: () => throw StateError('share send must not inspect primary draft'),
      clearDraft: () => fail('share send must not clear primary draft'),
    ),
    currentShare: () => current,
    sessions: () => sender.states,
    archiveCompleted: () => archived++,
    clearShare: () {
      cleared++;
      current = null;
    },
  );
}

void main() {
  test('Android denial or a superseded draft releases only its reserved host without sending', () async {
    final fixture = _Fixture();
    final attempt = fixture.coordinator.forDraft(fixture.draft);
    expect(fixture.coordinator.forDraft(fixture.draft), same(attempt));
    fixture.host.reserveAllowed = false;
    expect(await attempt.send(fixture.draft, [_device], android: true, presentationActive: () => true), ShareSendResult.failed);
    expect(fixture.host.events, ['reserve']);
    expect(fixture.sender.started, isEmpty);
    expect(attempt.sending, isFalse);

    fixture.host.reserveGate = Completer<bool>();
    final sending = attempt.send(fixture.draft, [_device], android: true, presentationActive: () => true);
    fixture.current = [messageFileForTest()];
    fixture.host.reserveGate!.complete(true);
    expect(await sending, ShareSendResult.ignored);
    expect(fixture.host.events, ['reserve', 'reserve', 'release']);
    expect(fixture.sender.started, isEmpty);
    expect(fixture.archived, 0);
  });

  test('Android C promotion returns workspace on session creation before delivery and leaves active transfer alive', () async {
    final fixture = _Fixture();
    fixture.sender.gate = Completer<void>();
    final attempt = fixture.coordinator.forDraft(fixture.draft);
    final sending = attempt.send(fixture.draft, [_device], android: true, presentationActive: () => true);
    await fixture.sender.created.future;
    expect(fixture.host.events, ['reserve', 'promote']);
    expect(fixture.archived, 1);
    expect(attempt.sessionIds, {'session-1'});
    expect(fixture.sender.started.single.$3, isFalse);
    expect(fixture.sender.started.single.$2.single.path, 'content://fixture/item');
    expect(attempt.sending, isTrue);
    final request = attempt.claimReturn(android: true, routeCurrent: true);
    expect(request, ShareReturnRequest.promoted);
    expect(
      attempt.resolveReturn(request!, presentationActive: () => true, routeCurrent: () => true, rootCanPop: () => true),
      ShareReturnEffect.promoted,
    );
    expect(attempt.claimReturn(android: true, routeCurrent: true), isNull);
    expect(
      fixture.coordinator.dismissSheet(draft: fixture.draft, android: true, startedTransfer: true, rootCanPop: false, presentationActive: () => true),
      isTrue,
    );
    fixture.coordinator.completePresentation(fixture.draft);
    expect(fixture.current, isNull);
    expect(fixture.sender.states['session-1']?.status, SessionStatus.sending);
    fixture.sender.gate!.complete();
    expect(await sending, ShareSendResult.sent);
    expect(fixture.host.events, ['reserve', 'promote']);
    expect(fixture.cleared, 1);
  });

  test('iOS requires foreground readiness for active accepted sends and can retry the return decision', () async {
    final fixture = _Fixture();
    fixture.sender.gate = Completer<void>();
    final attempt = fixture.coordinator.forDraft(fixture.draft);
    final sending = attempt.send(fixture.draft, [_device], android: false, presentationActive: () => true);
    await fixture.sender.created.future;
    expect(fixture.host.events, isEmpty);
    expect(fixture.sender.started.single.$3, isTrue);
    final first = attempt.claimReturn(android: false, routeCurrent: true)!;
    fixture.host.foreground = false;
    expect(
      await attempt.resolveReturn(first, presentationActive: () => true, routeCurrent: () => true, rootCanPop: () => false),
      ShareReturnEffect.none,
    );
    expect(attempt.returning, isFalse);
    fixture.host.foreground = true;
    final second = attempt.claimReturn(android: false, routeCurrent: true)!;
    expect(
      await attempt.resolveReturn(second, presentationActive: () => true, routeCurrent: () => true, rootCanPop: () => false),
      ShareReturnEffect.dismiss,
    );
    expect(fixture.host.events, ['settle', 'settle']);
    fixture.sender.gate!.complete();
    expect(await sending, ShareSendResult.sent);
  });

  test('dismissal rechecks exact draft after native return, and background only uses native handoff', () async {
    final fixture = _Fixture();
    fixture.host.returnGate = Completer<void>();
    final result = fixture.coordinator.dismissSheet(
      draft: fixture.draft,
      android: true,
      startedTransfer: false,
      rootCanPop: false,
      presentationActive: () => true,
    );
    fixture.current = [messageFileForTest()];
    fixture.host.returnGate!.complete();
    expect(await result, isFalse);
    fixture.coordinator.completePresentation(fixture.draft);
    expect(fixture.cleared, 0);
    expect(fixture.current, isNotNull);
    await fixture.coordinator.backgroundActiveTransfer();
    expect(fixture.host.events, ['return', 'background']);
  });
}

CrossFile messageFileForTest() => _file.copyWith(path: 'replacement');
