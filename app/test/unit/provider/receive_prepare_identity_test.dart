import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:localsend_app/feature/transfer/receive_prompt.dart';
import 'package:localsend_app/feature/transfer/transfer_presentation.dart';
import 'package:localsend_app/model/state/server/server_state.dart';
import 'package:localsend_app/model/state/settings_state.dart';
import 'package:localsend_app/provider/device_info_provider.dart';
import 'package:localsend_app/provider/file_transfer_provider.dart';
import 'package:localsend_app/provider/network/server/controller/receive_controller.dart';
import 'package:localsend_app/provider/network/server/server_utils.dart';
import 'package:localsend_app/provider/persistence_provider.dart';
import 'package:localsend_app/provider/settings_provider.dart';
import 'package:localsend_app/provider/tv_provider.dart';
import 'package:localsend_app/util/notification_strings.dart';
import 'package:localsend_isolates/isolate.dart';
import 'package:localsend_isolates/model/device.dart';
import 'package:localsend_isolates/model/device_info_result.dart';
import 'package:localsend_isolates/model/dto/file_dto.dart';
import 'package:localsend_isolates/model/file_type.dart';
import 'package:localsend_isolates/model/session_status.dart';
import 'package:localsend_isolates/util/transfer_notification.dart';
import 'package:mockito/mockito.dart';
import 'package:refena_flutter/refena_flutter.dart';

import '../../mocks.mocks.dart';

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
      final receiver = ReceiveController(
        ServerUtils(refFunc: () => ref, getState: () => state!, getStateOrNull: () => state, setState: (builder) => state = builder(state)),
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
      addTearDown(receiver.closeSession);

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
    final receiver = ReceiveController(
      ServerUtils(refFunc: () => ref, getState: () => state!, getStateOrNull: () => state, setState: (builder) => state = builder(state)),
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
}
