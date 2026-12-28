import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/model/cross_file.dart';
import 'package:localsend_app/model/send_mode.dart';
import 'package:localsend_app/model/state/nearby_devices_state.dart';
import 'package:localsend_app/model/state/network_state.dart';
import 'package:localsend_app/model/state/send/send_session_state.dart';
import 'package:localsend_app/model/state/send/sending_file.dart';
import 'package:localsend_app/model/state/settings_state.dart';
import 'package:localsend_app/model/transfer_notifications.dart';
import 'package:localsend_app/model/transport/discovery_transport.dart';
import 'package:localsend_app/model/transport/worker_configuration.dart';
import 'package:localsend_app/pages/progress_page.dart';
import 'package:localsend_app/pages/tabs/send_tab.dart';
import 'package:localsend_app/pages/tabs/send_tab_vm.dart';
import 'package:localsend_app/provider/favorites_provider.dart';
import 'package:localsend_app/provider/file_transfer_provider.dart';
import 'package:localsend_app/provider/local_ip_provider.dart';
import 'package:localsend_app/provider/logging/discovery_logs_provider.dart';
import 'package:localsend_app/provider/network/nearby_devices_provider.dart';
import 'package:localsend_app/provider/network/send_provider.dart';
import 'package:localsend_app/provider/persistence_provider.dart';
import 'package:localsend_app/provider/receive_history_provider.dart';
import 'package:localsend_app/provider/selection/selected_sending_files_provider.dart';
import 'package:localsend_app/provider/settings_provider.dart';
import 'package:localsend_app/provider/transfer_services_provider.dart';
import 'package:localsend_app/provider/transport_provider.dart';
import 'package:localsend_app/provider/tv_provider.dart';
import 'package:localsend_app/provider/workspace_provider.dart';
import 'package:localsend_app/widget/dialogs/cancel_session_dialog.dart';
import 'package:localsend_app/widget/list_tile/device_list_tile.dart';
import 'package:localsend_isolates/model/device.dart';
import 'package:localsend_isolates/model/dto/file_dto.dart';
import 'package:localsend_isolates/model/file_status.dart';
import 'package:localsend_isolates/model/file_type.dart';
import 'package:localsend_isolates/model/session_status.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mockito/mockito.dart';
import 'package:refena_flutter/refena_flutter.dart';

import '../mocks.mocks.dart';

final _peerA = Device.empty.copyWith(alias: 'Active peer A', fingerprint: 'peer-A', ip: '192.0.2.1');
final _peerB = Device.empty.copyWith(alias: 'Terminal peer B', fingerprint: 'peer-B', ip: '192.0.2.2');
const _activeFile = FileDto(id: 'active-file', fileName: 'active.bin', size: 2, fileType: FileType.other, hash: null, preview: null, metadata: null);
const _doneFile = FileDto(id: 'done-file', fileName: 'done.bin', size: 1, fileType: FileType.other, hash: null, preview: null, metadata: null);
SendSessionState _session(String id, Device target, FileDto file, SessionStatus status) => SendSessionState(
  sessionId: id,
  remoteSessionId: 'remote-$id',
  background: true,
  status: status,
  target: target,
  files: {file.id: SendingFile(file: file, token: 'fixture', thumbnail: null, asset: null, path: null, bytes: null, errorMessage: null)},
  hashedFileCount: 1,
  startTime: null,
  endTime: status == SessionStatus.finished ? 20 : null,
  sendingTasks: [if (status == SessionStatus.sending) SendingTask(taskId: 42)],
);

class _Settings extends Fake implements SettingsState {
  _Settings(this.sendMode);
  @override
  final SendMode sendMode;
  @override
  bool get enableAnimations => false;
  @override
  bool get autoFinish => false;
  @override
  List<String>? get networkWhitelist => null;
  @override
  List<String>? get networkBlacklist => null;
  @override
  String get multicastGroup => '224.0.0.1';
  @override
  int get discoveryTimeout => 5;
}

class _SettingsService extends SettingsService {
  _SettingsService(super.persistence);
  @override
  SettingsState init() => _Settings(SendMode.multiple);
  @override
  Future<void> setSendMode(SendMode mode) async => state = _Settings(mode);
}

class _Config extends Fake implements WorkerConfiguration {
  @override
  void updateDiscoverySettings({
    required List<String>? networkWhitelist,
    required List<String>? networkBlacklist,
    required String multicastGroup,
    required int discoveryTimeout,
  }) {}
}

class _Notices extends Fake implements TransferNotifications {
  final stopped = <String>[];
  @override
  void stop(String sessionId) => stopped.add(sessionId);
}

class _Discovery extends Fake implements DiscoveryTransport {}

class _Nearby extends NearbyDevicesService {
  _Nearby(FavoritesService favorites) : super(discovery: _Discovery(), favoriteService: favorites, discoveryLogs: DiscoveryLogger());
  @override
  NearbyDevicesState init() => super.init().copyWith(devices: {_peerA.fingerprint: _peerA, _peerB.fingerprint: _peerB});
}

class _LoseA extends ReduxAction<NearbyDevicesService, NearbyDevicesState> {
  @override
  NearbyDevicesState reduce() => state.copyWith(devices: {_peerB.fingerprint: _peerB});
}

class _Ips extends LocalIpService {
  _Ips(super.settings);
  @override
  get initialAction => null;
  @override
  NetworkState init() => const NetworkState(localIps: [], initialized: true);
}

class _Sender extends SendNotifier {
  final starts = <String>[];
  final targets = <Device>[];
  final canceled = <String>[];
  @override
  Map<String, SendSessionState> init() => {
    'A': _session('A', _peerA, _activeFile, SessionStatus.sending),
    'B': _session('B', _peerB, _doneFile, SessionStatus.finished),
  };

  void showPreparation(SessionStatus status, int hashed) {
    final session = _session('A', _peerA, _activeFile, status);
    state = {
      'A': session.copyWith(
        remoteSessionId: null,
        hashedFileCount: hashed,
        files: {_activeFile.id: session.files.values.single.copyWith(token: null)},
      ),
    };
  }

  @override
  Future<void> startSession({
    required Device target,
    required List<CrossFile> files,
    required bool background,
    ValueChanged<String>? onSessionCreated,
    ValueChanged<String>? onDelivered,
  }) async {
    starts.add(target.fingerprint);
    targets.add(target);
  }

  @override
  void cancelSession(String id) {
    canceled.add(id);
    state = {...state}..remove(id);
  }
}

Future<({_Sender sender, RefenaContainer ref, _Notices notices})> _mount(WidgetTester tester) async {
  debugDefaultTargetPlatformOverride = TargetPlatform.android;
  tester.view.physicalSize = const Size(1280, 1000);
  tester.view.devicePixelRatio = 1;
  addTearDown(() {
    debugDefaultTargetPlatformOverride = null;
    tester.view.resetPhysicalSize();
    tester.view.resetDevicePixelRatio();
  });
  final persistence = MockPersistenceService();
  when(persistence.getFavorites()).thenReturn([]);
  when(persistence.getDeviceNicknames()).thenReturn({});
  when(persistence.isSaveToHistory()).thenReturn(true);
  final sender = _Sender();
  final notices = _Notices();
  final ref = RefenaContainer(
    overrides: [
      tvProvider.overrideWithValue(true),
      persistenceProvider.overrideWithValue(persistence),
      settingsProvider.overrideWithNotifier((_) => _SettingsService(persistence)),
      sendProvider.overrideWithNotifier((_) => sender),
      workerConfigurationProvider.overrideWithValue(_Config()),
      transferNotificationsProvider.overrideWithValue(notices),
      localIpProvider.overrideWithNotifier((ref) => _Ips(ref.notifier(settingsProvider))),
      nearbyDevicesProvider.overrideWithNotifier((ref) => _Nearby(ref.notifier(favoritesProvider))),
      transferStartupProvider.overrideWithInitialState((_) => TransferStartup.starting),
    ],
  );
  addTearDown(ref.disposeContainer);
  ref.redux(selectedSendingFilesProvider).dispatch(AddMessageAction(message: 'next draft'));
  final progress = ref.notifier(fileTransferProvider);
  progress.setStatus(sessionId: 'A', fileId: _activeFile.id, status: FileStatus.sending);
  progress.setProgress(sessionId: 'A', fileId: _activeFile.id, progress: .5);
  progress.setStatus(sessionId: 'B', fileId: _doneFile.id, status: FileStatus.finished);
  await tester.pumpWidget(
    RefenaScope.withContainer(
      container: ref,
      ownsContainer: false,
      child: MaterialApp(
        home: const Scaffold(body: SendTab()),
        theme: ThemeData(platform: TargetPlatform.android),
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context).copyWith(textScaler: const TextScaler.linear(.7)),
          child: child!,
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
  return (sender: sender, ref: ref, notices: notices);
}

Finder get _activeTile => find.byWidgetPredicate((widget) => widget is DeviceListTile && widget.device.fingerprint == _peerA.fingerprint);

Future<void> _switchSingle(WidgetTester tester) async {
  await tester.tap(find.byTooltip(t.sendTab.sendMode));
  await tester.pumpAndSettle();
  await tester.tap(find.text(t.sendTab.sendModes.single));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('address and favorite confirmations apply only to the draft that opened the dialog', (tester) async {
    final f = await _mount(tester);
    final context = tester.element(find.byType(SendTab));
    final device = _peerA.copyWith(fingerprint: 'manual', alias: 'Manual', ip: '192.0.2.7');
    for (final favorite in [false, true]) {
      for (final replace in [true, false]) {
        final before = f.sender.targets.length;
        final vm = f.ref.read(sendTabVmProvider);
        final pending = favorite ? vm.onTapFavorite(context) : vm.onTapAddress(context);
        await tester.pumpAndSettle();
        expect(find.text(favorite ? t.dialogs.favoriteDialog.title : t.dialogs.addressInput.title), findsOneWidget);
        if (replace) f.ref.redux(selectedSendingFilesProvider).dispatch(AddMessageAction(message: 'updated', replace: true));
        Navigator.of(context).pop(device);
        await tester.pumpAndSettle();
        await pending;
        expect(f.sender.targets.length, before + (replace ? 0 : 1), reason: 'favorite=$favorite, replace=$replace');
      }
    }
    expect(f.sender.targets, [device, device]);
  });

  for (final multi in [false, true]) {
    testWidgets('a pending ${multi ? "background" : "foreground"} send rechecks the draft and live recipient after inspection', (tester) async {
      final f = await _mount(tester);
      final peers = f.ref.redux(nearbyDevicesProvider);
      final peer = _peerA.copyWith(fingerprint: 'pending', alias: 'Pending', ip: '192.0.2.3');
      final verified = peer.copyWith(https: true);
      final moved = verified.copyWith(ip: '192.0.2.4');
      Future<void> tap(Device device) {
        peers.dispatch(RegisterDeviceAction(device));
        final vm = f.ref.read(sendTabVmProvider);
        final context = tester.element(find.byType(SendTab));
        return multi ? vm.onTapDeviceMultiSend(context, device) : vm.onTapDevice(context, device);
      }

      final unverified = tap(peer);
      peers.dispatch(RegisterDeviceAction(peer.copyWith(alias: 'Replacement')));
      await unverified;
      expect(f.sender.targets, isEmpty);

      await tester.pumpAndSettle();
      final replaced = tap(verified);
      f.ref.redux(selectedSendingFilesProvider).dispatch(AddMessageAction(message: 'replacement', replace: true));
      await replaced;
      expect(f.sender.targets, isEmpty);

      await tester.pumpAndSettle();
      expect(f.ref.read(sendTabVmProvider).selectedFiles, same(f.ref.read(selectedSendingFilesProvider)));
      final sending = tap(verified);
      peers.dispatch(RegisterDeviceAction(moved));
      await sending;
      expect(f.sender.targets, [moved]);
    });
  }

  testWidgets('TV keeps checksum progress separate from a failed or declined offer', (tester) async {
    final f = await _mount(tester);
    final progress = f.ref.notifier(fileTransferProvider);
    progress.setStatus(sessionId: 'A', fileId: _activeFile.id, status: FileStatus.queue);
    f.sender.showPreparation(SessionStatus.waiting, 0);
    await tester.pumpAndSettle();
    expect(tester.widget<DeviceListTile>(_activeTile).info, t.sendPage.calculatingChecksum(curr: 0, n: 1));
    expect(tester.widget<DeviceListTile>(_activeTile).progress, isNull);
    f.sender.showPreparation(SessionStatus.finishedWithErrors, 0);
    await tester.pumpAndSettle();
    expect(tester.widget<DeviceListTile>(_activeTile).info, t.failures.summary);
    progress.setProgress(sessionId: 'A', fileId: _activeFile.id, progress: 1);
    f.sender.showPreparation(SessionStatus.declined, 1);
    await tester.pumpAndSettle();
    expect(tester.widget<DeviceListTile>(_activeTile).info, t.sendPage.rejected);
    expect(tester.widget<DeviceListTile>(_activeTile).progress, isNull);
  });

  testWidgets('TV mode switch retains A visibly with progress and archives only terminal B', (tester) async {
    final f = await _mount(tester);
    expect(tester.widget<DeviceListTile>(_activeTile).progress, .5);
    await _switchSingle(tester);
    expect(f.ref.read(sendProvider).keys, ['A']);
    expect(f.ref.read(receiveHistoryProvider).single.batchId, 'B');
    expect(f.notices.stopped, ['B']);
    expect(_activeTile, findsOneWidget);
    expect(tester.widget<DeviceListTile>(_activeTile).progress, .5);
  });

  testWidgets('TV active peer tap in single mode opens its exact progress and can cancel A without creating another send', (tester) async {
    final f = await _mount(tester);
    await _switchSingle(tester);
    await tester.tap(find.text(_peerA.alias));
    await tester.pumpAndSettle();
    expect(f.sender.starts, isEmpty);
    final page = tester.widget<ProgressPage>(find.byType(ProgressPage));
    expect(page.sessionId, 'A');
    expect(find.text(_activeFile.fileName), findsOneWidget);
    await tester.tap(find.text(t.general.cancel));
    await tester.pumpAndSettle();
    await tester.tap(find.descendant(of: find.byType(CancelSessionDialog), matching: find.text(t.general.stop)));
    await tester.pumpAndSettle();
    expect(f.sender.canceled, ['A']);
    expect(f.sender.starts, isEmpty);
  });

  testWidgets('TV an active peer no longer in discovery still has an independent progress entry', (tester) async {
    final f = await _mount(tester);
    await _switchSingle(tester);
    f.ref.redux(nearbyDevicesProvider).dispatch(_LoseA());
    await tester.pumpAndSettle();
    expect(f.ref.read(nearbyDevicesProvider).devices.keys, [_peerB.fingerprint]);
    expect(_activeTile, findsOneWidget);
    expect(tester.widget<DeviceListTile>(_activeTile).progress, .5);
    await tester.tap(find.text(_peerA.alias));
    await tester.pumpAndSettle();
    expect(tester.widget<ProgressPage>(find.byType(ProgressPage)).sessionId, 'A');
    expect(f.sender.starts, isEmpty);
  });
}
