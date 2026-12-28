import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:localsend_app/feature/transfer/application/receive_prompt.dart';
import 'package:localsend_app/feature/transfer/application/server_session_owner.dart';
import 'package:localsend_app/feature/transfer/application/transfer_feedback.dart';
import 'package:localsend_app/model/clipboard_host.dart';
import 'package:localsend_app/model/persistence/receive_history_entry.dart';
import 'package:localsend_app/model/state/server/receive_session_state.dart';
import 'package:localsend_app/model/state/server/receiving_file.dart';
import 'package:localsend_app/model/state/server/server_state.dart';
import 'package:localsend_app/model/state/settings_state.dart';
import 'package:localsend_app/model/transfer_notifications.dart';
import 'package:localsend_app/model/transport/peer_transport.dart';
import 'package:localsend_app/model/transport/server_transport.dart';
import 'package:localsend_app/model/transport/worker_configuration.dart';
import 'package:localsend_app/provider/clipboard_provider.dart';
import 'package:localsend_app/provider/device_info_provider.dart';
import 'package:localsend_app/provider/file_transfer_provider.dart';
import 'package:localsend_app/provider/http_provider.dart';
import 'package:localsend_app/provider/network/server/server_provider.dart';
import 'package:localsend_app/provider/next_receive_folder_provider.dart';
import 'package:localsend_app/provider/persistence_provider.dart';
import 'package:localsend_app/provider/receive_history_provider.dart';
import 'package:localsend_app/provider/selection/selected_receiving_files_provider.dart';
import 'package:localsend_app/provider/settings_provider.dart';
import 'package:localsend_app/provider/transfer_presentation_provider.dart';
import 'package:localsend_app/provider/transfer_services_provider.dart';
import 'package:localsend_app/provider/transport_provider.dart';
import 'package:localsend_app/provider/tv_provider.dart';
import 'package:localsend_app/util/notification_strings.dart';
import 'package:localsend_isolates/isolate.dart';
import 'package:localsend_isolates/model/device.dart';
import 'package:localsend_isolates/model/device_info_result.dart';
import 'package:localsend_isolates/model/dto/file_dto.dart';
import 'package:localsend_isolates/model/file_status.dart';
import 'package:localsend_isolates/model/file_type.dart';
import 'package:localsend_isolates/model/session_status.dart';
import 'package:localsend_isolates/rust/api/model.dart' as rust_model;
import 'package:localsend_isolates/util/rust.dart';
import 'package:localsend_isolates/util/transfer_notification.dart';
import 'package:mockito/mockito.dart';
import 'package:refena_flutter/refena_flutter.dart';

import '../../mocks.mocks.dart';

class _Clipboard extends Fake implements ClipboardHost {
  final writes = <Object>[];
  final checked = <Map<String, String>>[];
  final reservations = <String>[];
  bool held = false;
  @override
  bool get supportsFiles => true;
  @override
  Future<String> reserve(String localBatchId) async {
    reservations.add(localBatchId);
    return '/managed/$localBatchId';
  }

  @override
  Future<void> writeText(String text) async => writes.add(text);
  @override
  Future<void Function()> holdFiles(Map<String, String> receipts) async {
    checked.add(receipts);
    held = true;
    return () => held = false;
  }

  @override
  Future<void> writeFiles(List<String> paths) async {
    expect(held, isTrue);
    writes.add(paths);
  }
}

class _PrepareDecisions extends Fake implements ServerTransport {
  final rejected = <String>[];
  @override
  void decideUpload(String sessionId, HttpServerReceiveConfig? config) {
    expect(config, isNull);
    rejected.add(sessionId);
  }
}

class _ClosedServerTransport extends Fake implements ServerTransport {
  final declined = <String>[];
  @override
  void decideUpload(String sessionId, HttpServerReceiveConfig? config) {
    if (config == null) declined.add(sessionId);
    throw StateError('synthetic closed connector');
  }

  final canceled = <String>[];
  @override
  void cancelReceive(String sessionId) {
    canceled.add(sessionId);
    throw StateError('synthetic closed connector');
  }
}

class _PinnedCancel extends Fake implements PinnedPeerTransport {
  final canceled = <String>[];
  @override
  Future<void> cancel(String id) async {
    canceled.add(id);
    throw StateError('synthetic offline peer');
  }
}

class _PeerCancel extends Fake implements PeerTransport {
  final pinned = _PinnedCancel();
  final targets = <String>[];
  @override
  PinnedPeerTransport pinnedTo(Device target) {
    targets.add(target.fingerprint);
    return pinned;
  }
}

class _Notifications extends Fake implements TransferNotifications {
  final stopped = <String>[];
  @override
  void stop(String sessionId) => stopped.add(sessionId);
}

class _ExactNotices extends Fake implements TransferNotifications {
  final receivingStarts = <String>[];

  @override
  bool get shouldUpdate => false;
  @override
  void start({required String sessionId, required bool receiving}) {
    if (receiving) receivingStarts.add(sessionId);
  }

  @override
  void stop(String sessionId) {}
}

class _RecordingPresentation extends Fake implements TransferPresentation {
  final prompts = <ViewProvider<ReceivePageVm>>[];
  final completions = <ReceiveCompletion>[];
  final progress = <String>[];
  int invalidSelections = 0;
  int confirmationFailures = 0;

  @override
  void showReceiveConfirmationFailure() => confirmationFailures++;

  @override
  void showInvalidReceiveSelection() => invalidSelections++;
  @override
  bool showReceivePrompt(ViewProvider<ReceivePageVm> prompt, {required bool inWorkspace}) {
    prompts.add(prompt);
    return true;
  }

  @override
  void showReceiveCompletion(ReceiveCompletion completion) => completions.add(completion);
  @override
  void showQuickReceiveProgress(String sessionId) => progress.add(sessionId);
  @override
  void showAcceptedReceiveProgress(String sessionId, {required bool inWorkspace}) => progress.add(sessionId);
  @override
  void closeReceiveOptions(String sessionId) {}
}

class _NoWorkerConfiguration extends Fake implements WorkerConfiguration {
  @override
  void updateServer({
    required String alias,
    required int port,
    required bool https,
    required bool serverRunning,
    required bool download,
    required bool ifChanged,
  }) {}
}

class _PromptServer extends ServerService {
  final accepted = <String>[];
  final acceptedFiles = <Map<String, String>>[];
  final declined = <String>[];
  final closed = <String>[];
  ServerState? get fixtureState => state;
  void replace(ServerState? next) => state = next;

  @override
  Future<void> acceptFileRequest(String sessionId, Map<String, String> fileNameMap) async {
    accepted.add(sessionId);
    acceptedFiles.add(Map.of(fileNameMap));
  }

  @override
  void declineFileRequest(String sessionId) => declined.add(sessionId);
  @override
  void closeSession(String sessionId) => closed.add(sessionId);
}

class _Sync extends Fake implements SyncState {}

class _Settings extends Fake implements SettingsState {
  _Settings({this.autoAccept = true});
  final bool autoAccept;
  @override
  String? get destination => null;
  @override
  bool get quickSave => autoAccept;
  @override
  bool get quickSaveFromFavorites => false;
  @override
  bool get saveToGallery => false;
}

class _TestSettings extends SettingsService {
  _TestSettings(super.persistence, {this.autoAccept = true});
  final bool autoAccept;
  @override
  SettingsState init() => _Settings(autoAccept: autoAccept);
}

class _UnavailablePresentation extends Fake implements TransferPresentation {
  final prompts = <ViewProvider<ReceivePageVm>>[];
  int destinationErrors = 0;

  @override
  bool showReceivePrompt(ViewProvider<ReceivePageVm> prompt, {required bool inWorkspace}) {
    expect(inWorkspace, true);
    prompts.add(prompt);
    return false;
  }

  @override
  void showReceiveDestinationError() => destinationErrors++;
}

class _DecisionObserver extends RefenaObserver {
  final decisions = <IsolateHttpServerPrepareUploadDecisionAction>[];
  @override
  void handleEvent(RefenaEvent event) {
    if (event case ActionDispatchedEvent(action: final IsolateHttpServerPrepareUploadDecisionAction action)) decisions.add(action);
  }
}

HttpServerPrepareUploadEvent request(String id, {String? name, FileType type = FileType.other}) => HttpServerPrepareUploadEvent(
  sessionId: id,
  ip: '127.0.0.1',
  info: Device.empty.copyWith(
    alias: id,
    version: '2.2',
    fingerprint: id,
    port: 53317,
    https: false,
    download: false,
    ip: '127.0.0.1',
    channels: const [],
  ),
  senderFingerprint: id,
  files: {
    'same-file-id': FileDto(id: 'same-file-id', fileName: name ?? '$id.bin', size: 1, fileType: type, hash: null, preview: null, metadata: null),
  },
);

ReceiveSessionState _receivingFiles(List<String> ids) => ReceiveSessionState(
  sessionId: 'a',
  status: SessionStatus.sending,
  sender: request('a').info,
  senderAlias: 'a',
  files: {
    for (final id in ids)
      id: ReceivingFile(
        file: FileDto(id: id, fileName: '$id.bin', size: 4, fileType: FileType.other, hash: null, preview: null, metadata: null),
        token: 'fixture',
        desiredName: '$id.bin',
        path: null,
        savedToGallery: false,
        errorMessage: null,
      ),
  },
  startTime: null,
  endTime: null,
  destinationDirectory: 'fixture',
  cacheDirectory: 'fixture-cache',
  saveToGallery: false,
  createdDirectories: {},
);

({RefenaContainer ref, _DecisionObserver observer, _RecordingPresentation presentation}) _quickSaveFixture(DeviceType deviceType) {
  final persistence = MockPersistenceService();
  when(persistence.getFavorites()).thenReturn([]);
  when(persistence.getDeviceNicknames()).thenReturn({});
  when(persistence.getReceiveHistory()).thenReturn([]);
  when(persistence.isSaveToHistory()).thenReturn(true);
  final observer = _DecisionObserver();
  final presentation = _RecordingPresentation();
  final ref = RefenaContainer(
    observers: [observer],
    overrides: [
      persistenceProvider.overrideWithValue(persistence),
      settingsProvider.overrideWithNotifier((_) => _TestSettings(persistence)),
      tvProvider.overrideWithValue(false),
      transferPresentationProvider.overrideWithValue(presentation),
      transferNotificationsProvider.overrideWithValue(_ExactNotices()),
      deviceInfoProvider.overrideWithBuilder(
        (_) => DeviceInfoResult(deviceType: deviceType, deviceModel: 'test', androidSdkInt: deviceType == DeviceType.mobile ? 33 : null),
      ),
      parentIsolateProvider.overrideWithReducer(
        notifier: (_) => IsolateController(initialState: ParentIsolateState.initial(_Sync())),
        reducer: {IsolateHttpServerPrepareUploadDecisionAction: null},
      ),
    ],
  );
  addTearDown(ref.disposeContainer);
  return (ref: ref, observer: observer, presentation: presentation);
}

void main() {
  setUp(() {
    debugDefaultTargetPlatformOverride = TargetPlatform.windows;
    TransferNotification.init(notificationStrings);
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
  });

  test('prepare directory completion from retired generation cannot claim a new pending request even if IDs coincide', () async {
    final persistence = MockPersistenceService();
    when(persistence.getFavorites()).thenReturn([]);
    when(persistence.getDeviceNicknames()).thenReturn({});
    final observer = _DecisionObserver();
    final ref = RefenaContainer(
      observers: [observer],
      overrides: [
        persistenceProvider.overrideWithValue(persistence),
        settingsProvider.overrideWithNotifier((_) => _TestSettings(persistence)),
        deviceInfoProvider.overrideWithBuilder((_) => DeviceInfoResult(deviceType: DeviceType.desktop, deviceModel: 'test', androidSdkInt: null)),
        parentIsolateProvider.overrideWithReducer(
          notifier: (_) => IsolateController(initialState: ParentIsolateState.initial(_Sync())),
          reducer: {IsolateHttpServerPrepareUploadDecisionAction: null},
        ),
      ],
    );
    addTearDown(ref.disposeContainer);
    const emptyServer = ServerState(alias: 'receiver', port: 53317, https: false, session: null, web: null);
    ServerState? state = emptyServer;
    final old = Completer<String>();
    final next = Completer<String>();
    final oldReached = Completer<void>();
    final nextReached = Completer<void>();
    var calls = 0;
    final receiver = bindIncomingReceiveWorkflow(
      ref,
      owner: ServerSessionStateOwner(readState: () => state, writeState: (value) => state = value),
      resolveCacheDirectory: () async => '/cache',
      resolveDestinationDirectory: () {
        if (calls++ == 0) {
          oldReached.complete();
          return old.future;
        }
        nextReached.complete();
        return next.future;
      },
    );
    addTearDown(() {
      final id = state?.session?.sessionId;
      if (id != null) receiver.closeSession(id);
    });
    final first = receiver.onPrepareUpload(request('reused-id'));
    await oldReached.future;
    expect(receiver.hasPendingPrepare, isTrue);
    receiver.invalidatePendingPrepare();
    expect(receiver.hasPendingPrepare, isFalse);
    state = emptyServer.copyWith(alias: 'new-generation');
    final second = receiver.onPrepareUpload(request('reused-id'));
    await nextReached.future;
    old.complete('/old-generation');
    await first;
    expect(receiver.hasPendingPrepare, isTrue);
    expect(state?.session, isNull);
    expect(observer.decisions, isEmpty);
    next.complete('/new-generation');
    await second;
    expect(receiver.hasPendingPrepare, isFalse);
    expect(state?.session?.destinationDirectory, '/new-generation');
    expect(observer.decisions, hasLength(1));
    expect(observer.decisions.single.config?.destinationDirectory, '/new-generation');
  });
  test('old prompt callbacks from A cannot accept, decline or close B with the same session ID', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    final persistence = MockPersistenceService();
    when(persistence.getFavorites()).thenReturn([]);
    when(persistence.getDeviceNicknames()).thenReturn({});
    final presentation = _RecordingPresentation();
    final server = _PromptServer();
    final ref = RefenaContainer(
      observers: [_DecisionObserver()],
      overrides: [
        persistenceProvider.overrideWithValue(persistence),
        settingsProvider.overrideWithNotifier((_) => _TestSettings(persistence, autoAccept: false)),
        transferPresentationProvider.overrideWithValue(presentation),
        transferNotificationsProvider.overrideWithValue(_ExactNotices()),
        tvProvider.overrideWithValue(false),
        serverProvider.overrideWithNotifier((_) => server),
        workerConfigurationProvider.overrideWithValue(_NoWorkerConfiguration()),
      ],
    );
    addTearDown(ref.disposeContainer);
    ref.notifier(serverProvider);
    const empty = ServerState(alias: 'A', port: 53317, https: false, session: null, web: null);
    server.replace(empty);
    final folder = ref.notifier(nextReceiveFolderProvider);
    final initial = await folder.choose(Directory.current.path);
    final resolving = Completer<String>();
    final receiver = bindIncomingReceiveWorkflow(
      ref,
      owner: ServerSessionStateOwner(readState: () => server.fixtureState, writeState: server.replace),
      resolveCacheDirectory: () async => '/cache',
      resolveDestinationDirectory: () => resolving.future,
    );
    await receiver.onPrepareUpload(request('same-id'));
    final oldProvider = presentation.prompts.single;
    final old = ref.read(oldProvider);
    expect(old.status, SessionStatus.waiting);
    expect(old.destinationDirectory, initial.path);
    final pendingRestore = old.restoreDefaultFolder!();
    receiver.invalidatePendingPrepare();
    server.replace(empty.copyWith(alias: 'B'));
    await receiver.onPrepareUpload(request('same-id'));
    expect(presentation.prompts, hasLength(2));
    resolving.complete('/destination');
    await pendingRestore;
    expect(server.fixtureState?.session?.destinationDirectory, initial.path);
    expect(ref.read(nextReceiveFolderProvider), initial);
    old.onAccept();
    old.onDecline();
    old.onClose();
    expect(server.accepted, isEmpty);
    expect(presentation.progress, isEmpty);
    expect(server.declined, isEmpty);
    expect(server.closed, isEmpty);
    expect(ref.read(oldProvider).status, isNull);
    expect(old.isCurrentRequest, isFalse);
    expect(old.currentStatus, isNull);
    var oldDismissed = false;
    expect(old.tryAccept({'same-file-id': 'old.bin'}, beforeAccept: () => oldDismissed = true), isFalse);
    expect(oldDismissed, isFalse);
    final current = ref.read(presentation.prompts.last);
    expect(current.isCurrentRequest, isTrue);
    // A new choice for the very same directory belongs to a later offer.
    final subsequent = await folder.choose(Directory.current.path);
    await current.restoreDefaultFolder!();
    expect(server.fixtureState?.session?.destinationDirectory, '/destination');
    expect(ref.read(nextReceiveFolderProvider), subsequent);
    current.onDecline();
    expect(server.declined, ['same-id']);

    // A current canceled-by-sender prompt must still be able to close itself.
    receiver.onPrepareUploadAborted(HttpServerPrepareUploadAbortedEvent(sessionId: 'same-id'));
    expect(server.fixtureState?.session?.status, SessionStatus.canceledBySender);
    expect(current.status, SessionStatus.waiting);
    expect(current.currentStatus, SessionStatus.canceledBySender);
    // An unattached ViewProvider test read is cached until remounted. The
    // actual owner state and a fresh presentation must both show canceled;
    // even the callback captured while this same request waited can close.
    ref.dispose(presentation.prompts.last);
    final canceled = ref.read(presentation.prompts.last);
    expect(canceled.status, SessionStatus.canceledBySender);
    current.onClose();
    expect(server.closed, ['same-id']);
  });

  test('an executable labeled as a photo requires review and retains only explicit file selections', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    final persistence = MockPersistenceService();
    when(persistence.getFavorites()).thenReturn([]);
    when(persistence.getDeviceNicknames()).thenReturn({});
    final presentation = _RecordingPresentation();
    final server = _PromptServer();
    final ref = RefenaContainer(
      overrides: [
        persistenceProvider.overrideWithValue(persistence),
        settingsProvider.overrideWithNotifier((_) => _TestSettings(persistence)),
        transferPresentationProvider.overrideWithValue(presentation),
        transferNotificationsProvider.overrideWithValue(_ExactNotices()),
        tvProvider.overrideWithValue(false),
        serverProvider.overrideWithNotifier((_) => server),
        workerConfigurationProvider.overrideWithValue(_NoWorkerConfiguration()),
      ],
    );
    addTearDown(ref.disposeContainer);
    ref.notifier(serverProvider);
    server.replace(const ServerState(alias: 'A', port: 53317, https: false, session: null, web: null));
    final receiver = bindIncomingReceiveWorkflow(
      ref,
      owner: ServerSessionStateOwner(readState: () => server.fixtureState, writeState: server.replace),
      resolveCacheDirectory: () async => '/cache',
      resolveDestinationDirectory: () async => '/destination',
    );
    await receiver.onPrepareUpload(request('a', name: 'photo.jpg.exe', type: FileType.image));
    expect(server.accepted, isEmpty);
    final prompt = ref.read(presentation.prompts.single);
    final selection = ref.notifier(selectedReceivingFilesProvider);
    selection.rename('same-file-id', 'my-renamed.bin');
    selection.select(const FileDto(id: 'stale', fileName: 'stale.bin', size: 1, fileType: FileType.other, hash: null, preview: null, metadata: null));

    prompt.onAccept();
    expect(server.accepted, isEmpty);
    expect(presentation.progress, isEmpty);
    expect(server.fixtureState?.session?.status, SessionStatus.waiting);
    expect(ref.read(selectedReceivingFilesProvider), {'same-file-id': 'my-renamed.bin'});

    expect(
      prompt.tryAccept(
        ref.read(selectedReceivingFilesProvider),
        beforeAccept: () {
          // A synchronous route observer changes selection as the prompt closes.
          // The exact accepted snapshot must not be re-read after dismissal.
          selection.setFiles([]);
        },
      ),
      isTrue,
    );
    expect(server.accepted, ['a']);
    expect(server.acceptedFiles.single, {'same-file-id': 'my-renamed.bin'});
    expect(presentation.progress, ['a']);
  });

  for (final invalid in <Map<String, String>>[
    {},
    {'stale': 'stale.bin'},
    {'same-file-id': 'a.bin', 'stale': 'stale.bin'},
  ]) {
    test('direct malformed ordinary receive decision releases only its pending request: $invalid', () async {
      debugDefaultTargetPlatformOverride = TargetPlatform.android;
      final persistence = MockPersistenceService();
      when(persistence.getFavorites()).thenReturn([]);
      when(persistence.getDeviceNicknames()).thenReturn({});
      final observer = _DecisionObserver();
      final presentation = _RecordingPresentation();
      final ref = RefenaContainer(
        observers: [observer],
        overrides: [
          transferPresentationProvider.overrideWithValue(presentation),
          persistenceProvider.overrideWithValue(persistence),
          settingsProvider.overrideWithNotifier((_) => _TestSettings(persistence, autoAccept: false)),
          transferNotificationsProvider.overrideWithValue(_ExactNotices()),
          deviceInfoProvider.overrideWithBuilder((_) => DeviceInfoResult(deviceType: DeviceType.mobile, deviceModel: 'synthetic', androidSdkInt: 33)),
          tvProvider.overrideWithValue(false),
          parentIsolateProvider.overrideWithReducer(
            notifier: (_) => IsolateController(initialState: ParentIsolateState.initial(_Sync())),
            reducer: {IsolateHttpServerPrepareUploadDecisionAction: null},
          ),
        ],
      );
      addTearDown(ref.disposeContainer);
      ServerState? state = const ServerState(alias: 'receiver', port: 53317, https: false, session: null, web: null);
      final receiver = bindIncomingReceiveWorkflow(
        ref,
        owner: ServerSessionStateOwner(readState: () => state, writeState: (next) => state = next),
        resolveCacheDirectory: () async => '/cache',
        resolveDestinationDirectory: () async => '/destination',
      );
      await receiver.onPrepareUpload(request('a'));
      expect(state?.session?.status, SessionStatus.waiting);
      await receiver.acceptFileRequest('a', invalid);
      expect(observer.decisions.map((d) => d.sessionId), ['a']);
      expect(observer.decisions.single.config, isNull);
      expect(state?.session, isNull);
      expect(ref.read(fileTransferProvider).getData(), isEmpty);
      expect(presentation.progress, isEmpty);
      expect(presentation.invalidSelections, 1);

      await receiver.onPrepareUpload(request('b'));
      expect(state?.session?.sessionId, 'b');
      await receiver.acceptFileRequest('a', invalid);
      expect(observer.decisions, hasLength(1));
      expect(state?.session?.sessionId, 'b');
      expect(state?.session?.status, SessionStatus.waiting);
      await receiver.acceptFileRequest('b', {'same-file-id': 'renamed-b.bin'});
      expect(observer.decisions.map((d) => d.sessionId), ['a', 'b']);
      expect(observer.decisions.last.config?.fileNameMap, {'same-file-id': 'renamed-b.bin'});
      expect(state?.session?.status, SessionStatus.sending);
    });
  }

  for (final complete in [true, false]) {
    test('only a full inline preview permits an empty acceptance: complete=$complete', () async {
      debugDefaultTargetPlatformOverride = TargetPlatform.android;
      final persistence = MockPersistenceService();
      when(persistence.getFavorites()).thenReturn([]);
      when(persistence.getDeviceNicknames()).thenReturn({});
      when(persistence.getReceiveHistory()).thenReturn([]);
      when(persistence.isSaveToHistory()).thenReturn(true);
      when(persistence.setReceiveHistory(any)).thenAnswer((_) async {});
      final observer = _DecisionObserver();
      final presentation = _RecordingPresentation();
      final ref = RefenaContainer(
        observers: [observer],
        overrides: [
          transferPresentationProvider.overrideWithValue(presentation),
          persistenceProvider.overrideWithValue(persistence),
          settingsProvider.overrideWithNotifier((_) => _TestSettings(persistence, autoAccept: false)),
          transferNotificationsProvider.overrideWithValue(_ExactNotices()),
          deviceInfoProvider.overrideWithBuilder((_) => DeviceInfoResult(deviceType: DeviceType.mobile, deviceModel: 'synthetic', androidSdkInt: 33)),
          tvProvider.overrideWithValue(false),
          parentIsolateProvider.overrideWithReducer(
            notifier: (_) => IsolateController(initialState: ParentIsolateState.initial(_Sync())),
            reducer: {IsolateHttpServerPrepareUploadDecisionAction: null},
          ),
        ],
      );
      addTearDown(ref.disposeContainer);
      ServerState? state = const ServerState(alias: 'receiver', port: 53317, https: false, session: null, web: null);
      final receiver = bindIncomingReceiveWorkflow(
        ref,
        owner: ServerSessionStateOwner(readState: () => state, writeState: (next) => state = next),
        resolveCacheDirectory: () async => '/cache',
        resolveDestinationDirectory: () async => '/destination',
      );
      final event = request('a');
      await receiver.onPrepareUpload(
        HttpServerPrepareUploadEvent(
          sessionId: event.sessionId,
          ip: event.ip,
          info: event.info,
          senderFingerprint: event.senderFingerprint,
          files: {
            'text': FileDto(
              id: 'text',
              fileName: 'hello.txt',
              size: complete ? 5 : 10,
              fileType: FileType.text,
              hash: null,
              preview: 'hello',
              metadata: null,
            ),
          },
        ),
      );
      expect(state?.session?.message, complete ? 'hello' : null);
      if (complete) {
        expect(presentation.prompts, isEmpty);
        expect(observer.decisions.single.config?.inlineMessage, 'hello');
        receiver.onPrepareUploadAborted(HttpServerPrepareUploadAbortedEvent(sessionId: 'a'));
        if (ref.read(receiveHistoryProvider).isEmpty) {
          await ref.stream(receiveHistoryProvider).firstWhere((event) => event.next.isNotEmpty).timeout(const Duration(seconds: 2));
        }
        final withdrawn = ref.read(receiveHistoryProvider).single;
        expect(withdrawn.incomingOutcome, ReceiveOutcome.canceledBySender);
        expect(withdrawn.fileName, isEmpty);
        expect(withdrawn.isMessage, isTrue);
        expect(ref.read(currentReceiveBatchProvider), isEmpty);
        expect(presentation.prompts, isEmpty);
      } else {
        await receiver.acceptFileRequest('a', {});
      }
      expect(observer.decisions.single.sessionId, 'a');
      expect(observer.decisions.single.config?.fileNameMap, complete ? isEmpty : isNull);
      expect(presentation.invalidSelections, complete ? 0 : 1);
      expect(state?.session, isNull);
    });
  }

  test('clipboard completion tracks original batch, does not consume next folder or write a partial list', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    final host = _Clipboard();
    final persistence = MockPersistenceService();
    when(persistence.isSaveToHistory()).thenReturn(true);
    when(persistence.getClipboardPeers()).thenReturn({'known'});
    when(persistence.setClipboardPeers(any)).thenAnswer((_) async {});
    final presentation = _RecordingPresentation();
    final observer = _DecisionObserver();
    final ref = RefenaContainer(
      observers: [observer],
      overrides: [
        clipboardHostProvider.overrideWithValue(host),
        persistenceProvider.overrideWithValue(persistence),
        transferPresentationProvider.overrideWithValue(presentation),
        transferNotificationsProvider.overrideWithValue(_ExactNotices()),
        tvProvider.overrideWithValue(false),
        settingsProvider.overrideWithNotifier((_) => _TestSettings(persistence, autoAccept: false)),
        deviceInfoProvider.overrideWithBuilder((_) => DeviceInfoResult(deviceType: DeviceType.mobile, deviceModel: 'test', androidSdkInt: 33)),
        parentIsolateProvider.overrideWithReducer(
          notifier: (_) => IsolateController(initialState: ParentIsolateState.initial(_Sync())),
          reducer: {IsolateHttpServerPrepareUploadDecisionAction: null},
        ),
      ],
    );
    addTearDown(ref.disposeContainer);
    ServerState? state = const ServerState(alias: 'Kaze', port: 53317, https: true, session: null, web: null);
    final control = ref.notifier(clipboardPeersProvider);
    Future<void> renewGrant() async {
      await control.setEnabled('known', false);
      await control.setEnabled('known', true);
      expect(ref.read(clipboardPeersProvider).enabled, contains('known'));
    }

    var toggleDuringLookup = false;
    final workflow = bindIncomingReceiveWorkflow(
      ref,
      owner: ServerSessionStateOwner(readState: () => state, writeState: (v) => state = v),
      resolveCacheDirectory: () async {
        if (toggleDuringLookup) await renewGrant();
        return '/cache';
      },
      resolveDestinationDirectory: () async => throw StateError('Unexpected ordinary destination'),
    );
    final next = await ref.notifier(nextReceiveFolderProvider).choose(Directory.current.path);
    const metadata = FileMetadata(lastModified: null, lastAccessed: null, kazeClipboard: true);
    HttpServerPrepareUploadEvent offer(Map<String, FileDto> files) => HttpServerPrepareUploadEvent(
      sessionId: 'same',
      info: Device.empty.copyWith(alias: 'Sender', fingerprint: 'body', https: true),
      ip: '127.0.0.1',
      senderFingerprint: 'known',
      files: files,
    );
    await workflow.onPrepareUpload(
      offer({
        'm': const FileDto(id: 'm', fileName: 'note.txt', size: 4, fileType: FileType.text, hash: null, preview: 'text', metadata: metadata),
      }),
    );
    final inline = observer.decisions.single.config!;
    expect(host.writes, isEmpty);
    workflow.onSessionEnd(
      HttpServerSessionEndEvent(
        sessionId: 'same',
        localBatchId: inline.localBatchId,
        reason: ServerSessionEndReason.finished,
        inlineReceipt: (message: 'text', senderAlias: 'Sender'),
      ),
    );
    await Future<void>.delayed(Duration.zero);
    expect(host.writes, ['text']);
    expect(presentation.prompts, isEmpty);

    // A valid POSIX name can still be ineligible for the retention receipt.
    await workflow.onPrepareUpload(
      offer({
        'bad': const FileDto(id: 'bad', fileName: 'draft?.pdf', size: 23, fileType: FileType.other, hash: null, preview: null, metadata: metadata),
      }),
    );
    expect(observer.decisions.last.config, isNull);
    expect(presentation.invalidSelections, 1);
    expect(host.reservations, isEmpty);
    expect(ref.read(nextReceiveFolderProvider), next);

    final files = {
      for (final id in ['a', 'b'])
        id: FileDto(id: id, fileName: '$id.pdf', size: 23, fileType: FileType.other, hash: null, preview: null, metadata: metadata),
    };
    toggleDuringLookup = true;
    await workflow.onPrepareUpload(offer(files));
    expect(observer.decisions.last.config, isNull);
    expect(host.reservations, isEmpty);
    toggleDuringLookup = false;
    await workflow.onPrepareUpload(offer(files));
    final cfg = observer.decisions.last.config!;
    expect(cfg.clipboardFiles, isTrue);
    expect(host.reservations, [cfg.localBatchId]);
    expect(cfg.saveToGallery, isFalse);
    expect(cfg.destinationDirectory, '/managed/${cfg.localBatchId}');
    final paths = [for (final file in files.values) '${cfg.destinationDirectory}/${file.fileName}'];
    for (final file in files.values.toList().reversed) {
      workflow.onFileUpload(HttpServerFileUploadEvent(sessionId: 'same', fileId: file.id, file: file, localBatchId: cfg.localBatchId));
      final path = '${cfg.destinationDirectory}/${file.fileName}';
      await workflow.onFileUploadResult(
        HttpServerFileUploadResultEvent(
          sessionId: 'same',
          fileId: file.id,
          path: path,
          savedToGallery: false,
          error: null,
          receipt: HttpServerPublicationReceipt(
            localBatchId: cfg.localBatchId,
            senderAlias: 'Sender',
            fileName: file.fileName,
            fileSize: file.size,
            fileType: file.fileType,
            timestamp: DateTime.now(),
            clipboard: (id: file.id, path: path, expiresAt: DateTime.now().add(const Duration(hours: 24))),
          ),
        ),
      );
      if (file.id == 'b') expect(host.writes, ['text']);
    }
    await Future<void>.delayed(Duration.zero);
    expect(host.checked, [
      {'a': paths.first, 'b': paths.last},
    ]);
    expect(host.writes, ['text', paths]);
    expect(host.held, isFalse);
    expect(ref.read(nextReceiveFolderProvider), next);
    await ref.redux(receiveHistoryProvider).dispatchAsync(ExpireClipboardFilesAction({paths.first}));
    final history = ref.read(receiveHistoryProvider);
    expect(history, hasLength(3));
    expect(history.singleWhere((e) => e.id == 'a').path, isNull);
    expect(history.singleWhere((e) => e.id == 'b').path, paths.last);
    expect(ref.read(currentReceiveBatchProvider).singleWhere((e) => e.id == 'a').path, isNull);
    expect(history.where((e) => e.clipboardFile && e.received), hasLength(2));

    // A new opt-in before the old receipt arrives cannot authorize the old message.
    await workflow.onPrepareUpload(
      offer({
        'm': const FileDto(id: 'm', fileName: 'note.txt', size: 4, fileType: FileType.text, hash: null, preview: 'late', metadata: metadata),
      }),
    );
    final lateMessage = observer.decisions.last.config!;
    await renewGrant();
    workflow.onSessionEnd(
      HttpServerSessionEndEvent(
        sessionId: 'same',
        localBatchId: lateMessage.localBatchId,
        reason: ServerSessionEndReason.finished,
        inlineReceipt: (message: 'late', senderAlias: 'Sender'),
      ),
    );
    await Future<void>.delayed(Duration.zero);
    expect(host.writes, ['text', paths]);
    expect(presentation.prompts, hasLength(1));
  });

  for (final (label, mime, size, preview, expectedType, expectedMessage) in <(String, String, int, String, FileType, String?)>[
    ('legacy complete', 'text', 6, '你好', FileType.text, '你好'),
    ('legacy truncated', 'text', 4, 'abc', FileType.text, null),
    ('legacy incorrect UTF8 length', 'text', 2, '你好', FileType.text, null),
    ('modern complete', 'text/plain', 6, '你好', FileType.text, '你好'),
    ('unknown preview', 'textual', 3, 'abc', FileType.other, null),
    ('binary preview', 'application/octet-stream', 3, 'abc', FileType.other, null),
  ]) {
    test('wire text compatibility respects message UI, history and exact acceptance: $label', () async {
      debugDefaultTargetPlatformOverride = TargetPlatform.android;
      final persistence = MockPersistenceService();
      when(persistence.getFavorites()).thenReturn([]);
      when(persistence.getDeviceNicknames()).thenReturn({});
      when(persistence.getReceiveHistory()).thenReturn([]);
      when(persistence.isSaveToHistory()).thenReturn(true);
      when(persistence.setReceiveHistory(any)).thenAnswer((_) async {});
      final observer = _DecisionObserver();
      final presentation = _RecordingPresentation();
      final server = _PromptServer();
      final ref = RefenaContainer(
        observers: [observer],
        overrides: [
          transferPresentationProvider.overrideWithValue(presentation),
          persistenceProvider.overrideWithValue(persistence),
          settingsProvider.overrideWithNotifier((_) => _TestSettings(persistence, autoAccept: false)),
          transferNotificationsProvider.overrideWithValue(_ExactNotices()),
          deviceInfoProvider.overrideWithBuilder((_) => DeviceInfoResult(deviceType: DeviceType.mobile, deviceModel: 'synthetic', androidSdkInt: 33)),
          tvProvider.overrideWithValue(false),
          serverProvider.overrideWithNotifier((_) => server),
          workerConfigurationProvider.overrideWithValue(_NoWorkerConfiguration()),
          parentIsolateProvider.overrideWithReducer(
            notifier: (_) => IsolateController(initialState: ParentIsolateState.initial(_Sync())),
            reducer: {IsolateHttpServerPrepareUploadDecisionAction: null},
          ),
        ],
      );
      addTearDown(ref.disposeContainer);
      ref.notifier(serverProvider);
      server.replace(const ServerState(alias: 'receiver', port: 53317, https: false, session: null, web: null));
      final receiver = bindIncomingReceiveWorkflow(
        ref,
        owner: ServerSessionStateOwner(readState: () => server.fixtureState, writeState: server.replace),
        resolveCacheDirectory: () async => '/cache',
        resolveDestinationDirectory: () async => '/destination',
      );
      final event = request('a');
      // This is the same typed conversion as the native server isolate,
      // rather than constructing an already-correct FileType in the test.
      final decoded = rust_model.FileDto(
        id: 'text',
        fileName: 'fixture.txt',
        size: BigInt.from(size),
        fileType: mime,
        preview: preview,
      ).toDart();
      await receiver.onPrepareUpload(
        HttpServerPrepareUploadEvent(
          sessionId: event.sessionId,
          ip: event.ip,
          info: event.info,
          senderFingerprint: event.senderFingerprint,
          files: {'text': decoded},
        ),
      );
      expect(server.fixtureState?.session?.message, expectedMessage);
      if (expectedMessage != null) {
        expect(presentation.prompts, isEmpty);
        expect(ref.read(receiveHistoryProvider), isEmpty);
        final config = observer.decisions.single.config!;
        expect(config.fileNameMap, isEmpty);
        expect(config.inlineMessage, expectedMessage);
        expect(config.destinationDirectory, isEmpty);
        receiver.onSessionEnd(
          HttpServerSessionEndEvent(
            sessionId: 'a',
            reason: ServerSessionEndReason.finished,
            localBatchId: config.localBatchId,
            inlineReceipt: (message: expectedMessage, senderAlias: config.senderAlias),
          ),
        );
        expect(server.fixtureState?.session?.status, SessionStatus.finished);
      }
      final prompt = ref.read(presentation.prompts.single);
      expect(prompt.status, SessionStatus.waiting);
      expect(prompt.message, expectedMessage);
      expect(prompt.files.single.fileType, expectedType);
      expect(prompt.files.single.preview, preview);

      if (expectedMessage != null) {
        // The history action is asynchronous; await its actual committed state.
        if (ref.read(receiveHistoryProvider).isEmpty) {
          await ref.stream(receiveHistoryProvider).firstWhere((event) => event.next.isNotEmpty).timeout(const Duration(seconds: 2));
        }
        final recorded = ref.read(receiveHistoryProvider).single;
        expect(recorded.isMessage, true);
        expect(recorded.fileName, expectedMessage);
        expect(recorded.fileSize, size);
        expect(ref.read(currentReceiveBatchProvider).single, recorded);
        verify(persistence.setReceiveHistory(any)).called(1);
        expect(prompt.tryAccept({}), isTrue);
        expect(observer.decisions.single.config?.fileNameMap, isEmpty);
        expect(server.closed, ['a']);
      } else {
        // Truncated and unknown previews are ordinary files, not history
        // entries or empty inline delivery. A real selected file is accepted.
        expect(ref.read(receiveHistoryProvider), isEmpty);
        expect(ref.read(currentReceiveBatchProvider), isEmpty);
        verifyNever(persistence.setReceiveHistory(any));
        await receiver.acceptFileRequest('a', {'text': 'fixture.txt'});
        expect(observer.decisions.single.config?.fileNameMap, {'text': 'fixture.txt'});
        expect(server.fixtureState?.session?.status, SessionStatus.sending);
        receiver.closeSession('a');
      }
      expect(observer.decisions.single.sessionId, 'a');
      expect(presentation.invalidSelections, 0);
    });
  }

  for (final lookupPending in [false, true]) {
    test('pending decision expiry invalidates exact receive even before folder lookup: $lookupPending', () async {
      debugDefaultTargetPlatformOverride = TargetPlatform.android;
      final persistence = MockPersistenceService();
      when(persistence.getFavorites()).thenReturn([]);
      when(persistence.getDeviceNicknames()).thenReturn({});
      final observer = _DecisionObserver();
      final presentation = _RecordingPresentation();
      final ref = RefenaContainer(
        observers: [observer],
        overrides: [
          transferPresentationProvider.overrideWithValue(presentation),
          persistenceProvider.overrideWithValue(persistence),
          settingsProvider.overrideWithNotifier((_) => _TestSettings(persistence, autoAccept: false)),
          transferNotificationsProvider.overrideWithValue(_ExactNotices()),
          deviceInfoProvider.overrideWithBuilder((_) => DeviceInfoResult(deviceType: DeviceType.mobile, deviceModel: 'synthetic', androidSdkInt: 33)),
          tvProvider.overrideWithValue(false),
          parentIsolateProvider.overrideWithReducer(
            notifier: (_) => IsolateController(initialState: ParentIsolateState.initial(_Sync())),
            reducer: {IsolateHttpServerPrepareUploadDecisionAction: null},
          ),
        ],
      );
      addTearDown(ref.disposeContainer);
      ServerState? state = const ServerState(alias: 'receiver', port: 53317, https: false, session: null, web: null);
      final reached = Completer<void>();
      final release = Completer<String>();
      var lookups = 0;
      final receiver = bindIncomingReceiveWorkflow(
        ref,
        owner: ServerSessionStateOwner(readState: () => state, writeState: (next) => state = next),
        resolveCacheDirectory: () async => '/cache',
        resolveDestinationDirectory: () {
          if (lookups++ == 0 && lookupPending) {
            reached.complete();
            return release.future;
          }
          return Future.value('/destination');
        },
      );
      final prepare = receiver.onPrepareUpload(request('a'));
      if (lookupPending) {
        await reached.future;
      } else {
        await prepare;
        expect(state?.session?.status, SessionStatus.waiting);
      }
      receiver.onSessionEnd(HttpServerSessionEndEvent(sessionId: 'a', reason: ServerSessionEndReason.expired));
      if (lookupPending) {
        release.complete('/expired-old-destination');
        await prepare;
        expect(state?.session, isNull);
        expect(presentation.prompts, isEmpty);
      } else {
        expect(state?.session?.status, SessionStatus.finishedWithErrors);
        expect(state?.session?.files.values.single.errorMessage, contains('expired'));
      }
      await receiver.acceptFileRequest('a', {'same-file-id': 'a.bin'});
      expect(observer.decisions, isEmpty);
      expect(presentation.progress, isEmpty);

      await receiver.onPrepareUpload(request('b'));
      expect(state?.session?.sessionId, 'b');
      expect(state?.session?.status, SessionStatus.waiting);
      await receiver.acceptFileRequest('b', {'same-file-id': 'b.bin'});
      expect(observer.decisions.single.sessionId, 'b');
    });
  }

  test('quick save reports the single published file after reviewing a larger offer', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    final (:ref, :observer, :presentation) = _quickSaveFixture(DeviceType.mobile);
    ServerState? state = const ServerState(alias: 'receiver', port: 53317, https: false, session: null, web: null);
    final receiver = bindIncomingReceiveWorkflow(
      ref,
      owner: ServerSessionStateOwner(readState: () => state, writeState: (next) => state = next),
      resolveCacheDirectory: () async => '/cache',
      resolveDestinationDirectory: () async => '/incoming',
    );
    final offer = request('mixed', name: 'photo.jpg.exe', type: FileType.image);
    const file = FileDto(id: 'kept', fileName: 'notes.pdf', size: 4, fileType: FileType.pdf, hash: null, preview: null, metadata: null);
    offer.files[file.id] = file;
    await receiver.onPrepareUpload(offer);
    expect(presentation.prompts, hasLength(1));
    expect(observer.decisions, isEmpty);
    await receiver.acceptFileRequest(offer.sessionId, {file.id: file.fileName});
    final batch = observer.decisions.single.config!.localBatchId;
    receiver.onFileUpload(HttpServerFileUploadEvent(sessionId: offer.sessionId, fileId: file.id, file: file, localBatchId: batch));
    await receiver.onFileUploadResult(
      HttpServerFileUploadResultEvent(
        sessionId: offer.sessionId,
        fileId: file.id,
        path: '/incoming/notes.pdf',
        savedToGallery: false,
        error: null,
        receipt: HttpServerPublicationReceipt(
          localBatchId: batch,
          senderAlias: 'Sender',
          fileName: file.fileName,
          fileSize: file.size,
          fileType: file.fileType,
          timestamp: DateTime.utc(2026),
        ),
      ),
    );
    await Future<void>.delayed(Duration.zero);
    expect(presentation.completions.single.fileCount, 1);
    expect(presentation.completions.single.filePath, '/incoming/notes.pdf');
    expect(ref.read(receiveHistoryProvider).single.id, file.id);
    expect(state?.session, isNull);
  });

  for (final latePublication in [false, true]) {
    test('old incoming result/QuickSave completion cannot claim a replacement same-ID generation (late=$latePublication)', () async {
      final (:ref, :observer, :presentation) = _quickSaveFixture(DeviceType.desktop);
      const initial = ServerState(alias: 'A', port: 53317, https: false, session: null, web: null);
      ServerState? state = initial;
      var destinations = 0;
      final receiver = bindIncomingReceiveWorkflow(
        ref,
        owner: ServerSessionStateOwner(readState: () => state, writeState: (next) => state = next),
        resolveCacheDirectory: () async => '/cache',
        resolveDestinationDirectory: () async => destinations++ == 0 ? '/a' : '/b',
      );
      await receiver.onPrepareUpload(request('same-id'));
      final aBatch = observer.decisions.single.config!.localBatchId;
      final oldResult = HttpServerFileUploadResultEvent(
        sessionId: 'same-id',
        fileId: 'same-file-id',
        path: '/a/published.bin',
        savedToGallery: false,
        error: null,
        receipt: HttpServerPublicationReceipt(
          localBatchId: aBatch,
          senderAlias: 'old-a',
          fileName: 'a.bin',
          fileType: FileType.other,
          fileSize: 1,
          timestamp: DateTime.utc(2026),
        ),
      );
      // When not late, the valid completion schedules QuickSave before B
      // replaces A and before the deferred UI effect executes.
      final completing = latePublication ? null : receiver.onFileUploadResult(oldResult);
      receiver.invalidatePendingPrepare();
      state = initial.copyWith(alias: 'B');
      await receiver.onPrepareUpload(request('same-id'));
      final bBatch = observer.decisions.last.config!.localBatchId;
      expect(bBatch, isNot(aBatch));
      receiver.onFileUploadProgress(
        HttpServerFileUploadProgressEvent(
          localBatchId: aBatch,
          sessionId: 'same-id',
          fileId: 'same-file-id',
          progress: .9,
        ),
      );
      final transfer = ref.read(fileTransferProvider);
      expect(transfer.getProgress(sessionId: 'same-id', fileId: 'same-file-id'), 0);
      for (final cancelled in [false, true]) {
        await receiver.onFileUploadResult(
          HttpServerFileUploadResultEvent(
            localBatchId: aBatch,
            sessionId: 'same-id',
            fileId: 'same-file-id',
            path: null,
            savedToGallery: false,
            error: 'retired batch',
            cancelled: cancelled,
          ),
        );
        expect(transfer.getStatus(sessionId: 'same-id', fileId: 'same-file-id'), FileStatus.queue);
      }
      receiver.onSessionEnd(
        HttpServerSessionEndEvent(
          sessionId: 'same-id',
          reason: ServerSessionEndReason.cancelled,
          localBatchId: aBatch,
          interruptedFileIds: const {'same-file-id'},
        ),
      );
      if (latePublication) {
        await receiver.onFileUploadResult(oldResult);
      } else {
        await completing;
      }
      await Future<void>.delayed(Duration.zero);
      expect(state?.session?.status, SessionStatus.sending);
      expect(state?.session?.destinationDirectory, '/b');
      expect(state?.session?.files['same-file-id']?.path, isNull);
      expect(presentation.completions, isEmpty);
      expect(ref.read(receiveHistoryProvider).single.batchId, aBatch);
    });
  }
  for (final (cacheDelay, lookupFails, replacement) in [(true, false, true), (false, true, true), (false, false, false)]) {
    test('aborted prepare cannot mutate a later request (cache delay $cacheDelay, failure $lookupFails, replacement $replacement)', () async {
      final persistence = MockPersistenceService();
      when(persistence.getFavorites()).thenReturn([]);
      when(persistence.getDeviceNicknames()).thenReturn({});
      final observer = _DecisionObserver();
      final ref = RefenaContainer(
        observers: [observer],
        overrides: [
          persistenceProvider.overrideWithValue(persistence),
          settingsProvider.overrideWithNotifier((_) => _TestSettings(persistence)),
          deviceInfoProvider.overrideWithBuilder(
            (_) => DeviceInfoResult(deviceType: DeviceType.desktop, deviceModel: 'test', androidSdkInt: null),
          ),
          parentIsolateProvider.overrideWithReducer(
            notifier: (_) => IsolateController(initialState: ParentIsolateState.initial(_Sync())),
            reducer: {IsolateHttpServerPrepareUploadDecisionAction: null},
          ),
        ],
      );
      addTearDown(ref.disposeContainer);
      ServerState? state = const ServerState(alias: 'receiver', port: 53317, https: false, session: null, web: null);
      final blocked = Completer<String>();
      final reached = Completer<void>();
      var cacheCalls = 0;
      var destinationCalls = 0;
      final receiver = bindIncomingReceiveWorkflow(
        ref,
        owner: ServerSessionStateOwner(readState: () => state, writeState: (next) => state = next),
        resolveCacheDirectory: () {
          if (cacheCalls++ == 0 && cacheDelay) {
            reached.complete();
            return blocked.future;
          }
          return Future.value('/cache');
        },
        resolveDestinationDirectory: () {
          if (destinationCalls++ == 0 && !cacheDelay) {
            reached.complete();
            return blocked.future;
          }
          return Future.value('/replacement');
        },
      );
      addTearDown(() {
        final id = state?.session?.sessionId;
        if (id != null) receiver.closeSession(id);
      });

      final a = receiver.onPrepareUpload(request('a'));
      await reached.future.timeout(const Duration(seconds: 1));
      receiver.onPrepareUploadAborted(HttpServerPrepareUploadAbortedEvent(sessionId: 'a'));
      if (replacement) {
        await receiver.onPrepareUpload(request('b'));
        expect(state?.session?.sessionId, 'b');
        expect(state?.session?.status, SessionStatus.sending);
      }
      if (lookupFails) {
        blocked.completeError(const FileSystemException('Old directory unavailable'));
      } else {
        blocked.complete('/old');
      }
      await a;

      if (replacement) {
        expect(observer.decisions.map((d) => d.sessionId), ['b']);
        expect(observer.decisions.single.config?.fileNameMap, {'same-file-id': 'b.bin'});
        expect(state?.session?.sessionId, 'b');
        expect(state?.session?.destinationDirectory, '/replacement');
        expect(ref.read(fileTransferProvider).getData().keys, ['b']);
        await receiver.acceptFileRequest('a', {'same-file-id': 'a.bin'});
        receiver.declineFileRequest('a');
        expect(observer.decisions, hasLength(1));
        expect(state?.session?.sessionId, 'b');
      } else {
        expect(observer.decisions, isEmpty);
        expect(state?.session, isNull);
        expect(ref.read(fileTransferProvider).getData(), isEmpty);
      }
    });
  }
  for (final disconnected in [false, true]) {
    test('headless receive declines only its request and releases it (disconnected=$disconnected)', () async {
      debugDefaultTargetPlatformOverride = TargetPlatform.android;
      final persistence = MockPersistenceService();
      when(persistence.getFavorites()).thenReturn([]);
      when(persistence.getDeviceNicknames()).thenReturn({});
      final observer = _DecisionObserver();
      final presentation = _UnavailablePresentation();
      final closed = _ClosedServerTransport();
      final ref = RefenaContainer(
        observers: [observer],
        overrides: [
          if (disconnected) serverTransportProvider.overrideWithValue(closed),
          transferPresentationProvider.overrideWithValue(presentation),
          persistenceProvider.overrideWithValue(persistence),
          settingsProvider.overrideWithNotifier((_) => _TestSettings(persistence, autoAccept: false)),
          tvProvider.overrideWithValue(false),
          parentIsolateProvider.overrideWithReducer(
            notifier: (_) => IsolateController(initialState: ParentIsolateState.initial(_Sync())),
            reducer: {IsolateHttpServerPrepareUploadDecisionAction: null},
          ),
        ],
      );
      addTearDown(ref.disposeContainer);
      ServerState? state = const ServerState(alias: 'receiver', port: 53317, https: false, session: null, web: null);
      var failDirectory = false;
      final receiver = bindIncomingReceiveWorkflow(
        ref,
        owner: ServerSessionStateOwner(readState: () => state, writeState: (next) => state = next),
        resolveCacheDirectory: () async => '/cache',
        resolveDestinationDirectory: () async {
          if (failDirectory) throw const FileSystemException('unavailable');
          return '/destination';
        },
      );
      await receiver.onPrepareUpload(request('a'));
      expect(presentation.prompts, hasLength(1));
      Iterable<String> rejected() => disconnected ? closed.declined : observer.decisions.map((d) => d.sessionId);
      expect(rejected(), ['a']);
      if (!disconnected) expect(observer.decisions.single.config, isNull);
      expect(state?.session, isNull);
      expect(ref.read(fileTransferProvider).getData(), isEmpty);

      failDirectory = true;
      await receiver.onPrepareUpload(request('b'));
      expect(rejected(), ['a', 'b']);
      if (!disconnected) expect(observer.decisions.last.config, isNull);
      expect(presentation.prompts, hasLength(1));
      expect(presentation.destinationErrors, 1);
      expect(state?.session, isNull);
    });
  }
  test('an unavailable connector cannot strand file or message acceptance, or a stale file callback', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    final persistence = MockPersistenceService();
    when(persistence.getFavorites()).thenReturn([]);
    when(persistence.getDeviceNicknames()).thenReturn({});
    when(persistence.getReceiveHistory()).thenReturn([]);
    when(persistence.isSaveToHistory()).thenReturn(false);
    final presentation = _RecordingPresentation();
    final closed = _ClosedServerTransport();
    final ref = RefenaContainer(
      overrides: [
        serverTransportProvider.overrideWithValue(closed),
        transferPresentationProvider.overrideWithValue(presentation),
        transferNotificationsProvider.overrideWithValue(_ExactNotices()),
        persistenceProvider.overrideWithValue(persistence),
        settingsProvider.overrideWithNotifier((_) => _TestSettings(persistence)),
        deviceInfoProvider.overrideWithBuilder((_) => DeviceInfoResult(deviceType: DeviceType.mobile, deviceModel: 'synthetic', androidSdkInt: 33)),
        tvProvider.overrideWithValue(false),
      ],
    );
    addTearDown(ref.disposeContainer);
    ServerState? state = const ServerState(alias: 'receiver', port: 53317, https: false, session: null, web: null);
    final receiver = bindIncomingReceiveWorkflow(
      ref,
      owner: ServerSessionStateOwner(readState: () => state, writeState: (next) => state = next),
      resolveCacheDirectory: () async => '/cache',
      resolveDestinationDirectory: () async => '/destination',
    );
    final event = request('file');
    await receiver.onPrepareUpload(event);
    expect(state?.session, isNull);
    expect(presentation.confirmationFailures, 1);
    final file = event.files.values.single;
    receiver.onFileUpload(HttpServerFileUploadEvent(sessionId: 'file', fileId: file.id, file: file));
    expect(closed.canceled, contains('file'));

    await receiver.onPrepareUpload(
      HttpServerPrepareUploadEvent(
        sessionId: 'message',
        ip: event.ip,
        info: event.info,
        senderFingerprint: event.senderFingerprint,
        files: {'text': FileDto(id: 'text', fileName: 'hello.txt', size: 5, fileType: FileType.text, hash: null, preview: 'hello', metadata: null)},
      ),
    );
    expect(state?.session, isNull);
    expect(ref.read(fileTransferProvider).getData(), isEmpty);
    expect(presentation.confirmationFailures, 2);
    expect(presentation.completions, isEmpty);
  });
  test('retrying the failed last file restarts the receive notification with fresh progress', () {
    final notices = _ExactNotices();
    final ref = RefenaContainer(overrides: [transferNotificationsProvider.overrideWithValue(notices)]);
    addTearDown(ref.disposeContainer);
    final incoming = _receivingFiles(['file']).copyWith(status: SessionStatus.finishedWithErrors, endTime: 42);
    ServerState? state = ServerState(alias: 'fixture', port: 53317, https: true, session: incoming, web: null);
    final receiver = bindIncomingReceiveWorkflow(
      ref,
      owner: ServerSessionStateOwner(readState: () => state, writeState: (next) => state = next),
    );
    final file = incoming.files.values.single.file;
    final progress = ref.notifier(fileTransferProvider);
    progress
      ..setStatus(sessionId: 'a', fileId: file.id, status: FileStatus.failed)
      ..setProgress(sessionId: 'a', fileId: file.id, progress: 1);
    receiver.onFileUpload(HttpServerFileUploadEvent(sessionId: 'a', fileId: file.id, file: file));
    expect(state?.session?.status, SessionStatus.sending);
    expect(state?.session?.endTime, isNull);
    expect(progress.getProgress(sessionId: 'a', fileId: file.id), 0);
    receiver.onFileUploadProgress(HttpServerFileUploadProgressEvent(sessionId: 'a', fileId: file.id, progress: .25));
    expect(progress.getProgress(sessionId: 'a', fileId: file.id), .25);
    expect(notices.receivingStarts, ['a']);
  });

  for (final interrupted in [true, false]) {
    test(
      interrupted
          ? 'sender cancellation reconciles only a short stream and preserves real errors and published files'
          : 'sender cancellation preserves a disk failure while another file is still queued',
      () async {
        final storage = MockPersistenceService();
        when(storage.getReceiveHistory()).thenReturn([]);
        when(storage.isSaveToHistory()).thenReturn(true);
        final ref = RefenaContainer(
          overrides: [
            persistenceProvider.overrideWithValue(storage),
            transferNotificationsProvider.overrideWithValue(_ExactNotices()),
            settingsProvider.overrideWithNotifier((_) => _TestSettings(MockPersistenceService(), autoAccept: false)),
          ],
        );
        addTearDown(ref.disposeContainer);
        final incoming = _receivingFiles(['stream', 'storage', 'saved']);
        ServerState? state = ServerState(alias: 'fixture', port: 53317, https: true, session: incoming, web: null);
        final workflow = bindIncomingReceiveWorkflow(
          ref,
          owner: ServerSessionStateOwner(readState: () => state, writeState: (next) => state = next),
        );
        final progress = ref.notifier(fileTransferProvider);
        progress.beginReceive(sessionId: 'a', fileIds: incoming.files.keys);
        FileStatus status(String id) => progress.getStatus(sessionId: 'a', fileId: id);
        await workflow.onFileUploadResult(
          HttpServerFileUploadResultEvent(
            sessionId: 'a',
            fileId: 'saved',
            path: 'saved.bin',
            savedToGallery: false,
            error: null,
            receipt: HttpServerPublicationReceipt(
              localBatchId: incoming.batchId,
              senderAlias: 'a',
              fileName: 'saved.bin',
              fileType: FileType.other,
              fileSize: 4,
              timestamp: DateTime.utc(2026),
            ),
          ),
        );
        progress.setProgress(sessionId: 'a', fileId: 'stream', progress: .25);
        for (final (id, error) in [if (interrupted) ('stream', 'Expected 4 bytes, received 1'), ('storage', 'Disk full')]) {
          await workflow.onFileUploadResult(
            HttpServerFileUploadResultEvent(
              sessionId: 'a',
              fileId: id,
              path: null,
              savedToGallery: false,
              error: error,
            ),
          );
        }
        expect(state?.session?.status, interrupted ? SessionStatus.finishedWithErrors : SessionStatus.sending);
        expect(status('stream'), interrupted ? FileStatus.failed : FileStatus.queue);
        expect(progress.getProgress(sessionId: 'a', fileId: 'stream'), .25);
        workflow.onSessionEnd(
          HttpServerSessionEndEvent(
            sessionId: 'a',
            reason: ServerSessionEndReason.cancelled,
            interruptedFileIds: interrupted ? const {'stream'} : const {},
          ),
        );
        expect(state?.session?.status, SessionStatus.canceledBySender);
        expect(status('stream'), FileStatus.canceled);
        expect(state?.session?.files['stream']?.errorMessage, isNull);
        expect(status('storage'), FileStatus.failed);
        expect(state?.session?.files['storage']?.errorMessage, 'Disk full');
        expect(status('saved'), FileStatus.finished);
        // A serialized no-op waits for the terminal writes without a timing assumption.
        await ref.redux(receiveHistoryProvider).dispatchAsync(RemoveHistoryEntryAction('absent'));
        final entries = ref.read(receiveHistoryProvider);
        final restored = entries.map((entry) => ReceiveHistoryEntry.fromJson(entry.toJson()));
        expect(entries, hasLength(3));
        expect(
          {for (final entry in restored) entry.id: entry.incomingOutcome},
          {
            'saved': null,
            'stream': ReceiveOutcome.canceledBySender,
            'storage': ReceiveOutcome.failed,
          },
        );
      },
    );
  }

  test('exact receive cancellation retires local A and notifies its peer even when the connector and peer are unavailable', () async {
    final transport = _ClosedServerTransport();
    final peer = _PeerCancel();
    final notices = _Notifications();
    final ref = RefenaContainer(
      overrides: [
        serverTransportProvider.overrideWithValue(transport),
        httpProvider.overrideWithBuilder((_) => peer),
        transferNotificationsProvider.overrideWithValue(notices),
      ],
    );
    addTearDown(ref.disposeContainer);
    final incoming = _receivingFiles(['same-file-id']);
    ServerState? state = ServerState(alias: 'fixture', port: 53317, https: true, session: incoming, web: null);
    final workflow = bindIncomingReceiveWorkflow(
      ref,
      owner: ServerSessionStateOwner(readState: () => state, writeState: (next) => state = next),
    );
    final progress = ref.notifier(fileTransferProvider);
    progress.setStatus(sessionId: 'a', fileId: 'same-file-id', status: FileStatus.sending);
    progress.setStatus(sessionId: 'other', fileId: 'other-file', status: FileStatus.sending);
    await workflow.cancelSession('stale');
    workflow.closeSession('stale');
    expect(state?.session, same(incoming));
    expect(transport.canceled, isEmpty);
    await workflow.cancelSession('a');
    expect(state?.session, isNull);
    expect(progress.getData().keys, ['other']);
    expect(progress.getStatus(sessionId: 'other', fileId: 'other-file'), FileStatus.sending);
    expect(notices.stopped, ['a']);
    expect(transport.canceled, ['a']);
    expect(peer.targets, ['a']);
    expect(peer.pinned.canceled, ['a']);
  });
  test('malformed prepare file key/ID or duplicate logical ID cannot replace another live receive or resolve its destination', () async {
    final transport = _PrepareDecisions();
    final notices = _Notifications();
    final ref = RefenaContainer(
      overrides: [
        serverTransportProvider.overrideWithValue(transport),
        transferNotificationsProvider.overrideWithValue(notices),
      ],
    );
    addTearDown(ref.disposeContainer);
    final original = request('valid');
    final valid = ReceiveSessionState(
      sessionId: original.sessionId,
      status: SessionStatus.sending,
      sender: original.info,
      senderAlias: 'valid',
      files: {
        for (final entry in original.files.entries)
          entry.key: ReceivingFile(
            file: entry.value,
            token: 'fixture',
            desiredName: entry.value.fileName,
            path: null,
            savedToGallery: false,
            errorMessage: null,
          ),
      },
      startTime: null,
      endTime: null,
      destinationDirectory: 'fixture',
      cacheDirectory: 'fixture-cache',
      saveToGallery: false,
      createdDirectories: {},
    );
    ServerState? state = ServerState(alias: 'fixture', port: 53317, https: true, session: valid, web: null);
    final workflow = bindIncomingReceiveWorkflow(
      ref,
      owner: ServerSessionStateOwner(readState: () => state, writeState: (next) => state = next),
      resolveCacheDirectory: () async => throw StateError('invalid prepare must not read cache/destination'),
      resolveDestinationDirectory: () async => throw StateError('invalid prepare must not read cache/destination'),
    );
    final progress = ref.notifier(fileTransferProvider);
    progress.setStatus(sessionId: 'valid', fileId: 'same-file-id', status: FileStatus.sending);
    final dto = original.files.values.single;
    for (final (id, files) in [
      ('mismatch', {'wrong-key': dto}),
      ('duplicate', {dto.id: dto, 'other-key': dto}),
      ('empty', <String, FileDto>{}),
    ]) {
      final event = HttpServerPrepareUploadEvent(
        sessionId: id,
        ip: original.ip,
        info: original.info,
        senderFingerprint: original.senderFingerprint,
        files: files,
      );
      await workflow.onPrepareUpload(event);
    }
    expect(transport.rejected, ['mismatch', 'duplicate', 'empty']);
    expect(state?.session, same(valid));
    expect(progress.getData().keys, ['valid']);
    expect(notices.stopped, isEmpty);
  });
}
