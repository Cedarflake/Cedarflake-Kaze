import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:localsend_app/feature/diagnostics/settings_reset.dart';
import 'package:localsend_app/feature/diagnostics/troubleshoot_actions.dart';
import 'package:localsend_app/feature/transfer/session_commands.dart';
import 'package:localsend_app/model/send_mode.dart';
import 'package:localsend_app/model/state/send/send_session_state.dart';
import 'package:localsend_app/model/state/server/receive_session_state.dart';
import 'package:localsend_app/model/state/server/receiving_file.dart';
import 'package:localsend_app/model/state/server/server_state.dart';
import 'package:localsend_isolates/model/device.dart';
import 'package:localsend_isolates/model/dto/file_dto.dart';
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
  errorMessage: null,
);

class _Fixture {
  ServerState? server = ServerState(alias: 'fixture', port: 53317, https: true, session: _receive(SessionStatus.sending), web: null);
  final sends = {'outgoing': _send(SessionStatus.sending)};
  final calls = <String>[];
  late final commands = TransferSessionCommands(
    serverState: () => server,
    sendStates: () => sends,
    cancelIncoming: () => calls.add('cancel-incoming'),
    closeIncoming: () => calls.add('close-incoming'),
    cancelOutgoing: (id) => calls.add('cancel-$id'),
    closeOutgoing: (id) => calls.add('close-$id'),
    setBackground: (id, background) => calls.add('background-$id-$background'),
    changeSendMode: (mode) async {
      final name = mode.name;
      calls.add('mode-$name');
    },
    clearAllOutgoing: () => calls.add('clear-outgoing'),
  );
}

void main() {
  test('legacy ProgressPage priority and re-read are explicit R1 follow-up behavior, not silently changed', () {
    final fixture = _Fixture();
    final commands = fixture.commands;
    expect(commands.legacyProgressFiles('outgoing'), [_file]);
    expect(commands.legacyProgressExitPlan('outgoing', closeSession: false), (status: SessionStatus.sending, keepSession: true));
    expect(commands.legacyProgressExitPlan('outgoing', closeSession: true), (status: SessionStatus.sending, keepSession: false));
    // Known old behavior: a different receive session takes precedence even
    // when the progress route ID is the outgoing session. R1 must fix it.
    commands.applyLegacyProgressExit('outgoing');
    expect(fixture.calls, ['cancel-incoming']);
    fixture.server = null;
    commands.applyLegacyProgressExit('outgoing');
    expect(fixture.calls, ['cancel-incoming', 'cancel-outgoing']);
  });

  test('summary/auto-finish check exact session and status before mutation; route commands maintain order', () async {
    final fixture = _Fixture();
    final commands = fixture.commands;
    commands.stopFromSummary(sessionId: 'old', status: SessionStatus.sending, incoming: true);
    commands.stopFromSummary(sessionId: 'incoming', status: SessionStatus.finished, incoming: true);
    commands.autoFinish('old', incoming: true);
    expect(fixture.calls, isEmpty);
    commands.stopFromSummary(sessionId: 'incoming', status: SessionStatus.sending, incoming: true);
    commands.stopFromSummary(
      sessionId: 'outgoing',
      status: SessionStatus.sending,
      incoming: false,
      onCancelOutgoing: () => fixture.calls.add('on-cancel'),
    );
    expect(fixture.calls, ['cancel-incoming', 'on-cancel', 'cancel-outgoing']);
    final finished = _send(SessionStatus.finished);
    commands.completeOutgoing(finished);
    expect(fixture.calls, hasLength(3));
    fixture.sends['outgoing'] = finished;
    commands.completeOutgoing(finished);
    commands.autoFinish('outgoing', incoming: false);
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
      'clear-outgoing',
    ]);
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
      'netsh advfirewall firewall add rule name="LocalSend" dir=in action=allow protocol=TCP localport=53317',
      'netsh advfirewall firewall add rule name="LocalSend" dir=in action=allow protocol=UDP localport=53317',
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
