import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:localsend_app/feature/diagnostics/application/settings_reset.dart';
import 'package:localsend_app/feature/transfer/application/session_commands.dart';
import 'package:localsend_app/model/send_mode.dart';
import 'package:localsend_app/model/state/send/send_session_state.dart';
import 'package:localsend_app/model/state/server/receive_session_state.dart';
import 'package:localsend_app/model/state/server/receiving_file.dart';
import 'package:localsend_app/model/state/server/server_state.dart';
import 'package:localsend_app/provider/diagnostics_provider.dart';
import 'package:localsend_isolates/model/device.dart';
import 'package:localsend_isolates/model/dto/file_dto.dart';
import 'package:localsend_isolates/model/file_status.dart';
import 'package:localsend_isolates/model/file_type.dart';
import 'package:localsend_isolates/model/session_status.dart';

const _file = FileDto(id: 'file', fileName: 'fixture.bin', size: 1, fileType: FileType.other, hash: null, preview: null, metadata: null);
ReceiveSessionState _receive(SessionStatus status) => ReceiveSessionState(
  sessionId: 'incoming',
  status: status,
  sender: Device.empty,
  senderAlias: 'fixture',
  files: {
    'file': const ReceivingFile(file: _file, token: null, desiredName: 'fixture.bin', path: null, savedToGallery: false, errorMessage: null),
  },
  startTime: null,
  endTime: null,
  destinationDirectory: 'fixture',
  cacheDirectory: 'fixture-cache',
  saveToGallery: false,
  createdDirectories: {},
);

SendSessionState _send(SessionStatus status) => SendSessionState(
  sessionId: 'outgoing',
  remoteSessionId: 'remote',
  background: false,
  status: status,
  target: Device.empty,
  files: {},
  hashedFileCount: 0,
  startTime: null,
  endTime: null,
  sendingTasks: [],
);

class _Fixture {
  ServerState? server = ServerState(alias: 'fixture', port: 53317, https: true, session: _receive(SessionStatus.sending), web: null);
  final sends = {'outgoing': _send(SessionStatus.sending)};
  final calls = <String>[];
  Completer<void>? modeGate;
  late final commands = TransferSessionCommands(
    serverState: () => server,
    sendStates: () => sends,
    cancelIncoming: (id) => calls.add('cancel-$id'),
    closeIncoming: (id) => calls.add('close-$id'),
    cancelOutgoing: (id) => calls.add('cancel-$id'),
    closeOutgoing: (id) => calls.add('close-$id'),
    setBackground: (id, background) => calls.add('background-$id-$background'),
    changeSendMode: (mode) async {
      final name = mode.name;
      calls.add('mode-$name');
      if (modeGate != null) await modeGate!.future;
    },
    archiveModeResults: (sessions) {
      final ids = sessions.map((session) => session.sessionId).toList();
      calls.add('archive-$ids');
    },
  );
}

void main() {
  test('outgoing progress ignores simultaneous receiving files/status and cancels only its requested session', () {
    final fixture = _Fixture();
    final commands = fixture.commands;
    const session = (direction: ProgressDirection.outgoing, sessionId: 'outgoing');
    fixture.server = fixture.server!.copyWith(session: _receive(SessionStatus.finished));
    expect(commands.progressSession(session).files, isEmpty);
    expect(commands.progressExitPlan(session, closeSession: false), (session: session, displayed: fixture.sends['outgoing'], keepSession: true));
    final confirmed = commands.progressExitPlan(session, closeSession: true);
    expect(confirmed, (session: session, displayed: fixture.sends['outgoing'], keepSession: false));
    final first = fixture.sends['outgoing']!;
    fixture.sends['outgoing'] = first.copyWith(attemptId: 'retry');
    expect(commands.applyProgressExit(confirmed), isFalse);
    expect(commands.stopFromSummary(first), isFalse);
    final retry = commands.progressExitPlan(session, closeSession: true);
    fixture.sends['outgoing'] = fixture.sends['outgoing']!.copyWith(startTime: 10);
    expect(commands.applyProgressExit(retry), isTrue);
    expect(fixture.calls, ['cancel-outgoing']);
  });

  test('confirmation for a previous incoming session cannot cancel its replacement', () {
    final fixture = _Fixture();
    final commands = fixture.commands;
    const session = (direction: ProgressDirection.incoming, sessionId: 'incoming');
    final confirmed = commands.progressExitPlan(session, closeSession: true);
    expect(confirmed.displayed?.status, SessionStatus.sending);
    final first = fixture.server!.session!;
    fixture.server = fixture.server!.copyWith(session: first.copyWith(status: SessionStatus.finishedWithErrors));
    expect(commands.applyProgressExit(confirmed), isFalse);
    fixture.server = fixture.server!.copyWith(session: first.copyWith(attemptId: 'retry'));
    expect(commands.applyProgressExit(confirmed), isFalse);
    expect(commands.stopFromSummary(first), isFalse);
    fixture.server = fixture.server!.copyWith(session: _receive(SessionStatus.sending).copyWith(sessionId: 'replacement'));
    expect(commands.applyProgressExit(confirmed), isTrue);
    expect(fixture.calls, isEmpty);
    expect(commands.progressSession(session).state, isNull);
  });

  test('empty file state or another direction cannot auto-finish; a terminal confirmation cannot cancel a new retry', () {
    final fixture = _Fixture();
    final commands = fixture.commands;
    const incoming = (direction: ProgressDirection.incoming, sessionId: 'incoming');
    const outgoing = (direction: ProgressDirection.outgoing, sessionId: 'outgoing');
    expect(commands.canAutoFinishProgress(incoming, (_) => FileStatus.finished), isFalse);
    fixture.server = fixture.server!.copyWith(session: _receive(SessionStatus.finished));
    expect(commands.canAutoFinishProgress(incoming, (_) => FileStatus.queue), isFalse);
    expect(commands.canAutoFinishProgress(incoming, (_) => FileStatus.finished), isTrue);
    fixture.sends['outgoing'] = _send(SessionStatus.finished);
    expect(commands.canAutoFinishProgress(outgoing, (_) => FileStatus.finished), isFalse);
    final completed = commands.progressExitPlan(outgoing, closeSession: true);
    fixture.sends['outgoing'] = _send(SessionStatus.sending);
    expect(commands.applyProgressExit(completed), isFalse);
    expect(fixture.calls, isEmpty);
  });
  test('summary/auto-finish check exact session and status before mutation; route commands maintain order', () async {
    final fixture = _Fixture();
    final commands = fixture.commands;
    commands.stopFromSummary(_receive(SessionStatus.sending).copyWith(sessionId: 'old'));
    commands.stopFromSummary(_receive(SessionStatus.finished));
    expect(fixture.calls, isEmpty);
    commands.stopFromSummary(fixture.server!.session!);
    commands.stopFromSummary(fixture.sends['outgoing']!, onCancelOutgoing: () => fixture.calls.add('on-cancel'));
    expect(fixture.calls, ['cancel-incoming', 'on-cancel', 'cancel-outgoing']);
    final finished = _send(SessionStatus.finished);
    expect(commands.retireOutgoing(finished), isFalse);
    final oldResult = _send(SessionStatus.finishedWithErrors);
    fixture.sends['outgoing'] = _send(SessionStatus.finishedWithErrors);
    commands.stopFromSummary(oldResult);
    expect(commands.retireOutgoing(oldResult), isFalse);
    final oldReceive = _receive(SessionStatus.finished);
    fixture.server = fixture.server!.copyWith(session: _receive(SessionStatus.finished));
    commands.stopFromSummary(oldReceive);
    expect(fixture.calls, hasLength(3));
    fixture.sends['outgoing'] = finished;
    expect(commands.retireOutgoing(finished), isTrue);
    commands.stopFromSummary(finished);
    commands.setProgressRouteBackground('outgoing', true);
    await commands.selectSendMode(SendMode.multiple);
    await commands.selectSendMode(SendMode.single);
    expect(fixture.calls, [
      'cancel-incoming',
      'on-cancel',
      'cancel-outgoing',
      'close-outgoing',
      'close-outgoing',
      'background-outgoing-true',
      'mode-multiple',
      'mode-single',
      'archive-[outgoing]',
    ]);
  });

  test('mode persistence captures only previous terminal identities and direct retire cannot close a fresh retry', () async {
    final fixture = _Fixture();
    final previous = _send(SessionStatus.finished).copyWith(sessionId: 'previous');
    fixture.sends['previous'] = previous;
    fixture.modeGate = Completer<void>();
    final switching = fixture.commands.selectSendMode(SendMode.single);
    fixture.sends['new'] = _send(SessionStatus.finished).copyWith(sessionId: 'new');
    fixture.sends['previous'] = _send(SessionStatus.sending).copyWith(sessionId: 'previous');
    expect(fixture.commands.retireOutgoing(previous), isFalse);
    fixture.modeGate!.complete();
    await switching;
    expect(fixture.calls, ['mode-single', 'archive-[previous]']);
  });
  test('peer matching prefers authenticated identity and rejects reused IP or two absent addresses', () {
    final fixture = _Fixture();
    final target = Device.empty.copyWith(fingerprint: 'A', ip: '192.0.2.1');
    fixture.sends['outgoing'] = _send(SessionStatus.sending).copyWith(target: target);
    expect(fixture.commands.inspectableSendForPeer(target.copyWith(ip: '192.0.2.99'))?.sessionId, 'outgoing');
    expect(fixture.commands.inspectableSendForPeer(target.copyWith(fingerprint: 'B')), isNull);
    expect(matchesSendPeer(Device.empty.copyWith(fingerprint: '', ip: null), Device.empty.copyWith(fingerprint: '', ip: null)), isFalse);
  });
  test('settings reset requires a completed explicit confirmation before any injected write', () async {
    var clears = 0;
    final reset = SettingsReset(
      clearSettings: () async {
        clears++;
      },
    );
    expect(await reset.request(confirm: () async => false), isFalse);
    expect(clears, 0);
    final response = Completer<bool>();
    final result = reset.request(confirm: () => response.future);
    expect(clears, 0);
    response.complete(true);
    expect(await result, isTrue);
    expect(clears, 1);
  });

  test('firewall plans preview exact commands and run only when explicitly invoked; tests use fake executor', () async {
    final executions = <(List<String>, bool)>[];
    var mac = 0;
    final actions = TroubleshootActions(
      execute: (commands, {required adminPrivileges}) async {
        executions.add((commands, adminPrivileges));
      },
      openMacFirewall: () async {
        mac++;
      },
    );
    final allow = actions.allowPort(53317);
    expect(allow.keys, [TargetPlatform.windows]);
    final plan = allow[TargetPlatform.windows]!;
    expect(plan.commands, [
      'netsh advfirewall firewall add rule name="Cedarflake Kaze" dir=in action=allow protocol=TCP localport=53317',
      'netsh advfirewall firewall add rule name="Cedarflake Kaze" dir=in action=allow protocol=UDP localport=53317',
    ]);
    final open = actions.openFirewall();
    expect(open[TargetPlatform.windows]!.commands, ['wf']);
    expect(open[TargetPlatform.macOS]!.commands, isNull);
    expect(executions, isEmpty);
    expect(mac, 0);
    await plan.runFix();
    await open[TargetPlatform.windows]!.runFix();
    await open[TargetPlatform.macOS]!.runFix();
    expect(executions.map((e) => e.$2), [true, false]);
    expect(executions.first.$1, plan.commands);
    expect(executions.last.$1, ['wf']);
    expect(mac, 1);
  });
}
