import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:localsend_app/feature/transfer/application/app_server_event_router.dart';
import 'package:localsend_app/feature/transfer/application/incoming_receive_workflow.dart';
import 'package:localsend_app/feature/transfer/application/server_session_owner.dart';
import 'package:localsend_app/feature/transfer/application/web_download_workflow.dart';
import 'package:localsend_app/model/state/send/web/web_download_session.dart';
import 'package:localsend_app/model/state/send/web/web_download_state.dart';
import 'package:localsend_app/model/state/server/receive_session_state.dart';
import 'package:localsend_app/model/state/server/receiving_file.dart';
import 'package:localsend_app/model/state/server/server_state.dart';
import 'package:localsend_app/model/state/server/web_share_state.dart';
import 'package:localsend_app/model/transport/discovery_transport.dart';
import 'package:localsend_app/util/native/platform_check.dart';
import 'package:localsend_isolates/model/device.dart';
import 'package:localsend_isolates/model/dto/file_dto.dart';
import 'package:localsend_isolates/model/file_type.dart';
import 'package:localsend_isolates/model/session_status.dart';
import 'package:localsend_isolates/server_events.dart';

const _file = FileDto(id: 'file', fileName: 'fixture.txt', size: 3, fileType: FileType.text, hash: null, preview: null, metadata: null);
ReceiveSessionState _waiting(String id) => ReceiveSessionState(
  sessionId: id,
  status: SessionStatus.waiting,
  sender: Device.empty,
  senderAlias: 'synthetic sender',
  files: {
    'file': const ReceivingFile(file: _file, token: null, desiredName: null, path: null, savedToGallery: false, errorMessage: null),
  },
  startTime: null,
  endTime: null,
  destinationDirectory: 'fixture-folder',
  cacheDirectory: 'fixture-cache',
  saveToGallery: false,
  createdDirectories: {},
);

class _Incoming extends Fake implements IncomingReceiveWorkflow {
  final events = <HttpServerEvent>[];
  @override
  Future<void> onPrepareUpload(HttpServerPrepareUploadEvent event) async => events.add(event);
  @override
  void onFileUpload(HttpServerFileUploadEvent event) => events.add(event);
  @override
  void onFileUploadProgress(HttpServerFileUploadProgressEvent event) => events.add(event);
  @override
  Future<void> onFileUploadResult(HttpServerFileUploadResultEvent event) async => events.add(event);
  @override
  void onSessionEnd(HttpServerSessionEndEvent event) => events.add(event);
  @override
  void onPrepareUploadAborted(HttpServerPrepareUploadAbortedEvent event) => events.add(event);
}

class _Web extends Fake implements WebDownloadWorkflow {
  final events = <HttpServerEvent>[];
  @override
  void onPrepareDownload(HttpServerWebPrepareDownloadEvent event) => events.add(event);
  @override
  void onPrepareDownloadAborted(HttpServerWebPrepareDownloadAbortedEvent event) => events.add(event);
  @override
  Future<void> onFileDownload(HttpServerWebFileDownloadEvent event) async => events.add(event);
}

class _Discovery extends Fake implements DiscoveryTransport {
  final devices = <Device>[];
  @override
  void observeInbound(Device device) => devices.add(device);
}

void main() {
  test('expiry updates only unreported files in the current attempt and preserves published receipts', () {
    ServerState? state = const ServerState(alias: 'receiver', port: 53317, https: true, session: null, web: null);
    final owner = ServerSessionStateOwner(readState: () => state, writeState: (next) => state = next);
    final waiting = _waiting('batch');
    final original = waiting.files.values.single;
    final files = {
      for (var i = 0; i < 1000; i++)
        '$i': original.copyWith(
          file: FileDto(id: '$i', fileName: '$i.txt', size: 3, fileType: FileType.text, hash: null, preview: null, metadata: null),
        ),
    };
    owner.beginReceive(waiting.copyWith(files: files));
    owner.recordFileResult(
      'batch',
      fileId: '0',
      path: 'content://documents/472',
      publishedName: '0 (2).txt',
      savedToGallery: false,
      errorMessage: null,
    );
    final current = owner.receiveSession!;
    owner.finishUnreportedFiles(current.copyWith(attemptId: 'retired'), {'1'}, 'old', 9);
    expect(owner.receiveSession, same(current));
    owner.finishUnreportedFiles(current, files.keys.toSet(), 'expired', 10);
    final ended = owner.receiveSession!;
    expect(ended.files['0'], same(current.files['0']));
    expect(ended.files['0']!.desiredName, '0 (2).txt');
    expect(ended.files['0']!.file.fileName, '0.txt');
    expect(ended.files.values.where((file) => file.errorMessage == 'expired'), hasLength(999));
    expect(ended.status, SessionStatus.finishedWithErrors);
  });

  test('semantic owner keeps receive and browser transitions separate and checks exact receive identity', () {
    ServerState? state = const ServerState(
      alias: 'receiver',
      port: 53317,
      https: true,
      session: null,
      web: WebShareDownload(
        state: WebDownloadState(sessions: {}, files: {}, autoAccept: false),
        pin: 'web-pin',
      ),
    );
    final owner = ServerSessionStateOwner(readState: () => state, writeState: (next) => state = next);
    final ReceiveSessionOwner receive = owner;
    final WebDownloadOwner web = owner;
    receive.beginReceive(_waiting('receive-a'));
    receive.selectDestination('receive-a', r'fixture\sub');
    receive.selectGallery('receive-a', true);
    expect(receive.receiveSession?.destinationDirectory, 'fixture/sub');
    expect(receive.receiveSession?.saveToGallery, isTrue);
    receive.acceptReceive('receive-a', {'file': 'chosen.txt'});
    expect(receive.receiveSession?.status, SessionStatus.sending);
    expect(receive.receiveSession?.files['file']?.desiredName, 'chosen.txt');
    final firstAttempt = receive.receiveSession!.attemptId;
    receive.markFileStarted(receive.receiveSession!, 100);
    receive.markFileStarted(receive.receiveSession!, 200);
    expect(receive.receiveSession?.startTime, 100);
    expect(receive.receiveSession?.attemptId, firstAttempt);
    receive.finishReceive('receive-a', status: SessionStatus.finishedWithErrors, endTime: 201);
    receive.markFileStarted(receive.receiveSession!, 202);
    expect(receive.receiveSession?.attemptId, isNot(firstAttempt));
    expect(receive.receiveSession?.endTime, isNull);
    final before = receive.receiveSession;
    web.addWebRequest(const WebDownloadSession(sessionId: 'web', pending: true, ip: '192.0.2.2', deviceInfo: 'browser'));
    web.acceptWebRequest('web');
    expect(web.webDownload?.sessions['web']?.pending, isFalse);
    final workflow = WebDownloadWorkflow(
      owner: web,
      transport: () => throw StateError('Aborted requests have no responder'),
      autoAccept: () => false,
    );
    workflow.onPrepareDownload(HttpServerWebPrepareDownloadEvent(ip: '192.0.2.2', sessionId: 'tab', userAgent: null));
    final closed = HttpServerWebPrepareDownloadAbortedEvent(sessionId: 'tab');
    workflow.onPrepareDownloadAborted(closed);
    workflow.acceptRequest('tab');
    expect(web.webDownload?.sessions.keys, ['web']);
    expect(receive.receiveSession, same(before));
    receive.recordFileResult(
      'receive-a',
      fileId: 'file',
      publishedName: 'chosen (2).txt',
      path: 'verified-copy',
      savedToGallery: true,
      errorMessage: null,
    );
    expect(receive.receiveSession?.files['file']?.desiredName, 'chosen (2).txt');
    expect(receive.receiveSession?.files['file']?.file.fileName, 'fixture.txt');
    receive.finishReceive('receive-a', status: SessionStatus.finished, endTime: 300);
    expect(receive.receiveSession?.files['file']?.path, 'verified-copy');
    expect((receive.receiveSession?.status, receive.receiveSession?.endTime), (SessionStatus.finished, 300));
    receive.beginReceive(_waiting('receive-b'));
    final replacement = receive.receiveSession;
    receive.finishReceive('receive-a', status: SessionStatus.canceledBySender, endTime: 400);
    receive.clearReceive('receive-a');
    expect(receive.receiveSession, same(replacement));
    workflow.onPrepareDownloadAborted(HttpServerWebPrepareDownloadAbortedEvent(sessionId: 'web'));
    expect(web.webDownload?.sessions, isEmpty);
    expect(receive.receiveSession, same(replacement));
    receive.clearReceive('receive-b');
    expect(receive.receiveSession, isNull);
    expect((state?.alias, state?.port, state?.https, state?.web?.pin), ('receiver', 53317, true, 'web-pin'));
  });

  test('application router forwards exact events independently and handles discovery/cancel/show/recovery ownership', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.windows;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
    final incoming = _Incoming();
    final web = _Web();
    final discovery = _Discovery();
    final logs = <String>[];
    final outgoingCancels = <(String, String)>[];
    final shown = <String>[];
    final launched = <List<String>>[];
    final failures = <String>[];
    final router = AppServerEventRouter(
      incoming: incoming,
      web: web,
      localFingerprint: () => 'self',
      discovery: () => discovery,
      logDiscovery: logs.add,
      onRemoteCancel: (id, ip) => outgoingCancels.add((id, ip)),
      isDesktop: checkPlatformIsDesktop,
      showWindow: () async {
        shown.add('window');
      },
      launchArguments: (args) async {
        launched.add(args);
      },
      restartListener: (error) async {
        failures.add(error);
      },
    );
    final device = Device.empty.copyWith(fingerprint: 'peer', ip: '192.0.2.2', alias: 'peer alias');
    final incomingEvents = <HttpServerEvent>[
      HttpServerPrepareUploadEvent(sessionId: 'receive', ip: '192.0.2.2', info: device, senderFingerprint: 'peer', files: {'file': _file}),
      HttpServerFileUploadEvent(sessionId: 'receive', fileId: 'file', file: _file, localBatchId: 'batch'),
      HttpServerFileUploadProgressEvent(sessionId: 'receive', fileId: 'file', progress: .5),
      HttpServerFileUploadResultEvent(sessionId: 'receive', fileId: 'file', path: 'fixture', savedToGallery: false, error: null),
      HttpServerSessionEndEvent(sessionId: 'receive', reason: ServerSessionEndReason.finished),
      HttpServerPrepareUploadAbortedEvent(sessionId: 'pending'),
    ];
    final webEvents = <HttpServerEvent>[
      HttpServerWebPrepareDownloadEvent(ip: '192.0.2.2', sessionId: 'browser', userAgent: 'fixture'),
      HttpServerWebPrepareDownloadAbortedEvent(sessionId: 'previous'),
      HttpServerWebFileDownloadEvent(sessionId: 'browser', fileId: 'file', file: _file),
    ];
    router.route(HttpServerStartedEvent());
    router.route(
      HttpServerRegisterEvent(
        ip: '127.0.0.1',
        info: device.copyWith(fingerprint: 'self'),
      ),
    );
    router.route(HttpServerRegisterEvent(ip: '192.0.2.2', info: device));
    for (final event in incomingEvents) {
      router.route(event);
    }
    for (final event in webEvents) {
      router.route(event);
    }
    router.route(HttpServerCancelReceivedEvent(ip: '192.0.2.2', sessionId: 'outgoing'));
    router.route(HttpServerShowEvent(args: ['--fixture']));
    router.route(HttpServerShowEvent(args: []));
    router.route(HttpServerListenerFailedEvent(error: 'fixture listener failure'));
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    router.route(HttpServerShowEvent(args: ['ignored']));
    await Future<void>.delayed(Duration.zero);

    expect(incoming.events, incomingEvents);
    expect(web.events, webEvents);
    expect(discovery.devices, [same(device)]);
    expect(logs, ['[DISCOVER/TCP] Received "/register" HTTP request: peer alias (192.0.2.2)']);
    expect(outgoingCancels, [('outgoing', '192.0.2.2')]);
    expect(shown, ['window', 'window']);
    expect(launched, [
      ['--fixture'],
    ]);
    expect(failures, ['fixture listener failure']);
  });
}
