import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:localsend_app/feature/clipboard/application/clipboard_sync.dart';
import 'package:localsend_app/feature/share/application/share_transfer_coordinator.dart';
import 'package:localsend_app/feature/transfer/application/outgoing_sessions.dart';
import 'package:localsend_app/feature/transfer/application/send_batch_workflow.dart';
import 'package:localsend_app/model/clipboard_host.dart';
import 'package:localsend_app/model/cross_file.dart';
import 'package:localsend_app/model/share/share_handoff_port.dart';
import 'package:localsend_app/model/state/send/send_session_state.dart';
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

class _ClipboardHost extends Fake implements ClipboardHost {}

class _Host extends Fake implements ShareHandoffPort {
  final events = <String>[];
  bool reserveAllowed = true;
  bool promoteAllowed = true;
  bool foreground = true;
  Completer<bool>? reserveGate;
  Completer<bool>? promoteGate;
  Completer<void>? returnGate;
  Completer<bool>? foregroundGate;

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
    return foregroundGate == null ? foreground : await foregroundGate!.future;
  }
}

class _Sender extends Fake implements OutgoingSessions {
  final started = <(Device, List<CrossFile>, bool)>[];
  final states = <String, SendSessionState>{};
  final syncedPeers = <String>{};
  late final sync = ClipboardSync(host: _ClipboardHost(), enabled: syncedPeers.contains);
  Completer<void>? gate;
  final created = Completer<void>();
  int nextId = 1;

  @override
  ClipboardGrant? clipboardGrant(Device target, List<CrossFile> files) => sync.shouldMark(target, files) ? sync.grantFor(target.fingerprint) : null;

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
  List<Device> live = [_device];
  final draft = <CrossFile>[_file];
  late List<CrossFile>? current = draft;
  int archived = 0;
  int cleared = 0;
  late final coordinator = ShareTransferCoordinator(
    handoff: () => host,
    batch: () => SendBatchWorkflow(
      sender: () => sender,
      liveDevices: () => live,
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

  test('failed Android promotion releases the reservation and allows retry on the same draft', () async {
    final fixture = _Fixture();
    final attempt = fixture.coordinator.forDraft(fixture.draft);
    fixture.host.promoteGate = Completer<bool>();
    final sending = attempt.send(fixture.draft, [_device], android: true, presentationActive: () => true);
    await Future<void>.delayed(Duration.zero);
    fixture.host.promoteGate!.completeError(Exception('host unavailable'));
    expect(await sending, ShareSendResult.failed);
    expect(fixture.host.events, ['reserve', 'promote', 'release']);
    expect(attempt.sending, isFalse);
    expect(fixture.sender.started, isEmpty);
    fixture.host.promoteGate = null;
    expect(await attempt.send(fixture.draft, [_device], android: true, presentationActive: () => true), ShareSendResult.sent);
    expect(fixture.sender.started, hasLength(1));
  });

  test('handoff and queued sends resolve live verified identities without reusing an HTTP address', () async {
    final fixture = _Fixture();
    final recipients = [for (var i = 0; i < 5; i++) _device.copyWith(fingerprint: 'peer-$i', https: i != 4, ip: '192.0.2.${i + 1}')];
    fixture.live = recipients;
    fixture.host.promoteGate = Completer<bool>();
    fixture.sender.gate = Completer<void>();
    final attempt = fixture.coordinator.forDraft(fixture.draft);
    final sending = attempt.send(fixture.draft, recipients, android: true, presentationActive: () => true);
    final moved = recipients.first.copyWith(ip: '192.0.2.72');
    fixture.live = [moved, ...recipients.skip(1)];
    fixture.host.promoteGate!.complete(true);
    await fixture.sender.created.future;
    expect(fixture.sender.started, hasLength(4));
    expect(fixture.sender.started.first.$1, same(moved));
    fixture.live = [...fixture.live.take(4), recipients.last.copyWith(alias: 'Replacement')];
    fixture.sender.gate!.complete();
    expect(await sending, ShareSendResult.failed);
    expect(fixture.sender.started, hasLength(4));
    expect(fixture.cleared, 0);
  });

  test('queued recipients keep the original clipboard decision while unrelated sends continue', () async {
    final fixture = _Fixture();
    final peers = [for (var i = 0; i < 8; i++) _device.copyWith(fingerprint: 'peer-$i', https: true, ip: '192.0.2.${i + 1}')];
    fixture.live = peers;
    fixture.sender.syncedPeers.addAll(['peer-4', 'peer-6']);
    fixture.sender.gate = Completer<void>();
    final draft = [_file.copyWith(fromClipboard: true)];
    final workflow = SendBatchWorkflow(
      sender: () => fixture.sender,
      liveDevices: () => fixture.live,
      currentDraft: () => draft,
      clearDraft: () => fail('partial delivery must preserve the draft'),
    );
    final sending = workflow.send(draft, peers, presentationActive: () => true);
    await fixture.sender.created.future;
    expect(fixture.sender.started, hasLength(4));
    fixture.sender.syncedPeers
      ..remove('peer-4')
      ..add('peer-5');
    fixture.sender.sync.revoke('peer-6');
    fixture.sender.gate!.complete();
    expect(await sending, isFalse);
    expect(fixture.sender.started.map((entry) => entry.$1), [...peers.take(4), peers.last]);
  });

  test('a batch keeps one source snapshot and cannot clear an equal replacement draft', () async {
    final fixture = _Fixture();
    final peers = [for (var i = 0; i < 5; i++) _device.copyWith(fingerprint: 'peer-$i', https: true)];
    final draft = fixture.draft;
    var current = draft;
    fixture.sender.gate = Completer<void>();
    final workflow = SendBatchWorkflow(
      sender: () => fixture.sender,
      liveDevices: () => peers,
      currentDraft: () => current,
      clearDraft: () => fail('the replacement belongs to another send'),
    );
    final pending = workflow.send(draft, peers, presentationActive: () => true);
    await fixture.sender.created.future;
    final snapshot = fixture.sender.started.first.$2;
    expect(snapshot, isNot(same(draft)));
    expect(() => snapshot.clear(), throwsUnsupportedError);
    current = List.of(draft);
    fixture.sender.gate!.complete();
    expect(await pending, isTrue);
    expect(fixture.sender.started, hasLength(5));
    expect(fixture.sender.started.map((entry) => entry.$2), everyElement(same(snapshot)));
  });

  test('Android continues queued recipients after the originating share sheet has closed', () async {
    final fixture = _Fixture();
    final peers = [for (var i = 0; i < 5; i++) _device.copyWith(fingerprint: 'peer-$i', https: true)];
    fixture.live = peers;
    fixture.sender.gate = Completer<void>();
    final attempt = fixture.coordinator.forDraft(fixture.draft);
    var mounted = true;
    final pending = attempt.send(fixture.draft, peers, android: true, presentationActive: () => mounted);
    await fixture.sender.created.future;
    expect(fixture.sender.started, hasLength(4));
    mounted = false;
    fixture.coordinator.completePresentation(fixture.draft);
    fixture.sender.gate!.complete();
    expect(await pending, ShareSendResult.sent);
    expect(fixture.sender.started.map((entry) => entry.$1), peers);
    expect(fixture.sender.started.map((entry) => entry.$3), everyElement(isFalse));
    expect(fixture.host.events, ['reserve', 'promote']);
    expect(fixture.cleared, 1);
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
    final presentation = attempt.attachPresentation();
    final request = attempt.claimReturn(presentation: presentation, android: true, routeCurrent: true)!;
    expect(request.request, ShareReturnRequest.promoted);
    expect(
      attempt.resolveReturn(request, presentationActive: () => true, routeCurrent: () => true, rootCanPop: () => true),
      ShareReturnEffect.promoted,
    );
    expect(attempt.consumeReturn(request, ShareReturnEffect.promoted), isTrue);
    expect(attempt.consumeReturn(request, ShareReturnEffect.promoted), isFalse);
    attempt.releaseReturn(request);
    expect(attempt.claimReturn(presentation: presentation, android: true, routeCurrent: true), isNull);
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
    final presentation = attempt.attachPresentation();
    final first = attempt.claimReturn(presentation: presentation, android: false, routeCurrent: true)!;
    fixture.host.foreground = false;
    expect(
      await attempt.resolveReturn(first, presentationActive: () => true, routeCurrent: () => true, rootCanPop: () => false),
      ShareReturnEffect.none,
    );
    expect(attempt.returning, isFalse);
    fixture.host.foreground = true;
    final second = attempt.claimReturn(presentation: presentation, android: false, routeCurrent: true)!;
    expect(
      await attempt.resolveReturn(second, presentationActive: () => true, routeCurrent: () => true, rootCanPop: () => false),
      ShareReturnEffect.dismiss,
    );
    expect(attempt.consumeReturn(second, ShareReturnEffect.dismiss), isTrue);
    expect(attempt.consumeReturn(second, ShareReturnEffect.dismiss), isFalse);
    expect(attempt.claimReturn(presentation: presentation, android: false, routeCurrent: true), isNull);
    expect(fixture.host.events, ['settle', 'settle']);
    fixture.sender.gate!.complete();
    expect(await sending, ShareSendResult.sent);
  });

  test('same draft can claim Android navigation after the original presentation disappears before resolution', () async {
    final fixture = _Fixture();
    fixture.sender.gate = Completer<void>();
    final attempt = fixture.coordinator.forDraft(fixture.draft);
    final original = attempt.attachPresentation();
    final sending = attempt.send(fixture.draft, [_device], android: true, presentationActive: () => true);
    await fixture.sender.created.future;
    final stale = attempt.claimReturn(presentation: original, android: true, routeCurrent: true)!;
    attempt.detachPresentation(original);
    expect(attempt.resolveReturn(stale, presentationActive: () => false, routeCurrent: () => false, rootCanPop: () => false), ShareReturnEffect.none);
    final reattached = fixture.coordinator.forDraft(fixture.draft);
    expect(reattached, same(attempt));
    final replacement = reattached.attachPresentation();
    final fresh = reattached.claimReturn(presentation: replacement, android: true, routeCurrent: true)!;
    expect(fresh, isNot(same(stale)));
    expect(reattached.claimReturn(presentation: original, android: true, routeCurrent: true), isNull);
    attempt.detachPresentation(original);
    attempt.releaseReturn(stale);
    expect(attempt.consumeReturn(stale, ShareReturnEffect.promoted), isFalse);
    expect(attempt.returning, isTrue);
    expect(
      attempt.resolveReturn(fresh, presentationActive: () => true, routeCurrent: () => true, rootCanPop: () => false),
      ShareReturnEffect.promoted,
    );
    expect(attempt.consumeReturn(fresh, ShareReturnEffect.promoted), isTrue);
    expect(attempt.sessionIds, {'session-1'});
    expect(attempt.sending, isTrue);
    fixture.sender.gate!.complete();
    expect(await sending, ShareSendResult.sent);
    expect(fixture.host.events, ['reserve', 'promote']);
  });

  test('a resolved effect discarded by the UI releases only that claim and cannot pop a replacement', () async {
    final fixture = _Fixture();
    final attempt = fixture.coordinator.forDraft(fixture.draft);
    final presentation = attempt.attachPresentation();
    expect(await attempt.send(fixture.draft, [_device], android: true, presentationActive: () => true), ShareSendResult.sent);
    final dropped = attempt.claimReturn(presentation: presentation, android: true, routeCurrent: true)!;
    expect(
      attempt.resolveReturn(dropped, presentationActive: () => true, routeCurrent: () => true, rootCanPop: () => false),
      ShareReturnEffect.promoted,
    );
    // Route is covered between resolution and the UI apply step.
    attempt.releaseReturn(dropped);
    expect(attempt.returning, isFalse);
    final fresh = attempt.claimReturn(presentation: presentation, android: true, routeCurrent: true)!;
    expect(fresh, isNot(same(dropped)));
    expect(attempt.consumeReturn(dropped, ShareReturnEffect.promoted), isFalse);
    attempt.releaseReturn(dropped);
    expect(attempt.returning, isTrue);
    expect(attempt.consumeReturn(fresh, ShareReturnEffect.promoted), isFalse); // not yet resolved
    expect(
      attempt.resolveReturn(fresh, presentationActive: () => true, routeCurrent: () => true, rootCanPop: () => false),
      ShareReturnEffect.promoted,
    );
    expect(attempt.consumeReturn(fresh, ShareReturnEffect.dismiss), isFalse); // wrong effect
    expect(attempt.consumeReturn(fresh, ShareReturnEffect.promoted), isTrue);
    expect(attempt.consumeReturn(fresh, ShareReturnEffect.promoted), isFalse);
    expect(attempt.claimReturn(presentation: presentation, android: true, routeCurrent: true), isNull);
  });

  test('resolved Android effect remains stale when the same draft attaches another sheet before apply', () async {
    final fixture = _Fixture();
    final attempt = fixture.coordinator.forDraft(fixture.draft);
    final original = attempt.attachPresentation();
    expect(await attempt.send(fixture.draft, [_device], android: true, presentationActive: () => true), ShareSendResult.sent);
    final stale = attempt.claimReturn(presentation: original, android: true, routeCurrent: true)!;
    final staleEffect = attempt.resolveReturn(stale, presentationActive: () => true, routeCurrent: () => true, rootCanPop: () => false);
    expect(staleEffect, ShareReturnEffect.promoted);
    final replacement = attempt.attachPresentation();
    final fresh = attempt.claimReturn(presentation: replacement, android: true, routeCurrent: true)!;
    expect(
      attempt.resolveReturn(fresh, presentationActive: () => true, routeCurrent: () => true, rootCanPop: () => false),
      ShareReturnEffect.promoted,
    );
    expect(attempt.consumeReturn(stale, ShareReturnEffect.promoted), isFalse);
    attempt.releaseReturn(stale);
    attempt.detachPresentation(original);
    expect(attempt.returning, isTrue);
    expect(attempt.consumeReturn(fresh, ShareReturnEffect.promoted), isTrue);
    expect(fixture.host.events, ['reserve', 'promote']);
  });

  test('same draft can reclaim iOS navigation after the route disappears while waiting for foreground', () async {
    final fixture = _Fixture();
    final attempt = fixture.coordinator.forDraft(fixture.draft);
    final original = attempt.attachPresentation();
    expect(await attempt.send(fixture.draft, [_device], android: false, presentationActive: () => true), ShareSendResult.sent);
    fixture.host.foregroundGate = Completer<bool>();
    bool currentRoute = true;
    final stale = attempt.claimReturn(presentation: original, android: false, routeCurrent: true)!;
    final pending = attempt.resolveReturn(stale, presentationActive: () => true, routeCurrent: () => currentRoute, rootCanPop: () => false);
    currentRoute = false;
    fixture.host.foregroundGate!.complete(true);
    expect(await pending, ShareReturnEffect.none);
    expect(attempt.returning, isFalse);
    final beforeDetach = attempt.claimReturn(presentation: original, android: false, routeCurrent: true)!;
    attempt.detachPresentation(original);
    final reattached = fixture.coordinator.forDraft(fixture.draft);
    expect(reattached, same(attempt));
    final replacement = reattached.attachPresentation();
    final fresh = reattached.claimReturn(presentation: replacement, android: false, routeCurrent: true)!;
    expect(fresh, isNot(same(beforeDetach)));
  });

  test('late iOS completion after detach cannot consume or release a new generation of the same draft', () async {
    final fixture = _Fixture();
    final attempt = fixture.coordinator.forDraft(fixture.draft);
    final original = attempt.attachPresentation();
    expect(await attempt.send(fixture.draft, [_device], android: false, presentationActive: () => true), ShareSendResult.sent);
    final oldForeground = fixture.host.foregroundGate = Completer<bool>();
    final stale = attempt.claimReturn(presentation: original, android: false, routeCurrent: true)!;
    final pending = attempt.resolveReturn(stale, presentationActive: () => true, routeCurrent: () => true, rootCanPop: () => false);
    expect(fixture.host.events, ['settle']);
    attempt.detachPresentation(original);
    final replacement = attempt.attachPresentation();
    final fresh = attempt.claimReturn(presentation: replacement, android: false, routeCurrent: true)!;
    fixture.host.foregroundGate = null;
    expect(
      await attempt.resolveReturn(fresh, presentationActive: () => true, routeCurrent: () => true, rootCanPop: () => false),
      ShareReturnEffect.dismiss,
    );
    oldForeground.complete(false);
    expect(await pending, ShareReturnEffect.none);
    expect(attempt.consumeReturn(stale, ShareReturnEffect.dismiss), isFalse);
    attempt.releaseReturn(stale);
    attempt.detachPresentation(original);
    expect(attempt.returning, isTrue);
    expect(attempt.claimReturn(presentation: replacement, android: false, routeCurrent: true), isNull);
    expect(attempt.consumeReturn(fresh, ShareReturnEffect.dismiss), isTrue);
    expect(fixture.host.events, ['settle', 'settle']);
  });
  test('inactive, covered and no longer owned presentations release only their exact Android claim', () async {
    final fixture = _Fixture();
    final attempt = fixture.coordinator.forDraft(fixture.draft);
    final presentation = attempt.attachPresentation();
    expect(await attempt.send(fixture.draft, [_device], android: true, presentationActive: () => true), ShareSendResult.sent);
    final inactive = attempt.claimReturn(presentation: presentation, android: true, routeCurrent: true)!;
    expect(
      attempt.resolveReturn(inactive, presentationActive: () => false, routeCurrent: () => true, rootCanPop: () => false),
      ShareReturnEffect.none,
    );
    expect(attempt.returning, isFalse);
    final covered = attempt.claimReturn(presentation: presentation, android: true, routeCurrent: true)!;
    expect(
      attempt.resolveReturn(covered, presentationActive: () => true, routeCurrent: () => false, rootCanPop: () => false),
      ShareReturnEffect.none,
    );
    expect(attempt.returning, isFalse);
    final obsolete = attempt.claimReturn(presentation: presentation, android: true, routeCurrent: true)!;
    expect(
      attempt.resolveReturn(obsolete, presentationActive: () => true, routeCurrent: () => true, rootCanPop: () => false),
      ShareReturnEffect.promoted,
    );
    fixture.current = [messageFileForTest()];
    expect(attempt.consumeReturn(obsolete, ShareReturnEffect.promoted), isFalse);
    expect(attempt.returning, isFalse);
    expect(attempt.claimReturn(presentation: presentation, android: true, routeCurrent: true), isNull);
    expect(fixture.current, isNotNull);
    expect(fixture.host.events, ['reserve', 'promote']);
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
