import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:localsend_app/model/clipboard_host.dart';
import 'package:localsend_app/model/cross_file.dart';
import 'package:localsend_app/model/send_mode.dart';
import 'package:localsend_app/model/state/send/send_session_state.dart';
import 'package:localsend_app/model/state/send/sending_file.dart';
import 'package:localsend_app/model/state/settings_state.dart';
import 'package:localsend_app/model/transfer_issue.dart';
import 'package:localsend_app/model/transfer_notifications.dart';
import 'package:localsend_app/model/transport/peer_transport.dart';
import 'package:localsend_app/model/transport/upload_transport.dart';
import 'package:localsend_app/provider/clipboard_provider.dart';
import 'package:localsend_app/provider/device_info_provider.dart';
import 'package:localsend_app/provider/file_transfer_provider.dart';
import 'package:localsend_app/provider/http_provider.dart';
import 'package:localsend_app/provider/network/send_provider.dart';
import 'package:localsend_app/provider/persistence_provider.dart';
import 'package:localsend_app/provider/receive_history_provider.dart';
import 'package:localsend_app/provider/selection/desktop_recipient_provider.dart';
import 'package:localsend_app/provider/selection/selected_sending_files_provider.dart';
import 'package:localsend_app/provider/selection/selection_services_provider.dart';
import 'package:localsend_app/provider/settings_provider.dart';
import 'package:localsend_app/provider/transfer_presentation_provider.dart';
import 'package:localsend_app/provider/transfer_services_provider.dart';
import 'package:localsend_app/provider/transfer_session_commands_provider.dart';
import 'package:localsend_app/provider/transport_provider.dart';
import 'package:localsend_app/provider/tv_provider.dart';
import 'package:localsend_app/service/transport/native_peer_transport.dart';
import 'package:localsend_isolates/isolate.dart';
import 'package:localsend_isolates/model/device.dart';
import 'package:localsend_isolates/model/dto/file_dto.dart';
import 'package:localsend_isolates/model/file_status.dart';
import 'package:localsend_isolates/model/file_type.dart';
import 'package:localsend_isolates/model/session_status.dart';
import 'package:localsend_isolates/rust/api/cancel.dart';
import 'package:localsend_isolates/rust/api/http.dart';
import 'package:localsend_isolates/rust/api/model.dart' show PrepareUploadRequestDto, PrepareUploadResponseDto, ProtocolType;
import 'package:localsend_isolates/rust/frb_generated.dart';
import 'package:mockito/mockito.dart';
import 'package:refena_flutter/refena_flutter.dart';

import '../../mocks.mocks.dart';

class _SyncState extends Fake implements SyncState {}

class _Settings extends Fake implements SettingsState {
  _Settings({this.createChecksums = false});

  @override
  final bool createChecksums;

  @override
  SendMode get sendMode => SendMode.single;
}

class _TestSettingsService extends SettingsService {
  _TestSettingsService(super.persistence, {this.checksums = false});
  final bool checksums;

  @override
  SettingsState init() => _Settings(createChecksums: checksums);
}

class _ModeSettingsService extends _TestSettingsService {
  _ModeSettingsService(super.persistence);
  SendMode? selectedMode;
  @override
  Future<void> setSendMode(SendMode mode) async {
    selectedMode = mode;
  }
}

class _SeededSender extends SendNotifier {
  _SeededSender(this.initial);
  final Map<String, SendSessionState> initial;
  @override
  Map<String, SendSessionState> init() => initial;
  void replaceForTest(SendSessionState session) => state = {...state, session.sessionId: session};
}

class _ModeNotices extends Fake implements TransferNotifications {
  final started = <String>[];
  final stopped = <String>[];
  @override
  bool get shouldUpdate => false;
  @override
  void start({required String sessionId, required bool receiving}) => started.add(sessionId);
  @override
  void stop(String sessionId) => stopped.add(sessionId);
}

class _ClipboardReader extends Fake implements ClipboardHost {
  final checks = <CrossFile>[];
  Future<bool> Function(CrossFile)? onCheck;

  @override
  Future<bool> stillReadable(CrossFile file) async {
    checks.add(file);
    final check = onCheck;
    if (check == null) return true;
    return check(file);
  }
}

class _ClipboardFeedback extends Fake implements TransferPresentation {
  int missing = 0;
  int revoked = 0;
  bool? syncReenabled;
  @override
  void showMissingClipboardFile() => missing++;
  @override
  void showClipboardRevoked({required bool reenabled}) {
    revoked++;
    syncReenabled = reenabled;
  }
}

class _RetryWorker extends Fake implements UploadTransport {
  final queued = <UploadFile>[];
  Completer<void>? recovery;
  Stream<HttpUploadEvent>? held;
  final canceled = <int>[];

  @override
  void cancel(int taskId) => canceled.add(taskId);

  @override
  Future<void>? recoverIfNeeded(bool Function() hasNoActiveJobs) => recovery?.future;

  @override
  UploadRun queue({required String? remoteSessionId, required List<UploadFile> files, required Device device}) {
    final file = files.single;
    queued.add(file);
    if (held case final pending?) return UploadRun(taskId: queued.length, events: pending);
    return UploadRun(
      taskId: queued.length,
      events: Stream<HttpUploadEvent>.value(
        queued.length == 1
            ? HttpUploadFileFailedEvent(fileId: file.fileId, error: 'Synthetic source failure', canRetry: true)
            : HttpUploadFileFinishedEvent(fileId: file.fileId),
      ),
    );
  }
}

class _CancellationToken extends Fake implements RsCancellationToken {
  @override
  void cancel() {}
}

class _ChecksumPeer extends NativePeerTransport {
  _ChecksumPeer(_HttpClient client) : super(_HttpClientCollection(client));

  final reading = Completer<void>();
  final firstDigest = Completer<String>();
  var reads = 0;

  @override
  Future<String> hashFile({
    required String? path,
    required List<int>? bytes,
    required TransferCancellation cancellation,
    void Function(int bytes)? onProgress,
  }) {
    onProgress?.call(bytes!.length);
    if (++reads == 1) {
      reading.complete();
      return firstDigest.future;
    }
    return Future.value('second-digest');
  }
}

class _RustLibApi extends Fake implements RustLibApi {
  @override
  RsCancellationToken crateApiCancelCreateCancellationToken() => _CancellationToken();
}

/// A client whose prepare-upload request is answered by the test.
class _HttpClient extends Fake implements RsHttpClient {
  final prepareUploadResponse = Completer<PrepareUploadResult>();
  final prepareUploadCalled = Completer<void>();
  final canceledSessions = <String>[];
  PrepareUploadRequestDto? payload;

  @override
  Future<PrepareUploadResult> prepareUpload({
    required ProtocolType protocol,
    required String ip,
    required int port,
    required PrepareUploadRequestDto payload,
    String? publicKey,
    String? pin,
    required RsCancellationToken cancelToken,
  }) {
    this.payload = payload;
    prepareUploadCalled.complete();
    return prepareUploadResponse.future;
  }

  @override
  Future<void> cancel({required ProtocolType protocol, required String ip, required int port, required String sessionId}) async {
    canceledSessions.add(sessionId);
  }
}

/// A deterministic peer with a single accepted slot. It accepts the first
/// offer before any worker bytes, returns 409 until the *exact* cancellation
/// is acknowledged, and can delay either the prepare response or cancel ACK.
class _RetirementHttpClient extends Fake implements RsHttpClient {
  _RetirementHttpClient({this.lateFirst = false});
  final bool lateFirst;
  final firstPrepare = Completer<void>();
  final firstResponse = Completer<void>();
  final cancelGate = Completer<void>();
  int prepares = 0;
  bool failCancel = false;
  String? remoteBusy;
  String? nextRemoteId;
  void Function()? beforeReply;
  PrepareUploadRequestDto? lastOffer;
  final canceled = <String>[];

  @override
  Future<PrepareUploadResult> prepareUpload({
    required ProtocolType protocol,
    required String ip,
    required int port,
    required PrepareUploadRequestDto payload,
    String? publicKey,
    String? pin,
    required RsCancellationToken cancelToken,
  }) async {
    final number = ++prepares;
    if (remoteBusy != null) throw const RsHttpClientError.statusCode(status: 409, message: 'Synthetic remote slot busy');
    lastOffer = payload;
    final id = remoteBusy = nextRemoteId ?? 'remote-$number';
    if (number == 1) {
      firstPrepare.complete();
      if (lateFirst) await firstResponse.future;
    }
    beforeReply?.call();
    return PrepareUploadResult(
      statusCode: 200,
      response: PrepareUploadResponseDto(sessionId: id, files: {for (final key in payload.files.keys) key: 'token-$key'}),
    );
  }

  @override
  Future<void> cancel({required ProtocolType protocol, required String ip, required int port, required String sessionId}) async {
    canceled.add(sessionId);
    if (remoteBusy != sessionId) return;
    await cancelGate.future;
    if (failCancel) throw StateError('synthetic cancel not acknowledged');
    if (remoteBusy == sessionId) remoteBusy = null;
  }
}

class _InvalidPreparePeer extends Fake implements PinnedPeerTransport {
  _InvalidPreparePeer(this.delegate, this.client, this.acknowledged);
  final PinnedPeerTransport delegate;
  final _RetirementHttpClient client;
  final bool acknowledged;

  @override
  Future<PrepareResult> prepareUpload({required PrepareOffer offer, required String? pin, required TransferCancellation cancellation}) async {
    final invalid = client.prepares == 0;
    final result = await delegate.prepareUpload(offer: offer, pin: pin, cancellation: cancellation);
    if (!invalid) return result;
    final remoteId = result.response!.sessionId;
    if (acknowledged) client.remoteBusy = null;
    throw PeerInvalidPrepareFailure(
      'Invalid prepare-upload response',
      'synthetic exact invalid response',
      statusCode: 200,
      remoteSessionId: remoteId,
      cancellationAcknowledged: acknowledged,
    );
  }

  @override
  Future<void> cancel(String remoteSessionId) => delegate.cancel(remoteSessionId);
}

class _InvalidPrepareTransport extends Fake implements PeerTransport {
  _InvalidPrepareTransport(this.delegate, this.client, this.acknowledged);
  final PeerTransport delegate;
  final _RetirementHttpClient client;
  final bool acknowledged;

  @override
  PinnedPeerTransport pinnedTo(Device target) => _InvalidPreparePeer(delegate.pinnedTo(target), client, acknowledged);

  @override
  TransferCancellation createCancellation() => delegate.createCancellation();
}

const _retireSource = CrossFile(
  name: 'fixture.bin',
  fileType: FileType.other,
  size: 1,
  thumbnail: null,
  asset: null,
  path: null,
  bytes: [1],
  lastModified: null,
  lastAccessed: null,
);

({RefenaContainer ref, _RetirementHttpClient client}) _retirementFixture({
  bool lateFirst = false,
  bool firstWorkerIncomplete = false,
  String? uploadFailure,
  bool invalidFirst = false,
  bool invalidAcknowledged = false,
}) {
  final client = _RetirementHttpClient(lateFirst: lateFirst);
  final persistence = MockPersistenceService();
  when(persistence.isSaveToHistory()).thenReturn(true);
  final notices = _ModeNotices();
  var queued = 0;
  final ref = RefenaContainer(
    overrides: [
      persistenceProvider.overrideWithValue(persistence),
      settingsProvider.overrideWithNotifier((_) => _TestSettingsService(persistence)),
      transferNotificationsProvider.overrideWithValue(notices),
      tvProvider.overrideWithValue(false),
      httpProvider.overrideWithBuilder((_) {
        final native = NativePeerTransport(_HttpClientCollection(client));
        return invalidFirst ? _InvalidPrepareTransport(native, client, invalidAcknowledged) : native;
      }),
      deviceFullInfoProvider.overrideWithBuilder((_) => _createDevice(fingerprint: 'self')),
      parentIsolateProvider.overrideWithReducer(
        notifier: (_) => IsolateController(initialState: ParentIsolateState.initial(_SyncState())),
        reducer: {
          IsolateDiscoveryReportOutboundAction: null,
          IsolateHttpUploadCancelAction: null,
          IsolateHttpUploadFilesAction: (state) {
            final task = ++queued;
            final fileId = client.lastOffer!.files.keys.single;
            final events = task == 1 && !lateFirst && !invalidFirst
                ? <HttpUploadEvent>[
                    if (!firstWorkerIncomplete)
                      HttpUploadFileFailedEvent(
                        fileId: fileId,
                        error: uploadFailure ?? 'Synthetic source cannot open before HTTP claim',
                        canRetry: uploadFailure == null,
                      ),
                  ]
                : <HttpUploadEvent>[HttpUploadFileStartedEvent(fileId: fileId), HttpUploadFileFinishedEvent(fileId: fileId)];
            return (state, IsolateHttpUploadActionResult(taskId: task, events: Stream<HttpUploadEvent>.fromIterable(events)));
          },
        },
      ),
    ],
  );
  addTearDown(ref.disposeContainer);
  return (ref: ref, client: client);
}

class _HttpClientCollection extends Fake implements HttpClientCollection {
  final RsHttpClient client;

  _HttpClientCollection(this.client);

  @override
  RsHttpClient pinnedTo(String fingerprint) => client;
}

void main() {
  setUpAll(() {
    RustLib.initMock(api: _RustLibApi());
  });

  test('outgoing commands follow the current session owner after disposal', () {
    final ref = RefenaContainer();
    addTearDown(ref.disposeContainer);
    final original = ref.read(outgoingSessionsProvider);
    expect(original, same(ref.notifier(sendProvider)));
    ref.dispose(sendProvider);
    final replacement = ref.notifier(sendProvider);
    expect(replacement, isNot(same(original)));
    expect(ref.read(outgoingSessionsProvider), same(replacement));
  });

  testWidgets('cancel during checksum preparation releases the pending Android read before hashing starts', (tester) async {
    const channel = MethodChannel('org.localsend.localsend_app/localsend');
    final messenger = tester.binding.defaultBinaryMessenger;
    final opened = Completer<String>();
    final blocked = Completer<int>();
    final canceled = <String>[];
    messenger.setMockMethodCallHandler(channel, (call) async {
      final id = call.arguments['requestId'] as String;
      if (call.method == 'getFileDescriptor') {
        opened.complete(id);
        return blocked.future;
      }
      expect(call.method, 'cancelFileDescriptor');
      canceled.add(id);
      blocked.completeError(PlatformException(code: 'CANCELLED'));
      return null;
    });
    addTearDown(() => messenger.setMockMethodCallHandler(channel, null));
    final transport = NativePeerTransport(_HttpClientCollection(_HttpClient()));
    final cancellation = transport.createCancellation();
    final hash = transport.hashFile(path: 'content://sample/slow', bytes: null, cancellation: cancellation);
    final result = expectLater(hash, throwsA(isA<PeerTransportFailure>()));
    await tester.pump();
    expect(opened.isCompleted, isTrue);
    cancellation.cancel();
    await tester.pump();
    expect(canceled, [await opened.future]);
    await result;
  });

  for (final cancel in [false, true]) {
    test('a blocked checksum keeps file identity and respects cancellation (cancel=$cancel)', () async {
      final client = _HttpClient();
      final transport = _ChecksumPeer(client);
      final persistence = MockPersistenceService();
      when(persistence.isSaveToHistory()).thenReturn(false);
      final ref = RefenaContainer(
        overrides: [
          persistenceProvider.overrideWithValue(persistence),
          settingsProvider.overrideWithNotifier((_) => _TestSettingsService(persistence, checksums: true)),
          transferNotificationsProvider.overrideWithValue(_ModeNotices()),
          httpProvider.overrideWithBuilder((_) => transport),
          deviceFullInfoProvider.overrideWithBuilder((_) => _createDevice(fingerprint: 'self')),
        ],
      );
      addTearDown(ref.disposeContainer);
      final sender = ref.notifier(sendProvider);
      final sending = sender.startSession(
        target: _createDevice(fingerprint: 'peer'),
        files: [
          _retireSource,
          _retireSource.copyWith(name: 'second.bin', bytes: [], size: 0),
        ],
        background: true,
      );
      await transport.reading.future.timeout(const Duration(seconds: 1));
      final waiting = ref.read(sendProvider).values.single;
      expect(waiting.hashedFileCount, 0);
      expect(transport.reads, 1);
      if (cancel) {
        sender.cancelSession(waiting.sessionId);
        await sending.timeout(const Duration(seconds: 1));
        transport.firstDigest.complete('late');
        await Future<void>.delayed(Duration.zero);
        expect(client.payload, isNull);
        expect(transport.reads, 1);
        expect(ref.read(sendProvider), isEmpty);
        expect(ref.read(fileTransferProvider).getData(), isEmpty);
      } else {
        transport.firstDigest.completeError(StateError('Optional hash unavailable'));
        await client.prepareUploadCalled.future.timeout(const Duration(seconds: 1));
        expect(client.payload!.files.keys, waiting.files.keys);
        expect(client.payload!.files.values.map((file) => file.sha256), [null, 'second-digest']);
        expect(ref.read(sendProvider).values.single.hashedFileCount, 2);
        client.prepareUploadResponse.complete(const PrepareUploadResult(statusCode: 204, response: null));
        await sending;
        expect(ref.read(sendProvider).values.single.status, SessionStatus.declined);
      }
    });
  }

  test('Should cancel the remote session when the prepare-upload response arrives after a local cancel', () async {
    final client = _HttpClient();
    final ref = RefenaContainer(
      overrides: [
        persistenceProvider.overrideWithValue(MockPersistenceService()),
        settingsProvider.overrideWithNotifier((ref) => _TestSettingsService(MockPersistenceService())),
        httpProvider.overrideWithBuilder((_) => NativePeerTransport(_HttpClientCollection(client))),
        deviceFullInfoProvider.overrideWithBuilder((_) => _createDevice(fingerprint: 'self')),
        parentIsolateProvider.overrideWithReducer(
          notifier: (_) => IsolateController(initialState: ParentIsolateState.initial(_SyncState())),
          reducer: {
            IsolateDiscoveryReportOutboundAction: null,
          },
        ),
      ],
    );

    final session = ref
        .notifier(sendProvider)
        .startSession(
          target: _createDevice(fingerprint: 'target'),
          files: [
            const CrossFile(
              name: 'a.txt',
              fileType: FileType.text,
              size: 1,
              thumbnail: null,
              asset: null,
              path: null,
              bytes: [97],
              lastModified: null,
              lastAccessed: null,
            ),
          ],
          background: true,
        );

    await client.prepareUploadCalled.future;
    final sessionId = ref.read(sendProvider).keys.single;

    ref.notifier(sendProvider).cancelSession(sessionId);
    // The receiver had already answered.
    client.prepareUploadResponse.complete(
      const PrepareUploadResult(
        statusCode: 200,
        response: PrepareUploadResponseDto(sessionId: 'remote-session', files: {'file-id': 'token'}),
      ),
    );
    await session;

    expect(ref.read(sendProvider), isEmpty);
    expect(ref.read(fileTransferProvider).getData(), isEmpty);
    expect(client.canceledSessions, ['remote-session']);
  });

  test('receiver cancellation before the prepare response cannot start an upload', () async {
    final client = _HttpClient();
    final ref = RefenaContainer(
      overrides: [
        settingsProvider.overrideWithNotifier((ref) => _TestSettingsService(MockPersistenceService())),
        httpProvider.overrideWithBuilder((_) => NativePeerTransport(_HttpClientCollection(client))),
        deviceFullInfoProvider.overrideWithBuilder((_) => _createDevice(fingerprint: 'self')),
        parentIsolateProvider.overrideWithReducer(
          notifier: (_) => IsolateController(initialState: ParentIsolateState.initial(_SyncState())),
          reducer: {IsolateDiscoveryReportOutboundAction: null},
        ),
      ],
    );
    addTearDown(ref.disposeContainer);
    final sender = ref.notifier(sendProvider);
    final request = sender.startSession(
      target: _createDevice(fingerprint: 'target'),
      files: [
        const CrossFile(
          name: 'test.txt',
          fileType: FileType.text,
          size: 1,
          thumbnail: null,
          asset: null,
          path: null,
          bytes: [97],
          lastModified: null,
          lastAccessed: null,
        ),
      ],
      background: true,
    );
    await client.prepareUploadCalled.future;
    final sessionId = ref.read(sendProvider).keys.single;
    sender.onRemoteCancel(remoteSessionId: 'remote', ip: '192.168.1.99');
    expect(ref.read(sendProvider)[sessionId]?.status, SessionStatus.waiting);
    sender.onRemoteCancel(remoteSessionId: 'remote', ip: '192.168.1.2');
    client.prepareUploadResponse.complete(
      PrepareUploadResult(
        statusCode: 200,
        response: PrepareUploadResponseDto(sessionId: 'remote', files: {client.payload!.files.keys.single: 'token'}),
      ),
    );
    await request;
    expect(ref.read(sendProvider)[sessionId]?.status, SessionStatus.canceledByReceiver);
    expect(client.canceledSessions, isEmpty);
  });

  test('changing send mode preserves the running worker, keeps incoming progress, and archives only previous terminal results', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.windows;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
    final client = _HttpClient();
    final persistence = MockPersistenceService();
    when(persistence.isSaveToHistory()).thenReturn(true);
    final settings = _ModeSettingsService(persistence);
    final notices = _ModeNotices();
    final events = StreamController<HttpUploadEvent>();
    final started = Completer<void>();
    const terminalFile = FileDto(
      id: 'terminal-file',
      fileName: 'done.bin',
      size: 1,
      fileType: FileType.other,
      hash: null,
      preview: null,
      metadata: null,
    );
    final terminal = SendSessionState(
      sessionId: 'terminal-B',
      remoteSessionId: 'remote-B',
      background: true,
      status: SessionStatus.finished,
      target: _createDevice(fingerprint: 'old-peer'),
      files: {
        terminalFile.id: const SendingFile(
          file: terminalFile,
          token: 'terminal-token',
          thumbnail: null,
          asset: null,
          path: null,
          bytes: null,
          errorMessage: null,
        ),
      },
      hashedFileCount: 1,
      startTime: 10,
      endTime: 20,
      sendingTasks: [],
    );
    final sender = _SeededSender({'terminal-B': terminal});
    final ref = RefenaContainer(
      overrides: [
        persistenceProvider.overrideWithValue(persistence),
        settingsProvider.overrideWithNotifier((_) => settings),
        sendProvider.overrideWithNotifier((_) => sender),
        transferNotificationsProvider.overrideWithValue(notices),
        tvProvider.overrideWithValue(false),
        httpProvider.overrideWithBuilder((_) => NativePeerTransport(_HttpClientCollection(client))),
        deviceFullInfoProvider.overrideWithBuilder((_) => _createDevice(fingerprint: 'self')),
        parentIsolateProvider.overrideWithReducer(
          notifier: (_) => IsolateController(initialState: ParentIsolateState.initial(_SyncState())),
          reducer: {
            IsolateDiscoveryReportOutboundAction: null,
            IsolateHttpUploadCancelAction: null,
            IsolateHttpUploadFilesAction: (state) {
              started.complete();
              return (state, IsolateHttpUploadActionResult(taskId: 51, events: events.stream));
            },
          },
        ),
      ],
    );
    addTearDown(ref.disposeContainer);
    final progress = ref.notifier(fileTransferProvider);
    progress.setStatus(sessionId: 'terminal-B', fileId: terminalFile.id, status: FileStatus.finished);
    progress.setStatus(sessionId: 'incoming', fileId: 'photo', status: FileStatus.sending);
    const source = CrossFile(
      name: 'active.bin',
      fileType: FileType.other,
      size: 2,
      thumbnail: null,
      asset: null,
      path: 'content://fixture/active',
      bytes: null,
      lastModified: null,
      lastAccessed: null,
    );
    final request = ref
        .notifier(sendProvider)
        .startSession(
          target: _createDevice(fingerprint: 'peer'),
          files: [source],
          background: true,
        );
    await client.prepareUploadCalled.future;
    final active = ref.read(sendProvider).keys.singleWhere((key) => key != 'terminal-B');
    final fileId = client.payload!.files.keys.single;
    client.prepareUploadResponse.complete(
      PrepareUploadResult(
        statusCode: 200,
        response: PrepareUploadResponseDto(sessionId: 'remote-A', files: {fileId: 'token-A'}),
      ),
    );
    await started.future;
    events.add(HttpUploadFileStartedEvent(fileId: fileId));
    await Future<void>.delayed(Duration.zero);
    try {
      expect(ref.read(sendProvider)[active]?.sendingTasks?.single.taskId, 51);
      expect(progress.getStatus(sessionId: active, fileId: fileId), FileStatus.sending);
      await ref.read(transferSessionCommandsProvider).selectSendMode(SendMode.single);
      await Future<void>.delayed(Duration.zero);
      expect(settings.selectedMode, SendMode.single);
      expect(ref.read(sendProvider).keys, [active]);
      expect(ref.read(sendProvider)[active]?.sendingTasks?.single.taskId, 51);
      expect(progress.getStatus(sessionId: active, fileId: fileId), FileStatus.sending);
      expect(progress.getStatus(sessionId: 'incoming', fileId: 'photo'), FileStatus.sending);
      expect(ref.read(sourceReferencesProvider).retainedPaths, contains(source.path));
      expect(notices.stopped, ['terminal-B']);
      expect(client.canceledSessions, isEmpty);
      expect(ref.read(receiveHistoryProvider).single.batchId, 'terminal-B');
    } finally {
      events.add(HttpUploadFileFinishedEvent(fileId: fileId));
      await events.close();
      await request;
    }
  });
  test('a new terminal generation with the same local ID is not archived by an old mode snapshot', () {
    final old = SendSessionState(
      sessionId: 'B',
      remoteSessionId: 'remote',
      background: true,
      status: SessionStatus.finishedWithErrors,
      target: _createDevice(fingerprint: 'old-peer'),
      files: {},
      hashedFileCount: 0,
      startTime: 10,
      endTime: 20,
      sendingTasks: [],
    );
    final sender = _SeededSender({'B': old});
    final notices = _ModeNotices();
    final ref = RefenaContainer(
      overrides: [
        sendProvider.overrideWithNotifier((_) => sender),
        transferNotificationsProvider.overrideWithValue(notices),
      ],
    );
    addTearDown(ref.disposeContainer);
    final snapshot = ref.read(sendProvider).values.toList();
    sender.replaceForTest(old.copyWith(status: SessionStatus.sending));
    final newTerminal = old.copyWith(status: SessionStatus.finished, endTime: 30);
    sender.replaceForTest(newTerminal);
    sender.archiveModeResults(snapshot);
    expect(ref.read(sendProvider)['B'], same(newTerminal));
    expect(notices.stopped, isEmpty);
  });
  for (final (background, transientHistoryFailure, historyIntent) in [
    (true, false, 'keep'),
    (false, false, 'keep'),
    (true, true, 'keep'),
    (false, false, 'clear'),
    (false, false, 'delete-last'),
    (false, false, 'disabled'),
  ]) {
    test(
      'terminal worker success is in history before Done (background=$background, transient=$transientHistoryFailure, history=$historyIntent)',
      () async {
        debugDefaultTargetPlatformOverride = TargetPlatform.windows;
        addTearDown(() => debugDefaultTargetPlatformOverride = null);
        final client = _HttpClient();
        final persistence = MockPersistenceService();
        when(persistence.isSaveToHistory()).thenReturn(historyIntent != 'disabled');
        var writes = 0;
        when(persistence.setReceiveHistory(any)).thenAnswer((_) async {
          writes++;
          if (transientHistoryFailure && writes == 1) throw StateError('synthetic transient history error');
        });
        final notices = _ModeNotices();
        final events = StreamController<HttpUploadEvent>();
        final started = Completer<void>();
        final ref = RefenaContainer(
          overrides: [
            persistenceProvider.overrideWithValue(persistence),
            settingsProvider.overrideWithNotifier((_) => _TestSettingsService(persistence)),
            transferNotificationsProvider.overrideWithValue(notices),
            tvProvider.overrideWithValue(false),
            httpProvider.overrideWithBuilder((_) => NativePeerTransport(_HttpClientCollection(client))),
            deviceFullInfoProvider.overrideWithBuilder((_) => _createDevice(fingerprint: 'self')),
            parentIsolateProvider.overrideWithReducer(
              notifier: (_) => IsolateController(initialState: ParentIsolateState.initial(_SyncState())),
              reducer: {
                IsolateDiscoveryReportOutboundAction: null,
                IsolateHttpUploadCancelAction: null,
                IsolateHttpUploadFilesAction: (state) {
                  started.complete();
                  return (state, IsolateHttpUploadActionResult(taskId: 55, events: events.stream));
                },
              },
            ),
          ],
        );
        addTearDown(ref.disposeContainer);
        ref.redux(selectedSendingFilesProvider).dispatch(AddMessageAction(message: 'a'));
        final draft = ref.read(selectedSendingFilesProvider);
        final session = ref
            .notifier(sendProvider)
            .startSession(
              target: _createDevice(fingerprint: 'peer'),
              files: draft,
              background: background,
            );
        await client.prepareUploadCalled.future;
        final id = ref.read(sendProvider).keys.single;
        final fileId = client.payload!.files.keys.single;
        client.prepareUploadResponse.complete(
          PrepareUploadResult(
            statusCode: 200,
            response: PrepareUploadResponseDto(sessionId: 'remote', files: {fileId: 'token'}),
          ),
        );
        await started.future;
        ref.redux(selectedSendingFilesProvider).dispatch(AddMessageAction(message: 'newer draft', replace: true));
        events.add(HttpUploadFileStartedEvent(fileId: fileId));
        events.add(HttpUploadFileFinishedEvent(fileId: fileId));
        await events.close();
        await session;
        await Future<void>.delayed(const Duration(milliseconds: 220));
        final history = ref.read(receiveHistoryProvider);
        final ledger = ref.read(outgoingHistoryProvider).ledger;
        expect(ledger.length, background ? 0 : 1);
        if (historyIntent == 'disabled') {
          expect(history, isEmpty);
          expect(writes, 0);
          when(persistence.isSaveToHistory()).thenReturn(true);
          ref.notifier(sendProvider).closeSession(id);
          await Future<void>.delayed(Duration.zero);
          expect(ref.read(receiveHistoryProvider), isEmpty);
          expect(writes, 0);
          expect(utf8.decode(ref.read(selectedSendingFilesProvider).single.bytes!), 'newer draft');
          expect(ledger.length, 0);
          return;
        }
        expect(history, hasLength(1));
        expect(history.single.batchId, id);
        expect(history.single.id, fileId);
        expect(history.single.outgoingStatus, 'finished');
        expect(history.single.outgoingFileStatus, 'finished');
        expect(writes, transientHistoryFailure ? 2 : 1);
        if (background) {
          expect(ref.read(sendProvider), isEmpty);
        } else {
          expect(ref.read(sendProvider)[id]?.status, SessionStatus.finished);
          expect(history.single.timestamp.millisecondsSinceEpoch, ref.read(sendProvider)[id]?.endTime);
          if (historyIntent == 'clear') {
            await ref.redux(receiveHistoryProvider).dispatchAsync(RemoveAllHistoryEntriesAction());
          } else if (historyIntent == 'delete-last') {
            await ref.redux(receiveHistoryProvider).dispatchAsync(RemoveHistoryEntryAction(fileId, batchId: id));
          }
          final beforeDone = ref.read(receiveHistoryProvider);
          final writesBeforeDone = writes;
          ref.notifier(sendProvider).closeSession(id);
          await Future<void>.delayed(Duration.zero);
          expect(ref.read(receiveHistoryProvider), beforeDone);
          expect(writes, writesBeforeDone);
          expect(ledger.length, 0);
          if (historyIntent != 'keep') expect(beforeDone, isEmpty);
        }
        expect(utf8.decode(ref.read(selectedSendingFilesProvider).single.bytes!), 'newer draft');
      },
    );
  }
  for (final (code, expectedSession, expectedFile) in [
    (403, SessionStatus.declined, FileStatus.skipped),
    (409, SessionStatus.recipientBusy, FileStatus.skipped),
    (429, SessionStatus.tooManyAttempts, FileStatus.skipped),
    (500, SessionStatus.finishedWithErrors, FileStatus.failed),
    (null, SessionStatus.finishedWithErrors, FileStatus.failed),
  ]) {
    test('prepare failure ${code ?? 'connection refused'} reaches the same session and history result before Done', () async {
      debugDefaultTargetPlatformOverride = TargetPlatform.windows;
      addTearDown(() => debugDefaultTargetPlatformOverride = null);
      final client = _HttpClient();
      final persistence = MockPersistenceService();
      when(persistence.isSaveToHistory()).thenReturn(true);
      final ref = RefenaContainer(
        overrides: [
          persistenceProvider.overrideWithValue(persistence),
          settingsProvider.overrideWithNotifier((_) => _TestSettingsService(persistence)),
          tvProvider.overrideWithValue(false),
          httpProvider.overrideWithBuilder((_) => NativePeerTransport(_HttpClientCollection(client))),
          deviceFullInfoProvider.overrideWithBuilder((_) => _createDevice(fingerprint: 'self')),
          parentIsolateProvider.overrideWithReducer(
            notifier: (_) => IsolateController(initialState: ParentIsolateState.initial(_SyncState())),
            reducer: {IsolateDiscoveryReportOutboundAction: null},
          ),
        ],
      );
      addTearDown(ref.disposeContainer);
      ref.redux(selectedSendingFilesProvider).dispatch(AddMessageAction(message: 'selection'));
      final draft = ref.read(selectedSendingFilesProvider);
      final sending = ref
          .notifier(sendProvider)
          .startSession(
            target: _createDevice(fingerprint: 'peer'),
            files: draft,
            background: false,
          );
      await client.prepareUploadCalled.future;
      final id = ref.read(sendProvider).keys.single;
      final fileId = client.payload!.files.keys.single;
      client.prepareUploadResponse.completeError(
        code == null
            ? const RsHttpClientError.unreachable('error sending request: tcp connect error: Connection refused (os error 111)')
            : RsHttpClientError.statusCode(status: code, message: 'synthetic rejection'),
      );
      await sending;
      await Future<void>.delayed(Duration.zero);
      final session = ref.read(sendProvider)[id]!;
      expect(session.status, expectedSession);
      if (code == null) expect(session.issue, TransferIssue.unreachable);
      if (code == 500) expect(session.issue, TransferIssue.send);
      expect(session.endTime, isNotNull);
      expect(ref.read(fileTransferProvider).getStatus(sessionId: id, fileId: fileId), expectedFile);
      final entry = ref.read(receiveHistoryProvider).single;
      expect(entry.outgoingStatus, expectedSession.name);
      expect(entry.outgoingFileStatus, expectedFile.name);
      expect(entry.timestamp.millisecondsSinceEpoch, session.endTime);
      expect(ref.read(selectedSendingFilesProvider), same(draft));
    });
  }
  for (final scenario in ['ordinary204', 'inline204', 'empty-map', 'unknown-id', 'empty-token', 'empty-session', 'non200', '204-body']) {
    test('prepare outcome proves delivery only for a valid full inline or valid accepted subset: $scenario', () async {
      debugDefaultTargetPlatformOverride = scenario == 'inline204' ? TargetPlatform.android : TargetPlatform.windows;
      addTearDown(() => debugDefaultTargetPlatformOverride = null);
      final client = _HttpClient();
      final persistence = MockPersistenceService();
      when(persistence.isSaveToHistory()).thenReturn(true);
      when(persistence.getDesktopRecipients()).thenReturn(['previous']);
      final notices = _ModeNotices();
      final delivered = <String>[];
      var queued = 0;
      late String fileId;
      final ref = RefenaContainer(
        overrides: [
          persistenceProvider.overrideWithValue(persistence),
          settingsProvider.overrideWithNotifier((_) => _TestSettingsService(persistence)),
          transferNotificationsProvider.overrideWithValue(notices),
          tvProvider.overrideWithValue(false),
          httpProvider.overrideWithBuilder((_) => NativePeerTransport(_HttpClientCollection(client))),
          deviceFullInfoProvider.overrideWithBuilder((_) => _createDevice(fingerprint: 'self')),
          parentIsolateProvider.overrideWithReducer(
            notifier: (_) => IsolateController(initialState: ParentIsolateState.initial(_SyncState())),
            reducer: {
              IsolateDiscoveryReportOutboundAction: null,
              IsolateHttpUploadCancelAction: null,
              IsolateHttpUploadFilesAction: (state) {
                queued++;
                return (
                  state,
                  IsolateHttpUploadActionResult(
                    taskId: 66,
                    events: Stream<HttpUploadEvent>.fromIterable([
                      HttpUploadFileStartedEvent(fileId: fileId),
                      HttpUploadFileFinishedEvent(fileId: fileId),
                    ]),
                  ),
                );
              },
            },
          ),
        ],
      );
      addTearDown(ref.disposeContainer);
      if (scenario == 'inline204') {
        ref.redux(selectedSendingFilesProvider).dispatch(AddMessageAction(message: 'fully embedded text'));
      } else {
        ref
            .redux(selectedSendingFilesProvider)
            .dispatch(AddBinaryAction(bytes: Uint8List.fromList([1, 2]), fileType: FileType.other, fileName: 'fixture.bin'));
      }
      final draft = ref.read(selectedSendingFilesProvider);
      final sender = ref.notifier(sendProvider);
      final request = sender.startSession(
        target: _createDevice(fingerprint: 'verified-peer'),
        files: draft,
        background: true,
        onDelivered: delivered.add,
      );
      await client.prepareUploadCalled.future;
      final id = ref.read(sendProvider).keys.single;
      fileId = client.payload!.files.keys.single;
      final result = switch (scenario) {
        'ordinary204' || 'inline204' => const PrepareUploadResult(statusCode: 204, response: null),
        'empty-map' => const PrepareUploadResult(
          statusCode: 200,
          response: PrepareUploadResponseDto(sessionId: 'remote', files: {}),
        ),
        'unknown-id' => const PrepareUploadResult(
          statusCode: 200,
          response: PrepareUploadResponseDto(sessionId: 'remote', files: {'unoffered': 'token'}),
        ),
        'empty-token' => PrepareUploadResult(
          statusCode: 200,
          response: PrepareUploadResponseDto(sessionId: 'remote', files: {fileId: ''}),
        ),
        'empty-session' => PrepareUploadResult(
          statusCode: 200,
          response: PrepareUploadResponseDto(sessionId: '  ', files: {fileId: 'token'}),
        ),
        'non200' => PrepareUploadResult(
          statusCode: 201,
          response: PrepareUploadResponseDto(sessionId: 'remote', files: {fileId: 'token'}),
        ),
        '204-body' => PrepareUploadResult(
          statusCode: 204,
          response: PrepareUploadResponseDto(sessionId: 'remote', files: {fileId: 'token'}),
        ),
        _ => throw StateError('unexpected test scenario'),
      };
      client.prepareUploadResponse.complete(result);
      await request;
      await Future<void>.delayed(Duration.zero);
      final entry = ref.read(receiveHistoryProvider).single;
      expect(entry.batchId, id);
      expect(entry.id, fileId);
      expect(queued, 0);
      expect(ref.read(selectedSendingFilesProvider), same(draft));
      if (scenario == 'inline204') {
        expect(delivered, [id]);
        expect(ref.read(sendProvider), isEmpty);
        expect(entry.outgoingStatus, 'finished');
        expect(entry.outgoingFileStatus, 'finished');
        expect(ref.read(desktopRecipientProvider).fingerprints, {'verified-peer'});
        expect(client.canceledSessions, isEmpty);
      } else if (scenario == 'ordinary204') {
        expect(delivered, isEmpty);
        expect(entry.outgoingStatus, 'declined');
        expect(entry.outgoingFileStatus, 'skipped');
        expect(ref.read(sendProvider)[id]?.status, SessionStatus.declined);
        expect(client.canceledSessions, isEmpty);
      } else {
        expect(delivered, isEmpty);
        expect(ref.read(sendProvider)[id]?.status, SessionStatus.finishedWithErrors);
        expect(entry.outgoingStatus, 'finishedWithErrors');
        expect(entry.outgoingFileStatus, 'failed');
        expect(client.canceledSessions, scenario == 'empty-session' ? isEmpty : ['remote']);
      }
    });
  }
  test('valid partial acceptance transfers the accepted file only and records the other offered file as skipped', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.windows;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
    final client = _HttpClient();
    final persistence = MockPersistenceService();
    when(persistence.isSaveToHistory()).thenReturn(true);
    final notices = _ModeNotices();
    late String accepted;
    var queued = 0;
    final ref = RefenaContainer(
      overrides: [
        persistenceProvider.overrideWithValue(persistence),
        settingsProvider.overrideWithNotifier((_) => _TestSettingsService(persistence)),
        transferNotificationsProvider.overrideWithValue(notices),
        tvProvider.overrideWithValue(false),
        httpProvider.overrideWithBuilder((_) => NativePeerTransport(_HttpClientCollection(client))),
        deviceFullInfoProvider.overrideWithBuilder((_) => _createDevice(fingerprint: 'self')),
        parentIsolateProvider.overrideWithReducer(
          notifier: (_) => IsolateController(initialState: ParentIsolateState.initial(_SyncState())),
          reducer: {
            IsolateDiscoveryReportOutboundAction: null,
            IsolateHttpUploadCancelAction: null,
            IsolateHttpUploadFilesAction: (state) {
              queued++;
              return (
                state,
                IsolateHttpUploadActionResult(
                  taskId: 71,
                  events: Stream<HttpUploadEvent>.fromIterable([
                    HttpUploadFileStartedEvent(fileId: accepted),
                    HttpUploadFileFinishedEvent(fileId: accepted),
                  ]),
                ),
              );
            },
          },
        ),
      ],
    );
    addTearDown(ref.disposeContainer);
    ref.redux(selectedSendingFilesProvider).dispatch(AddBinaryAction(bytes: Uint8List.fromList([1]), fileType: FileType.other, fileName: 'a.bin'));
    ref.redux(selectedSendingFilesProvider).dispatch(AddBinaryAction(bytes: Uint8List.fromList([2]), fileType: FileType.other, fileName: 'b.bin'));
    final delivered = <String>[];
    final sending = ref
        .notifier(sendProvider)
        .startSession(
          target: _createDevice(fingerprint: 'peer'),
          files: ref.read(selectedSendingFilesProvider),
          background: true,
          onDelivered: delivered.add,
        );
    await client.prepareUploadCalled.future;
    final id = ref.read(sendProvider).keys.single;
    final ids = client.payload!.files.keys.toList();
    expect(ids, hasLength(2));
    accepted = ids.first;
    client.prepareUploadResponse.complete(
      PrepareUploadResult(
        statusCode: 200,
        response: PrepareUploadResponseDto(sessionId: 'remote', files: {accepted: 'token'}),
      ),
    );
    await sending;
    await Future<void>.delayed(Duration.zero);
    final history = ref.read(receiveHistoryProvider);
    expect(history.map((entry) => entry.batchId).toSet(), {id});
    expect(history.singleWhere((entry) => entry.id == accepted).outgoingFileStatus, 'finished');
    expect(history.singleWhere((entry) => entry.id == ids.last).outgoingFileStatus, 'skipped');
    expect(queued, 1);
    expect(delivered, [id]); // accepted transfer delivered, not the skipped file.
    expect(client.canceledSessions, isEmpty);
  });
  for (final reason in [
    '[500] Status code: 500 Internal Server Error',
    '[403] Invalid token or IP address',
    '[503] Upload target event delivery timed out',
    '[422] Checksum mismatch',
    '[408] Upload stalled',
    'connection reset',
  ]) {
    test('a consumed or uncertain upload cannot reuse its old token after $reason', () async {
      debugDefaultTargetPlatformOverride = TargetPlatform.windows;
      addTearDown(() => debugDefaultTargetPlatformOverride = null);
      final f = _retirementFixture(uploadFailure: reason);
      final sender = f.ref.notifier(sendProvider);
      await sender.startSession(
        target: _createDevice(fingerprint: 'peer'),
        files: [_retireSource],
        background: true,
      );
      final terminal = f.ref.read(sendProvider).values.single;
      expect(terminal.status, SessionStatus.finishedWithErrors);
      final file = terminal.files.values.single;
      expect(file.token, isNull);
      expect(file.errorMessage, reason);
      await sender.retryFile(sessionId: terminal.sessionId, file: file);
      expect(f.ref.read(sendProvider).values.single, same(terminal));
      expect(f.client.prepares, 1);
    });
  }

  test('receiver cancellation after a source failure revokes only the matching retry and preserves history', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.windows;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
    final f = _retirementFixture();
    final sender = f.ref.notifier(sendProvider);
    final target = _createDevice(fingerprint: 'peer');
    final recorded = f.ref.stream(receiveHistoryProvider).firstWhere((event) => event.next.isNotEmpty);
    await sender.startSession(target: target, files: [_retireSource], background: true);
    final history = (await recorded.timeout(const Duration(seconds: 2))).next;
    final failed = f.ref.read(sendProvider).values.single;
    final file = failed.files.values.single;
    expect(failed.status, SessionStatus.finishedWithErrors);
    expect(file.token, isNotNull);
    expect(history.single.outgoingFileStatus, 'failed');

    sender.onRemoteCancel(remoteSessionId: 'other', ip: target.ip!);
    sender.onRemoteCancel(remoteSessionId: failed.remoteSessionId!, ip: '192.168.1.99');
    expect(f.ref.read(sendProvider).values.single, same(failed));

    f.client.remoteBusy = null;
    sender.onRemoteCancel(remoteSessionId: failed.remoteSessionId!, ip: target.ip!);
    final withdrawn = f.ref.read(sendProvider).values.single;
    expect(withdrawn.files.values.single.token, isNull);
    expect(withdrawn.files.values.single.errorMessage, file.errorMessage);
    expect(withdrawn.status, SessionStatus.finishedWithErrors);
    expect(withdrawn.endTime, failed.endTime);
    await sender.retryFile(sessionId: failed.sessionId, file: file);
    expect(f.ref.read(sendProvider).values.single, same(withdrawn));
    expect(f.ref.read(receiveHistoryProvider), history);
    expect(f.client.canceled, isEmpty);
  });

  for (final early in [true, false]) {
    test('receiver cancellation reaches the new owner of a reused remote ID (before reply: $early)', () async {
      debugDefaultTargetPlatformOverride = TargetPlatform.windows;
      addTearDown(() => debugDefaultTargetPlatformOverride = null);
      final f = _retirementFixture();
      final sender = f.ref.notifier(sendProvider);
      final target = _createDevice(fingerprint: 'peer');
      await sender.startSession(target: target, files: [_retireSource], background: true);
      final failed = f.ref.read(sendProvider).values.single;
      final remoteId = failed.remoteSessionId!;
      f.client.cancelGate.complete();
      f.client.nextRemoteId = remoteId;
      void withdraw() => sender.onRemoteCancel(remoteSessionId: remoteId, ip: target.ip!);

      if (early) f.client.beforeReply = withdraw;
      final active = early
          ? null
          : f.ref.stream(sendProvider).firstWhere((event) => event.next.values.any((s) => s.sendingTasks?.isNotEmpty == true));
      final next = sender.startSession(target: target, files: [_retireSource], background: true);
      if (active != null) {
        await active.timeout(const Duration(seconds: 2));
        withdraw();
      }
      await next;
      final sessions = f.ref.read(sendProvider);
      expect(sessions[failed.sessionId]?.status, SessionStatus.finishedWithErrors);
      expect(sessions[failed.sessionId]?.endTime, failed.endTime);
      expect(sessions.values.singleWhere((s) => s.sessionId != failed.sessionId).status, SessionStatus.canceledByReceiver);
      expect(f.client.canceled, [remoteId]);
    });
  }

  test('abandoning accepted source failure retires the exact remote before preparing a new batch for that peer', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.windows;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
    final f = _retirementFixture();
    final sender = f.ref.notifier(sendProvider);
    final target = _createDevice(fingerprint: 'peer');
    await sender.startSession(target: target, files: [_retireSource], background: true);
    final old = f.ref.read(sendProvider).values.single;
    expect(old.status, SessionStatus.finishedWithErrors);
    expect(old.remoteSessionId, 'remote-1');
    expect(f.client.remoteBusy, 'remote-1');
    expect(f.client.canceled, isEmpty); // existing retry remains available until abandonment.
    final delivered = <String>[];
    final next = sender.startSession(target: target, files: [_retireSource], background: true, onDelivered: delivered.add);
    late final Future<void> historyCommitted;
    try {
      await Future<void>.delayed(Duration.zero);
      expect(f.client.canceled, ['remote-1']);
      expect(f.client.prepares, 1); // wait for actual ACK, not just dispatch
      expect(delivered, isEmpty);
      expect(f.ref.read(sendProvider)[old.sessionId]!.files.values.single.token, isNull);
      await sender.retryFile(sessionId: old.sessionId, file: old.files.values.single);
      expect(f.ref.read(sendProvider)[old.sessionId]?.status, SessionStatus.finishedWithErrors);
      // Subscribe before the gate opens so the actual Redux commit, not a
      // timer or the transfer's completion callback, proves durable history.
      historyCommitted = f.ref
          .stream(receiveHistoryProvider)
          .firstWhere((event) => event.next.any((entry) => entry.batchId != old.sessionId && entry.outgoingFileStatus == 'finished'))
          .then<void>((_) {});
    } finally {
      if (!f.client.cancelGate.isCompleted) f.client.cancelGate.complete();
      await next;
    }
    expect(f.client.prepares, 2);
    expect(delivered, hasLength(1));
    expect(f.client.canceled, ['remote-1']);
    await historyCommitted.timeout(const Duration(seconds: 2));
    expect(f.ref.read(receiveHistoryProvider).any((e) => e.batchId == old.sessionId && e.outgoingFileStatus == 'failed'), isTrue);
    expect(f.ref.read(receiveHistoryProvider).any((e) => e.batchId == delivered.single && e.outgoingFileStatus == 'finished'), isTrue);
  });

  test('new prepare cannot overtake the late accepted ACK of a locally canceled old prepare', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.windows;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
    final f = _retirementFixture(lateFirst: true);
    final sender = f.ref.notifier(sendProvider);
    final target = _createDevice(fingerprint: 'peer');
    final first = sender.startSession(target: target, files: [_retireSource], background: true);
    await f.client.firstPrepare.future;
    final oldId = f.ref.read(sendProvider).keys.single;
    // An unmatched cancel during this offer must not follow a future offer.
    sender.onRemoteCancel(remoteSessionId: 'remote-2', ip: target.ip!);
    sender.cancelSession(oldId);
    final delivered = <String>[];
    final next = sender.startSession(target: target, files: [_retireSource], background: true, onDelivered: delivered.add);
    try {
      await Future<void>.delayed(Duration.zero);
      expect(f.client.prepares, 1); // old remote ID is not known yet
      expect(f.client.canceled, isEmpty);
      f.client.firstResponse.complete();
      await first;
      await Future<void>.delayed(Duration.zero);
      expect(f.client.canceled, ['remote-1']);
      expect(f.client.prepares, 1);
      expect(delivered, isEmpty);
    } finally {
      if (!f.client.firstResponse.isCompleted) f.client.firstResponse.complete();
      if (!f.client.cancelGate.isCompleted) f.client.cancelGate.complete();
      await first;
      await next;
    }
    expect(f.client.prepares, 2);
    expect(delivered, hasLength(1));
    expect(f.client.canceled, ['remote-1']);
    expect(f.ref.read(sendProvider).containsKey(oldId), isFalse);
  });

  test('unconfirmed exact remote retirement fails closed instead of preparing another batch; later retry can recover', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.windows;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
    final f = _retirementFixture();
    f.client.failCancel = true;
    f.client.cancelGate.complete();
    final sender = f.ref.notifier(sendProvider);
    final target = _createDevice(fingerprint: 'peer');
    await sender.startSession(target: target, files: [_retireSource], background: true);
    final oldId = f.ref.read(sendProvider).keys.single;
    await sender.startSession(target: target, files: [_retireSource], background: true);
    expect(f.client.prepares, 1);
    expect(f.client.canceled, isNotEmpty);
    expect(f.client.canceled.toSet(), {'remote-1'});
    expect(f.client.canceled.length, lessThanOrEqualTo(2));
    final blocked = f.ref.read(sendProvider).values.singleWhere((s) => s.sessionId != oldId);
    expect(blocked.status, SessionStatus.finishedWithErrors);
    expect(blocked.issue, TransferIssue.previousTransfer);
    f.client.failCancel = false;
    final delivered = <String>[];
    await sender.startSession(target: target, files: [_retireSource], background: true, onDelivered: delivered.add);
    expect(f.client.prepares, 2);
    expect(delivered, hasLength(1));
    expect(f.client.canceled.toSet(), {'remote-1'});
  });

  test('worker ending before accepted files complete retires the remote and disables unknown-result retry token', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.windows;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
    final f = _retirementFixture(firstWorkerIncomplete: true);
    f.client.cancelGate.complete();
    final sender = f.ref.notifier(sendProvider);
    final target = _createDevice(fingerprint: 'peer');
    await sender.startSession(target: target, files: [_retireSource], background: true);
    await Future<void>.delayed(Duration.zero);
    final old = f.ref.read(sendProvider).values.single;
    expect(old.status, SessionStatus.finishedWithErrors);
    expect(f.client.canceled, ['remote-1']);
    expect(old.files.values.single.token, isNull);
    expect(f.client.remoteBusy, isNull);
  });
  group('clipboard retry', () {
    late RefenaContainer ref;
    late _RetirementHttpClient client;
    late _SeededSender sender;
    late _ClipboardReader host;
    late _ClipboardFeedback feedback;
    late _RetryWorker worker;
    late SendSessionState failed;
    final source = _retireSource.copyWith(
      path: '/clipboard/fixture.bin',
      bytes: null,
      fromClipboard: true,
      clipboardIdentity: 'volume:source',
      lastModified: '2026-11-12T10:08:09.123456789Z',
      lastAccessed: '2026-11-12T10:08:10.987654321Z',
    );

    setUp(() {
      debugDefaultTargetPlatformOverride = TargetPlatform.windows;
      addTearDown(() => debugDefaultTargetPlatformOverride = null);
      final persistence = MockPersistenceService();
      when(persistence.getClipboardPeers()).thenReturn({'peer'});
      when(persistence.isSaveToHistory()).thenReturn(false);
      client = _RetirementHttpClient(lateFirst: true);
      sender = _SeededSender({});
      host = _ClipboardReader();
      feedback = _ClipboardFeedback();
      worker = _RetryWorker();
      ref = RefenaContainer(
        overrides: [
          persistenceProvider.overrideWithValue(persistence),
          settingsProvider.overrideWithNotifier((_) => _TestSettingsService(persistence)),
          transferNotificationsProvider.overrideWithValue(_ModeNotices()),
          tvProvider.overrideWithValue(false),
          clipboardHostProvider.overrideWithValue(host),
          transferPresentationProvider.overrideWithValue(feedback),
          uploadTransportProvider.overrideWithValue(worker),
          sendProvider.overrideWithNotifier((_) => sender),
          httpProvider.overrideWithBuilder((_) => NativePeerTransport(_HttpClientCollection(client))),
          deviceFullInfoProvider.overrideWithBuilder((_) => _createDevice(fingerprint: 'self')),
          parentIsolateProvider.overrideWithReducer(
            notifier: (_) => IsolateController(initialState: ParentIsolateState.initial(_SyncState())),
            reducer: {IsolateDiscoveryReportOutboundAction: null},
          ),
        ],
      );
      addTearDown(ref.disposeContainer);
    });

    Future<void> send() => ref
        .notifier(sendProvider)
        .startSession(
          target: _createDevice(fingerprint: 'peer'),
          files: [source],
          background: true,
        );

    Future<void> failFirstUpload() async {
      client.firstResponse.complete();
      await send();
      failed = ref.read(sendProvider).values.single;
      expect(failed.status, SessionStatus.finishedWithErrors);
      expect(failed.files.values.single.file.metadata?.kazeClipboard, isTrue);
      expect(host.checks, [source, source]);
      expect(worker.queued.single.clipboardSource, (modified: source.lastModified, cachedModifiedMs: null, identity: 'volume:source'));
    }

    Future<void> retry() => sender.retryFile(sessionId: failed.sessionId, file: failed.files.values.single);

    test('cancel while a worker opens a source detaches its silent stream and releases the next send', () async {
      debugDefaultTargetPlatformOverride = TargetPlatform.android;
      final opened = Completer<void>();
      final waiting = StreamController<HttpUploadEvent>(onListen: opened.complete);
      worker.held = waiting.stream;
      client.firstResponse.complete();
      client.cancelGate.complete();
      final pending = send();
      await opened.future.timeout(const Duration(seconds: 2));
      final first = worker.queued.single;
      waiting.add(HttpUploadFileStartedEvent(fileId: first.fileId));
      await Future<void>.delayed(Duration.zero);
      sender.cancelSession(ref.read(sendProvider).keys.single);
      await pending.timeout(const Duration(seconds: 1));
      expect(waiting.hasListener, isFalse);
      expect(worker.canceled, [1]);
      expect(client.canceled, ['remote-1']);

      worker.held = null;
      await send().timeout(const Duration(seconds: 2));
      waiting.add(HttpUploadFileFinishedEvent(fileId: first.fileId));
      await waiting.close();
      expect(client.prepares, 2);
      expect(worker.queued, hasLength(2));
      expect(ref.read(sendProvider), isEmpty);
      expect(ref.read(fileTransferProvider).getData(), isEmpty);
    });

    test('a late preflight failure affects only recipients still waiting on the shared selection', () async {
      final draft = [source];
      ref.redux(selectedSendingFilesProvider).dispatch(RestoreSelectionAction(draft));
      Future<void> submit(String peer) => ref
          .notifier(sendProvider)
          .startSession(
            target: _createDevice(fingerprint: peer),
            files: draft,
            background: true,
          );

      for (final keepSecond in [false, true]) {
        final gate = Completer<bool>();
        host.onCheck = (_) => gate.future;
        final pending = [submit('peer'), submit('second')];
        final ids = ref.read(sendProvider).keys.toList();
        expect(ids, hasLength(2));
        sender.cancelSession(ids.first);
        if (!keepSecond) sender.cancelSession(ids.last);
        await pending.first.timeout(const Duration(seconds: 1));
        if (!keepSecond) await pending.last.timeout(const Duration(seconds: 1));
        gate.complete(false);
        await Future.wait(pending);
        expect(ref.read(sendProvider), isEmpty);
        expect(feedback.missing, keepSecond ? 1 : 0);
        expect(ref.read(selectedSendingFilesProvider), keepSecond ? isEmpty : [source]);
      }
      expect(client.prepares, 0);
      expect(host.checks, [source, source]);
    });

    test('a fresh send of the same selection cannot inherit a canceled source check', () async {
      final draft = [source, source.copyWith(path: '/clipboard/two.bin')];
      final old = Completer<bool>();
      host.onCheck = (_) => old.future;
      Future<void> start() => ref
          .notifier(sendProvider)
          .startSession(
            target: _createDevice(fingerprint: 'peer'),
            files: draft,
            background: true,
          );
      final canceled = start();
      sender.cancelSession(ref.read(sendProvider).keys.single);
      await canceled.timeout(const Duration(seconds: 1));
      final next = Completer<bool>();
      host.onCheck = (_) => next.future;
      final replacement = start();
      expect(host.checks, [source, source]);
      old.complete(false);
      await Future<void>.delayed(Duration.zero);
      expect(host.checks, [source, source]);
      expect(feedback.missing, 0);
      next.complete(false);
      await replacement;
      expect(feedback.missing, 1);
      expect(client.prepares, 0);
    });

    test('one submission owns preflight and revocation cannot turn sync into a regular send', () async {
      final gate = Completer<bool>();
      host.onCheck = (_) => gate.future;
      final first = send();
      final duplicate = send();
      expect(ref.read(sendProvider), hasLength(1));
      await ref.notifier(clipboardPeersProvider).setEnabled('peer', false);
      gate.complete(true);
      await Future.wait([first, duplicate]).timeout(const Duration(seconds: 2));
      expect(host.checks, [source]);
      expect(client.prepares, 0);
      expect(feedback.revoked, 1);
      expect(feedback.syncReenabled, isFalse);
      expect(ref.read(sendProvider), isEmpty);
    });

    test('turning sync back on while awaiting acceptance cannot restore the original offer', () async {
      final pending = send();
      await client.firstPrepare.future.timeout(const Duration(seconds: 2));
      final control = ref.notifier(clipboardPeersProvider);
      await control.setEnabled('peer', false);
      await control.setEnabled('peer', true);
      expect(ref.read(clipboardPeersProvider).enabled, contains('peer'));
      client.cancelGate.complete();
      client.firstResponse.complete();
      await pending;
      expect(worker.queued, isEmpty);
      expect(client.canceled, ['remote-1']);
      expect(feedback.revoked, 1);
      expect(feedback.syncReenabled, isTrue);
      expect(ref.read(sendProvider), isEmpty);
    });

    test('enabling sync during preflight cannot change an ordinary send or bypass retry validation', () async {
      final peers = ref.notifier(clipboardPeersProvider);
      await peers.setEnabled('peer', false);
      final gate = Completer<bool>();
      host.onCheck = (_) => gate.future;
      final pending = send();
      await peers.setEnabled('peer', true);
      gate.complete(true);
      client.firstResponse.complete();
      await pending;
      expect(client.lastOffer!.files.values.single.metadata?.kazeClipboard, isNot(true));
      expect(worker.queued, hasLength(1));
      final session = ref.read(sendProvider).values.single;
      host.onCheck = (_) async => false;
      await sender.retryFile(sessionId: session.sessionId, file: session.files.values.single);
      expect(worker.queued, hasLength(1));
      expect(feedback.missing, 1);
    });

    for (final mixed in [false, true]) {
      test('a clipboard replacement while waiting for acceptance cannot reach the worker (mixed: $mixed)', () async {
        final draft = [if (mixed) _retireSource, source];
        ref.redux(selectedSendingFilesProvider).dispatch(RestoreSelectionAction(draft));
        final pending = ref
            .notifier(sendProvider)
            .startSession(
              target: _createDevice(fingerprint: 'peer'),
              files: draft,
              background: true,
            );
        await client.firstPrepare.future.timeout(const Duration(seconds: 2));
        final newer = source.copyWith(lastModified: '2026-11-12T10:09:00Z');
        ref.redux(selectedSendingFilesProvider).dispatch(ClearSelectionAction());
        ref.redux(selectedSendingFilesProvider).dispatch(RestoreSelectionAction([newer]));
        expect(ref.read(selectedSendingFilesProvider).single, same(newer));
        host.onCheck = (file) async => file.lastModified == newer.lastModified;
        client.cancelGate.complete();
        client.firstResponse.complete();
        await pending;
        expect(host.checks, [source, source]);
        expect(worker.queued, isEmpty);
        expect(client.canceled, ['remote-1']);
        expect(feedback.missing, 1);
        expect(ref.read(selectedSendingFilesProvider).single, same(newer));
        expect(ref.read(sendProvider), isEmpty);
      });
    }

    test('revocation while the peer considers the first offer retires its slot without an upload or a second read', () async {
      final pending = send();
      await client.firstPrepare.future.timeout(const Duration(seconds: 2));
      await ref.notifier(clipboardPeersProvider).setEnabled('peer', false);
      client.cancelGate.complete();
      client.firstResponse.complete();
      await pending;
      expect(host.checks, [source]);
      expect(worker.queued, isEmpty);
      expect(client.canceled, ['remote-1']);
      expect(feedback.revoked, 1);
      expect(ref.read(sendProvider), isEmpty);
    });

    test('each retry checks the original timestamps and sends only the restored source with its original token', () async {
      await failFirstUpload();
      final replacement = source.copyWith(lastModified: '2026-11-12T10:09:00Z');
      ref.redux(selectedSendingFilesProvider).dispatch(RestoreSelectionAction([replacement]));
      host.onCheck = (file) async => file.lastModified == replacement.lastModified;
      await retry();
      expect(host.checks, [source, source, source]);
      expect(worker.queued, hasLength(1));
      expect(feedback.missing, 1);
      expect(ref.read(selectedSendingFilesProvider).single, same(replacement));

      final next = ref.read(sendProvider).values.single;
      expect(next.status, SessionStatus.finishedWithErrors);
      host.onCheck = (file) async => file.lastModified == source.lastModified;
      await sender.retryFile(sessionId: next.sessionId, file: next.files.values.single);
      expect(host.checks, [source, source, source, source]);
      expect(worker.queued, hasLength(2));
      expect(worker.queued.last.remoteFileToken, worker.queued.first.remoteFileToken);
      expect(worker.queued.last.filePath, source.path);
      expect(ref.read(sendProvider), isEmpty);
    });

    test('revocation during worker recovery prevents the source read and any further upload', () async {
      await failFirstUpload();
      final recovery = worker.recovery = Completer<void>();
      final pending = retry();
      await ref.notifier(clipboardPeersProvider).setEnabled('peer', false);
      recovery.complete();
      await pending;
      expect(worker.queued, hasLength(1));
      expect(host.checks, [source, source]);
      expect(feedback.revoked, 1);
    });

    test('canceling a retry can leave shared worker recovery running without starting another upload', () async {
      await failFirstUpload();
      final recovery = worker.recovery = Completer<void>();
      final pending = retry();
      client.cancelGate.complete();
      sender.cancelSession(failed.sessionId);
      await pending.timeout(const Duration(seconds: 1));
      recovery.complete();
      await Future<void>.delayed(Duration.zero);
      expect(worker.queued, hasLength(1));
      expect(client.canceled, ['remote-1']);
      expect(ref.read(sendProvider), isEmpty);
    });

    test('duplicate taps share one check and revocation during that check prevents the retry', () async {
      await failFirstUpload();
      final gate = Completer<bool>();
      host.onCheck = (_) => gate.future;
      final pending = retry();
      final duplicate = retry();
      await ref.notifier(clipboardPeersProvider).setEnabled('peer', false);
      gate.complete(true);
      await Future.wait([pending, duplicate]);
      expect(host.checks, [source, source, source]);
      expect(worker.queued, hasLength(1));
      expect(feedback.revoked, 1);
      final next = ref.read(sendProvider).values.single;
      await sender.retryFile(sessionId: next.sessionId, file: next.files.values.single);
      expect(host.checks, hasLength(3));
      expect(feedback.revoked, 2);
      expect(ref.read(sendProvider).values.single, same(next));
    });

    test('loss of source access leaves the token available for a later retry', () async {
      await failFirstUpload();
      host.onCheck = (_) async => throw StateError('Permission expired');
      await retry();
      expect(worker.queued, hasLength(1));
      expect(feedback.missing, 1);
      final next = ref.read(sendProvider).values.single;
      expect(next.status, SessionStatus.finishedWithErrors);
      expect(next.files.values.single.token, failed.files.values.single.token);
    });

    test('a stale retry cannot use a later attempt with the same session, file and token', () async {
      await failFirstUpload();
      final original = failed.files.values.single;
      worker.held = Stream.value(HttpUploadFileFailedEvent(fileId: original.file.id, error: 'Still unavailable', canRetry: true));
      await retry();
      final next = ref.read(sendProvider).values.single;
      expect(next.status, SessionStatus.finishedWithErrors);
      expect(next.files.values.single.token, original.token);
      expect(next.attemptId, isNot(failed.attemptId));
      worker.held = null;
      await retry();
      expect(worker.queued, hasLength(2));
      expect(ref.read(sendProvider).values.single, same(next));
      await sender.retryFile(sessionId: next.sessionId, file: next.files.values.single);
      expect(worker.queued, hasLength(3));
      expect(ref.read(sendProvider), isEmpty);
    });

    test('canceling during validation retires the remote and ignores a late source failure', () async {
      await failFirstUpload();
      final gate = Completer<bool>();
      host.onCheck = (_) => gate.future;
      final pending = retry();
      client.cancelGate.complete();
      sender.cancelSession(failed.sessionId);
      await pending.timeout(const Duration(seconds: 1));
      gate.complete(false);
      await Future<void>.delayed(Duration.zero);
      expect(client.canceled, ['remote-1']);
      expect(worker.queued, hasLength(1));
      expect(ref.read(sendProvider), isEmpty);
      expect(ref.read(fileTransferProvider).getData(), isEmpty);
      expect(feedback.missing, 0);
    });

    for (final change in ['attempt', 'target', 'worker', 'file']) {
      test('a delayed source check cannot restart a replaced $change', () async {
        await failFirstUpload();
        final gate = Completer<bool>();
        host.onCheck = (_) => gate.future;
        final pending = retry();
        final checking = ref.read(sendProvider).values.single;
        final replacement = switch (change) {
          'target' => checking.copyWith(target: _createDevice(fingerprint: 'other')),
          'worker' => checking.copyWith(sendingTasks: [SendingTask(taskId: 42)]),
          'file' => checking.copyWith(files: checking.files.map((id, file) => MapEntry(id, file.copyWith(token: 'new-token')))),
          _ => checking.copyWith(attemptId: 'new-attempt'),
        };
        sender.replaceForTest(replacement);
        gate.complete(true);
        await pending;
        expect(worker.queued, hasLength(1));
        expect(ref.read(sendProvider).values.single, same(replacement));
        expect(feedback.missing, 0);
        expect(feedback.revoked, 0);
      });
    }
  });
  for (final historyIntent in ['clear', 'delete-complete', 'disabled']) {
    test('real outgoing retry records only the new retry result after $historyIntent', () async {
      debugDefaultTargetPlatformOverride = TargetPlatform.windows;
      addTearDown(() => debugDefaultTargetPlatformOverride = null);
      final client = _HttpClient();
      final persistence = MockPersistenceService();
      when(persistence.isSaveToHistory()).thenReturn(historyIntent != 'disabled');
      final notices = _ModeNotices();
      late String completeId;
      late String retryId;
      var queued = 0;
      final firstFailed = Completer<void>();
      final finishOther = Completer<void>();
      Stream<HttpUploadEvent> upload(int attempt) async* {
        yield HttpUploadFileStartedEvent(fileId: retryId);
        if (attempt == 1) {
          yield HttpUploadFileFailedEvent(fileId: retryId, error: 'synthetic local source error', canRetry: true);
          yield HttpUploadFileStartedEvent(fileId: completeId);
          firstFailed.complete();
          await finishOther.future;
          yield HttpUploadFileFinishedEvent(fileId: completeId);
        } else {
          // A late event for a sibling is outside this single-file attempt.
          yield HttpUploadFileFailedEvent(fileId: completeId, error: 'stale sibling');
          yield HttpUploadFileFinishedEvent(fileId: retryId);
        }
      }

      final ref = RefenaContainer(
        overrides: [
          persistenceProvider.overrideWithValue(persistence),
          settingsProvider.overrideWithNotifier((_) => _TestSettingsService(persistence)),
          transferNotificationsProvider.overrideWithValue(notices),
          tvProvider.overrideWithValue(false),
          httpProvider.overrideWithBuilder((_) => NativePeerTransport(_HttpClientCollection(client))),
          deviceFullInfoProvider.overrideWithBuilder((_) => _createDevice(fingerprint: 'self')),
          parentIsolateProvider.overrideWithReducer(
            notifier: (_) => IsolateController(initialState: ParentIsolateState.initial(_SyncState())),
            reducer: {
              IsolateDiscoveryReportOutboundAction: null,
              IsolateHttpUploadCancelAction: null,
              IsolateHttpUploadFilesAction: (state) {
                queued++;
                return (
                  state,
                  IsolateHttpUploadActionResult(
                    taskId: 71 + queued,
                    events: upload(queued),
                  ),
                );
              },
            },
          ),
        ],
      );
      addTearDown(ref.disposeContainer);
      ref.redux(selectedSendingFilesProvider).dispatch(AddBinaryAction(bytes: Uint8List.fromList([1]), fileType: FileType.other, fileName: 'a.bin'));
      ref.redux(selectedSendingFilesProvider).dispatch(AddBinaryAction(bytes: Uint8List.fromList([2]), fileType: FileType.other, fileName: 'b.bin'));
      final sender = ref.notifier(sendProvider);
      final sending = sender.startSession(
        target: _createDevice(fingerprint: 'peer'),
        files: ref.read(selectedSendingFilesProvider),
        background: false,
      );
      await client.prepareUploadCalled.future;
      final id = ref.read(sendProvider).keys.single;
      final ids = client.payload!.files.keys.toList();
      completeId = ids.first;
      retryId = ids.last;
      client.prepareUploadResponse.complete(
        PrepareUploadResult(
          statusCode: 200,
          response: PrepareUploadResponseDto(sessionId: 'remote', files: {completeId: 'token-a', retryId: 'token-b'}),
        ),
      );
      await firstFailed.future;
      await Future<void>.delayed(Duration.zero);
      final running = ref.read(sendProvider)[id]!;
      expect(ref.read(fileTransferProvider).getStatus(sessionId: id, fileId: retryId), FileStatus.failed);
      await sender.retryFile(sessionId: id, file: running.files[retryId]!);
      expect(queued, 1);
      finishOther.complete();
      await sending;
      await Future<void>.delayed(Duration.zero);
      final beforeRetry = ref.read(sendProvider)[id]!;
      expect(beforeRetry.status, SessionStatus.finishedWithErrors);
      if (historyIntent == 'clear') {
        expect(ref.read(receiveHistoryProvider), hasLength(2));
        await ref.redux(receiveHistoryProvider).dispatchAsync(RemoveAllHistoryEntriesAction());
      } else if (historyIntent == 'delete-complete') {
        expect(ref.read(receiveHistoryProvider), hasLength(2));
        await ref.redux(receiveHistoryProvider).dispatchAsync(RemoveHistoryEntryAction(completeId, batchId: id));
      } else {
        expect(ref.read(receiveHistoryProvider), isEmpty);
        when(persistence.isSaveToHistory()).thenReturn(true);
      }
      await sender.retryFile(sessionId: id, file: beforeRetry.files[retryId]!);
      await Future<void>.delayed(Duration.zero);
      expect(queued, 2);
      expect(ref.read(fileTransferProvider).getStatus(sessionId: id, fileId: completeId), FileStatus.finished);
      expect(ref.read(sendProvider)[id]?.status, SessionStatus.finished);
      expect(ref.read(sendProvider)[id]!.endTime!, greaterThan(beforeRetry.endTime!));
      expect(ref.read(sendProvider)[id]!.attemptId, isNot(beforeRetry.attemptId));
      final history = ref.read(receiveHistoryProvider);
      expect(history.map((entry) => entry.id), [retryId]);
      expect(history.single.outgoingFileStatus, 'finished');
      ref.redux(selectedSendingFilesProvider).dispatch(AddMessageAction(message: 'newer', replace: true));
      sender.closeSession(id);
      await Future<void>.delayed(Duration.zero);
      expect(ref.read(receiveHistoryProvider), history);
    });
  }
  for (final lateFirst in [false, true]) {
    test('known invalid prepare with failed native retirement blocks next peer prepare until exact cancel ACK (late=$lateFirst)', () async {
      debugDefaultTargetPlatformOverride = TargetPlatform.windows;
      addTearDown(() => debugDefaultTargetPlatformOverride = null);
      final f = _retirementFixture(invalidFirst: true, lateFirst: lateFirst);
      final sender = f.ref.notifier(sendProvider);
      final target = _createDevice(fingerprint: 'peer');
      final first = sender.startSession(target: target, files: [_retireSource], background: true);
      await f.client.firstPrepare.future;
      final localA = f.ref.read(sendProvider).keys.single;
      if (lateFirst) {
        sender.cancelSession(localA);
      } else {
        await first;
        expect(f.ref.read(sendProvider)[localA]?.status, SessionStatus.finishedWithErrors);
      }
      final delivered = <String>[];
      final next = sender.startSession(target: target, files: [_retireSource], background: true, onDelivered: delivered.add);
      try {
        if (lateFirst) {
          await Future<void>.delayed(Duration.zero);
          expect(f.client.prepares, 1);
          f.client.firstResponse.complete();
          await first;
        }
        await Future<void>.delayed(Duration.zero);
        expect(f.client.canceled, ['remote-1']);
        expect(f.client.prepares, 1);
        expect(delivered, isEmpty);
      } finally {
        if (!f.client.firstResponse.isCompleted) f.client.firstResponse.complete();
        if (!f.client.cancelGate.isCompleted) f.client.cancelGate.complete();
        await first;
        await next;
      }
      expect(f.client.prepares, 2);
      expect(delivered, hasLength(1));
      expect(f.client.canceled, ['remote-1']);
    });
  }

  test('known invalid prepare whose native cancellation was acknowledged never sends duplicate retirement', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.windows;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
    final f = _retirementFixture(invalidFirst: true, invalidAcknowledged: true);
    final sender = f.ref.notifier(sendProvider);
    final target = _createDevice(fingerprint: 'peer');
    await sender.startSession(target: target, files: [_retireSource], background: true);
    expect(f.ref.read(sendProvider).values.single.status, SessionStatus.finishedWithErrors);
    expect(f.client.canceled, isEmpty);
    final delivered = <String>[];
    await sender.startSession(target: target, files: [_retireSource], background: true, onDelivered: delivered.add);
    expect(f.client.prepares, 2);
    expect(delivered, hasLength(1));
    expect(f.client.canceled, isEmpty);
  });
  for (final reading in [false, true]) {
    test(
      reading
          ? 'finishing a send preserves a replacement import still reading its files'
          : 'a foreground send can finish in place without clearing a replacement draft or incoming progress',
      () async {
        final client = _HttpClient();
        final ref = RefenaContainer(
          overrides: [
            tvProvider.overrideWithValue(false),
            settingsProvider.overrideWithNotifier((ref) => _TestSettingsService(MockPersistenceService())),
            httpProvider.overrideWithBuilder((_) => NativePeerTransport(_HttpClientCollection(client))),
            deviceFullInfoProvider.overrideWithBuilder((_) => _createDevice(fingerprint: 'self')),
            parentIsolateProvider.overrideWithReducer(
              notifier: (_) => IsolateController(initialState: ParentIsolateState.initial(_SyncState())),
              reducer: {IsolateDiscoveryReportOutboundAction: null},
            ),
          ],
        );
        addTearDown(ref.disposeContainer);
        final sender = ref.notifier(sendProvider);
        ref.redux(selectedSendingFilesProvider).dispatch(AddMessageAction(message: 'first'));
        final request = sender.startSession(
          target: _createDevice(fingerprint: 'target'),
          files: ref.read(selectedSendingFilesProvider),
          background: false,
        );
        await client.prepareUploadCalled.future;
        final gate = Completer<CrossFile>();
        late final Future<bool> pending;
        if (reading) {
          pending = ref.notifier(selectedSendingFilesProvider).beginImport(replace: true).files([() => gate.future]);
        } else {
          ref.redux(selectedSendingFilesProvider).dispatch(AddMessageAction(message: 'next', replace: true));
        }
        client.prepareUploadResponse.complete(const PrepareUploadResult(statusCode: 204, response: null));
        await request;
        expect(ref.read(sendProvider), isEmpty);
        if (reading) {
          expect(ref.read(selectedSendingFilesProvider), isEmpty);
          gate.complete(messageFile('next'));
          expect(await pending, isTrue);
        }
        expect(utf8.decode(ref.read(selectedSendingFilesProvider).single.bytes!), 'next');
        final transfer = ref.notifier(fileTransferProvider);
        transfer.setStatus(sessionId: 'receive', fileId: 'photo', status: FileStatus.sending);
        sender.archiveModeResults(ref.read(sendProvider).values.toList());
        expect(transfer.getStatus(sessionId: 'receive', fileId: 'photo'), FileStatus.sending);
      },
    );
  }

  for (final (viaResponse, earlierFailure) in [
    (false, false),
    (true, false),
    (true, true),
  ]) {
    test(
      earlierFailure
          ? 'receiver cancel preserves a previous file failure even when its diagnostic contains the word cancel'
          : 'receiver cancel (HTTP response: $viaResponse) is neutral, ignores late upload failure, archives on replacement and clears only its canceled draft',
      () async {
        debugDefaultTargetPlatformOverride = TargetPlatform.windows;
        addTearDown(() => debugDefaultTargetPlatformOverride = null);
        final client = _HttpClient();
        final persistence = MockPersistenceService();
        when(persistence.isSaveToHistory()).thenReturn(true);
        final events = StreamController<HttpUploadEvent>();
        final started = Completer<void>();
        final ref = RefenaContainer(
          overrides: [
            persistenceProvider.overrideWithValue(persistence),
            settingsProvider.overrideWithNotifier((ref) => _TestSettingsService(persistence)),
            httpProvider.overrideWithBuilder((_) => NativePeerTransport(_HttpClientCollection(client))),
            deviceFullInfoProvider.overrideWithBuilder((_) => _createDevice(fingerprint: 'self')),
            parentIsolateProvider.overrideWithReducer(
              notifier: (_) => IsolateController(initialState: ParentIsolateState.initial(_SyncState())),
              reducer: {
                IsolateDiscoveryReportOutboundAction: null,
                IsolateHttpUploadCancelAction: null,
                IsolateHttpUploadFilesAction: (state) {
                  started.complete();
                  return (state, IsolateHttpUploadActionResult(taskId: 1, events: events.stream));
                },
              },
            ),
          ],
        );
        addTearDown(ref.disposeContainer);
        final sender = ref.notifier(sendProvider);
        ref.redux(selectedSendingFilesProvider).dispatch(AddMessageAction(message: 'draft'));
        if (earlierFailure) {
          ref
              .redux(selectedSendingFilesProvider)
              .dispatch(AddBinaryAction(bytes: Uint8List.fromList([1]), fileType: FileType.other, fileName: 'other.bin'));
        }
        final request = sender.startSession(
          target: _createDevice(fingerprint: 'target'),
          files: ref.read(selectedSendingFilesProvider),
          background: false,
        );
        await client.prepareUploadCalled.future;
        final id = ref.read(sendProvider).keys.single;
        final ids = client.payload!.files.keys;
        final fileId = ids.first;
        client.prepareUploadResponse.complete(
          PrepareUploadResult(
            statusCode: 200,
            response: PrepareUploadResponseDto(sessionId: 'remote', files: {for (final id in ids) id: 'token-$id'}),
          ),
        );
        await started.future;
        if (earlierFailure) {
          expect(ids, hasLength(2));
          events.add(HttpUploadFileFailedEvent(fileId: ids.last, error: '[500] Failed to save cancel.txt'));
        }
        events.add(HttpUploadFileStartedEvent(fileId: fileId));
        await Future<void>.delayed(Duration.zero);
        expect(ref.read(fileTransferProvider).getStatus(sessionId: id, fileId: fileId), FileStatus.sending);
        if (viaResponse) {
          events.add(HttpUploadReceiverCanceledEvent(fileId: fileId));
        } else {
          sender.onRemoteCancel(remoteSessionId: 'remote', ip: '192.168.1.2');
        }
        events.add(HttpUploadFileFailedEvent(fileId: fileId, error: 'Upload cancelled'));
        await events.close();
        await request;
        expect(ref.read(sendProvider)[id]?.status, SessionStatus.canceledByReceiver);
        expect(ref.read(sendProvider)[id]?.files[fileId]?.errorMessage, isNull);
        expect(ref.read(fileTransferProvider).getStatus(sessionId: id, fileId: fileId), FileStatus.canceled);
        await Future<void>.delayed(Duration.zero);
        if (earlierFailure) {
          expect(ref.read(fileTransferProvider).getStatus(sessionId: id, fileId: ids.last), FileStatus.failed);
          expect(ref.read(sendProvider)[id]!.files[ids.last]!.errorMessage, '[500] Failed to save cancel.txt');
          expect(ref.read(receiveHistoryProvider).singleWhere((entry) => entry.id == ids.last).outgoingFileStatus, 'failed');
        }
        expect(ref.read(receiveHistoryProvider).singleWhere((entry) => entry.id == fileId).outgoingFileStatus, 'canceled');
        sender.archiveCompletedSessions();
        await Future<void>.delayed(Duration.zero);
        expect(ref.read(sendProvider), isEmpty);
        expect(ref.read(fileTransferProvider).getData(), isEmpty);
        expect(ref.read(selectedSendingFilesProvider), isEmpty);
        final archived = ref.read(receiveHistoryProvider).singleWhere((entry) => entry.id == fileId);
        expect(archived.batchId, id);
        expect(archived.outgoingStatus, 'canceledByReceiver');
        expect(archived.outgoingFileStatus, 'canceled');
        expect(archived.isOutgoing, isTrue);
        expect(archived.senderAlias, 'Nice Banana');
      },
    );
  }

  for (final outcome in ['completed', 'canceled', 'unverified']) {
    test('mobile recipient memory only follows an actual successful authenticated transfer: $outcome', () async {
      debugDefaultTargetPlatformOverride = TargetPlatform.android;
      addTearDown(() => debugDefaultTargetPlatformOverride = null);
      final client = _HttpClient();
      final persistence = MockPersistenceService();
      when(persistence.getDesktopRecipients()).thenReturn(['previous']);
      final events = StreamController<HttpUploadEvent>();
      final started = Completer<void>();
      final ref = RefenaContainer(
        overrides: [
          tvProvider.overrideWithValue(false),
          persistenceProvider.overrideWithValue(persistence),
          settingsProvider.overrideWithNotifier((ref) => _TestSettingsService(persistence)),
          httpProvider.overrideWithBuilder((_) => NativePeerTransport(_HttpClientCollection(client))),
          deviceFullInfoProvider.overrideWithBuilder((_) => _createDevice(fingerprint: 'self')),
          parentIsolateProvider.overrideWithReducer(
            notifier: (_) => IsolateController(initialState: ParentIsolateState.initial(_SyncState())),
            reducer: {
              IsolateDiscoveryReportOutboundAction: null,
              IsolateHttpUploadCancelAction: null,
              IsolateHttpUploadFilesAction: (state) {
                started.complete();
                return (state, IsolateHttpUploadActionResult(taskId: 1, events: events.stream));
              },
            },
          ),
        ],
      );
      addTearDown(ref.disposeContainer);
      final target = _createDevice(fingerprint: 'target').copyWith(https: outcome != 'unverified');
      ref.redux(selectedSendingFilesProvider).dispatch(AddMessageAction(message: 'actual transfer'));
      final sender = ref.notifier(sendProvider);
      final request = sender.startSession(target: target, files: ref.read(selectedSendingFilesProvider), background: false);
      await client.prepareUploadCalled.future;
      final id = ref.read(sendProvider).keys.single;
      final fileId = client.payload!.files.keys.single;
      client.prepareUploadResponse.complete(
        PrepareUploadResult(
          statusCode: 200,
          response: PrepareUploadResponseDto(sessionId: 'remote', files: {fileId: 'token'}),
        ),
      );
      await started.future;
      events.add(HttpUploadFileStartedEvent(fileId: fileId));
      if (outcome == 'canceled') {
        events.add(HttpUploadReceiverCanceledEvent(fileId: fileId));
      } else {
        events.add(HttpUploadFileFinishedEvent(fileId: fileId));
      }
      await events.close();
      await request;
      await Future<void>.delayed(Duration.zero);
      if (outcome == 'canceled') {
        expect(ref.read(sendProvider)[id]?.status, SessionStatus.canceledByReceiver);
        expect(ref.read(desktopRecipientProvider).fingerprints, {'previous'});
        verifyNever(persistence.setDesktopRecipients(any));
      } else {
        expect(ref.read(sendProvider)[id]?.status, SessionStatus.finished);
        final expected = outcome == 'unverified' ? <String>[] : ['target'];
        expect(ref.read(desktopRecipientProvider).fingerprints, expected.toSet());
        verify(persistence.setDesktopRecipients(expected)).called(1);
      }
    });
  }

  test('a silent upload worker terminates instead of leaving files queued forever', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.windows;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
    final client = _HttpClient();
    final events = StreamController<HttpUploadEvent>();
    final persistence = MockPersistenceService();
    final ref = RefenaContainer(
      overrides: [
        sendProvider.overrideWithNotifier((_) => SendNotifier(uploadIdleTimeout: const Duration(milliseconds: 20))),
        persistenceProvider.overrideWithValue(persistence),
        settingsProvider.overrideWithNotifier((ref) => _TestSettingsService(persistence)),
        httpProvider.overrideWithBuilder((_) => NativePeerTransport(_HttpClientCollection(client))),
        deviceFullInfoProvider.overrideWithBuilder((_) => _createDevice(fingerprint: 'self')),
        parentIsolateProvider.overrideWithReducer(
          notifier: (_) => IsolateController(initialState: ParentIsolateState.initial(_SyncState())),
          reducer: {
            IsolateDiscoveryReportOutboundAction: null,
            IsolateHttpUploadCancelAction: null,
            IsolateHttpUploadFilesAction: (state) => (state, IsolateHttpUploadActionResult(taskId: 1, events: events.stream)),
          },
        ),
      ],
    );
    addTearDown(ref.disposeContainer);
    final sender = ref.notifier(sendProvider);
    ref.redux(selectedSendingFilesProvider).dispatch(AddMessageAction(message: 'test'));
    final request = sender.startSession(
      target: _createDevice(fingerprint: 'target'),
      files: ref.read(selectedSendingFilesProvider),
      background: false,
    );
    await client.prepareUploadCalled.future;
    final id = ref.read(sendProvider).keys.single;
    final fileId = client.payload!.files.keys.single;
    client.prepareUploadResponse.complete(
      PrepareUploadResult(
        statusCode: 200,
        response: PrepareUploadResponseDto(sessionId: 'remote', files: {fileId: 'token'}),
      ),
    );
    await request.timeout(const Duration(seconds: 3));
    await events.close();
    expect(ref.read(sendProvider)[id]?.status, SessionStatus.finishedWithErrors);
    expect(ref.read(fileTransferProvider).getStatus(sessionId: id, fileId: fileId), FileStatus.failed);
    expect(client.canceledSessions, ['remote']);
    expect(ref.read(sendProvider)[id]?.files[fileId]?.token, isNull);
  });

  for (final text in ['Hello, 你好 👋', 'a' * 16384, 'a' * 105000, '中' * 6000]) {
    final bytes = utf8.encode(text);
    test('inline preview is bounded without losing ${bytes.length} bytes of text', () async {
      final client = _HttpClient();
      final ref = RefenaContainer(
        overrides: [
          settingsProvider.overrideWithNotifier((ref) => _TestSettingsService(MockPersistenceService())),
          httpProvider.overrideWithBuilder((_) => NativePeerTransport(_HttpClientCollection(client))),
          deviceFullInfoProvider.overrideWithBuilder((_) => _createDevice(fingerprint: 'self')),
          parentIsolateProvider.overrideWithReducer(
            notifier: (_) => IsolateController(initialState: ParentIsolateState.initial(_SyncState())),
            reducer: {IsolateDiscoveryReportOutboundAction: null},
          ),
        ],
      );
      addTearDown(ref.disposeContainer);
      final session = ref
          .notifier(sendProvider)
          .startSession(
            target: _createDevice(fingerprint: 'target'),
            files: [
              CrossFile(
                name: 'message.txt',
                fileType: FileType.text,
                size: bytes.length,
                thumbnail: null,
                asset: null,
                path: null,
                bytes: bytes,
                lastModified: null,
                lastAccessed: null,
              ),
            ],
            background: true,
          );
      await client.prepareUploadCalled.future;
      final sessionId = ref.read(sendProvider).keys.single;
      final sendingFile = ref.read(sendProvider)[sessionId]!.files.values.single;
      expect(client.payload!.files.values.single.preview, bytes.length <= 16384 ? text : isNull);
      expect(sendingFile.bytes, bytes);
      expect(sendingFile.file.size, bytes.length);

      ref.notifier(sendProvider).cancelSession(sessionId);
      client.prepareUploadResponse.complete(
        const PrepareUploadResult(
          statusCode: 200,
          response: PrepareUploadResponseDto(sessionId: 'remote', files: {}),
        ),
      );
      await session;
    });
  }
}

Device _createDevice({required String fingerprint}) {
  return Device(
    signalingId: null,
    ip: '192.168.1.2',
    version: '2.1',
    port: 53317,
    https: true,
    fingerprint: fingerprint,
    alias: 'Nice Banana',
    deviceModel: 'Pixel',
    deviceType: DeviceType.mobile,
    download: false,
    channels: [HttpChannel(host: '192.168.1.2', port: 53317, https: true)],
  );
}
