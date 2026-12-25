import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:localsend_app/feature/transfer/receive_prompt.dart';
import 'package:localsend_app/feature/transfer/server_session_owner.dart';
import 'package:localsend_app/feature/transfer/transfer_presentation.dart';
import 'package:localsend_app/model/state/server/receive_session_state.dart';
import 'package:localsend_app/model/state/server/receiving_file.dart';
import 'package:localsend_app/model/state/server/server_state.dart';
import 'package:localsend_app/model/state/settings_state.dart';
import 'package:localsend_app/model/transfer_notifications.dart';
import 'package:localsend_app/model/transport/peer_transport.dart';
import 'package:localsend_app/model/transport/server_transport.dart';
import 'package:localsend_app/provider/device_info_provider.dart';
import 'package:localsend_app/provider/file_transfer_provider.dart';
import 'package:localsend_app/provider/http_provider.dart';
import 'package:localsend_app/provider/network/server/server_provider.dart';
import 'package:localsend_app/provider/persistence_provider.dart';
import 'package:localsend_app/provider/settings_provider.dart';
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
import 'package:localsend_isolates/util/transfer_notification.dart';
import 'package:mockito/mockito.dart';
import 'package:refena_flutter/refena_flutter.dart';

import '../../mocks.mocks.dart';

class _PrepareDecisions extends Fake implements ServerTransport {
  final rejected = <String>[];
  @override
  void decideUpload(String sessionId, HttpServerReceiveConfig? config) {
    expect(config, isNull);
    rejected.add(sessionId);
  }
}

class _ClosedServerTransport extends Fake implements ServerTransport {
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

HttpServerPrepareUploadEvent request(String id) => HttpServerPrepareUploadEvent(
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
    'same-file-id': FileDto(id: 'same-file-id', fileName: '$id.bin', size: 1, fileType: FileType.other, hash: null, preview: null, metadata: null),
  },
);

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
    receiver.invalidatePendingPrepare();
    state = emptyServer.copyWith(alias: 'new-generation');
    final second = receiver.onPrepareUpload(request('reused-id'));
    await nextReached.future;
    old.complete('/old-generation');
    await first;
    expect(state?.session, isNull);
    expect(observer.decisions, isEmpty);
    next.complete('/new-generation');
    await second;
    expect(state?.session?.destinationDirectory, '/new-generation');
    expect(observer.decisions, hasLength(1));
    expect(observer.decisions.single.config?.destinationDirectory, '/new-generation');
  });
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
  test('headless receive effects explicitly decline the exact request when presentation cannot mount', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    final persistence = MockPersistenceService();
    when(persistence.getFavorites()).thenReturn([]);
    when(persistence.getDeviceNicknames()).thenReturn({});
    final observer = _DecisionObserver();
    final presentation = _UnavailablePresentation();
    final ref = RefenaContainer(
      observers: [observer],
      overrides: [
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
    expect(observer.decisions.single.sessionId, 'a');
    expect(observer.decisions.single.config, isNull);
    expect(state?.session, isNull);
    expect(ref.read(fileTransferProvider).getData(), isEmpty);

    failDirectory = true;
    await receiver.onPrepareUpload(request('b'));
    expect(observer.decisions.map((d) => d.sessionId), ['a', 'b']);
    expect(observer.decisions.last.config, isNull);
    expect(presentation.prompts, hasLength(1));
    expect(presentation.destinationErrors, 1);
    expect(state?.session, isNull);
  });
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
    final event = request('a');
    final incoming = ReceiveSessionState(
      sessionId: event.sessionId,
      status: SessionStatus.sending,
      sender: event.info,
      senderAlias: 'a',
      files: {
        for (final entry in event.files.entries)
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
