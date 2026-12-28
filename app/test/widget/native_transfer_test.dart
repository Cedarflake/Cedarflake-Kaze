import 'dart:async';
import 'dart:io';
import 'dart:ui' show Tristate;

import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart' show PointerDeviceKind, PointerScrollEvent;
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:localsend_app/config/init.dart';
import 'package:localsend_app/config/theme.dart';
import 'package:localsend_app/feature/selection/domain/recipient_selection.dart';
import 'package:localsend_app/feature/transfer/application/server_session_owner.dart';
import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/main.dart' show prepareMobileFirstFrame;
import 'package:localsend_app/model/cross_file.dart';
import 'package:localsend_app/model/persistence/color_mode.dart';
import 'package:localsend_app/model/persistence/favorite_device.dart';
import 'package:localsend_app/model/persistence/quick_save_mode.dart';
import 'package:localsend_app/model/persistence/receive_history_entry.dart';
import 'package:localsend_app/model/send_mode.dart';
import 'package:localsend_app/model/share/share_intake_port.dart';
import 'package:localsend_app/model/state/nearby_devices_state.dart';
import 'package:localsend_app/model/state/network_state.dart';
import 'package:localsend_app/model/state/send/send_session_state.dart';
import 'package:localsend_app/model/state/send/sending_file.dart';
import 'package:localsend_app/model/state/send/web/web_download_session.dart';
import 'package:localsend_app/model/state/send/web/web_download_state.dart';
import 'package:localsend_app/model/state/server/receive_session_state.dart';
import 'package:localsend_app/model/state/server/receiving_file.dart';
import 'package:localsend_app/model/state/server/server_state.dart';
import 'package:localsend_app/model/state/server/web_share_state.dart';
import 'package:localsend_app/model/state/settings_state.dart';
import 'package:localsend_app/model/transport/discovery_transport.dart';
import 'package:localsend_app/pages/device_details_page.dart';
import 'package:localsend_app/pages/home_page.dart';
import 'package:localsend_app/pages/home_page_controller.dart';
import 'package:localsend_app/pages/language_page.dart';
import 'package:localsend_app/pages/tabs/pending_file_list.dart';
import 'package:localsend_app/pages/tabs/receive_tab.dart';
import 'package:localsend_app/pages/tabs/send_tab_vm.dart';
import 'package:localsend_app/pages/tabs/settings_tab_controller.dart';
import 'package:localsend_app/pages/tabs/settings_tab_vm.dart';
import 'package:localsend_app/pages/tabs/transfer_workspace.dart';
import 'package:localsend_app/pages/transfer/router_transfer_presentation.dart';
import 'package:localsend_app/pages/web_share_page.dart';
import 'package:localsend_app/provider/app_arguments_provider.dart';
import 'package:localsend_app/provider/clipboard_provider.dart';
import 'package:localsend_app/provider/device_info_provider.dart';
import 'package:localsend_app/provider/favorites_provider.dart';
import 'package:localsend_app/provider/file_transfer_provider.dart';
import 'package:localsend_app/provider/local_ip_provider.dart';
import 'package:localsend_app/provider/logging/discovery_logs_provider.dart';
import 'package:localsend_app/provider/network/nearby_devices_provider.dart';
import 'package:localsend_app/provider/network/send_provider.dart';
import 'package:localsend_app/provider/network/server/restart_configured_server.dart';
import 'package:localsend_app/provider/network/server/server_provider.dart';
import 'package:localsend_app/provider/next_receive_folder_provider.dart';
import 'package:localsend_app/provider/peer_registration_provider.dart';
import 'package:localsend_app/provider/persistence_provider.dart';
import 'package:localsend_app/provider/receive_history_provider.dart';
import 'package:localsend_app/provider/selection/desktop_recipient_provider.dart';
import 'package:localsend_app/provider/selection/selected_sending_files_provider.dart';
import 'package:localsend_app/provider/settings_provider.dart';
import 'package:localsend_app/provider/transfer_presentation_provider.dart';
import 'package:localsend_app/provider/transport_provider.dart';
import 'package:localsend_app/provider/tv_provider.dart';
import 'package:localsend_app/service/network/peer_registration.dart';
import 'package:localsend_app/util/i18n.dart';
import 'package:localsend_app/util/native/channel/android_channel.dart';
import 'package:localsend_app/util/native/cross_file_converters.dart';
import 'package:localsend_app/util/native/directories.dart';
import 'package:localsend_app/util/native/open_folder.dart';
import 'package:localsend_app/util/native/platform_check.dart';
import 'package:localsend_app/util/ui/file_picker.dart';
import 'package:localsend_app/util/ui/plugin_material.dart';
import 'package:localsend_app/util/ui/snackbar.dart';
import 'package:localsend_app/util/ui/transfer_feedback.dart';
import 'package:localsend_app/widget/animations/kaze_motion.dart';
import 'package:localsend_app/widget/animations/kaze_page_transition.dart';
import 'package:localsend_app/widget/dialogs/address_input_dialog.dart';
import 'package:localsend_app/widget/dialogs/favorite_dialog.dart';
import 'package:localsend_app/widget/dialogs/favorite_edit_dialog.dart';
import 'package:localsend_app/widget/dialogs/open_file_dialog.dart';
import 'package:localsend_app/widget/dialogs/pin_dialog.dart';
import 'package:localsend_app/widget/dialogs/recipient_picker.dart';
import 'package:localsend_app/widget/file_thumbnail.dart';
import 'package:localsend_app/widget/kaze_scroll_behavior.dart';
import 'package:localsend_app/widget/list_tile/device_list_tile.dart';
import 'package:localsend_app/widget/settings_section.dart';
import 'package:localsend_app/widget/transfer_activity.dart';
import 'package:localsend_app/widget/transfer_controls.dart';
import 'package:localsend_app/widget/transfer_notice.dart';
import 'package:localsend_app/widget/watcher/shortcut_watcher.dart';
import 'package:localsend_isolates/constants.dart';
import 'package:localsend_isolates/isolate.dart';
import 'package:localsend_isolates/model/device.dart';
import 'package:localsend_isolates/model/device_info_result.dart';
import 'package:localsend_isolates/model/dto/file_dto.dart';
import 'package:localsend_isolates/model/file_status.dart';
import 'package:localsend_isolates/model/file_type.dart';
import 'package:localsend_isolates/model/session_status.dart';
import 'package:material_navigation/material_navigation.dart' as nav;
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mockito/mockito.dart';
import 'package:refena_flutter/addons.dart';
import 'package:refena_flutter/refena_flutter.dart';
import 'package:routerino/routerino.dart';
import 'package:system_date_time_format/system_date_time_format.dart';

import '../mocks.mocks.dart';
import 'support/transfer_menu.dart';

const _timestamp = '2021-01-01T00:00:00.123Z';
const _document = {'uri': 'content://media/1', 'name': 'photo.jpg', 'size': 2048, 'lastModified': _timestamp};

Future<RefenaContainer> _mountPages(WidgetTester tester) async {
  final ref = RefenaContainer(overrides: [transferPresentationProvider.overrideWithBuilder((ref) => RouterTransferPresentation(ref))]);
  await tester.pumpWidget(
    MaterialApp(
      navigatorKey: ref.read(navigationProvider).key,
      builder: (context, child) => withKazeSnackBars(context, child!),
      home: const Scaffold(),
    ),
  );
  return ref;
}

const _name = 'Kaze Windows · B250';
const _ips = ['192.168.1.72', '172.22.112.1'];

class _SettingsService extends SettingsService {
  _SettingsService(super.persistence, this.destination);

  final String? destination;

  @override
  SettingsState init() => SettingsState(
    showToken: '',
    alias: _name,
    theme: ThemeMode.system,
    colorMode: ColorMode.localsend,
    customColor: Colors.blue,
    locale: null,
    port: defaultPort,
    networkWhitelist: null,
    networkBlacklist: null,
    multicastGroup: defaultMulticastGroup,
    destination: destination,
    saveToGallery: true,
    saveToHistory: true,
    quickSave: false,
    quickSaveFromFavorites: true,
    receivePin: null,
    autoFinish: false,
    minimizeToTray: true,
    https: true,
    sendMode: SendMode.single,
    saveWindowPlacement: true,
    alwaysOnTop: false,
    enableAnimations: true,
    deviceType: null,
    deviceModel: null,
    shareViaLinkAutoAccept: false,
    receiveViaLinkAutoAccept: false,
    createChecksums: false,
    verifyChecksums: false,
    discoveryTimeout: 5,
    advancedSettings: false,
  );
}

class _Ips extends LocalIpService {
  _Ips(super.settings, this.addresses);

  final List<String> addresses;

  @override
  get initialAction => null;

  @override
  NetworkState init() => NetworkState(localIps: addresses, initialized: true);
}

class _SettingsController extends SettingsTabController {
  _SettingsController(Ref ref)
    : super(
        settingsService: ref.notifier(settingsProvider),
        serverNotifier: ref.notifier(serverProvider),
        restartServer: (onBound) => restartConfiguredServer(ref, onBound: onBound),
        initialDeviceInfo: DeviceInfoResult(deviceType: DeviceType.desktop, deviceModel: 'Desktop', androidSdkInt: null),
        supportsDynamicColors: false,
      );

  @override
  get initialAction => _WatchFixtureSettings();
}

// Use the real settings state without querying desktop integration on startup.
class _WatchFixtureSettings extends WatchAction<SettingsTabController, SettingsTabVm> {
  @override
  SettingsTabVm reduce() => state.copyWith(settings: ref.watch(settingsProvider), serverState: ref.watch(serverProvider));
}

const _sampleFile = FileDto(id: 'sample', fileName: 'report.pdf', size: 2097152, fileType: FileType.other, hash: null, preview: null, metadata: null);

ReceiveSessionState _incomingFile(SessionStatus status, {String id = 'receive'}) => ReceiveSessionState(
  sessionId: id,
  status: status,
  sender: _peer,
  senderAlias: _peer.alias,
  files: {
    _sampleFile.id: ReceivingFile(
      file: _sampleFile,
      token: null,
      desiredName: _sampleFile.fileName,
      path: status == SessionStatus.finished ? '/Downloads/report (2).pdf' : null,
      savedToGallery: false,
      errorMessage: null,
    ),
  },
  startTime: null,
  endTime: null,
  destinationDirectory: 'Downloads',
  cacheDirectory: 'cache',
  saveToGallery: false,
  createdDirectories: {},
);

class _Server extends ServerService {
  Completer<void>? receiverGate;
  int receiverChanges = 0;
  bool failReceiver = false;
  Duration prepareTime = const Duration(milliseconds: 100);
  int restores = 0;
  bool rejectPinChange = false;
  Future<void>? _starting;
  late final WebDownloadOwner requests = ServerSessionStateOwner(readState: () => state, writeState: (next) => state = next);

  void requestDownload() {
    requests.addWebRequest(const WebDownloadSession(sessionId: 'web', pending: true, ip: '192.0.2.42', deviceInfo: 'Safari (macOS)'));
  }

  @override
  void acceptWebDownloadRequest(String sessionId) => requests.acceptWebRequest(sessionId);

  @override
  void declineWebDownloadRequest(String sessionId) => requests.declineWebRequest(sessionId);

  void show(ReceiveSessionState session) => state = state!.copyWith(session: session);

  @override
  ServerState init() => const ServerState(alias: _name, port: defaultPort, https: true, session: null, web: null);

  @override
  Future<ServerState?> startServerFromSettings() async {
    receiverChanges++;
    await receiverGate?.future;
    if (failReceiver) throw StateError('internal start error');
    return state = init();
  }

  @override
  Future<bool> stopIdleReceiver(ServerState? expected) async {
    receiverChanges++;
    await receiverGate?.future;
    if (!identical(expected, state)) return false;
    state = null;
    if (failReceiver) throw StateError('internal stop error');
    return true;
  }

  @override
  Future<void> restartServerWithWebDownload({
    required String alias,
    required int port,
    required bool https,
    required List<CrossFile> files,
    String? pin,
  }) async {
    await (_starting = Future<void>.delayed(prepareTime));
    state = ServerState(
      alias: alias,
      port: port,
      https: https,
      session: null,
      web: WebShareDownload(
        state: const WebDownloadState(sessions: {}, files: {}, autoAccept: false),
        pin: pin,
      ),
    );
  }

  @override
  bool ownsListener(ServerState bound) => identical(state, bound);

  @override
  Future<ServerState?> restartServer({required String alias, required int port, required bool https, WebShareState? web}) async {
    if (rejectPinChange) throw StateError('private restart error');
    return state = ServerState(alias: alias, port: port, https: https, session: null, web: web);
  }

  @override
  Future<ServerState?> restartServerFromSettings() async {
    restores++;
    // Match ServerService's serialized listener start/stop operations.
    await _starting;
    return state = init();
  }
}

class _Discovery extends Fake implements DiscoveryTransport {}

class _DeviceObservations extends _Discovery {
  final reads = <String>[];
  bool offline = false;
  bool empty = false;
  Completer<void>? gate;

  @override
  Future<List<DeviceLog>> deviceLogs(String fingerprint) async {
    reads.add(fingerprint);
    await gate?.future;
    if (offline) throw StateError('unavailable-driver-internal');
    if (empty) return [];
    return [
      DeviceLog(
        timestamp: DateTime(2026, 12, 25, 16, 34),
        event: const DeviceLogMulticastInbound(host: '192.168.1.2'),
      ),
    ];
  }
}

class _SyncState extends Fake implements SyncState {}

final _peer = Device.empty.copyWith(alias: 'Blue Mountain', ip: '192.168.1.2', fingerprint: 'peer', https: true);

class _PhoneSender extends SendNotifier {
  final batches = <String, List<CrossFile>>{};
  final results = <String, Completer<void>>{};

  @override
  Future<void> startSession({
    required Device target,
    required List<CrossFile> files,
    required bool background,
    ValueChanged<String>? onSessionCreated,
    ValueChanged<String>? onDelivered,
  }) async {
    final id = target.fingerprint;
    batches[id] = files;
    final pending = results[id] = Completer<void>();
    state = {
      ...state,
      id: SendSessionState(
        sessionId: id,
        remoteSessionId: null,
        background: background,
        status: SessionStatus.waiting,
        target: target,
        files: {
          for (final (index, file) in files.indexed)
            '$index': SendingFile(
              file: FileDto(id: '$index', fileName: file.name, size: file.size, fileType: file.fileType, hash: null, preview: null, metadata: null),
              token: null,
              thumbnail: file.thumbnail,
              asset: file.asset,
              path: file.path,
              bytes: file.bytes,
              errorMessage: null,
            ),
        },
        hashedFileCount: files.length,
        startTime: null,
        endTime: null,
        sendingTasks: null,
      ),
    };
    onSessionCreated?.call(id);
    await pending.future;
    if (state[id]?.status == SessionStatus.finished) {
      if (background) state = {...state}..remove(id);
      onDelivered?.call(id);
    }
  }

  void respond(String id, SessionStatus status, {TransferIssue? issue, String? fileFailure}) {
    final session = state[id]!;
    state = {
      ...state,
      id: session.copyWith(
        status: status,
        issue: issue,
        files: fileFailure == null ? session.files : session.files.map((k, f) => MapEntry(k, f.copyWith(errorMessage: fileFailure))),
      ),
    };
    if (status != SessionStatus.sending) results[id]!.complete();
  }
}

class _Nearby extends NearbyDevicesService {
  _Nearby(FavoritesService favorites, this.peers) : super(discovery: _Discovery(), favoriteService: favorites, discoveryLogs: DiscoveryLogger());

  final List<Device> peers;

  @override
  NearbyDevicesState init() => super.init().copyWith(devices: {for (final peer in peers) peer.fingerprint: peer});
}

SendTabVm _viewModel(
  List<CrossFile> files,
  Future<void> Function(BuildContext, Device)? onSend,
  List<Device>? peers,
  Map<String, String> names,
  List<FavoriteDevice> favorites,
) => SendTabVm(
  sendMode: SendMode.single,
  selectedFiles: files,
  localIps: [],
  nearbyDevices: peers ?? [_peer],
  favoriteDevices: favorites,
  nicknames: names,
  onTapAddress: (_) async {},
  onTapFavorite: (_) async {},
  onTapSendMode: (_, _) async {},
  onTapDevice: onSend ?? (_, _) async {},
  onTapDeviceMultiSend: (_, _) async {},
);

Widget workspaceFixture(
  TargetPlatform platform,
  List<CrossFile> files, {
  GlobalKey<NavigatorState>? navigatorKey,
  Brightness brightness = Brightness.light,
  double? scale,
  bool animations = true,
  bool liveSelection = false,
  TransferStartup startup = TransferStartup.ready,
  bool openingShare = false,
  List<String> localIps = _ips,
  List<Device>? peers,
  StateProvider<List<Device>>? changingPeers,
  MockPersistenceService? preferences,
  DiscoveryTransport? observations,
  PeerRegistrationService? registration,
  SendNotifier? sender,
  Future<void> Function(BuildContext, Device)? onSend,
  List<ReceiveHistoryEntry> history = const [],
  List<String> rememberedRecipients = const [],
  String? destination,
}) {
  final persistence = preferences ?? MockPersistenceService();
  when(persistence.getReceiveHistory()).thenReturn(history);
  when(persistence.getDesktopRecipients()).thenReturn(rememberedRecipients);
  when(persistence.isSaveToHistory()).thenReturn(true);
  return RefenaScope(
    overrides: [
      transferPresentationProvider.overrideWithBuilder((ref) => RouterTransferPresentation(ref)),
      parentIsolateProvider.overrideWithNotifier((_) => IsolateController(initialState: ParentIsolateState.initial(_SyncState()))),
      persistenceProvider.overrideWithValue(persistence),
      if (observations != null) discoveryTransportProvider.overrideWithValue(observations),
      tvProvider.overrideWithValue(false),
      transferStartupProvider.overrideWithInitialState((_) => startup),
      openingShareProvider.overrideWithInitialState((_) => openingShare),
      deviceRawInfoProvider.overrideWithValue(DeviceInfoResult(deviceType: DeviceType.mobile, deviceModel: 'Android', androidSdkInt: 35)),
      if (sender != null) sendProvider.overrideWithNotifier((_) => sender),
      serverProvider.overrideWithNotifier((_) => startup == TransferStartup.ready ? _Server() : ServerService()),
      settingsProvider.overrideWithNotifier((_) => _SettingsService(persistence, destination)),
      localIpProvider.overrideWithNotifier((ref) => _Ips(ref.notifier(settingsProvider), localIps)),
      settingsTabControllerProvider.overrideWithNotifier((ref) => _SettingsController(ref)),
      nearbyDevicesProvider.overrideWithNotifier((ref) => _Nearby(ref.notifier(favoritesProvider), peers ?? [_peer])),
      if (registration != null) peerRegistrationProvider.overrideWithValue(registration),
      if (registration == null)
        sendTabVmProvider.overrideWithBuilder(
          (ref) => _viewModel(
            liveSelection ? ref.watch(selectedSendingFilesProvider) : files,
            onSend,
            changingPeers == null ? peers : ref.watch(changingPeers),
            ref.watch(deviceNicknamesProvider),
            ref.watch(favoritesProvider),
          ),
        ),
    ],
    child: TranslationProvider(
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        navigatorKey: navigatorKey,
        locale: LocaleSettings.currentLocale.flutterLocale,
        localizationsDelegates: GlobalMaterialLocalizations.delegates,
        supportedLocales: AppLocaleUtils.supportedLocales,
        scrollBehavior: const KazeScrollBehavior(),
        builder: (context, child) {
          final workspace = KazeMotionScope(enabled: animations, child: withKazeSnackBars(context, withPluginMaterial(child!)));
          // Apply the same scale to the navigator's overlays and the page.
          if (scale == null) return workspace;
          return MediaQuery(
            data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(scale)),
            child: workspace,
          );
        },
        theme: getTheme(ColorMode.localsend, Colors.blue, brightness, null, isTv: false).copyWith(platform: platform),
        home: Builder(
          builder: (context) => HomeShell(
            vm: context.watch(homePageControllerProvider),
            initialTab: HomeTab.send,
            dragging: false,
          ),
        ),
      ),
    ),
  );
}

Color? _deviceBadgeColor(WidgetTester tester, Finder parent, {double size = 40}) {
  final badge = find.descendant(of: parent, matching: find.byType(TransferEmblem));
  expect(tester.getSize(badge), Size.square(size));
  final background = tester.widget<Material>(find.descendant(of: badge, matching: find.byType(Material)));
  expect(background.shape, isA<MaterialShapeBorder>().having((border) => border.shape, 'shape', same(MaterialShapes.cookie12Sided)));
  return background.color;
}

void main() {
  const phones = TargetPlatformVariant({TargetPlatform.android, TargetPlatform.iOS});

  testWidgets('a cold start presents the receiver result without waiting for network discovery', (tester) async {
    final ref = RefenaContainer(overrides: [transferStartupProvider.overrideWithInitialState((_) => TransferStartup.starting)]);
    addTearDown(ref.disposeContainer);
    tester.binding.resetFirstFrameSent();
    final first = prepareMobileFirstFrame(ref, tester.binding);
    expect(tester.binding.sendFramesToEngine, isFalse);
    await tester.pump(const Duration(milliseconds: 70));
    ref.notifier(transferStartupProvider).setState((_) => TransferStartup.discovering);
    await tester.pump();
    await first;
    expect(tester.binding.sendFramesToEngine, isTrue);
  });

  testWidgets('a slow receiver cannot block normal launch, and an external share is never deferred', (tester) async {
    final ref = RefenaContainer(overrides: [transferStartupProvider.overrideWithInitialState((_) => TransferStartup.starting)]);
    addTearDown(ref.disposeContainer);
    tester.binding.resetFirstFrameSent();
    final slow = prepareMobileFirstFrame(ref, tester.binding);
    await tester.pump(const Duration(milliseconds: 499));
    expect(tester.binding.sendFramesToEngine, isFalse);
    await tester.pump(const Duration(milliseconds: 1));
    await slow;
    expect(tester.binding.sendFramesToEngine, isTrue);
    tester.binding.resetFirstFrameSent();
    ref.notifier(openingShareProvider).setState((_) => true);
    await prepareMobileFirstFrame(ref, tester.binding);
    expect(tester.binding.sendFramesToEngine, isTrue);
  });

  testWidgets('mobile startup does not report offline or no peers before the corresponding result', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(390, 844);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(workspaceFixture(defaultTargetPlatform, [], startup: TransferStartup.starting, peers: []));
    final ref = tester.element(find.byType(TransferWorkspace)).ref;
    final receiver = find.byType(ReceiverStatusButton);
    expect(tester.getSemantics(receiver).value, contains(t.sendTab.startingReceiver));
    expect(find.text(t.general.offline), findsNothing);
    expect(find.text(t.sendTab.noDevices), findsNothing);
    expect(find.text(t.sendTab.ready), findsNothing);
    await tester.pump(const Duration(milliseconds: 499));
    expect(find.byType(LoadingIndicator), findsNothing);
    ref.notifier(transferStartupProvider).setState((_) => TransferStartup.discovering);
    await tester.pump(const Duration(milliseconds: 1));
    expect(find.byType(LoadingIndicator), findsOneWidget);
    expect(find.text(t.sendTab.scanning), findsNothing);
    expect(tester.getSemantics(receiver).value, contains(t.general.offline));
    expect(find.descendant(of: receiver, matching: find.byIcon(Symbols.mobile_off_rounded)), findsOneWidget);
    expect(find.text(t.sendTab.noDevices), findsNothing);
    ref.notifier(transferStartupProvider).setState((_) => TransferStartup.ready);
    await tester.pumpAndSettle();
    expect(find.byType(LoadingIndicator), findsNothing);
    expect(find.text(t.sendTab.noDevices), findsOneWidget);
  }, variant: phones);

  testWidgets('desktop discovery keeps the picker available without declaring an empty result before the scan', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(1100, 700);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(workspaceFixture(TargetPlatform.windows, [], startup: TransferStartup.starting, peers: []));
    final ref = tester.element(find.byType(TransferWorkspace)).ref;
    expect(find.byType(FileSources), findsOneWidget);
    expect(find.text(t.sendTab.noDevices), findsNothing);
    await tester.pump(const Duration(milliseconds: 499));
    expect(find.byType(LoadingIndicator), findsNothing);
    ref.notifier(transferStartupProvider).setState((_) => TransferStartup.discovering);
    await tester.pump(const Duration(milliseconds: 1));
    expect(find.byType(LoadingIndicator), findsOneWidget);
    expect(find.text(t.sendTab.noDevices), findsNothing);
    ref.notifier(transferStartupProvider).setState((_) => TransferStartup.ready);
    await tester.pumpAndSettle();
    expect(find.byType(LoadingIndicator), findsNothing);
    expect(find.text(t.sendTab.noDevices), findsOneWidget);
  });

  testWidgets('slow link preparation animates after the delay and restores the receiver when dismissed', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(390, 844);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(workspaceFixture(defaultTargetPlatform, []));
    await tester.pumpAndSettle();
    final context = tester.element(find.byType(TransferWorkspace));
    final server = context.ref.notifier(serverProvider) as _Server;
    server.prepareTime = const Duration(seconds: 2);
    final open = WebSharePage.open(context, []);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 490));
    expect(find.byType(LoadingIndicator), findsNothing);
    await tester.pump(const Duration(milliseconds: 10));
    await tester.pump(const Duration(milliseconds: 250));
    expect(find.byType(LoadingIndicator), findsOneWidget);
    expect(find.text(t.webSharePage.loading), findsOneWidget);
    await tester.binding.handlePopRoute();
    await tester.pump();
    expect(find.text(t.webSharePage.stopping), findsOneWidget);
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
    await open;
    expect(context.read(serverProvider)?.web, isNull);
    expect(find.byType(LoadingIndicator), findsNothing);
  }, variant: phones);

  testWidgets('download PIN changes wait for the menu and recover from a rejected restart without closing the link', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(390, 844);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(workspaceFixture(defaultTargetPlatform, [], animations: false));
    await tester.pumpAndSettle();
    final context = tester.element(find.byType(TransferWorkspace));
    final host = context.ref.notifier(serverProvider) as _Server;
    final opened = WebSharePage.open(context, []);
    await tester.pumpAndSettle();
    final sheet = tester.element(find.byType(BottomSheet));
    Future<void> togglePin() async {
      await tester.tap(find.descendant(of: find.byType(WebSharePage), matching: find.byTooltip(t.general.settings)));
      await tester.pumpAndSettle();
      await tester.tap(find.text(t.webSharePage.requirePin));
      await tester.pumpAndSettle();
      expect(find.byType(CheckboxMenuButton), findsNothing);
      expect(tester.element(find.byType(BottomSheet)), same(sheet));
    }

    await togglePin();
    expect(find.byType(PinDialog), findsOneWidget);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(host.restores, 0);
    expect(host.state?.web?.pin, isNull);
    expect(find.byType(WebSharePage), findsOneWidget);
    await togglePin();
    host.rejectPinChange = true;
    const value = 'demo&1';
    await tester.enterText(find.byType(TextFormField), value);
    await tester.pumpAndSettle();
    await tester.tap(find.text(t.general.confirm));
    await tester.pumpAndSettle();
    expect(find.text(t.webSharePage.error), findsOneWidget);
    expect(find.textContaining('private restart error'), findsNothing);
    expect(find.textContaining(value), findsNothing);
    expect(find.byType(AlertDialog), findsNothing);
    host.rejectPinChange = false;
    await tester.tap(find.text(t.webSharePage.error));
    await tester.pumpAndSettle();
    expect(host.state?.web?.pin, value);
    expect(find.text(t.webSharePage.pinHint(pin: value)), findsOneWidget);
    await togglePin();
    expect(host.state?.web?.pin, isNull);
    expect(find.byType(PinDialog), findsNothing);
    expect(find.textContaining(value), findsNothing);
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    expect(find.byType(WebSharePage), findsNothing);
    await opened;
    expect(host.restores, 1);
  }, variant: phones);

  testWidgets('mobile links align the controls and open the QR code from the address', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(390, 844);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(workspaceFixture(defaultTargetPlatform, [], localIps: [_ips.first]));
    await tester.pumpAndSettle();
    final context = tester.element(find.byType(TransferWorkspace));
    final open = WebSharePage.open(context, []);
    await tester.pumpAndSettle();
    final address = find.text('http://${_ips.first}:$defaultPort');
    final y = tester.getCenter(address).dy;
    expect(tester.getCenter(find.byTooltip(t.general.copy).first).dy, closeTo(y, 1));
    expect(tester.getCenter(find.byTooltip(t.dialogs.qr.title).first).dy, closeTo(y, 1));
    await tester.tap(address);
    await tester.pumpAndSettle();
    expect(find.text(t.dialogs.qr.title), findsOneWidget);
    expect(find.byType(BottomSheet), findsOneWidget);
    expect(find.byType(Dialog), findsNothing);
    expect(find.text(t.webSharePage.title), findsNothing);
    expect(find.byTooltip(t.dialogs.zoom.title), findsNothing);
    final server = context.ref.notifier(serverProvider) as _Server;
    server.requestDownload();
    await tester.pumpAndSettle();
    for (final size in [const Size(568, 320), const Size(844, 390)]) {
      tester.view.physicalSize = size;
      await tester.pumpAndSettle();
      final code = tester.getRect(find.byKey(const ValueKey('share-qr-code')));
      final sheet = tester.getRect(find.byType(BottomSheet));
      final action = tester.getRect(find.text(t.webSharePage.pendingRequests(n: 1)));
      expect(code.width, closeTo(code.height, 1));
      expect(code.width, greaterThan(164));
      expect(code.intersect(sheet), code);
      expect(code.right, lessThan(action.left));
      expect(tester.takeException(), isNull);
    }
    await tester.tap(find.text(t.webSharePage.pendingRequests(n: 1)).hitTestable());
    await tester.pumpAndSettle();
    expect(find.byTooltip(t.dialogs.zoom.title), findsNothing);
    expect(find.text(t.general.accept).hitTestable(), findsOneWidget);
    tester.view.physicalSize = const Size(390, 844);
    await tester.pumpAndSettle();
    final links = find.ancestor(of: address, matching: find.byType(Card)).first;
    final requests = find.text(t.webSharePage.pendingRequests(n: 1));
    expect(tester.getTopLeft(requests).dy - tester.getBottomLeft(links).dy, closeTo(16, 1));
    await tester.tap(find.text(t.general.accept));
    await tester.pumpAndSettle();
    expect(find.textContaining('192.0.2.42 · ${t.general.accepted}'), findsOneWidget);
    expect(find.text(t.general.decline), findsNothing);
    await tester.tap(find.byTooltip(t.general.settings).last);
    await tester.pumpAndSettle();
    await tester.tap(find.text(t.webSharePage.encryption));
    await tester.pump();
    expect(address, findsOneWidget);
    expect(find.byType(LoadingIndicator), findsNothing);
    await tester.pumpAndSettle();
    expect(find.text('https://${_ips.first}:$defaultPort'), findsOneWidget);
    await tester.tapAt(const Offset(12, 24));
    await tester.pumpAndSettle();
    expect(find.byType(WebSharePage), findsNothing);
    expect(context.read(serverProvider)?.web, isNull);
    await open;
  }, variant: phones);

  testWidgets('Android share launch skips the home page until the initial selection is available', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(390, 844);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(workspaceFixture(TargetPlatform.android, [], openingShare: true));
    final ref = tester.element(find.byType(HomeShell)).ref;
    expect(find.byType(ReceiverStatusButton), findsNothing);
    expect(find.byType(TransferBanner), findsNothing);
    expect(find.text(t.sendTab.nearbyDevices), findsNothing);
    await tester.pump(const Duration(milliseconds: 499));
    expect(find.byType(LoadingIndicator), findsNothing);
    await tester.pump(const Duration(milliseconds: 1));
    expect(find.byType(LoadingIndicator), findsOneWidget);
    expect(find.byType(TransferAppBar), findsNothing);
    await ref.global.dispatchAsync(HandleAndroidShareAction(AndroidShare.fromMap({'text': 'share', 'files': [], 'skipped': 0})));
    ref.notifier(openingShareProvider).setState((_) => false);
    await tester.pumpAndSettle();
    expect(find.text(t.sendTab.selection.pending), findsOneWidget);
    expect(find.byType(LoadingIndicator), findsNothing);
    expect(find.byType(ReceiverStatusButton), findsNothing);
    expect(find.byType(TransferBanner), findsNothing);
  });

  test('Android announces each read before the corresponding shared batch', () async {
    const channel = EventChannel('org.localsend.localsend_app/localsend/shares');
    final messenger = TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    messenger.setMockStreamHandler(
      channel,
      MockStreamHandler.inline(
        onListen: (_, events) {
          for (final text in ['A', 'B']) {
            events.success('reading');
            events.success({'text': text, 'files': [], 'skipped': 0});
            if (text == 'A') events.success('home');
          }
        },
      ),
    );
    final seen = await AndroidShare.listen()
        .map((event) => event is AndroidShare ? event.text : event)
        .take(5)
        .toList()
        .timeout(const Duration(seconds: 5));
    expect(seen, [AndroidShareSignal.reading, 'A', AndroidShareSignal.home, AndroidShareSignal.reading, 'B']);
  });

  testWidgets('opening the launcher discards only the external share, including a pending read', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(390, 844);
    addTearDown(tester.view.reset);
    const channel = MethodChannel('org.localsend.localsend_app/localsend');
    final calls = <String>[];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(channel, (call) async {
      calls.add(call.method);
      return null;
    });
    await tester.pumpWidget(workspaceFixture(TargetPlatform.android, [], liveSelection: true));
    await tester.pumpAndSettle();
    final ref = tester.element(find.byType(TransferWorkspace)).ref;
    ref.redux(selectedSendingFilesProvider).dispatch(AddMessageAction(message: 'My own draft'));
    await tester.pumpAndSettle();
    await handleAndroidShareEvent(ref, AndroidShareSignal.reading);
    await tester.pump(const Duration(milliseconds: 50));
    await handleAndroidShareEvent(ref, AndroidShareSignal.home);
    await tester.pumpAndSettle();
    expect(find.text('My own draft'), findsOneWidget);
    for (final width in [390.0, 960.0]) {
      tester.view.physicalSize = Size(width, 780);
      await handleAndroidShareEvent(ref, AndroidShareSignal.reading);
      await handleAndroidShareEvent(ref, AndroidShare.fromMap({'text': 'external photo', 'files': [], 'skipped': 0}));
      await tester.pumpAndSettle();
      expect(find.text('external photo'), findsOneWidget);
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
      await handleAndroidShareEvent(ref, AndroidShareSignal.home);
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
      await tester.pumpAndSettle();
      expect(find.byType(BottomSheet), findsNothing);
      expect(find.text('My own draft'), findsOneWidget);
      expect(ref.read(homePageControllerProvider).sharedFiles, isNull);
      expect(calls, isEmpty);
    }
  });

  testWidgets('short share preparation keeps a warm draft and restores its page without flashing', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(390, 844);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(workspaceFixture(defaultTargetPlatform, [], liveSelection: true));
    await tester.pumpAndSettle();
    final view = tester.element(find.byType(TransferWorkspace));
    final ref = view.ref;
    ref.redux(selectedSendingFilesProvider).dispatch(AddMessageAction(message: 'Kept draft'));
    await tester.pumpAndSettle();
    ref.notifier(openingShareProvider).setState((_) => true);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 250));
    expect(find.text('Kept draft'), findsNothing);
    expect(find.byType(LoadingIndicator), findsNothing);
    ref.notifier(openingShareProvider).setState((_) => false);
    await tester.pumpAndSettle();
    expect(tester.element(find.byType(TransferWorkspace)), same(view));
    expect(find.text('Kept draft'), findsOneWidget);
    await tester.pump(const Duration(seconds: 1));
    expect(find.byType(LoadingIndicator), findsNothing);
  }, variant: phones);

  testWidgets('system Downloads uses the native Android destination and opens the downloads app', (tester) async {
    const channel = MethodChannel('org.localsend.localsend_app/localsend');
    final messenger = tester.binding.defaultBinaryMessenger;
    final calls = <String>[];
    messenger.setMockMethodCallHandler(channel, (call) async {
      calls.add(call.method);
      if (call.method == 'getDownloadsDirectory') return 'content://media/external_primary/downloads';
      return null;
    });
    addTearDown(() => messenger.setMockMethodCallHandler(channel, null));
    final destination = await getDefaultDestinationDirectory();
    expect(destinationLabel(destination), t.settingsTab.receive.downloads);
    await openFolder(folderPath: destination);
    expect(calls, ['getDownloadsDirectory', 'openDownloads']);
  }, variant: const TargetPlatformVariant({TargetPlatform.android}));

  for (final (platform, size) in [
    (TargetPlatform.windows, const Size(1100, 700)),
    (TargetPlatform.android, const Size(360, 740)),
    (TargetPlatform.android, const Size(1100, 700)),
    (TargetPlatform.iOS, const Size(812, 375)),
  ]) {
    testWidgets('a received batch stays in the $platform workspace at $size and restores the draft on Done', (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = size;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(workspaceFixture(platform, [], liveSelection: true));
      await tester.pumpAndSettle();
      final ref = tester.element(find.byType(TransferWorkspace)).ref;
      final server = ref.notifier(serverProvider) as _Server;
      ref.redux(selectedSendingFilesProvider).dispatch(AddMessageAction(message: 'my draft'));
      final progress = ref.notifier(fileTransferProvider);
      server.show(_incomingFile(SessionStatus.sending));
      progress.setStatus(sessionId: 'receive', fileId: _sampleFile.id, status: FileStatus.sending);
      progress.setProgress(sessionId: 'receive', fileId: _sampleFile.id, progress: .45);
      await tester.pumpAndSettle();
      expect(find.byType(TransferAppBar), findsOneWidget);
      if (platform == TargetPlatform.windows) {
        expect(find.byType(nav.NavigationRail), findsOneWidget);
        expect(find.byType(FileSources), findsNothing);
        expect(find.byType(PendingFileList), findsNothing);
      }
      expect(find.text('report'), findsOneWidget);
      expect(find.text('.pdf'), findsOneWidget);
      final summary = tester.widget<ListTile>(find.byKey(const ValueKey('transfer-summary-device-receive')));
      expect(summary.shape, const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(16))));
      expect(summary.contentPadding, const EdgeInsets.symmetric(horizontal: 16));
      expect(summary.titleAlignment, ListTileTitleAlignment.center);
      expect(find.text('my draft'), findsNothing);
      expect(find.text(t.sendTab.selection.pending), findsNothing);
      expect(find.text(t.sendTab.mobile.chooseContent), findsNothing);
      expect(find.byWidgetPredicate((w) => w is LinearProgressIndicator && (w.value! - .45).abs() < .001), findsOneWidget);
      await tester.tap(find.text(t.general.cancel));
      await tester.pumpAndSettle();
      await tester.tap(find.text(t.general.continueStr));
      await tester.pumpAndSettle();
      expect(ref.read(serverProvider)?.session?.status, SessionStatus.sending);
      progress.setStatus(sessionId: 'receive', fileId: _sampleFile.id, status: FileStatus.finished);
      server.show(_incomingFile(SessionStatus.finished));
      await tester.pumpAndSettle();
      expect(find.text('report (2)'), findsOneWidget);
      expect(find.text(t.progressPage.titleReceiving), findsNothing);
      expect(find.text(t.progressPage.received), findsOneWidget);
      expect(find.text('my draft'), findsNothing);
      if (platform == TargetPlatform.windows) expect(find.byType(FileSources), findsNothing);
      expect(find.byType(LinearProgressIndicator), findsNothing);
      await tester.tap(find.text(t.general.done));
      await tester.pumpAndSettle();
      expect(ref.read(serverProvider)?.session, isNull);
      if (platform == TargetPlatform.windows) expect(find.text(t.sendTab.replaceContent).hitTestable(), findsOneWidget);
      expect(find.text('my draft'), findsOneWidget);
    });
  }

  testWidgets('quick save replaces the old receipt and leaves history accessible after timeout', (tester) async {
    final originalKey = Routerino.navigatorKey;
    addTearDown(() => Routerino.navigatorKey = originalKey);
    final persistence = MockPersistenceService();
    when(persistence.getReceiveHistory()).thenReturn([]);
    when(persistence.isSaveToHistory()).thenReturn(true);
    final ref = RefenaContainer(
      overrides: [
        transferPresentationProvider.overrideWithBuilder((ref) => RouterTransferPresentation(ref)),
        persistenceProvider.overrideWithValue(persistence),
        settingsProvider.overrideWithNotifier((_) => _SettingsService(persistence, null)),
        tvProvider.overrideWithValue(false),
      ],
    );
    Routerino.navigatorKey = ref.read(navigationProvider).key;
    await tester.pumpWidget(MaterialApp(navigatorKey: Routerino.navigatorKey, home: const Scaffold()));
    await ref.notifier(settingsProvider).setQuickSaveMode(QuickSaveMode.on);
    ServerState? state;
    final receiver = bindIncomingReceiveWorkflow(
      ref,
      owner: ServerSessionStateOwner(
        readState: () => state,
        writeState: (next) => state = next,
      ),
    );
    for (final id in ['one', 'two']) {
      state = _Server().init().copyWith(
        session: _incomingFile(SessionStatus.sending, id: id).copyWith(senderAlias: id),
      );
      await receiver.onFileUploadResult(
        HttpServerFileUploadResultEvent(sessionId: id, fileId: _sampleFile.id, path: 'Downloads/$id.pdf', savedToGallery: false, error: null),
      );
      await tester.pumpAndSettle();
      expect(state?.session, isNull);
      expect(find.text('${t.progressPage.received} · $id'), findsOneWidget);
      expect(find.text(t.general.open), findsOneWidget);
      await tester.pump(const Duration(seconds: 1));
    }
    await tester.pump(const Duration(seconds: 4));
    await tester.pumpAndSettle();
    expect(find.byType(SnackBar), findsNothing);
    expect(ref.read(receiveHistoryProvider).map((e) => e.senderAlias), ['two', 'one']);
  });

  testWidgets('desktop rows select independently from favorites and details, with or without an IP', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(1000, 680);
    addTearDown(tester.view.reset);
    final other = _peer.copyWith(alias: 'Tablet', fingerprint: 'second', ip: null);
    final sent = <Device>[];
    await tester.pumpWidget(
      workspaceFixture(defaultTargetPlatform, [], peers: [_peer, other], liveSelection: true, onSend: (_, device) async => sent.add(device)),
    );
    await tester.pumpAndSettle();
    final ref = tester.element(find.byType(TransferWorkspace)).ref;
    ref.redux(selectedSendingFilesProvider).dispatch(AddMessageAction(message: 'draft'));
    await tester.pumpAndSettle();
    final rows = find.byType(DeviceListTile);
    final idleBadge = _deviceBadgeColor(tester, rows.first);
    final star = find.byTooltip(t.deviceDetailsPage.favorite).first;
    final info = find.byTooltip(t.deviceDetailsPage.title).first;
    final check = find.byType(Checkbox).first;
    expect(find.text(_peer.ip!), findsOneWidget);
    expect(tester.getSize(rows.first).height, tester.getSize(rows.last).height);
    expect(tester.getCenter(find.text(other.alias)).dy, closeTo(tester.getCenter(rows.last).dy, .5));
    for (final action in [star, info, check]) {
      expect(tester.getCenter(action).dy, closeTo(tester.getCenter(rows.first).dy, .5));
      expect(tester.getSize(action), const Size.square(40));
    }
    expect(tester.getCenter(info).dx - tester.getCenter(star).dx, closeTo(40, .5));
    expect(tester.getCenter(check).dx - tester.getCenter(info).dx, closeTo(40, .5));
    await tester.tap(find.text(_peer.alias));
    await tester.pumpAndSettle();
    expect(tester.widget<Checkbox>(check).value, isTrue);
    expect(_deviceBadgeColor(tester, rows.first), isNot(idleBadge));
    await tester.tap(star);
    await tester.pumpAndSettle();
    expect(find.byType(FavoriteEditDialog), findsOneWidget);
    await tester.tap(find.text(t.general.cancel));
    await tester.pumpAndSettle();
    expect(tester.widget<Checkbox>(check).value, isTrue);
    await tester.tap(info);
    await tester.pumpAndSettle();
    expect(find.byType(DeviceDetailsPage), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(tester.widget<Checkbox>(check).value, isTrue);
    await tester.tap(find.byType(DeviceAvatar).first);
    await tester.pumpAndSettle();
    expect(tester.widget<Checkbox>(check).value, isFalse);
    await tester.tap(find.text(_peer.ip!));
    await tester.pumpAndSettle();
    expect(tester.widget<Checkbox>(check).value, isTrue);
    await tester.tap(check);
    await tester.pumpAndSettle();
    expect(tester.widget<Checkbox>(check).value, isFalse);
    await ref.notifier(deviceNicknamesProvider).rename(_peer.fingerprint, 'Phone');
    await tester.pumpAndSettle();
    final label = t.deviceDetailsPage.nameWithNickname(nickname: 'Phone', name: _peer.alias);
    expect(find.text(label), findsOneWidget);
    expect(find.text(_peer.ip!), findsOneWidget);
    expect(sent, isEmpty);
    expect(ref.read(selectedSendingFilesProvider), hasLength(1));
  }, variant: TargetPlatformVariant.desktop());

  testWidgets('desktop send keeps checked devices across batches and never sends on selection', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(1000, 680);
    addTearDown(tester.view.reset);
    final second = _peer.copyWith(alias: 'Tablet', fingerprint: 'tablet', ip: '192.168.1.3');
    final sent = <Device>[];
    await tester.pumpWidget(
      workspaceFixture(TargetPlatform.windows, [], liveSelection: true, peers: [_peer, second], onSend: (_, device) async => sent.add(device)),
    );
    await tester.pumpAndSettle();
    final ref = tester.element(find.byType(TransferWorkspace)).ref;
    final selection = ref.redux(selectedSendingFilesProvider);
    await tester.tap(find.byType(Checkbox).last);
    selection.dispatch(AddMessageAction(message: 'first'));
    await tester.pumpAndSettle();
    expect(sent, isEmpty);
    final send = find.widgetWithText(FilledButton, t.sendTab.sendTo(device: second.alias));
    await tester.tap(send);
    selection.dispatch(ClearSelectionAction());
    await tester.pumpAndSettle();
    selection.dispatch(AddMessageAction(message: 'second'));
    await tester.pumpAndSettle();
    await tester.tap(send);
    await tester.pumpAndSettle();
    await tester.tap(find.byType(Checkbox).first);
    await tester.pumpAndSettle();
    expect(find.text(t.sendTab.mobile.several(n: 2)), findsOneWidget);
    await tester.tap(find.byType(Checkbox).last);
    await tester.pumpAndSettle();
    expect(sent, [second, second]);
    await tester.tap(find.widgetWithText(FilledButton, t.sendTab.sendTo(device: _peer.alias)));
    expect(sent, [second, second, _peer]);
  });

  testWidgets('desktop Send offers a choice, discards cancelled edits and reuses confirmed recipients', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(1000, 680);
    addTearDown(tester.view.reset);
    final sent = <Device>[];
    await tester.pumpWidget(
      workspaceFixture(defaultTargetPlatform, [], liveSelection: true, onSend: (_, device) async => sent.add(device)),
    );
    await tester.pumpAndSettle();
    final ref = tester.element(find.byType(TransferWorkspace)).ref;
    final files = ref.redux(selectedSendingFilesProvider);
    files.dispatch(AddMessageAction(message: 'first'));
    await tester.pumpAndSettle();
    final open = find.widgetWithText(FilledButton, t.sendTab.chooseDevice);
    final dialog = find.byType(AlertDialog);
    final confirm = find.descendant(of: dialog, matching: find.byType(FilledButton));
    final row = find.descendant(of: dialog, matching: find.byKey(ValueKey(_peer.fingerprint)));
    for (final action in ['cancel', 'escape', 'send']) {
      await tester.tap(open);
      await tester.pumpAndSettle();
      expect(tester.widget<FilledButton>(confirm).onPressed, isNull);
      expect(tester.widget<Semantics>(row).properties.selected, isFalse);
      await tester.tap(row);
      await tester.pumpAndSettle();
      expect(tester.widget<Semantics>(row).properties.selected, isTrue);
      expect(sent, isEmpty);
      expect(ref.read(desktopRecipientProvider).contains(_peer), isFalse);
      if (action == 'escape') {
        await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      } else {
        await tester.tap(action == 'cancel' ? find.text(t.general.cancel) : confirm);
      }
      await tester.pumpAndSettle();
      expect(dialog, findsNothing);
      expect(ref.read(selectedSendingFilesProvider), hasLength(1));
    }
    expect(sent, [_peer]);
    files.dispatch(AddMessageAction(message: 'next', replace: true));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, t.sendTab.sendTo(device: _peer.alias)));
    await tester.pumpAndSettle();
    expect(dialog, findsNothing);
    expect(sent, [_peer, _peer]);
  }, variant: TargetPlatformVariant.desktop());

  testWidgets('desktop picker follows live discovery and never transfers a replaced draft', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(1000, 680);
    addTearDown(tester.view.reset);
    final peers = StateProvider<List<Device>>((_) => []);
    final sent = <Device>[];
    await tester.pumpWidget(
      workspaceFixture(TargetPlatform.windows, [], liveSelection: true, changingPeers: peers, onSend: (_, device) async => sent.add(device)),
    );
    await tester.pumpAndSettle();
    final ref = tester.element(find.byType(TransferWorkspace)).ref;
    final files = ref.redux(selectedSendingFilesProvider);
    files.dispatch(AddMessageAction(message: 'old'));
    await tester.pumpAndSettle();
    final open = find.widgetWithText(FilledButton, t.sendTab.chooseDevice);
    final dialog = find.byType(AlertDialog);
    final confirm = find.descendant(of: dialog, matching: find.byType(FilledButton));
    await tester.tap(open);
    await tester.pumpAndSettle();
    expect(find.descendant(of: dialog, matching: find.byTooltip(t.sendTab.scan)), findsOneWidget);
    expect(find.descendant(of: dialog, matching: find.text(t.sendTab.connectByIp)), findsOneWidget);
    expect(find.descendant(of: dialog, matching: find.text(t.sendTab.discoveryHint)), findsOneWidget);
    final originalRoute = ModalRoute.of(tester.element(dialog));
    final titleX = tester.getTopLeft(find.descendant(of: dialog, matching: find.text(t.sendTab.chooseDevice))).dx;
    await tester.tap(find.descendant(of: dialog, matching: find.text(t.sendTab.connectByIp)));
    await tester.pumpAndSettle();
    expect(find.byType(AddressInputDialog), findsOneWidget);
    expect(dialog, findsOneWidget);
    expect(ModalRoute.of(tester.element(dialog)), same(originalRoute));
    expect(tester.getTopLeft(find.text(t.dialogs.addressInput.title)).dx, closeTo(titleX, .5));
    await tester.tap(find.descendant(of: find.byType(AddressInputDialog), matching: find.text(t.general.cancel)));
    await tester.pumpAndSettle();
    expect(dialog, findsOneWidget);
    expect(tester.widget<FilledButton>(confirm).onPressed, isNull);
    ref.notifier(peers).setState((_) => [_peer]);
    await tester.pumpAndSettle();
    await tester.tap(find.descendant(of: dialog, matching: find.text(_peer.alias)));
    await tester.pumpAndSettle();
    expect(tester.widget<FilledButton>(confirm).onPressed, isNotNull);
    ref.notifier(peers).setState((_) => [_peer.copyWith(fingerprint: 'another')]);
    await tester.pumpAndSettle();
    expect(tester.widget<FilledButton>(confirm).onPressed, isNull);
    files.dispatch(AddMessageAction(message: 'new', replace: true));
    await tester.pumpAndSettle();
    expect(dialog, findsNothing);
    await tester.tap(open);
    await tester.pumpAndSettle();
    await tester.tap(find.descendant(of: dialog, matching: find.byTooltip(t.sendTab.connectByIp)));
    await tester.pumpAndSettle();
    expect(find.byType(AddressInputDialog), findsOneWidget);
    files.dispatch(AddMessageAction(message: 'replaced while connecting', replace: true));
    await tester.pumpAndSettle();
    expect(dialog, findsNothing);
    expect(find.byType(AddressInputDialog), findsNothing);
    await tester.tap(open);
    await tester.pumpAndSettle();
    await tester.tap(find.descendant(of: dialog, matching: find.text(_peer.alias)));
    await tester.pumpAndSettle();
    final server = ref.notifier(serverProvider) as _Server;
    server.show(_incomingFile(SessionStatus.sending));
    await tester.pumpAndSettle();
    expect(dialog, findsNothing);
    expect(find.byType(TransferSummary), findsOneWidget);
    expect(sent, isEmpty);
    expect(ref.read(desktopRecipientProvider).fingerprints, isEmpty);
  });

  testWidgets('desktop picker sends one batch to multiple recipients from a scrollable list', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(1000, 680);
    addTearDown(tester.view.reset);
    final devices = [for (var i = 1; i <= 12; i++) _peer.copyWith(alias: 'Device $i', fingerprint: 'peer$i', ip: '192.168.1.$i')];
    final sender = _PhoneSender();
    await tester.pumpWidget(
      workspaceFixture(TargetPlatform.windows, [], liveSelection: true, scale: 1.4, brightness: Brightness.dark, peers: devices, sender: sender),
    );
    await tester.pumpAndSettle();
    final ref = tester.element(find.byType(TransferWorkspace)).ref;
    ref.redux(selectedSendingFilesProvider).dispatch(AddMessageAction(message: 'picked'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, t.sendTab.chooseDevice));
    await tester.pumpAndSettle();
    final strip = find.byKey(const ValueKey('recipient-strip'));
    final scrollable = find.descendant(of: strip, matching: find.byType(Scrollable));
    expect(tester.widget<Scrollable>(scrollable).axisDirection, AxisDirection.right);
    await tester.tap(find.descendant(of: strip, matching: find.text(devices.first.alias)));
    await tester.pumpAndSettle();
    final scrollbar = tester.widget<Scrollbar>(find.descendant(of: strip, matching: find.byType(Scrollbar)));
    expect(scrollbar.thumbVisibility, isFalse);
    final firstLabel = find.descendant(of: strip, matching: find.text(devices.first.alias));
    expect(tester.getBottomLeft(strip).dy - tester.getBottomLeft(firstLabel).dy, greaterThanOrEqualTo(16));
    await tester.sendEventToBinding(
      PointerScrollEvent(kind: PointerDeviceKind.mouse, position: tester.getCenter(strip), scrollDelta: const Offset(0, 160)),
    );
    await tester.pumpAndSettle();
    expect(scrollbar.controller!.offset, greaterThan(0));
    final last = find.descendant(of: strip, matching: find.text(devices.last.alias));
    await tester.scrollUntilVisible(last, 200, scrollable: scrollable);
    await tester.pumpAndSettle();
    await tester.tap(last);
    await tester.pumpAndSettle();
    expect(sender.batches, isEmpty);
    await tester.tap(find.widgetWithText(FilledButton, t.sendTab.mobile.several(n: 2)));
    await tester.pumpAndSettle();
    expect(sender.batches.keys, unorderedEquals(['peer1', 'peer12']));
    expect(find.byType(TransferSummary), findsNWidgets(2));
    expect(find.byType(PendingFileList), findsNothing);
    sender.respond('peer1', SessionStatus.finished);
    sender.respond('peer12', SessionStatus.finished);
    await tester.pumpAndSettle();
    expect(ref.read(desktopRecipientProvider).resolve(devices), [devices.first, devices.last]);
    expect(ref.read(selectedSendingFilesProvider), isEmpty);
  });

  testWidgets('scrolling a long active batch keeps progress and Stop visible', (tester) async {
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    tester.view.physicalSize = defaultTargetPlatform == TargetPlatform.windows ? const Size(1000, 680) : const Size(390, 730);
    final sender = _PhoneSender();
    await tester.pumpWidget(workspaceFixture(defaultTargetPlatform, [], liveSelection: true, sender: sender));
    await tester.pumpAndSettle();
    final ref = tester.element(find.byType(TransferWorkspace)).ref;
    for (int i = 0; i < 24; i++) {
      ref.redux(selectedSendingFilesProvider).dispatch(AddMessageAction(message: 'Note $i'));
    }
    final sending = sender.startSession(target: _peer, files: ref.read(selectedSendingFilesProvider), background: false);
    sender.respond('peer', SessionStatus.sending);
    ref.notifier(fileTransferProvider)
      ..setStatus(sessionId: 'peer', fileId: '23', status: FileStatus.sending)
      ..setProgress(sessionId: 'peer', fileId: '23', progress: .5);
    await tester.pumpAndSettle();
    final scrollable = find.ancestor(of: find.byType(TransferSummary), matching: find.byType(Scrollable)).first;
    await tester.scrollUntilVisible(find.text('Note 23'), 320, scrollable: scrollable);
    await tester.pumpAndSettle();
    expect(find.text('Note 23').hitTestable(), findsOneWidget);
    expect(find.text(t.general.cancel).hitTestable(), findsOneWidget);
    expect(find.byType(LinearProgressIndicator).hitTestable(), findsOneWidget);
    expect(tester.getBottomLeft(find.byType(TransferSummary)).dy, lessThanOrEqualTo(tester.getTopLeft(find.text('Note 23')).dy));
    await tester.tap(find.text(t.general.cancel));
    await tester.pumpAndSettle();
    expect(find.text(t.dialogs.cancelSession.title), findsOneWidget);
    sender.respond('peer', SessionStatus.finished);
    await sending;
    await tester.pumpAndSettle();
    expect(find.text(t.dialogs.cancelSession.title), findsNothing);
    expect(ref.read(sendProvider)['peer']?.status, SessionStatus.finished);
    expect(find.text(t.general.done).hitTestable(), findsOneWidget);
    expect(tester.takeException(), isNull);
  }, variant: const TargetPlatformVariant({TargetPlatform.windows, TargetPlatform.android}));

  testWidgets('simultaneous PIN requests identify each recipient and release one prompt at a time', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = defaultTargetPlatform == TargetPlatform.windows ? const Size(1000, 680) : const Size(390, 730);
    addTearDown(tester.view.reset);
    final original = Routerino.navigatorKey;
    addTearDown(() => Routerino.navigatorKey = original);
    Routerino.navigatorKey = GlobalKey<NavigatorState>();
    final sender = _PhoneSender();
    final tablet = _peer.copyWith(alias: 'Studio tablet', fingerprint: 'tablet', ip: '192.168.1.3');
    final other = _peer.copyWith(alias: 'Not available', fingerprint: 'gone', ip: '192.168.1.4');
    await tester.pumpWidget(workspaceFixture(defaultTargetPlatform, [], sender: sender, navigatorKey: Routerino.navigatorKey, liveSelection: true));
    await tester.pumpAndSettle();
    final ref = tester.element(find.byType(TransferWorkspace)).ref;
    ref.redux(selectedSendingFilesProvider).dispatch(AddMessageAction(message: 'Notes'));
    final draft = ref.read(selectedSendingFilesProvider);
    final sending = [
      for (final target in [_peer, tablet, other]) sender.startSession(target: target, files: draft, background: true),
    ];
    final presentation = ref.read(transferPresentationProvider);
    final first = presentation.promptSendPin(sessionId: 'peer', showInvalidPin: true);
    final second = presentation.promptSendPin(sessionId: 'tablet', showInvalidPin: false);
    final third = presentation.promptSendPin(sessionId: 'gone', showInvalidPin: false);
    await tester.pumpAndSettle();
    final dialog = find.byType(PinDialog, skipOffstage: false);
    expect(dialog, findsOneWidget);
    expect(
      find.descendant(
        of: dialog,
        matching: find.text(t.sendTab.sendTo(device: _peer.alias)),
      ),
      findsOneWidget,
    );
    expect(find.descendant(of: dialog, matching: find.text(_peer.ip!)), findsOneWidget);
    expect(find.text(t.dialogs.pin.retry), findsOneWidget);
    sender.respond('gone', SessionStatus.canceledBySender);
    await tester.enterText(find.descendant(of: dialog, matching: find.byType(TextFormField)), 'A7z3');
    await tester.pumpAndSettle();
    await tester.tap(find.text(t.general.confirm));
    await tester.pump(const Duration(milliseconds: 30));
    expect(dialog, findsOneWidget);
    await tester.pumpAndSettle();
    expect(dialog, findsOneWidget);
    expect(
      find.descendant(
        of: dialog,
        matching: find.text(t.sendTab.sendTo(device: tablet.alias)),
      ),
      findsOneWidget,
    );
    expect(find.text(t.dialogs.pin.retry), findsNothing);
    expect(await first, 'A7z3');
    final input = tester.widget<EditableText>(find.descendant(of: dialog, matching: find.byType(EditableText)));
    expect(input.controller.text, isEmpty);
    sender.respond('tablet', SessionStatus.canceledByReceiver);
    await tester.pumpAndSettle();
    expect(dialog, findsNothing);
    expect(await second, isNull);
    expect(await third, isNull);
    sender.respond('peer', SessionStatus.tooManyAttempts);
    await Future.wait(sending);
    await tester.pumpAndSettle();
    expect(ref.read(selectedSendingFilesProvider), same(draft));
    expect(dialog, findsNothing);
    expect(tester.takeException(), isNull);
  }, variant: const TargetPlatformVariant({TargetPlatform.android, TargetPlatform.windows}));

  testWidgets('disposing a covered share page leaves the newer browser download active', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(400, 800);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(workspaceFixture(TargetPlatform.android, []));
    await tester.pumpAndSettle();
    final home = tester.element(find.byType(TransferWorkspace));
    final server = home.ref.notifier(serverProvider) as _Server;
    final first = WebSharePage.open(home, []);
    await tester.pumpAndSettle();
    final replaced = ModalRoute.of(tester.element(find.byType(WebSharePage)))!;
    final second = WebSharePage.open(home, []);
    await tester.pumpAndSettle();
    final replacement = home.read(serverProvider)?.web;
    expect(replacement, isNotNull);
    Navigator.of(home).removeRoute(replaced);
    await tester.pumpAndSettle();
    await first;
    expect(server.restores, 0);
    expect(home.read(serverProvider)?.web, same(replacement));
    expect(find.byType(WebSharePage), findsOneWidget);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.byType(WebSharePage), findsNothing);
    await second;
    expect(server.restores, 1);
    expect(home.read(serverProvider)?.web, isNull);
    expect(tester.takeException(), isNull);
  });

  testWidgets('a covered file prompt expires without closing the foreground route', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: Scaffold(body: Text('workspace'))));
    final context = tester.element(find.text('workspace'));
    final prompt = OpenFileDialog.open(
      context,
      filePath: 'fixture/report.pdf',
      fileName: 'report.pdf',
      fileType: FileType.other,
      openGallery: false,
    );
    await tester.pumpAndSettle();
    final incoming = showDialog<void>(
      context: context,
      builder: (dialog) => AlertDialog(
        title: const Text('Another request'),
        actions: [TextButton(onPressed: () => Navigator.pop(dialog), child: const Text('Return'))],
      ),
    );
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 7));
    await tester.pumpAndSettle();
    expect(find.text('Another request'), findsOneWidget);
    await tester.tap(find.text('Return'));
    await tester.pumpAndSettle();
    expect(find.byType(OpenFileDialog, skipOffstage: false), findsNothing);
    expect(find.text('workspace').hitTestable(), findsOneWidget);
    await Future.wait([prompt, incoming]);
    expect(tester.takeException(), isNull);
  }, variant: const TargetPlatformVariant({TargetPlatform.android, TargetPlatform.windows}));

  testWidgets('a local storage failure is described once and a recovered path cannot change the explanation', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = defaultTargetPlatform == TargetPlatform.windows ? const Size(1000, 680) : const Size(390, 730);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(workspaceFixture(defaultTargetPlatform, []));
    await tester.pumpAndSettle();
    final ref = tester.element(find.byType(TransferWorkspace)).ref;
    final server = ref.notifier(serverProvider) as _Server;
    ref.notifier(fileTransferProvider).setStatus(sessionId: 'receive', fileId: _sampleFile.id, status: FileStatus.failed);
    final base = _incomingFile(SessionStatus.finishedWithErrors);
    final row = base.files.values.single;
    for (final (error, title, hint) in [
      (
        'failed to flush file: No space left on device (os error 28)\nReceive work retained at: /tmp/certificate.pdf',
        t.failures.storage,
        t.failures.storageHint,
      ),
      ('PlatformException(STORAGE_ERROR, Receive directory is no longer granted, null, null)', t.failures.save, t.failures.saveHint),
    ]) {
      server.show(base.copyWith(files: {_sampleFile.id: row.copyWith(errorMessage: error)}));
      await tester.pumpAndSettle();
      expect(find.text(title), findsOneWidget);
      expect(find.text(hint), findsOneWidget);
      expect(find.byType(TransferNotice), findsOneWidget);
      expect(find.textContaining('PlatformException'), findsNothing);
      expect(find.textContaining('certificate.pdf'), findsNothing);
      expect(find.byTooltip(t.progressPage.retry), findsNothing);
      expect(find.byType(AlertDialog), findsNothing);
    }
  }, variant: const TargetPlatformVariant({TargetPlatform.android, TargetPlatform.windows}));

  testWidgets('connection and unknown file failures never render transport diagnostics', (tester) async {
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final desktop = defaultTargetPlatform == TargetPlatform.windows;
    tester.view.physicalSize = desktop ? const Size(1000, 680) : const Size(390, 730);
    final sender = _PhoneSender();
    await tester.pumpWidget(workspaceFixture(defaultTargetPlatform, [], liveSelection: true, sender: sender));
    await tester.pumpAndSettle();
    final ref = tester.element(find.byType(TransferWorkspace)).ref;
    const message = 'notes\nhttps://example.com/details';
    ref.redux(selectedSendingFilesProvider).dispatch(AddMessageAction(message: message));
    final files = ref.read(selectedSendingFilesProvider);
    for (final problem in [TransferIssue.unreachable, null]) {
      final sending = sender.startSession(target: _peer, files: files, background: true);
      await tester.pumpAndSettle();
      expect(find.text('notes https://example.com/details'), findsOneWidget);
      expect(find.text(files.single.name), findsNothing);
      const diagnostic = 'StateError: raw platform payload (os error 111)';
      ref.notifier(fileTransferProvider).setStatus(sessionId: 'peer', fileId: '0', status: FileStatus.failed);
      sender.respond('peer', SessionStatus.finishedWithErrors, issue: problem, fileFailure: problem == null ? diagnostic : null);
      await sending;
      await tester.pumpAndSettle();
      expect(find.textContaining(t.failures.notSent), findsOneWidget);
      expect(find.textContaining('os error'), findsNothing);
      if (problem != null) {
        expect(find.text(t.failures.unreachable), findsOneWidget);
        expect(find.text(t.failures.unreachableHint), findsOneWidget);
      } else {
        expect(find.text(t.failures.send), findsOneWidget);
        expect(find.text(t.failures.sendHint), findsOneWidget);
        expect(find.byTooltip(t.failures.send), findsNothing);
        expect(find.byType(AlertDialog), findsNothing);
        expect(find.textContaining('raw platform'), findsNothing);
      }
      expect(find.text(t.general.done), findsNothing);
      await tester.tap(find.text(t.general.close));
      await tester.pumpAndSettle();
      expect(ref.read(selectedSendingFilesProvider), same(files));
      expect(tester.takeException(), isNull);
    }
  }, variant: TargetPlatformVariant({TargetPlatform.windows, TargetPlatform.android}));

  testWidgets('one desktop action sends each batch to all checked peers and keeps a failed draft', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(1000, 680);
    addTearDown(tester.view.reset);
    final second = _peer.copyWith(alias: 'Tablet', fingerprint: 'tablet', ip: '192.168.1.3');
    final sender = _PhoneSender();
    await tester.pumpWidget(workspaceFixture(TargetPlatform.windows, [], liveSelection: true, peers: [_peer, second], sender: sender));
    await tester.pumpAndSettle();
    final ref = tester.element(find.byType(TransferWorkspace)).ref;
    for (final box in find.byType(Checkbox).evaluate().toList()) {
      await tester.tap(find.byWidget(box.widget));
    }
    await tester.pumpAndSettle();
    final send = find.widgetWithText(FilledButton, t.sendTab.mobile.several(n: 2));
    for (final result in [SessionStatus.finished, SessionStatus.declined]) {
      ref.redux(selectedSendingFilesProvider).dispatch(AddMessageAction(message: result.name));
      await tester.pumpAndSettle();
      expect(find.byType(Checkbox), findsNWidgets(2));
      expect(tester.widgetList<Checkbox>(find.byType(Checkbox)).every((item) => item.value == true), isTrue);
      expect(sender.batches, isEmpty);
      await tester.tap(send);
      await tester.pump();
      expect(sender.batches.keys, unorderedEquals(['peer', 'tablet']));
      expect(sender.batches['peer'], same(sender.batches['tablet']));
      expect(send, findsNothing);
      expect(find.byType(PendingFileList), findsNothing);
      expect(find.byType(TransferSummary), findsNWidgets(2));
      expect(find.text(result.name), findsNWidgets(2));
      sender.respond('peer', SessionStatus.sending);
      ref.notifier(fileTransferProvider)
        ..setStatus(sessionId: 'peer', fileId: '0', status: FileStatus.sending)
        ..setProgress(sessionId: 'peer', fileId: '0', progress: .45);
      await tester.pumpAndSettle();
      expect(find.text(t.progressPage.titleSending), findsOneWidget);
      expect(find.text(t.sendPage.waiting), findsOneWidget);
      expect(find.textContaining('45%'), findsOneWidget);
      expect(find.text(t.general.cancel), findsNWidgets(2));
      expect(find.byType(PendingFileList), findsNothing);
      sender.respond('peer', SessionStatus.finished);
      await tester.pump();
      expect(ref.read(selectedSendingFilesProvider), isNotEmpty);
      expect(find.byType(PendingFileList), findsNothing);
      expect(find.text(result.name), findsOneWidget);
      if (result == SessionStatus.declined) {
        ref.notifier(fileTransferProvider).setStatus(sessionId: 'tablet', fileId: '0', status: FileStatus.skipped);
      }
      sender.respond('tablet', result);
      await tester.pumpAndSettle();
      expect(ref.read(selectedSendingFilesProvider).isEmpty, result == SessionStatus.finished);
      expect(find.byType(PendingFileList), findsNothing);
      if (result == SessionStatus.declined) {
        final summary = find.byKey(const ValueKey('transfer-summary-device-tablet'));
        expect(find.descendant(of: summary, matching: find.text(t.progressPage.fileCount(n: 1))), findsOneWidget);
        await tester.tap(find.text(t.general.close));
        await tester.pumpAndSettle();
        expect(find.text(result.name), findsOneWidget);
        expect(send, findsOneWidget);
      }
      sender.batches.clear();
    }
  });

  testWidgets('mobile multi-send shows progress instead of a draft through rotation, then restores a declined batch', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(390, 844);
    addTearDown(tester.view.reset);
    final sender = _PhoneSender();
    final second = _peer.copyWith(alias: 'Tablet', fingerprint: 'tablet', ip: '192.168.1.3');
    await tester.pumpWidget(workspaceFixture(defaultTargetPlatform, [], liveSelection: true, peers: [_peer, second], sender: sender));
    final ref = tester.element(find.byType(TransferWorkspace)).ref;
    const name = 'Project/Part A/plan.pdf';
    await ref.notifier(selectedSendingFilesProvider).beginImport(replace: false).files([
      () => CrossFileConverters.convertFileInfo(FileInfo(name: name, size: 1024, uri: 'content://plan', lastModified: null)),
    ]);
    await tester.pumpAndSettle();
    await tester.tap(find.text(_peer.alias));
    await tester.tap(find.text(second.alias));
    await tester.pumpAndSettle();
    final send = find.text(t.sendTab.mobile.several(n: 2));
    await tester.tap(send);
    await tester.pumpAndSettle();
    expect(find.text(t.sendPage.waiting), findsNWidgets(2));
    sender.respond('tablet', SessionStatus.finished);
    sender.respond('peer', SessionStatus.sending);
    ref.notifier(fileTransferProvider)
      ..setStatus(sessionId: 'peer', fileId: '0', status: FileStatus.sending)
      ..setProgress(sessionId: 'peer', fileId: '0', progress: .45);
    for (final size in [const Size(390, 844), const Size(812, 375), const Size(1100, 700)]) {
      tester.view.physicalSize = size;
      await tester.pumpAndSettle();
      expect(find.text(t.sendTab.selection.pending), findsNothing);
      expect(find.textContaining(t.sendTab.mobile.selected(n: 1)), findsNothing);
      expect(find.byTooltip(t.sendTab.selection.remove), findsNothing);
      expect(find.text('plan').hitTestable(), findsOneWidget);
      expect(find.textContaining('45%').hitTestable(), findsOneWidget);
      expect(find.text(t.general.cancel).hitTestable(), findsOneWidget);
      expect(send, findsNothing);
    }
    sender.respond('peer', SessionStatus.canceledByReceiver);
    await tester.pumpAndSettle();
    await tester.tap(find.text(t.general.close));
    await tester.pumpAndSettle();
    expect(send.hitTestable(), findsOneWidget);
    expect(find.text(t.sendTab.selection.pending), findsOneWidget);
    expect(find.byTooltip(t.sendTab.selection.remove), findsOneWidget);
    expect(ref.read(selectedSendingFilesProvider).single.name, name);
  }, variant: phones);

  test('a remembered desktop recipient follows its fingerprint across address changes', () {
    final choice = RecipientSelection({_peer.fingerprint});
    final moved = _peer.copyWith(ip: '192.168.1.12');
    final other = _peer.copyWith(fingerprint: 'other');
    expect(choice.resolve([other, _peer.copyWith(https: false)]), isEmpty);
    expect(choice.resolve([other, moved]), [moved]);
    expect(choice.resolve([]), isEmpty);
  });

  testWidgets('an old cancel confirmation cannot stop the next receive session', (tester) async {
    await tester.pumpWidget(workspaceFixture(TargetPlatform.windows, []));
    final ref = tester.element(find.byType(TransferWorkspace)).ref;
    final server = ref.notifier(serverProvider) as _Server;
    server.show(_incomingFile(SessionStatus.sending));
    await tester.pumpAndSettle();
    await tester.tap(find.text(t.general.cancel));
    await tester.pumpAndSettle();
    expect(find.text(t.general.stop), findsOneWidget);
    server.show(_incomingFile(SessionStatus.sending, id: 'next'));
    await tester.pumpAndSettle();
    expect(find.text(t.general.stop), findsNothing);
    expect(ref.read(serverProvider)?.session?.sessionId, 'next');
    expect(find.text(t.progressPage.titleReceiving), findsOneWidget);
  });

  testWidgets('the first frame is the transfer workspace and local details never replace the rail', (tester) async {
    await tester.pumpWidget(workspaceFixture(defaultTargetPlatform, []));
    expect(find.byType(TransferWorkspace), findsOneWidget);
    expect(find.byType(ReceiveTab), findsNothing);
    expect(find.text(t.sendTab.dropHere), findsOneWidget);
    expect(find.text(t.sendTab.selection.pasteHint(shortcut: defaultTargetPlatform == TargetPlatform.macOS ? '⌘ V' : 'Ctrl + V')), findsOneWidget);
    expect(find.text(_name), findsOneWidget);
    expect(tester.getBottomLeft(find.text(_name)).dy, lessThanOrEqualTo(tester.getTopLeft(find.text(t.sendTab.ready)).dy));
    expect(find.text(t.receiveTab.link), findsNothing);
    await tester.tap(find.text(t.sendTab.ready));
    await tester.pumpAndSettle();
    expect(find.byType(BackButton), findsNothing);
    expect(find.byType(nav.NavigationRail), findsOneWidget);
    expect(find.byType(TransferWorkspace), findsOneWidget);
    expect(find.byWidgetPredicate((widget) => widget is SelectableText && widget.data == _name), findsOneWidget);
    expect(tester.getTopRight(find.byTooltip(t.general.settings)).dx, lessThan(tester.view.physicalSize.width / tester.view.devicePixelRatio - 16));
    for (final ip in _ips) {
      expect(find.text(ip), findsOneWidget);
    }
    expect(find.byTooltip(t.general.copy), findsNWidgets(2));
    expect(tester.getBottomLeft(find.text(_ips.first)).dy, lessThan(tester.getTopLeft(find.text(_ips.last)).dy));
    await tester.tap(find.byTooltip(t.general.settings));
    await tester.pumpAndSettle();
    expect(find.text(t.settingsTab.general.brightness), findsOneWidget);
    expect(find.text(_ips.first), findsNothing);
    expect(find.byType(nav.NavigationRail), findsOneWidget);
    expect(tester.takeException(), isNull);
  }, variant: TargetPlatformVariant.desktop());

  testWidgets('Escape closes local details on first open and Enter reopens them from the receiver button', (tester) async {
    final original = Routerino.navigatorKey;
    addTearDown(() => Routerino.navigatorKey = original);
    Routerino.navigatorKey = GlobalKey<NavigatorState>();
    await tester.pumpWidget(ShortcutWatcher(child: workspaceFixture(defaultTargetPlatform, [], navigatorKey: Routerino.navigatorKey)));
    await tester.pumpAndSettle();
    final status = find.text(t.sendTab.ready);
    final receiver = find.ancestor(of: status, matching: find.bySubtype<TextButton>());
    await tester.tap(status);
    await tester.pumpAndSettle();
    expect(find.text(_ips.first), findsOneWidget);
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    expect(find.text(_ips.first), findsNothing);
    expect(tester.getSemantics(receiver).getSemanticsData().flagsCollection.isFocused, Tristate.isTrue);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(find.text(_ips.first), findsOneWidget);
    expect(find.byType(TransferWorkspace), findsOneWidget);
  }, variant: TargetPlatformVariant.desktop());

  testWidgets('rail selection is immediate and a quick second choice replaces the pending destination', (tester) async {
    await tester.pumpWidget(workspaceFixture(defaultTargetPlatform, []));
    await tester.pumpAndSettle();
    final rail = find.byType(nav.NavigationRail);
    final page = find.byType(DestinationTransition);
    double opacity() => tester.widget<FadeTransition>(find.descendant(of: page, matching: find.byType(FadeTransition)).first).opacity.value;
    await tester.tap(find.descendant(of: rail, matching: find.text(t.receiveHistoryPage.title)));
    await tester.pump();
    expect(tester.widget<nav.NavigationRail>(rail).selectedIndex, 1);
    await tester.pump(const Duration(milliseconds: 45));
    expect(find.byType(TransferWorkspace), findsOneWidget);
    expect(opacity(), inExclusiveRange(0, 1));
    await tester.tap(find.text(t.settingsTab.title));
    for (var frame = 0; frame < 16; frame++) {
      await tester.pump(const Duration(milliseconds: 16));
      expect(opacity(), greaterThan(0), reason: 'blank workspace at frame $frame');
    }
    await tester.pumpAndSettle();
    expect(tester.widget<nav.NavigationRail>(rail).selectedIndex, 2);
    expect(find.byType(TransferWorkspace), findsNothing);
    expect(find.byType(SettingsDisclosure), findsOneWidget);
    expect(opacity(), 1);
  }, variant: TargetPlatformVariant.desktop());

  testWidgets('the drop area stays visible and full width while retracting, including on reversal', (tester) async {
    await tester.pumpWidget(workspaceFixture(TargetPlatform.windows, [], liveSelection: true));
    await tester.pumpAndSettle();
    final files = tester.element(find.byType(TransferWorkspace)).ref.redux(selectedSendingFilesProvider);
    final banner = find.byType(TransferBanner);
    final width = tester.getSize(banner).width;
    final start = tester.getSize(find.byType(FileSources)).height;
    files.dispatch(AddMessageAction(message: 'draft'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 16));
    await tester.pump(const Duration(milliseconds: 48));
    expect(tester.getSize(banner).width, width);
    final middle = tester.getSize(find.byType(FileSources)).height;
    expect(middle, lessThan(start));
    files.dispatch(ClearSelectionAction());
    await tester.pump();
    expect(tester.getSize(find.byType(FileSources)).height, closeTo(middle, .01));
    await tester.pumpAndSettle();
    expect(tester.getSize(find.byType(FileSources)).height, start);
  });

  testWidgets('disabled animations switch the content on the next frame', (tester) async {
    await tester.pumpWidget(workspaceFixture(TargetPlatform.windows, [], animations: false));
    await tester.tap(find.text(t.settingsTab.title));
    await tester.pump();
    expect(find.byType(SettingsDisclosure), findsOneWidget);
    expect(find.byType(TransferWorkspace), findsNothing);
    final menu = find.descendant(of: find.byType(SettingsChoice<ThemeMode>), matching: find.byType(MenuAnchor));
    expect(tester.widget<MenuAnchor>(menu).animated, isFalse);
    await tester.pumpAndSettle();
  });

  testWidgets('desktop settings keep one request in flight and let a rejected change be retried in place', (tester) async {
    const channel = MethodChannel('org.localsend.localsend_app/platform');
    final messenger = tester.binding.defaultBinaryMessenger;
    final first = Completer<bool>();
    final attempts = <Object?>[];
    messenger.setMockMethodCallHandler(channel, (call) async {
      if (call.method != 'setSoftwareRenderingEnabled') return null;
      attempts.add(call.arguments);
      return attempts.length == 1 ? first.future : true;
    });
    addTearDown(() => messenger.setMockMethodCallHandler(channel, null));
    await tester.pumpWidget(workspaceFixture(defaultTargetPlatform, []));
    await tester.tap(find.text(t.settingsTab.title));
    await tester.pumpAndSettle();
    final heading = find.text(t.settingsTab.advancedSettings);
    await Scrollable.ensureVisible(tester.element(heading), alignment: .25);
    await tester.pumpAndSettle();
    await tester.tap(heading);
    await tester.pumpAndSettle();
    final label = find.text(t.settingsTab.general.softwareRendering);
    await Scrollable.ensureVisible(tester.element(label), alignment: .4);
    await tester.pumpAndSettle();
    final row = find.ancestor(of: label, matching: find.byType(SettingsSwitch));
    Switch control() => tester.widget<Switch>(find.descendant(of: row, matching: find.byType(Switch)));
    expect(control().value, isFalse);
    final toggle = control().onChanged!;
    toggle(true);
    toggle(true);
    await tester.pump();
    expect(attempts, [true]);
    expect(control().onChanged, isNull);
    first.complete(false);
    await tester.pumpAndSettle();
    expect(control().value, isFalse);
    expect(find.descendant(of: row, matching: find.text(t.failures.setting)), findsOneWidget);
    expect(find.byType(AlertDialog), findsNothing);
    await tester.tap(label);
    await tester.pumpAndSettle();
    expect(attempts, [true, true]);
    expect(control().value, isTrue);
    expect(find.text(t.failures.setting), findsNothing);
  }, variant: const TargetPlatformVariant({TargetPlatform.linux}));

  testWidgets('advanced controls unfold below the same heading and invalid ports cannot be submitted', (tester) async {
    await tester.pumpWidget(workspaceFixture(TargetPlatform.windows, []));
    await tester.tap(find.text(t.settingsTab.title));
    await tester.pumpAndSettle();
    final heading = find.text(t.settingsTab.advancedSettings);
    final advanced = find.byType(SettingsDisclosure);
    final port = find.text(t.settingsTab.network.port);
    final networkGroup = find.ancestor(of: find.text(t.settingsTab.network.server), matching: find.byType(SettingsSection));
    expect(find.descendant(of: networkGroup, matching: advanced), findsOneWidget);
    final serviceCard = find.ancestor(of: find.text(t.settingsTab.network.server), matching: find.byType(Card));
    final advancedCard = find.ancestor(of: advanced, matching: find.byType(Card));
    expect(tester.getTopLeft(advancedCard).dy - tester.getBottomLeft(serviceCard).dy, 2);
    expect(tester.getTopLeft(heading).dx, tester.getTopLeft(find.text(t.settingsTab.network.server)).dx);
    expect(find.descendant(of: advanced, matching: find.textContaining(t.networkInterfacesPage.title)), findsOneWidget);
    expect(find.descendant(of: advanced, matching: find.byType(Switch)), findsNothing);
    expect(port, findsNothing);
    await Scrollable.ensureVisible(tester.element(heading), alignment: .25);
    await tester.pumpAndSettle();
    final top = tester.getTopLeft(heading);
    final initialHeight = tester.getSize(advanced).height;
    await tester.tap(heading);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 40));
    final partialHeight = tester.getSize(advanced).height;
    await tester.pumpAndSettle();
    expect(partialHeight, inExclusiveRange(initialHeight, tester.getSize(advanced).height));
    expect(tester.getTopLeft(heading), top);
    expect(find.text(t.settingsTab.network.title), findsOneWidget);
    expect(find.descendant(of: advanced, matching: find.text(t.networkInterfacesPage.title)), findsOneWidget);
    expect(tester.getTopLeft(port).dy, greaterThan(top.dy));
    expect(tester.element(heading).read(settingsProvider).advancedSettings, isTrue);
    expect(find.text(t.settingsTab.network.deviceTypes.desktop), findsOneWidget);
    expect(find.descendant(of: advanced, matching: find.text(t.settingsTab.send.createChecksums)), findsOneWidget);
    await tester.ensureVisible(port);
    await tester.tap(port);
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField), '65536');
    await tester.pumpAndSettle();
    expect(find.text(t.dialogs.favoriteEditDialog.invalidPort), findsOneWidget);
    expect(tester.widget<FilledButton>(find.byType(FilledButton)).onPressed, isNull);
    await tester.tap(find.text(t.general.cancel));
    await tester.pumpAndSettle();
    expect(tester.element(heading).read(settingsProvider).port, defaultPort);
    await tester.ensureVisible(heading);
    await tester.pumpAndSettle();
    await tester.tap(heading);
    await tester.pumpAndSettle();
    expect(port, findsNothing);
    expect(tester.element(heading).read(settingsProvider).advancedSettings, isFalse);
  });

  testWidgets('only the value opens the theme menu and Escape restores keyboard focus', (tester) async {
    await tester.pumpWidget(workspaceFixture(TargetPlatform.windows, []));
    await tester.tap(find.text(t.settingsTab.title));
    await tester.pumpAndSettle();
    final choice = find.byType(SettingsChoice<ThemeMode>);
    final button = find.descendant(of: choice, matching: find.bySubtype<TextButton>());
    final tile = find.descendant(of: choice, matching: find.byType(ListTile));
    expect(tester.widget<ListTile>(tile).onTap, isNull);
    final focus = tester.widget<TextButton>(button).focusNode!;
    final buttonEnd = tester.getTopRight(button).dx;
    focus.requestFocus();
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    final items = find.byType(MenuItemButton);
    expect(items, findsNWidgets(ThemeMode.values.length));
    expect(find.descendant(of: items, matching: find.byIcon(Icons.circle)), findsOneWidget);
    expect(find.descendant(of: items, matching: find.byIcon(Symbols.check_rounded)), findsNothing);
    expect(tester.getTopRight(items.first).dx, closeTo(buttonEnd, 1));
    expect(
      tester.getTopLeft(find.text(t.settingsTab.general.brightnessOptions.light)).dx,
      tester.getTopLeft(find.text(t.settingsTab.general.brightnessOptions.dark)).dx,
    );
    final arrow = find.descendant(of: choice, matching: find.byType(DisclosureArrow));
    expect(tester.widget<DisclosureArrow>(arrow).expanded, isTrue);
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    expect(find.byType(MenuItemButton), findsNothing);
    expect(tester.widget<DisclosureArrow>(arrow).expanded, isFalse);
    expect(focus.hasFocus, isTrue);
  });

  testWidgets('choosing the receive folder distinguishes cancellation from failure and lets the same row recover', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(390, 844);
    addTearDown(tester.view.reset);
    const picker = MethodChannel('org.localsend.localsend_app/localsend');
    final messenger = tester.binding.defaultBinaryMessenger;
    final persistence = MockPersistenceService();
    const original = '/existing';
    const selected = '/new-folder';
    var requests = 0;
    messenger.setMockMethodCallHandler(picker, (call) async {
      if (call.method != 'pickDirectoryPath') return null;
      return switch (++requests) {
        1 => throw PlatformException(code: 'CANCELED'),
        2 => throw PlatformException(code: 'PERMISSION_DENIED', message: 'untranslated host error'),
        _ => selected,
      };
    });
    addTearDown(() => messenger.setMockMethodCallHandler(picker, null));
    await tester.pumpWidget(workspaceFixture(defaultTargetPlatform, [], preferences: persistence, destination: original));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip(t.settingsTab.title));
    await tester.pumpAndSettle();
    final row = find.byType(DestinationFolderSetting);
    final destination = find.descendant(of: row, matching: find.text(t.settingsTab.receive.destination));
    final error = find.descendant(of: row, matching: find.text(t.failures.destination));
    await Scrollable.ensureVisible(tester.element(row), alignment: .25);
    await tester.pumpAndSettle();
    for (var step = 1; step <= 3; step++) {
      await tester.tap(destination);
      await tester.pumpAndSettle();
      expect(requests, step);
      expect(error, step == 2 ? findsOneWidget : findsNothing);
      expect(find.textContaining('untranslated host error'), findsNothing);
      expect(find.byType(AlertDialog), findsNothing);
      expect(tester.element(row).read(settingsProvider).destination, step == 3 ? selected : original);
    }
    verify(persistence.setDestination(selected)).called(1);
  }, variant: const TargetPlatformVariant({TargetPlatform.android}));

  testWidgets('settings respects a pending phone stop and can retry an unconfirmed stop', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(390, 844);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(workspaceFixture(TargetPlatform.android, []));
    await tester.pumpAndSettle();
    final server = tester.element(find.byType(TransferWorkspace)).ref.notifier(serverProvider) as _Server;
    await tester.tap(find.byTooltip(t.sendTab.thisDevice));
    await tester.pumpAndSettle();
    final gate = server.receiverGate = Completer<void>();
    server.failReceiver = true;
    await tester.tap(find.byType(SwitchListTile));
    await tester.pump();
    await tester.binding.handlePopRoute();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 450));
    await tester.tap(find.byTooltip(t.settingsTab.title));
    await tester.pumpAndSettle();
    final pin = find.widgetWithText(SettingsSwitch, t.settingsTab.receive.requirePin);
    final row = find.widgetWithText(SettingsRow, t.settingsTab.network.server);
    await Scrollable.ensureVisible(tester.element(row), alignment: .6);
    await tester.pumpAndSettle();
    expect(tester.widget<SettingsSwitch>(pin).onChanged, isNull);
    expect(tester.widget<SettingsRow>(row).description, t.sendTab.mobile.stoppingReceiver);
    final buttons = find.descendant(of: row, matching: find.byType(IconButton));
    expect(buttons, findsNWidgets(2));
    for (final button in tester.widgetList<IconButton>(buttons)) {
      expect(button.onPressed, isNull);
    }
    gate.complete();
    await tester.pumpAndSettle();
    expect(tester.widget<SettingsRow>(row).description, t.sendTab.mobile.receiverStopFailed);
    expect(buttons, findsOneWidget);
    server.failReceiver = false;
    await tester.tap(find.descendant(of: row, matching: find.byTooltip(t.progressPage.retry)));
    await tester.pumpAndSettle();
    expect(server.receiverChanges, 2);
    expect(server.restores, 0);
    expect(tester.widget<SettingsSwitch>(pin).onChanged, isNotNull);
    expect(find.descendant(of: row, matching: find.byTooltip(t.general.start)), findsOneWidget);
    expect(tester.widget<SettingsRow>(row).description, t.sendTab.mobile.receiverOff);
  });

  testWidgets('receive PIN settings restart only after a saved change and keep the switch off on failure', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(390, 844);
    addTearDown(tester.view.reset);
    final persistence = MockPersistenceService();
    var reject = true;
    final attempts = <String?>[];
    when(persistence.setReceivePin(any)).thenAnswer((call) async {
      attempts.add(call.positionalArguments.single as String?);
      if (reject) throw StateError('private PIN storage error');
    });
    await tester.pumpWidget(workspaceFixture(defaultTargetPlatform, [], preferences: persistence));
    await tester.pumpAndSettle();
    final current = tester.element(find.byType(TransferWorkspace));
    final server = current.ref.notifier(serverProvider) as _Server;
    await tester.tap(find.byTooltip(t.settingsTab.title));
    await tester.pumpAndSettle();
    final label = find.text(t.settingsTab.receive.requirePin);
    final row = find.ancestor(of: label, matching: find.byType(SettingsSwitch));
    Switch control() => tester.widget<Switch>(find.descendant(of: row, matching: find.byType(Switch)));
    await Scrollable.ensureVisible(tester.element(row), alignment: .4);
    await tester.pumpAndSettle();
    await tester.tap(label);
    await tester.pumpAndSettle();
    expect(find.byType(PinDialog), findsOneWidget);
    expect(find.text(t.dialogs.pin.receiveHint), findsOneWidget);
    await tester.tap(find.text(t.general.cancel));
    await tester.pumpAndSettle();
    expect(attempts, isEmpty);
    expect(server.restores, 0);
    expect(control().value, isFalse);
    const pin = 'sample1';
    Future<void> enable() async {
      await tester.tap(label);
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextFormField), pin);
      await tester.pumpAndSettle();
      await tester.tap(find.text(t.general.confirm));
      await tester.pumpAndSettle();
      expect(find.byType(PinDialog), findsNothing);
      expect(find.textContaining(pin), findsNothing);
    }

    await enable();
    expect(find.text(t.failures.setting), findsOneWidget);
    expect(find.textContaining('private PIN storage error'), findsNothing);
    expect(control().value, isFalse);
    expect(server.restores, 0);
    reject = false;
    await enable();
    expect(control().value, isTrue);
    expect(server.restores, 1);
    await tester.tap(label);
    await tester.pumpAndSettle();
    expect(attempts, [pin, pin, null]);
    expect(server.restores, 2);
    expect(control().value, isFalse);
    expect(find.byType(PinDialog), findsNothing);
  }, variant: phones);

  testWidgets('auto-save uses one exclusive choice and can return to manual acceptance', (tester) async {
    await tester.pumpWidget(workspaceFixture(TargetPlatform.windows, []));
    await tester.tap(find.text(t.settingsTab.title));
    await tester.pumpAndSettle();
    final menu = find.byType(SettingsChoice<QuickSaveMode>);
    final button = find.descendant(of: menu, matching: find.bySubtype<TextButton>());
    await Scrollable.ensureVisible(tester.element(button), alignment: .3);
    await tester.pumpAndSettle();
    expect(tester.widget<SettingsChoice<QuickSaveMode>>(menu).value, QuickSaveMode.paired);
    await tester.tap(button);
    await tester.pumpAndSettle();
    expect(find.byType(MenuItemButton), findsNWidgets(3));
    await tester.tap(find.text(t.receiveTab.quickSave.off));
    await tester.pumpAndSettle();
    final settings = tester.element(menu).read(settingsProvider);
    expect(settings.quickSave, isFalse);
    expect(settings.quickSaveFromFavorites, isFalse);
  });

  test('all locales remain available with the active language and its regional variants together', () {
    final locales = orderedLanguages(AppLocale.zhTw);
    expect(locales.toSet(), AppLocale.values.toSet());
    expect(locales, hasLength(AppLocale.values.length));
    expect(locales.first, AppLocale.zhTw);
    expect(locales.take(3).every((locale) => locale.languageCode == 'zh'), isTrue);
    expect(locales.indexOf(AppLocale.enIn), locales.indexOf(AppLocale.en) + 1);
  });

  testWidgets('history uses the settings canvas and does not offer to clear an empty list', (tester) async {
    await tester.pumpWidget(workspaceFixture(defaultTargetPlatform, []));
    final transfer = tester.widget<Material>(find.byKey(const ValueKey('transfer-surface')));
    final devices = tester.widget<Material>(find.byKey(const ValueKey('devices-surface')));
    final railColor = tester.widget<nav.NavigationRail>(find.byType(nav.NavigationRail)).backgroundColor;
    expect(tester.widget<AppBar>(find.byType(AppBar)).backgroundColor, railColor);
    expect(transfer.color, devices.color);
    expect(find.text(t.receiveHistoryPage.empty), findsNothing);
    await tester.tap(find.text(t.receiveHistoryPage.title));
    await tester.pumpAndSettle();
    final panel = find.byKey(const ValueKey('history-surface'));
    final history = tester.widget<Material>(panel);
    expect(history.color, transfer.color);
    expect(tester.widget<nav.NavigationRail>(find.byType(nav.NavigationRail)).backgroundColor, railColor);
    final bounds = tester.getRect(panel);
    expect(find.text(t.receiveHistoryPage.empty), findsOneWidget);
    expect(find.text(t.receiveHistoryPage.hint), findsOneWidget);
    expect(find.byTooltip(t.receiveHistoryPage.deleteHistory), findsNothing);
    final title = find.descendant(of: panel, matching: find.text(t.receiveHistoryPage.title));
    expect(tester.getCenter(title).dy, closeTo(tester.getCenter(find.byTooltip(t.receiveHistoryPage.openFolder)).dy, 1));
    await tester.tap(find.text(t.settingsTab.title));
    await tester.pumpAndSettle();
    final settings = find.byKey(const ValueKey('settings-surface'));
    expect(tester.getRect(settings), bounds);
    expect(tester.widget<Material>(settings).color, history.color);
    expect(tester.widget<Material>(settings).borderRadius, history.borderRadius);
  }, variant: TargetPlatformVariant.desktop());

  Future<void> prepareHistory(WidgetTester tester) async {
    const channel = MethodChannel('system_date_time_format');
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(channel, (call) async {
      return switch (call.method) {
        'getDateFormat' => 'y-MM-dd',
        'getTimeFormat' => 'HH:mm',
        _ => null,
      };
    });
    addTearDown(() => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(channel, null));
    await tester.runAsync(() => GlobalMaterialLocalizations.delegate.load(const Locale('en')));
  }

  testWidgets('desktop device and history details follow the same Material page theme in both directions', (tester) async {
    await prepareHistory(tester);
    final previous = Routerino.transition;
    addTearDown(() => Routerino.transition = previous);
    setDefaultRouteTransition();
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(1000, 680);
    addTearDown(tester.view.reset);
    final receipt = ReceiveHistoryEntry(
      id: 'report',
      batchId: 'batch',
      fileName: 'report.pdf',
      fileType: FileType.other,
      path: null,
      savedToGallery: false,
      isMessage: false,
      fileSize: 140,
      senderAlias: 'Source',
      timestamp: DateTime.utc(2026),
    );
    addTearDown(tester.platformDispatcher.clearAccessibilityFeaturesTestValue);
    for (final (animations, reduced) in [(true, false), (false, false), (true, true)]) {
      await tester.pumpWidget(const SizedBox.shrink());
      tester.platformDispatcher.accessibilityFeaturesTestValue = FakeAccessibilityFeatures(reduceMotion: reduced);
      await tester.pumpWidget(
        SDTFScope(
          child: workspaceFixture(defaultTargetPlatform, [], history: [receipt], animations: animations),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip(t.deviceDetailsPage.title));
      await tester.pumpAndSettle();
      final device = ModalRoute.of(tester.element(find.byType(DeviceDetailsPage)))!;
      expect(device, isA<MaterialPageRoute>());
      expect(device.settings.name, 'DeviceDetailsPage');
      final enter = device.transitionDuration;
      final exit = device.reverseTransitionDuration;
      expect(enter == Duration.zero, !animations || reduced);
      expect(exit == Duration.zero, !animations || reduced);
      await tester.pageBack();
      await tester.pumpAndSettle();
      await tester.tap(find.text(t.receiveHistoryPage.title));
      await tester.pumpAndSettle();
      await tester.tap(find.text(receipt.senderAlias));
      await tester.pumpAndSettle();
      final history = ModalRoute.of(tester.element(find.text(receipt.fileName)))!;
      expect(history, isA<MaterialPageRoute>());
      expect(history.transitionDuration, enter);
      expect(history.reverseTransitionDuration, exit);
      await tester.pageBack();
      await tester.pumpAndSettle();
      expect(find.text(receipt.senderAlias), findsOneWidget);
    }
  }, variant: TargetPlatformVariant.desktop());

  testWidgets('mobile history opens one batch, retains the scroll offset and returns when the last entry is removed', (tester) async {
    await prepareHistory(tester);
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(390, 740);
    addTearDown(tester.view.reset);
    final history = [
      for (var i = 0; i < 19; i++)
        ReceiveHistoryEntry(
          id: 'file-$i',
          batchId: 'batch-$i',
          fileName: 'receipt-$i.pdf',
          fileType: FileType.other,
          path: null,
          savedToGallery: false,
          isMessage: false,
          fileSize: 140,
          senderAlias: 'Source $i',
          timestamp: DateTime.utc(2026),
        ),
    ];
    await tester.pumpWidget(SDTFScope(child: workspaceFixture(defaultTargetPlatform, [], history: history)));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip(t.receiveHistoryPage.title));
    await tester.pumpAndSettle();
    final last = find.text('Source 18');
    await tester.ensureVisible(last);
    await tester.pumpAndSettle();
    final location = tester.getCenter(last);
    await tester.tap(last);
    await tester.pumpAndSettle();
    expect(find.text('receipt-18.pdf'), findsOneWidget);
    expect(find.text('Source 17'), findsNothing);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(tester.getCenter(last), location);
    await tester.tap(last);
    await tester.pumpAndSettle();
    await tester
        .element(find.text('receipt-18.pdf'))
        .redux(receiveHistoryProvider)
        .dispatchAsync(RemoveHistoryEntryAction('file-18', batchId: 'batch-18'));
    await tester.pumpAndSettle();
    expect(find.text('receipt-18.pdf'), findsNothing);
    expect(find.text(t.receiveHistoryPage.batchCount(n: 18)), findsOneWidget);
  }, variant: phones);

  testWidgets('removing one history row recomputes delivery from the visible files on both screens', (tester) async {
    await prepareHistory(tester);
    final desktop = defaultTargetPlatform == TargetPlatform.windows;
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = Size(desktop ? 1000 : 390, 740);
    addTearDown(tester.view.reset);
    final template = ReceiveHistoryEntry(
      id: 'one',
      batchId: 'sent',
      fileName: 'one.pdf',
      fileType: FileType.other,
      path: null,
      savedToGallery: false,
      isMessage: false,
      fileSize: 2048,
      senderAlias: 'Office',
      timestamp: DateTime.utc(2026, 11, 2),
      outgoingStatus: desktop ? 'finished' : 'finishedWithErrors',
      outgoingFileStatus: desktop ? 'finished' : 'failed',
    );
    final retained = template.copyWith(id: 'two', fileName: 'two.pdf', outgoingFileStatus: desktop ? 'skipped' : 'finished');
    await tester.pumpWidget(SDTFScope(child: workspaceFixture(defaultTargetPlatform, [], history: [template, retained])));
    await tester.pumpAndSettle();
    await tester.tap(desktop ? find.text(t.receiveHistoryPage.title) : find.byTooltip(t.receiveHistoryPage.title));
    await tester.pumpAndSettle();
    expect(find.textContaining(t.receiveHistoryPage.partial), findsOneWidget);
    await tester.tap(find.text('Office'));
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Symbols.more_vert_rounded).first);
    await tester.pumpAndSettle();
    await tester.tap(find.text(t.receiveHistoryPage.entryActions.deleteFromHistory));
    await tester.pumpAndSettle();
    expect(find.text('one.pdf'), findsNothing);
    expect(find.text('two.pdf'), findsOneWidget);
    final summary = find.textContaining(t.progressPage.fileCount(n: 1));
    final result = desktop ? t.general.skipped : t.progressPage.sent;
    expect(tester.widget<Text>(summary).data, contains(result));
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.text('two.pdf'), findsNothing);
    expect(tester.widget<Text>(summary).data, contains(result));
  }, variant: const TargetPlatformVariant({TargetPlatform.android, TargetPlatform.windows}));

  testWidgets('history menus close on removal and a failed edit never deletes a different batch', (tester) async {
    await prepareHistory(tester);
    final desktop = defaultTargetPlatform == TargetPlatform.windows;
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = Size(desktop ? 1000 : 390, 740);
    addTearDown(tester.view.reset);
    final template = ReceiveHistoryEntry(
      id: 'same-id',
      batchId: 'first',
      fileName: desktop ? 'docs/first.pdf' : 'first.pdf',
      fileType: FileType.other,
      path: null,
      savedToGallery: false,
      isMessage: false,
      fileSize: 2048,
      senderAlias: 'Office',
      timestamp: DateTime.utc(2026, 11, 2),
    );
    final next = template.copyWith(id: 'next', fileName: 'next.pdf');
    final other = template.copyWith(batchId: 'other', senderAlias: 'Study');
    final preferences = MockPersistenceService();
    var reject = true;
    when(preferences.setReceiveHistory(any)).thenAnswer((_) async {
      if (reject) throw StateError('hidden write failure');
    });
    await tester.pumpWidget(
      SDTFScope(
        child: workspaceFixture(defaultTargetPlatform, [], history: [template, next, other], preferences: preferences),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(desktop ? find.text(t.receiveHistoryPage.title) : find.byTooltip(t.receiveHistoryPage.title));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Office'));
    await tester.pumpAndSettle();
    final menu = find.byIcon(Symbols.more_vert_rounded).first;
    final ref = tester.element(menu).ref;
    if (desktop) {
      await checkTransferMenu(
        tester,
        adjacentHint: find.byType(TransferFileName),
        trigger: menu,
        item: t.receiveHistoryPage.entryActions.deleteFromHistory,
      );
    }
    await tester.tap(menu);
    await tester.pumpAndSettle();
    final delete = find.text(t.receiveHistoryPage.entryActions.deleteFromHistory);
    await tester.tap(delete);
    await tester.pumpAndSettle();
    expect(find.text(t.failures.historyChange), findsOneWidget);
    expect(find.textContaining('hidden write failure'), findsNothing);
    expect(ref.read(receiveHistoryProvider), [template, next, other]);
    reject = false;
    await tester.tap(menu);
    await tester.pumpAndSettle();
    final stale = tester.widget<MenuItemButton>(find.widgetWithText(MenuItemButton, t.receiveHistoryPage.entryActions.deleteFromHistory)).onPressed!;
    await ref.redux(receiveHistoryProvider).dispatchAsync(RemoveHistoryEntryAction(template.id, batchId: template.batchId));
    await tester.pumpAndSettle();
    expect(delete, findsNothing);
    stale();
    await tester.pumpAndSettle();
    expect(find.text('next.pdf'), findsOneWidget);
    expect(ref.read(receiveHistoryProvider), [next, other]);
    expect(tester.takeException(), isNull);
  }, variant: const TargetPlatformVariant({TargetPlatform.android, TargetPlatform.windows}));

  testWidgets('earlier receipts open separately and a failed file dialog dismisses only itself', (tester) async {
    await prepareHistory(tester);
    final platform = defaultTargetPlatform;
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = platform.isKazeDesktop ? const Size(1050, 700) : const Size(390, 740);
    addTearDown(tester.view.reset);
    const channel = MethodChannel('open_file');
    const documents = MethodChannel('org.localsend.localsend_app/localsend');
    const uri = 'content://media/external_primary/downloads/107';
    final thirdPath = platform == TargetPlatform.android ? uri : '/downloads/test-3.pdf';
    final attempts = <String>[];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(documents, (call) async {
      if (call.method != 'openContentUri') return null;
      attempts.add(call.arguments['uri'] as String);
      throw PlatformException(code: 'missing');
    });
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(channel, (call) async {
      attempts.add(call.arguments['file_path'] as String);
      return '{"type":-2,"message":"missing"}';
    });
    final history = [
      for (var i = 0; i < 4; i++)
        ReceiveHistoryEntry(
          id: 'file-$i',
          batchId: i < 2 ? 'batch' : null,
          fileName: 'test-$i.pdf',
          fileType: FileType.other,
          path: i == 3 ? thirdPath : 'test-$i.pdf',
          savedToGallery: false,
          isMessage: false,
          fileSize: 140,
          senderAlias: 'Sender',
          timestamp: DateTime.utc(2026),
        ),
    ];
    await tester.pumpWidget(SDTFScope(child: workspaceFixture(platform, [], history: history)));
    await tester.pumpAndSettle();
    final labels = t.receiveHistoryPage;
    await tester.tap(platform.isKazeDesktop ? find.text(labels.title) : find.byTooltip(labels.title));
    await tester.pumpAndSettle();
    expect(find.text(labels.batchCount(n: 1)), findsOneWidget);
    expect(find.textContaining(labels.itemCount(n: 2)), findsOneWidget);
    await tester.tap(find.text(labels.earlier));
    await tester.pumpAndSettle();
    final ref = tester.element(find.text('test-2.pdf')).ref;
    if (platform == TargetPlatform.android) {
      await tester.tap(find.byIcon(Symbols.more_vert_rounded).last);
      await tester.pumpAndSettle();
      await tester.tap(find.text(labels.entryActions.info));
      await tester.pumpAndSettle();
      expect(find.text(t.dialogs.fileInfo.title), findsOneWidget);
      expect(find.text(t.settingsTab.receive.downloads), findsOneWidget);
      expect(find.textContaining('content://'), findsNothing);
      await tester.tap(find.text(t.general.close));
      await tester.pumpAndSettle();
    }
    for (final i in [2, 3]) {
      await tester.tap(find.text('test-$i.pdf'));
      await tester.pumpAndSettle();
      expect(find.text(t.dialogs.cannotOpenFile.title), findsOneWidget);
      final label = i == 3 && platform != TargetPlatform.android ? thirdPath : 'test-$i.pdf';
      expect(find.text(t.dialogs.cannotOpenFile.content(file: label)), findsOneWidget);
      expect(find.textContaining(uri), findsNothing);
      await tester.tap(find.text(t.general.close));
      await tester.pumpAndSettle();
      expect(find.text(t.dialogs.cannotOpenFile.title), findsNothing);
      expect(find.text('test-2.pdf').hitTestable(), findsOneWidget);
      expect(ref.read(receiveHistoryProvider), history);
    }
    expect(attempts, ['test-2.pdf', thirdPath]);
    for (final i in [2, 3]) {
      await tester.tap(find.text('test-$i.pdf'));
      await tester.pumpAndSettle();
      await tester.tap(find.text(labels.entryActions.deleteFromHistory));
      await tester.pumpAndSettle();
      expect(find.text(t.dialogs.cannotOpenFile.title), findsNothing);
      expect(find.text('test-$i.pdf'), findsNothing);
    }
    expect(find.text(labels.earlier), findsNothing);
    expect(find.text(labels.batchCount(n: 1)), findsOneWidget);
    await tester.tap(find.text('Sender'));
    await tester.pumpAndSettle();
    expect(find.text('test-0.pdf'), findsOneWidget);
    expect(find.text('test-1.pdf'), findsOneWidget);
  }, variant: TargetPlatformVariant.all(excluding: {TargetPlatform.fuchsia}));

  testWidgets('opening a missing download retires the timed prompt without closing the error', (tester) async {
    const documents = MethodChannel('org.localsend.localsend_app/localsend');
    const uri = 'content://media/external_primary/downloads/109';
    bool? promptWasRetired;
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(documents, (call) async {
      if (call.method != 'openContentUri') return null;
      promptWasRetired = find.byType(OpenFileDialog, skipOffstage: false).evaluate().isEmpty;
      expect(call.arguments['uri'], uri);
      throw PlatformException(code: 'missing');
    });
    await tester.pumpWidget(const MaterialApp(home: Scaffold(body: Text('workspace'))));
    final context = tester.element(find.text('workspace'));
    Future<void> showPrompt() => OpenFileDialog.open(
      context,
      filePath: uri,
      fileName: 'notes.pdf',
      fileType: FileType.other,
      openGallery: false,
    );
    final prompt = showPrompt();
    await tester.pumpAndSettle();
    expect(find.text(t.receiveHistoryPage.entryActions.showInFolder), findsOneWidget);
    await tester.tap(find.text(t.general.open));
    await tester.pumpAndSettle();
    expect(promptWasRetired, isTrue);
    await tester.pump(const Duration(seconds: 6));
    expect(find.byType(OpenFileDialog), findsNothing);
    expect(find.text(t.dialogs.cannotOpenFile.content(file: 'notes.pdf')), findsOneWidget);
    await tester.tap(find.text(t.general.close));
    await tester.pumpAndSettle();
    await prompt;
    expect(find.text('workspace').hitTestable(), findsOneWidget);
    final timeout = showPrompt();
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 6));
    await tester.pumpAndSettle();
    await timeout;
    expect(find.byType(OpenFileDialog), findsNothing);
    expect(find.text('workspace').hitTestable(), findsOneWidget);
  }, variant: const TargetPlatformVariant(<TargetPlatform>{TargetPlatform.android}));

  testWidgets('a failed folder or gallery action leaves one readable notice after the prompt has closed', (tester) async {
    const documents = MethodChannel('org.localsend.localsend_app/localsend');
    final commands = <String>[];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(documents, (call) async {
      commands.add(call.method);
      throw PlatformException(code: 'HOST_ERROR', message: 'private host details');
    });
    await tester.pumpWidget(const MaterialApp(home: Scaffold(body: Text('workspace'))));
    final context = tester.element(find.text('workspace'));
    for (final gallery in [false, true]) {
      final prompt = OpenFileDialog.open(
        context,
        filePath: 'content://media/external_primary/downloads/110',
        fileName: 'image.jpg',
        fileType: FileType.image,
        openGallery: gallery,
      );
      await tester.pumpAndSettle();
      expect(find.byType(BottomSheet), findsOneWidget);
      await tester.tap(find.text(gallery ? t.general.open : t.receiveHistoryPage.entryActions.showInFolder));
      await tester.pumpAndSettle();
      await prompt;
      expect(find.byType(OpenFileDialog, skipOffstage: false), findsNothing);
      expect(find.byType(SnackBar), findsOneWidget);
      expect(find.text(gallery ? t.failures.gallery : t.failures.folder), findsOneWidget);
      expect(find.textContaining('HOST_ERROR'), findsNothing);
      expect(find.textContaining('private host'), findsNothing);
      expect(tester.takeException(), isNull);
    }
    expect(commands, ['openDownloads', 'openGallery']);
  }, variant: const TargetPlatformVariant({TargetPlatform.android}));

  testWidgets('history reports a failed file manager result without changing the current page', (tester) async {
    await prepareHistory(tester);
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(1080, 700);
    addTearDown(tester.view.reset);
    const channel = MethodChannel('open_file');
    final attempts = <String>[];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(channel, (call) async {
      attempts.add(call.arguments['file_path'] as String);
      return '{"type":-2,"message":"missing internal path"}';
    });
    await tester.pumpWidget(SDTFScope(child: workspaceFixture(defaultTargetPlatform, [], destination: '/downloads')));
    await tester.tap(find.text(t.receiveHistoryPage.title));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip(t.receiveHistoryPage.openFolder));
    await tester.pumpAndSettle();
    expect(attempts, ['/downloads/']);
    expect(find.text(t.failures.folder), findsOneWidget);
    expect(find.textContaining('missing internal'), findsNothing);
    expect(find.byTooltip(t.receiveHistoryPage.openFolder), findsOneWidget);
    expect(find.byType(AlertDialog), findsNothing);
  }, variant: const TargetPlatformVariant({TargetPlatform.windows}));

  testWidgets('only the current batch appears in the workspace while the rail keeps earlier receipts', (tester) async {
    // The desktop has a 1000 × 680 minimum. Require the heading in the first viewport.
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(1000, 680);
    addTearDown(tester.view.reset);
    await prepareHistory(tester);
    await tester.pumpWidget(SDTFScope(child: workspaceFixture(TargetPlatform.windows, [], liveSelection: true)));
    final context = tester.element(find.byType(TransferWorkspace));
    Future<void> receive(String session, String name, {String? savedAs}) async {
      await context
          .redux(receiveHistoryProvider)
          .dispatchAsync(
            AddHistoryEntryAction(
              ReceiveHistoryEntry(
                id: name,
                fileName: name,
                fileType: FileType.other,
                path: 'C:\\Test\\Kaze\\${savedAs ?? name}',
                savedToGallery: false,
                isMessage: false,
                fileSize: 120,
                senderAlias: 'Pixel',
                timestamp: DateTime.utc(2025),
              ),
              sessionId: session,
            ),
          );
      await tester.pumpAndSettle();
    }

    await receive('first', 'old.pdf');
    expect(find.text(t.sendTab.selection.empty), findsNothing);
    final selection = context.redux(selectedSendingFilesProvider);
    selection.dispatch(AddMessageAction(message: 'https://example.com/notes'));
    await tester.pumpAndSettle();
    expect(find.text('https://example.com/notes'), findsOneWidget);
    expect(find.text(t.sendTab.currentBatch, skipOffstage: false), findsNothing);
    await receive('next', 'one.pdf');
    await receive('next', 'two.pdf', savedAs: 'two (2).pdf');
    expect(find.text('https://example.com/notes'), findsOneWidget);
    expect(find.text(t.sendTab.currentBatch, skipOffstage: false), findsNothing);
    expect(find.text('one.pdf'), findsNothing);
    expect(find.text('two (2).pdf'), findsNothing);
    selection.dispatch(ClearSelectionAction());
    await tester.pumpAndSettle();
    expect(find.text(t.sendTab.currentBatch).hitTestable(), findsOneWidget);
    expect(find.text('old.pdf'), findsNothing);
    expect(find.text('one.pdf'), findsOneWidget);
    expect(find.text('two.pdf'), findsNothing);
    expect(find.text('two (2).pdf'), findsOneWidget);
    for (final name in ['one.pdf', 'two (2).pdf']) {
      final row = find.ancestor(of: find.text(name), matching: find.byType(ListTile)).first;
      final action = find.descendant(of: row, matching: find.byTooltip(t.receiveHistoryPage.entryActions.showInFolder));
      final bounds = tester.getRect(row);
      final button = tester.getRect(action);
      expect(bounds.right - button.right, closeTo(12, .5));
      expect(button.center.dy, closeTo(bounds.center.dy, .5));
    }
    context.redux(selectedSendingFilesProvider).dispatch(AddMessageAction(message: 'new', replace: true));
    await tester.pumpAndSettle();
    expect(find.text('one.pdf'), findsNothing);
    await tester.tap(find.text(t.receiveHistoryPage.title));
    await tester.pumpAndSettle();
    expect(find.text(t.receiveHistoryPage.batchCount(n: 2)), findsOneWidget);
    expect(find.byTooltip(t.receiveHistoryPage.deleteHistory), findsOneWidget);
    expect(find.text('old.pdf'), findsNothing);
    expect(find.text('one.pdf'), findsNothing);
    expect(find.text('two (2).pdf'), findsNothing);
    await tester.tap(find.textContaining(t.progressPage.fileCount(n: 2)));
    await tester.pumpAndSettle();
    expect(find.text('old.pdf'), findsNothing);
    expect(find.text('one.pdf'), findsOneWidget);
    expect(find.text('two (2).pdf'), findsOneWidget);

    expect(find.byType(WorkspaceRail), findsOneWidget);
    expect(find.byTooltip(t.receiveHistoryPage.deleteHistory), findsNothing);
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    await tester.tap(find.textContaining(t.progressPage.fileCount(n: 1)));
    await tester.pumpAndSettle();
    expect(find.text('old.pdf'), findsOneWidget);
    expect(find.text('one.pdf'), findsNothing);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.byTooltip(t.receiveHistoryPage.deleteHistory), findsOneWidget);
  });

  test('a new desktop pick replaces the previous batch atomically, including overlapping files', () async {
    final ref = RefenaContainer();
    final selection = ref.notifier(selectedSendingFilesProvider);
    Future<void> pick(List<String> names) async {
      await selection.beginImport(replace: true).files([
        for (final name in names)
          () => CrossFileConverters.convertFileInfo(FileInfo(name: name, size: 10, uri: 'content://$name', lastModified: null)),
      ]);
    }

    List<String> names() => ref.read(selectedSendingFilesProvider).map((file) => file.name).toList();
    await pick(['a', 'b']);
    await pick([]);
    expect(names(), ['a', 'b']);
    await pick(['b', 'c', 'b']);
    expect(names(), ['b', 'c']);
    await expectLater(
      selection.beginImport(replace: true).files([() async => throw const FileSystemException('failed')]),
      throwsA(isA<FileSystemException>()),
    );
    expect(names(), ['b', 'c']);
    await selection.beginImport(replace: true).arguments(['--text', 'first', '--text', 'second']);
    expect(ref.read(selectedSendingFilesProvider).map((f) => String.fromCharCodes(f.bytes!)), ['first', 'second']);
  });

  testWidgets('desktop files are numbered before their thumbnails and renumbered after removal', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(1000, 760);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(workspaceFixture(TargetPlatform.windows, [], liveSelection: true));
    final context = tester.element(find.byType(TransferWorkspace));
    await context.ref.notifier(selectedSendingFilesProvider).beginImport(replace: true).files([
      for (var i = 0; i < 17; i++)
        () => CrossFileConverters.convertFileInfo(FileInfo(name: 'note-$i.txt', size: 1024, uri: 'content://note-$i.txt', lastModified: null)),
    ]);
    await tester.pumpAndSettle();
    expect(find.byType(TextField), findsNothing);
    expect(find.text(t.sendTab.selection.empty), findsNothing);
    expect(find.text(t.sendTab.selection.pending), findsOneWidget);
    expect(find.text(t.sendTab.selection.clear), findsOneWidget);
    Finder rowFor(String name) => find.ancestor(of: find.text(name), matching: find.byType(ListTile));
    double checkNumber(String name, int number) {
      final row = rowFor(name);
      final label = find.descendant(of: row, matching: find.text('$number'));
      final thumbnail = find.descendant(of: row, matching: find.byType(SmartFileThumbnail));
      expect(tester.getTopRight(label).dx, lessThan(tester.getTopLeft(thumbnail).dx));
      expect(tester.getCenter(label).dy, closeTo(tester.getCenter(thumbnail).dy, 1));
      return tester.getTopLeft(thumbnail).dx;
    }

    final firstThumbnail = checkNumber('note-0.txt', 1);
    final scrollable = find.descendant(of: find.byKey(const ValueKey('transfer-content')), matching: find.byType(Scrollable)).first;
    final last = find.text('note-16.txt');
    await tester.scrollUntilVisible(last, 180, scrollable: scrollable);
    await tester.pumpAndSettle();
    expect(checkNumber('note-16.txt', 17), firstThumbnail);
    expect(find.byTooltip(t.sendTab.sendModes.link).hitTestable(), findsOneWidget);
    expect(find.text(t.sendTab.chooseDevice).hitTestable(), findsOneWidget);
    expect(find.text(t.sendTab.selection.clear).hitTestable(), findsOneWidget);
    await tester.tap(find.descendant(of: rowFor('note-15.txt'), matching: find.byTooltip(t.sendTab.selection.remove)));
    await tester.pumpAndSettle();
    expect(context.read(selectedSendingFilesProvider), hasLength(16));
    expect(context.read(selectedSendingFilesProvider).last.name, 'note-16.txt');
    expect(find.text('note-15.txt'), findsNothing);
    expect(checkNumber('note-16.txt', 16), firstThumbnail);
    await tester.tap(find.text(t.sendTab.selection.clear));
    await tester.pumpAndSettle();
    expect(find.text(t.sendTab.dropHere), findsOneWidget);
  });

  testWidgets('the desktop language sheet dismisses by its handle or scrim without changing language', (tester) async {
    await tester.pumpWidget(workspaceFixture(defaultTargetPlatform, []));
    await tester.tap(find.text(t.settingsTab.title));
    await tester.pumpAndSettle();
    final row = find.byType(LanguageSetting);
    final current = tester.element(row).read(settingsProvider).locale;
    final sheet = find.byType(BottomSheet);
    for (final drag in [true, false]) {
      await tester.tap(find.descendant(of: row, matching: find.bySubtype<TextButton>()));
      await tester.pumpAndSettle();
      final top = tester.getRect(sheet).topCenter;
      if (drag) {
        await tester.dragFrom(top + const Offset(0, 24), Offset(0, tester.getSize(sheet).height * .75), kind: PointerDeviceKind.mouse);
      } else {
        await tester.tapAt(top - const Offset(0, 24));
      }
      await tester.pumpAndSettle();
      expect(sheet, findsNothing);
      expect(tester.element(row).read(settingsProvider).locale, current);
    }
  }, variant: TargetPlatformVariant.desktop());

  testWidgets('desktop language sheet uses the Material width, stays bottom centered and applies a search result in place', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(1000, 680);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(workspaceFixture(TargetPlatform.windows, []));
    await tester.tap(find.text(t.settingsTab.title));
    await tester.pumpAndSettle();
    final row = find.byType(LanguageSetting);
    await tester.tap(find.descendant(of: row, matching: find.bySubtype<TextButton>()));
    await tester.pumpAndSettle();
    final sheet = find.byType(BottomSheet);
    expect(sheet, findsOneWidget);
    final surface = find.byKey(const ValueKey('settings-surface'));
    final sheetContent = find.descendant(of: sheet, matching: find.byType(CustomScrollView));
    expect(tester.getRect(sheetContent).bottomCenter, tester.getRect(surface).bottomCenter);
    expect(tester.getSize(sheetContent).width, 640);
    expect(tester.widget<BottomSheet>(sheet).showDragHandle, isTrue);
    expect(find.descendant(of: sheet, matching: find.byTooltip(t.general.close)), findsNothing);
    expect(find.descendant(of: sheet, matching: find.byType(SliverGrid)), findsOneWidget);
    final search = find.byKey(const ValueKey('language-search'));
    expect(tester.getSize(search).width, lessThan(tester.getSize(sheetContent).width));
    final searchSurface = find.descendant(of: search, matching: find.byType(Material)).first;
    expect(tester.widget<Material>(searchSurface).elevation, 0);
    await tester.enterText(search, 'English');
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip(MaterialLocalizations.of(tester.element(search)).clearButtonTooltip));
    await tester.pumpAndSettle();
    expect(sheet, findsOneWidget);
    expect(tester.widget<SearchBar>(search).controller!.text, isEmpty);
    await tester.enterText(search, 'English');
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('locale-en')));
    await tester.pump();
    expect(sheet, findsOneWidget);
    expect(tester.element(row).read(settingsProvider).locale, isNull);
    await tester.pumpAndSettle();
    expect(sheet, findsNothing);
    expect(tester.element(row).read(settingsProvider).locale, AppLocale.en);
    expect(find.descendant(of: row, matching: find.text('English')), findsOneWidget);
  });

  for (final width in [360.0, 1000.0]) {
    testWidgets('settings and link sharing fit a ${width}px window', (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = Size(width, 740);
      addTearDown(tester.view.reset);
      const path = 'D:/Photos/Projects/Graduation/2026/Field Work/Original Photos/Camera';
      final desktop = width > 600;
      if (desktop) debugDefaultTargetPlatformOverride = TargetPlatform.windows;
      try {
        await tester.pumpWidget(workspaceFixture(desktop ? TargetPlatform.windows : TargetPlatform.android, [], destination: path));
        await tester.pumpAndSettle();
        await tester.tap(desktop ? find.text(t.settingsTab.title) : find.byTooltip(t.settingsTab.title));
        await tester.pumpAndSettle();
        expect(find.byType(SettingsSection), findsWidgets);
        final surface = find.byKey(const ValueKey('settings-surface'));
        final page = tester.widget<Material>(surface);
        expect(find.descendant(of: surface, matching: find.text(t.settingsTab.title)), desktop ? findsOneWidget : findsWidgets);
        expect(find.byType(TransferAppBar), findsNothing);
        final firstGroup = find.byType(SettingsSection).first;
        final cards = find.descendant(of: firstGroup, matching: find.byType(Card));
        expect(tester.widget<Card>(cards.first).color, isNot(page.color));
        if (desktop) {
          expect(page.borderRadius, BorderRadius.circular(28));
          expect(tester.widget<nav.NavigationRail>(find.byType(nav.NavigationRail)).backgroundColor, isNot(page.color));
          expect(tester.getTopRight(surface), Offset(width - 16, 16));
          expect(tester.getTopLeft(surface).dx, tester.getTopRight(find.byType(nav.NavigationRail)).dx);
        } else {
          expect(page.borderRadius, BorderRadius.zero);
          expect(page.color, Theme.of(tester.element(surface)).colorScheme.surface);
        }
        final firstRow = tester.widget<Card>(cards.first).shape! as RoundedRectangleBorder;
        final corners = firstRow.borderRadius.resolve(TextDirection.ltr);
        expect(corners.topLeft, const Radius.circular(16));
        expect(corners.bottomLeft, const Radius.circular(4));
        final folderLabel = find.text(desktop ? r'D:\Photos\Projects\Graduation\2026\Field Work\Original Photos\Camera' : path);
        expect(folderLabel, findsOneWidget);
        final themeRow = find.byType(SettingsChoice<ThemeMode>);
        final themeButton = find.descendant(of: themeRow, matching: find.bySubtype<TextButton>());
        await tester.tap(find.text(t.settingsTab.general.brightness));
        await tester.tapAt(tester.getCenter(themeRow));
        await tester.pumpAndSettle();
        expect(find.byType(MenuItemButton), findsNothing);
        expect(tester.getTopLeft(themeButton).dx, greaterThan(tester.getCenter(themeRow).dx));
        await tester.tap(themeButton);
        await tester.pumpAndSettle();
        expect(find.text(t.settingsTab.general.brightnessOptions.light), findsOneWidget);
        await tester.tapAt(const Offset(4, 4));
        await tester.pumpAndSettle();
        await tester.tap(find.text(t.settingsTab.general.language));
        await tester.pumpAndSettle();
        expect(find.byType(LanguagePage), findsNothing);
        final languageRow = find.ancestor(of: find.text(t.settingsTab.general.language), matching: find.byType(SettingsRow));
        await tester.tap(find.descendant(of: languageRow, matching: find.bySubtype<TextButton>()));
        await tester.pumpAndSettle();
        expect(find.byType(LanguagePage), findsNothing);
        expect(find.byType(BackButton), desktop ? findsNothing : findsOneWidget);
        final search = find.byKey(const ValueKey('language-search'));
        expect(search, findsOneWidget);
        expect(find.descendant(of: find.byType(BottomSheet), matching: find.byTooltip(t.general.close)), findsNothing);
        await tester.enterText(search, 'zh_');
        await tester.pumpAndSettle();
        expect(find.text('简体中文'), findsOneWidget);
        expect(find.text('繁體中文 (香港)'), findsOneWidget);
        expect(find.text('繁體中文 (台灣)'), findsOneWidget);
        await tester.enterText(search, 'not-a-language');
        await tester.pumpAndSettle();
        expect(find.text(t.settingsTab.general.languageOptions.noResults), findsOneWidget);
        if (desktop) {
          await tester.sendKeyEvent(LogicalKeyboardKey.escape);
        } else {
          await tester.binding.handlePopRoute();
        }
        await tester.pumpAndSettle();
        expect(search, findsNothing);
        expect(find.byType(desktop ? nav.NavigationRail : SliverAppBar), findsOneWidget);
        await tester.ensureVisible(folderLabel);
        await tester.pumpAndSettle();
        expect(find.byTooltip(t.general.reset), findsOneWidget);
        expect(Scrollable.of(tester.element(folderLabel)).position.pixels, greaterThan(0));
        final switches = find.byType(Switch);
        expect(tester.getCenter(switches.first).dx, tester.getCenter(switches.last).dx);
        if (desktop) {
          await tester.tap(find.text(t.sendTab.transfer));
        } else {
          await tester.binding.handlePopRoute();
        }
        await tester.pumpAndSettle();
        final context = tester.element(find.byType(TransferWorkspace));
        final open = WebSharePage.open(context, []);
        await tester.pump();
        await tester.pump();
        expect(find.byType(LoadingIndicator), findsNothing);
        expect(find.text(t.webSharePage.loading), findsNothing);
        await tester.pumpAndSettle();
        expect(find.byType(Dialog), desktop ? findsOneWidget : findsNothing);
        expect(find.byTooltip(t.general.copy), findsNWidgets(2));
        expect(find.byTooltip(t.dialogs.qr.title), findsNWidgets(2));
        expect(find.text(t.webSharePage.noRequests), findsNothing);
        expect(find.text(t.webSharePage.encryption), findsNothing);
        if (desktop) expect(tester.getSize(find.byType(WebSharePage)).height, lessThan(380));
        final host = context.ref.notifier(serverProvider) as _Server;
        host.requestDownload();
        await tester.pumpAndSettle();
        expect(find.text(t.general.accept).hitTestable(), findsOneWidget);
        host.requests.addWebRequest(const WebDownloadSession(sessionId: 'other', pending: true, ip: '192.0.2.43', deviceInfo: 'Chrome (Android)'));
        await tester.pumpAndSettle();
        expect(find.text(t.webSharePage.pendingRequests(n: 2)), findsOneWidget);
        await tester.tap(find.text(t.general.accept).first);
        await tester.pumpAndSettle();
        expect(find.text('192.0.2.43'), findsOneWidget);
        expect(find.text(t.webSharePage.pendingRequests(n: 1)), findsOneWidget);
        await tester.tap(find.text(t.general.decline));
        await tester.pumpAndSettle();
        expect(find.text('192.0.2.43'), findsNothing);
        expect(find.textContaining('192.0.2.42 · ${t.general.accepted}'), findsOneWidget);
        if (desktop) {
          await checkTransferMenu(
            tester,
            trigger: find.descendant(of: find.byType(WebSharePage), matching: find.byIcon(Symbols.settings_rounded)),
            item: t.webSharePage.requirePin,
          );
        }
        await tester.tap(find.byTooltip(t.general.settings).last);
        await tester.pumpAndSettle();
        await tester.tap(find.text(t.webSharePage.requirePin));
        await tester.pumpAndSettle();
        expect(find.byType(PinDialog), findsOneWidget);
        expect(find.byType(CheckboxMenuButton), findsNothing);
        expect(find.text(t.webSharePage.encryption), findsNothing);
        expect(find.byType(TextFormField).hitTestable(), findsOneWidget);
        await tester.tap(find.text(t.general.cancel));
        await tester.pumpAndSettle();
        expect(find.byType(PinDialog), findsNothing);
        expect(find.byType(WebSharePage), findsOneWidget);
        expect(context.read(serverProvider)?.web?.pin, isNull);
        await tester.tap(find.byTooltip(t.general.settings).last);
        await tester.pumpAndSettle();
        expect(find.byType(CheckboxMenuButton), findsNWidgets(3));
        await tester.tap(find.text(t.webSharePage.encryption));
        await tester.pumpAndSettle();
        expect(find.text('https://${_ips.first}:$defaultPort'), findsOneWidget);
        if (desktop) {
          await tester.sendKeyEvent(LogicalKeyboardKey.escape);
        } else {
          await tester.tap(find.byType(BackButton));
        }
        await tester.pumpAndSettle();
        expect(find.byType(WebSharePage), findsNothing);
        expect(context.read(serverProvider)?.web, isNull);
        await open;
        expect(find.byType(TransferWorkspace), findsOneWidget);
        expect(context.read(serverProvider)?.web, isNull);
        expect(tester.takeException(), isNull);
      } finally {
        debugDefaultTargetPlatformOverride = null;
      }
    });
  }

  test('gallery modification times use UTC seconds and ignore missing or invalid values', () {
    expect(CrossFileConverters.galleryModified(1609459200), '2021-01-01T00:00:00.000Z');
    for (final value in [null, -1, 0, 1609459200000]) {
      expect(CrossFileConverters.galleryModified(value), isNull);
    }
  });

  testWidgets('Android multi-share preserves timestamps and distinct URIs, then opens the target list', (tester) async {
    final ref = await _mountPages(tester);
    final batch = AndroidShare.fromMap({
      'text': 'Caption',
      'files': [
        _document,
        _document,
        {..._document, 'uri': 'content://media/2', 'lastModified': null},
      ],
      'skipped': 1,
    });
    ref.redux(homePageControllerProvider).dispatch(ChangeTabAction(HomeTab.history));
    await ref.global.dispatchAsync(HandleAndroidShareAction(batch));
    await tester.pumpAndSettle();
    final selection = ref.read(homePageControllerProvider).sharedFiles!;
    expect(ref.read(selectedSendingFilesProvider), isEmpty);
    expect(ref.read(homePageControllerProvider).currentTab, HomeTab.send);
    expect(selection.map((f) => f.path), [null, 'content://media/1', 'content://media/2']);
    expect(selection[1].lastModified, _timestamp);
    expect(selection[2].lastModified, isNull);
    expect(FileMetadata(lastModified: selection[1].lastModified, lastAccessed: null).toJson(), {'modified': _timestamp});
    await ref
        .notifier(selectedSendingFilesProvider)
        .beginImport(replace: false)
        .files(
          batch.files.map(
            (file) =>
                () => CrossFileConverters.convertFileInfo(file),
          ),
        );
    expect(ref.read(selectedSendingFilesProvider), hasLength(2));
  });

  testWidgets('audio and unfiltered document picks use different MIME filters and keep source time', (tester) async {
    const channel = MethodChannel('org.localsend.localsend_app/localsend');
    final filters = <String>[];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(channel, (call) async {
      expect(call.method, 'pickFiles');
      filters.add(call.arguments['mimeType'] as String);
      return [_document['uri']];
    });
    const reader = MethodChannel('org.localsend.localsend_app/localsend/documents');
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(reader, (call) async {
      expect(call.method, 'readFiles');
      expect(call.arguments, [_document['uri']]);
      return [_document];
    });
    final result = await readFilesAndroid((await pickFilesAndroid(mimeType: 'audio/*'))!);
    expect(result.single.lastModified, _timestamp);
    await pickFilesAndroid();
    expect(filters, ['audio/*', '*/*']);
  });

  testWidgets('a one-shot destination stays in settings without shifting the transfer workspace', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(1180, 800);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(workspaceFixture(TargetPlatform.windows, [], liveSelection: true));
    await tester.pumpAndSettle();
    final ref = tester.element(find.byType(TransferWorkspace)).ref;
    final original = ref.read(settingsProvider).destination;
    final header = find.text(t.sendTab.chooseContent);
    final before = tester.getTopLeft(header);
    await tester.runAsync(() => ref.global.dispatchAsync(HandleAppStartArgumentsAction(args: [receiveHereFlag, Directory.current.path])));
    await tester.pumpAndSettle();
    final chosen = ref.read(nextReceiveFolderProvider);
    expect(chosen, isNotNull);
    expect(tester.getTopLeft(header), before);
    expect(find.text(t.sendTab.nextBatch), findsNothing);
    final status = find.ancestor(of: find.text(t.sendTab.ready), matching: find.bySubtype<TextButton>());
    expect(find.descendant(of: status, matching: find.byIcon(Symbols.folder_open_rounded)), findsOneWidget);
    await tester.tap(status);
    await tester.pumpAndSettle();
    expect(find.text(destinationLabel(chosen!.path!)), findsOneWidget);
    await tester.tap(find.text(t.sendTab.restoreFolder));
    await tester.pumpAndSettle();
    expect(ref.read(nextReceiveFolderProvider), isNull);
    expect(find.text(t.sendTab.nextBatch), findsNothing);
    expect(find.descendant(of: status, matching: find.byIcon(Symbols.folder_open_rounded)), findsNothing);
    expect(find.descendant(of: status, matching: find.byIcon(Symbols.smartphone_rounded)), findsOneWidget);
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    await tester.runAsync(() => ref.global.dispatchAsync(HandleAppStartArgumentsAction(args: [receiveHereFlag, Directory.current.path])));
    await tester.pumpAndSettle();
    await tester.tap(find.text(t.settingsTab.title));
    await tester.pumpAndSettle();
    final row = find.ancestor(of: find.text(t.sendTab.nextBatch), matching: find.byType(SettingsRow));
    await tester.ensureVisible(row);
    await tester.pumpAndSettle();
    expect(find.descendant(of: row, matching: find.text(destinationLabel(chosen.path!))), findsOneWidget);
    await tester.tap(find.descendant(of: row, matching: find.byTooltip(t.sendTab.restoreFolder)));
    await tester.pumpAndSettle();
    expect(row, findsNothing);
    expect(ref.read(nextReceiveFolderProvider), isNull);
    expect(ref.read(settingsProvider).destination, original);
  }, variant: const TargetPlatformVariant({TargetPlatform.windows}));

  testWidgets('Explorer receive-here never adds the folder to the send queue', (tester) async {
    final ref = await _mountPages(tester);
    await tester.runAsync(() => ref.global.dispatchAsync(HandleAppStartArgumentsAction(args: [receiveHereFlag, Directory.current.path])));
    await tester.pumpAndSettle();
    expect(ref.read(homePageControllerProvider).currentTab, HomeTab.send);
    expect(ref.read(nextReceiveFolderProvider)?.path, Directory.current.path.replaceAll('\\', '/'));
    expect(ref.read(selectedSendingFilesProvider), isEmpty);
    final notice = find.byType(SnackBar);
    final bar = tester.widget<SnackBar>(notice);
    expect(SnackBarTheme.of(tester.element(notice)).behavior, SnackBarBehavior.floating);
    expect(bar.persist, isFalse);
    final description = bar.content as Text;
    expect(description.data, isNot(contains('\n')));
    expect(description.maxLines, 1);
    expect(description.overflow, TextOverflow.ellipsis);
    final surface = find.descendant(of: notice, matching: find.byType(Material)).first;
    expect(tester.getSize(surface).width, 480);
    expect(tester.getCenter(surface).dx, tester.getCenter(find.byType(Scaffold)).dx);
    expect(find.textContaining(Directory.current.uri.pathSegments.where((s) => s.isNotEmpty).last), findsOneWidget);
    await tester.pump(const Duration(seconds: 6));
    await tester.pumpAndSettle();
    expect(notice, findsNothing);
    expect(ref.read(nextReceiveFolderProvider), isNotNull);
    await tester.runAsync(() => ref.global.dispatchAsync(HandleAppStartArgumentsAction(args: [receiveHereFlag, Directory.current.path])));
    await tester.pumpAndSettle();
    await tester.tap(find.descendant(of: notice, matching: find.text(t.sendTab.mobile.undo)));
    await tester.pumpAndSettle();
    expect(ref.read(nextReceiveFolderProvider), isNull);
    await ref.global.dispatchAsync(HandleAppStartArgumentsAction(args: [receiveHereFlag, 'folder1', 'folder2']));
    await tester.pump();
    expect(find.text(t.sendTab.invalidFolder), findsOneWidget);
    expect(ref.read(selectedSendingFilesProvider), isEmpty);
  }, variant: const TargetPlatformVariant({TargetPlatform.windows}));

  Future<void> openAndroidSources(WidgetTester tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(390, 844);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(workspaceFixture(defaultTargetPlatform, [], liveSelection: true));
    await tester.pumpAndSettle();
    await tester.tap(find.text(t.sendTab.mobile.chooseContent));
    await tester.pumpAndSettle();
  }

  testWidgets('Android media sources use picker grants and keep the draft on cancellation and partial reads', (tester) async {
    final messenger = tester.binding.defaultBinaryMessenger;
    final permissions = <String>[];
    for (final channel in ['com.fluttercandies/photo_manager', 'flutter.baseflow.com/permissions/methods']) {
      messenger.setMockMethodCallHandler(MethodChannel(channel), (call) async {
        permissions.add(call.method);
        return null;
      });
    }
    const first = 'content://media/picker/photo';
    const second = 'content://media/picker/video';
    final requests = <String>[];
    messenger.setMockMethodCallHandler(const MethodChannel('org.localsend.localsend_app/localsend'), (call) async {
      if (call.method != 'pickVisualMedia') return null;
      requests.add(call.arguments as String);
      return switch (requests.length) {
        1 => [first, second],
        2 => throw PlatformException(code: 'CANCELED'),
        3 => throw PlatformException(code: 'PICKER_FAILED'),
        _ => ['content://media/picker/unreadable', 'content://media/picker/other'],
      };
    });
    final read = <List<Object?>>[];
    messenger.setMockMethodCallHandler(const MethodChannel('org.localsend.localsend_app/localsend/documents'), (call) async {
      if (call.method != 'readFiles') return null;
      read.add(call.arguments as List<Object?>);
      return [
        if (read.length == 1) ...[
          {..._document, 'uri': first},
          {..._document, 'uri': second, 'name': 'movie.mp4'},
        ] else
          {..._document, 'uri': 'content://media/picker/other', 'name': 'other.mp4'},
      ];
    });
    await openAndroidSources(tester);
    final ref = tester.element(find.byType(TransferWorkspace)).ref;
    Future<void> pick(FilePickerOption option) async {
      await tester.tap(find.text(option.label).hitTestable());
      await tester.pumpAndSettle();
    }

    await pick(FilePickerOption.albums);
    expect(read.single, [first, second]);
    final draft = ref.read(selectedSendingFilesProvider);
    expect(draft.map((f) => f.path), [first, second]);
    expect(draft.map((f) => f.lastModified), [_timestamp, _timestamp]);
    await pick(FilePickerOption.images);
    expect(find.byType(AlertDialog), findsNothing);
    expect(ref.read(selectedSendingFilesProvider), draft);
    await pick(FilePickerOption.videos);
    expect(find.text(t.sendTab.pickerFailed), findsOneWidget);
    expect(find.byType(AlertDialog), findsNothing);
    expect(find.descendant(of: find.byType(BottomSheet), matching: find.text(t.sendTab.pickerFailed)), findsOneWidget);
    await tester.tap(find.text(t.general.close));
    await tester.pumpAndSettle();
    await pick(FilePickerOption.videos);
    expect(find.text(t.sendTab.unreadableSelection), findsOneWidget);
    expect(find.text(t.sendTab.pickerFailed), findsNothing);
    expect(ref.read(selectedSendingFilesProvider).map((file) => file.name), ['photo.jpg', 'movie.mp4', 'other.mp4']);
    expect(requests, ['albums', 'images', 'videos', 'videos']);
    expect(read, hasLength(2));
    expect(permissions, isEmpty);
  }, variant: const TargetPlatformVariant({TargetPlatform.android}));

  testWidgets('Android app picker keeps checks across searches, can clear them and returns to the same sheet', (tester) async {
    final queries = <Object?>[];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(const MethodChannel('g123k/device_apps'), (call) async {
      queries.add(call.arguments);
      return [
        for (final name in ['Mail', 'Clock'])
          {
            'app_name': name,
            'package_name': 'test.$name',
            'apk_file_path': '/sample/$name.apk',
            'version_name': '1.0',
            'version_code': 1,
            'data_dir': '/sample',
            'system_app': false,
            'install_time': 1,
            'update_time': 1,
            'is_enabled': true,
          },
      ];
    });
    await openAndroidSources(tester);
    await tester.tap(find.text(FilePickerOption.app.label));
    await tester.pumpAndSettle();
    expect(find.text(t.apkPickerPage.title), findsOneWidget);
    expect(find.byType(Checkbox), findsNWidgets(2));
    await tester.tap(find.byType(Checkbox).first);
    await tester.pumpAndSettle();
    expect(find.text(t.sendTab.mobile.selected(n: 1)), findsOneWidget);
    final search = find.descendant(of: find.byType(SearchBar), matching: find.byType(EditableText));
    await tester.enterText(search, 'no such app');
    await tester.pumpAndSettle();
    expect(find.text(t.apkPickerPage.noResults), findsOneWidget);
    await tester.enterText(search, 'TEST.MAIL');
    await tester.pumpAndSettle();
    await tester.tap(find.text('Mail'));
    await tester.pumpAndSettle();
    expect(find.text(t.sendTab.mobile.selected(n: 2)), findsOneWidget);
    expect(queries, hasLength(1));
    await tester.tap(find.text(t.sendTab.mobile.clear));
    await tester.pumpAndSettle();
    expect(find.text(t.general.add), findsNothing);
    await tester.tap(find.byTooltip(t.apkPickerPage.filters));
    await tester.pumpAndSettle();
    await tester.tap(find.text(t.apkPickerPage.excludeSystemApps));
    await tester.pumpAndSettle();
    expect(queries.last, containsPair('system_apps', true));
    await tester.tapAt(const Offset(20, 500));
    await tester.pumpAndSettle();
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.byType(BottomSheet), findsOneWidget);
    expect(find.text(FilePickerOption.app.label), findsOneWidget);
  }, variant: const TargetPlatformVariant({TargetPlatform.android}));

  testWidgets('phone opens its shared chooser without reading the library or requesting photo access', (tester) async {
    final platform = defaultTargetPlatform;
    const channel = MethodChannel('com.fluttercandies/photo_manager');
    final calls = <String>[];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(channel, (call) async {
      calls.add(call.method);
      return 2;
    });
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(390, 844);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(workspaceFixture(platform, []));
    await tester.pumpAndSettle();
    expect(find.text(t.sendTab.picker.camera), findsNothing);
    final axis = tester.getCenter(find.byTooltip(t.sendTab.mobile.newDevice)).dx;
    expect(tester.getCenter(find.byTooltip(t.settingsTab.title)).dx, closeTo(axis, .5));
    expect(tester.getCenter(find.byType(TransferRowArrow)).dx, closeTo(axis, .5));
    await tester.tap(find.text(t.sendTab.mobile.chooseContent));
    await tester.pumpAndSettle();
    expect(find.byType(BottomSheet), findsOneWidget);
    final arrows = find.descendant(of: find.byType(BottomSheet), matching: find.byType(TransferRowArrow));
    expect(arrows, findsNWidgets(2));
    for (int index = 0; index < 2; index++) {
      expect(tester.getCenter(arrows.at(index)).dx, closeTo(axis, .5));
    }
    for (final option in [
      FilePickerOption.camera,
      FilePickerOption.albums,
      FilePickerOption.images,
      FilePickerOption.audio,
      FilePickerOption.videos,
      FilePickerOption.otherFiles,
      FilePickerOption.text,
      FilePickerOption.clipboard,
      FilePickerOption.folder,
      if (platform == TargetPlatform.android) FilePickerOption.app,
    ]) {
      final label = switch (option) {
        FilePickerOption.otherFiles => t.sendTab.mobile.browse,
        FilePickerOption.folder => t.sendTab.mobile.folder,
        _ => option.label,
      };
      expect(find.text(label).hitTestable(), findsOneWidget);
    }
    if (platform == TargetPlatform.iOS) expect(find.text(FilePickerOption.app.label), findsNothing);
    expect(calls, isEmpty);
  }, variant: phones);

  for (final (platform, size) in [
    (TargetPlatform.android, const Size(360, 720)),
    (TargetPlatform.iOS, const Size(390, 844)),
    (TargetPlatform.windows, const Size(1000, 680)),
    (TargetPlatform.macOS, const Size(1000, 680)),
    (TargetPlatform.linux, const Size(1000, 680)),
  ]) {
    testWidgets('transfer layout at $size on $platform keeps selection and device actions reachable', (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = size;
      addTearDown(tester.view.reset);
      final file = await CrossFileConverters.convertFileInfo(
        FileInfo(name: 'notes.txt', size: 2048, uri: 'content://notes', lastModified: _timestamp),
      );
      final recipients = <Device>[];
      await tester.pumpWidget(workspaceFixture(platform, [file], onSend: (_, device) async => recipients.add(device)));
      await tester.pumpAndSettle();
      expect(find.text(_peer.alias), findsOneWidget);
      final desktop = [TargetPlatform.windows, TargetPlatform.linux, TargetPlatform.macOS].contains(platform);
      expect(find.byType(ReceiveTab), findsNothing);
      expect(find.byType(nav.NavigationRail), desktop ? findsOneWidget : findsNothing);
      expect(find.byType(nav.NavigationBar), findsNothing);
      expect(find.text(t.sendTab.chooseDevice), findsOneWidget);
      expect(find.byTooltip(t.general.edit), findsNothing);
      if (desktop) {
        expect(find.text(t.sendTab.picker.camera), findsNothing);
        expect(find.text('2.0 KB'), findsOneWidget);
        expect(find.byTooltip(t.sendTab.selection.remove).hitTestable(), findsOneWidget);
        expect(find.text('1'), findsOneWidget);
        expect(find.text('notes.txt'), findsOneWidget);
        expect(find.text(t.sendTab.selection.files(files: 1)), findsNothing);
        expect(find.text(t.receiveHistoryPage.empty), findsNothing);
        expect(find.text(t.sendTab.receiveHere), findsNothing);
        expect(find.text(t.sendTab.dropHere), findsNothing);
        for (final viewport in [const Size(1600, 900), size]) {
          tester.view.physicalSize = viewport;
          await tester.pumpAndSettle();
          expect(find.byType(nav.NavigationRail), findsOneWidget);
          expect(find.text('notes.txt').hitTestable(), findsOneWidget);
          expect(find.text(_peer.alias).hitTestable(), findsOneWidget);
          expect(tester.getCenter(find.text(t.sendTab.nearbyDevices)).dx, lessThan(tester.getCenter(find.text(t.sendTab.selection.pending)).dx));
        }
        expect(find.byTooltip(t.deviceDetailsPage.favorite).hitTestable(), findsOneWidget);
        expect(tester.widget<FilledButton>(find.widgetWithText(FilledButton, t.sendTab.chooseDevice)).onPressed, isNotNull);
        await tester.tap(find.byType(Checkbox));
        await tester.pumpAndSettle();
        expect(recipients, isEmpty);
        await tester.tap(find.widgetWithText(FilledButton, t.sendTab.sendTo(device: _peer.alias)));
        await tester.pumpAndSettle();
        expect(recipients, [_peer]);
      } else {
        await tester.ensureVisible(find.text(_peer.alias));
        await tester.pumpAndSettle();
        await tester.tap(find.text(_peer.alias));
        await tester.pumpAndSettle();
        expect(find.textContaining('2.0 KB'), findsWidgets);
        expect(find.text(t.sendTab.sendTo(device: _peer.alias)).hitTestable(), findsOneWidget);
        expect(find.text(t.sendTab.picker.camera), findsNothing);
        expect(find.text('notes.txt'), findsOneWidget);
      }
      expect(tester.takeException(), isNull);
    }, variant: TargetPlatformVariant.only(platform));
  }

  for (final brightness in Brightness.values) {
    testWidgets('Android $brightness uses one continuous canvas and accessible touch targets', (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(360, 900);
      addTearDown(tester.view.reset);
      await tester.pumpWidget(workspaceFixture(TargetPlatform.android, [], brightness: brightness));
      await tester.pumpAndSettle();
      final surface = find.byKey(const ValueKey('transfer-surface'));
      final colors = Theme.of(tester.element(surface)).colorScheme;
      final canvas = tester.widget<Material>(surface);
      expect(tester.widget<AppBar>(find.byType(AppBar)).backgroundColor, colors.surface);
      expect(canvas.color, colors.surface);
      expect(canvas.borderRadius, BorderRadius.zero);
      expect(tester.getSize(surface).width, 360);
      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
      await expectLater(tester, meetsGuideline(textContrastGuideline));
    });
  }

  testWidgets('the phone toolbar opens local details and the primary banner opens the content picker', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(360, 720);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(workspaceFixture(defaultTargetPlatform, []));
    await tester.pumpAndSettle();
    final status = find.byType(ReceiverStatusButton);
    final details = tester.getSemantics(status);
    expect(tester.getSize(status), const Size.square(kMinInteractiveDimension));
    final localBadge = _deviceBadgeColor(tester, status, size: 36);
    expect(_deviceBadgeColor(tester, find.byType(DeviceAvatar)), localBadge);
    expect(details.value, contains(_name));
    expect(details.value, contains(t.sendTab.ready));
    expect(find.text(_name), findsNothing);
    expect(find.text(t.sendTab.ready), findsNothing);
    expect(find.descendant(of: find.byType(AppBar), matching: status), findsOneWidget);
    expect(find.descendant(of: status, matching: find.byIcon(Symbols.smartphone_rounded)), findsOneWidget);
    final choose = find.text(t.sendTab.mobile.chooseContent);
    expect(choose, findsOneWidget);
    expect(tester.getBottomLeft(choose).dy, lessThan(tester.getTopLeft(find.text(t.sendTab.nearbyDevices)).dy));
    await tester.tap(choose);
    await tester.pumpAndSettle();
    expect(find.text(t.sendTab.mobile.browse).hitTestable(), findsOneWidget);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    final axis = tester.getCenter(find.byTooltip(t.sendTab.mobile.newDevice)).dx;
    await tester.tap(find.byTooltip(t.sendTab.thisDevice));
    await tester.pumpAndSettle();
    expect(find.text(t.sendTab.thisDevice), findsOneWidget);
    expect(find.text(t.sendTab.ready), findsOneWidget);
    expect(_deviceBadgeColor(tester, find.byType(BottomSheet)), localBadge);
    expect(find.descendant(of: find.byType(BottomSheet), matching: find.byTooltip(t.general.settings)), findsNothing);
    expect(find.text(_ips.first), findsOneWidget);
    final copy = find.byTooltip(t.general.copy);
    expect(copy, findsNWidgets(_ips.length));
    for (var i = 0; i < _ips.length; i++) {
      expect(tester.getCenter(copy.at(i)).dx, closeTo(axis, .5));
    }
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.byType(DrawerButton), findsNothing);
    expect(find.text(t.sendTab.sendMode), findsNothing);
    expect(find.byTooltip(t.sendTab.sendModes.link), findsNothing);
    await tester.tap(find.byTooltip(t.sendTab.mobile.newDevice));
    await tester.pumpAndSettle();
    expect(find.text(t.sendTab.connectByIp), findsOneWidget);
    expect(find.text(t.dialogs.favoriteDialog.title), findsNothing);
    await tester.tap(find.text(t.sendTab.connectByIp));
    await tester.pumpAndSettle();
    expect(find.byType(BottomSheet), findsOneWidget);
    expect(find.byType(AlertDialog), findsNothing);
    expect(find.byType(AddressInputDialog), findsOneWidget);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.text(t.sendTab.connectByIp), findsOneWidget);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.text(_peer.alias), findsOneWidget);
  }, variant: phones);

  for (final animations in [true, false]) {
    testWidgets('tablet device details finish closing before settings opens with animations=$animations', (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(700, 920);
      addTearDown(tester.view.reset);
      await tester.pumpWidget(workspaceFixture(defaultTargetPlatform, [], animations: animations, brightness: Brightness.dark));
      await tester.pumpAndSettle();
      await tester.tap(find.text(_name));
      await tester.pump();
      final sheet = find.byType(BottomSheet);
      if (!animations) expect(ModalRoute.of(tester.element(sheet))!.transitionDuration, Duration.zero);
      await tester.pumpAndSettle();
      await tester.tap(find.descendant(of: sheet, matching: find.byTooltip(t.general.settings)));
      await tester.pump();
      for (var frame = 0; frame < 30 && sheet.evaluate().isNotEmpty; frame++) {
        expect(find.byType(SettingsSection), findsNothing);
        await tester.pump(const Duration(milliseconds: 16));
      }
      await tester.pumpAndSettle();
      expect(sheet, findsNothing);
      final settings = ModalRoute.of(tester.element(find.byType(SettingsSection).first))!;
      if (!animations) expect(settings.transitionDuration, Duration.zero);
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(find.text(_name), findsOneWidget);
    }, variant: phones);
  }

  testWidgets('the phone receiver sheet keeps an edited draft and never repeats a pending change', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(320, 640);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(workspaceFixture(defaultTargetPlatform, [], liveSelection: true));
    await tester.pumpAndSettle();
    final ref = tester.element(find.byType(TransferWorkspace)).ref;
    final server = ref.notifier(serverProvider) as _Server;
    final local = find.byTooltip(t.sendTab.thisDevice);
    final toggle = find.byType(SwitchListTile);
    ref.redux(selectedSendingFilesProvider).dispatch(AddMessageAction(message: 'keep my draft'));
    await tester.pumpAndSettle();
    final peer = find.byType(DeviceAvatar);
    final idleBadge = _deviceBadgeColor(tester, peer);
    final receiver = find.byType(ReceiverStatusButton);
    final buttonBounds = tester.getRect(receiver);
    await tester.tap(find.text(_peer.alias));
    await tester.pumpAndSettle();
    expect(_deviceBadgeColor(tester, peer), isNot(idleBadge));
    final send = find.text(t.sendTab.sendTo(device: _peer.alias));
    expect(send.hitTestable(), findsOneWidget);
    expect(find.byType(TransferBanner), findsNothing);
    await tester.tap(local);
    await tester.pumpAndSettle();
    final gate = server.receiverGate = Completer<void>();
    await tester.tap(toggle);
    await tester.tap(toggle);
    await tester.pump();
    expect(server.receiverChanges, 1);
    expect(find.text(t.sendTab.mobile.stoppingReceiver), findsOneWidget);
    expect(tester.widget<SwitchListTile>(toggle).onChanged, isNull);
    expect(find.byType(LoadingIndicator), findsNothing);
    await tester.binding.handlePopRoute();
    await tester.pump(const Duration(milliseconds: 450));
    await tester.pump(const Duration(milliseconds: 300));
    expect(tester.getRect(receiver), buttonBounds);
    await tester.tap(local);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    expect(tester.widget<SwitchListTile>(toggle).onChanged, isNull);
    expect(server.receiverChanges, 1);
    gate.complete();
    await tester.pumpAndSettle();
    expect(tester.widget<SwitchListTile>(toggle).value, isFalse);
    expect(find.text(t.sendTab.mobile.receiverOff), findsOneWidget);
    expect(find.byIcon(Symbols.mobile_off_rounded), findsOneWidget);
    expect(_deviceBadgeColor(tester, receiver, size: 36), idleBadge);
    expect(find.text(defaultPort.toString()), findsNothing);
    await tester.tap(toggle);
    await tester.pumpAndSettle();
    expect(server.receiverChanges, 2);
    expect(find.text(t.sendTab.ready), findsOneWidget);
    expect(find.text(defaultPort.toString()), findsOneWidget);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.text('keep my draft'), findsOneWidget);
    expect(send.hitTestable(), findsOneWidget);
    expect(tester.takeException(), isNull);
  }, variant: phones);

  testWidgets('receiver failures stay in the same sheet with one recovery action', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(360, 740);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(workspaceFixture(TargetPlatform.android, []));
    await tester.pumpAndSettle();
    final server = tester.element(find.byType(TransferWorkspace)).ref.notifier(serverProvider) as _Server;
    final toggle = find.byType(SwitchListTile);
    await tester.tap(find.byTooltip(t.sendTab.thisDevice));
    await tester.pumpAndSettle();
    server.failReceiver = true;
    await tester.tap(toggle);
    await tester.pumpAndSettle();
    expect(find.text(t.sendTab.mobile.receiverStopFailed), findsOneWidget);
    expect(find.textContaining('internal stop error'), findsNothing);
    final retryButton = find.byTooltip(t.progressPage.retry);
    expect(retryButton, findsOneWidget);
    expect(find.text(t.progressPage.retry), findsNothing);
    expect(tester.getCenter(retryButton).dx, closeTo(tester.getCenter(find.byTooltip(t.general.copy).first).dx, .5));
    expect(toggle, findsNothing);
    expect(find.byIcon(Symbols.mobile_alert_rounded), findsOneWidget);
    expect(find.byIcon(Symbols.mobile_off_rounded), findsNothing);
    expect(find.byType(BottomSheet), findsOneWidget);
    expect(find.byType(AlertDialog), findsNothing);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.byIcon(Symbols.mobile_alert_rounded).hitTestable(), findsOneWidget);
    final receiver = find.byType(ReceiverStatusButton);
    expect(_deviceBadgeColor(tester, receiver, size: 36), Theme.of(tester.element(receiver)).colorScheme.errorContainer);
    await tester.tap(find.byTooltip(t.sendTab.thisDevice));
    await tester.pumpAndSettle();
    server.failReceiver = false;
    final retry = server.receiverGate = Completer<void>();
    await tester.tap(retryButton);
    await tester.pump();
    expect(find.byIcon(Symbols.mobile_alert_rounded), findsOneWidget);
    expect(find.byIcon(Symbols.mobile_off_rounded), findsNothing);
    expect(toggle, findsNothing);
    expect(find.text(t.sendTab.mobile.stoppingReceiver), findsOneWidget);
    expect(tester.widget<IconButton>(find.widgetWithIcon(IconButton, Symbols.refresh_rounded)).onPressed, isNull);
    retry.complete();
    await tester.pumpAndSettle();
    expect(find.text(t.sendTab.mobile.receiverStopFailed), findsNothing);
    expect(find.byIcon(Symbols.mobile_off_rounded), findsOneWidget);
    server.failReceiver = true;
    await tester.tap(toggle);
    await tester.pumpAndSettle();
    expect(find.text(t.failures.receiver), findsOneWidget);
    expect(find.textContaining('internal start error'), findsNothing);
    expect(retryButton, findsNothing);
    expect(tester.widget<SwitchListTile>(toggle).value, isFalse);
    server.failReceiver = false;
    await tester.tap(toggle);
    await tester.pumpAndSettle();
    expect(find.text(t.failures.receiver), findsNothing);
    expect(tester.widget<SwitchListTile>(toggle).value, isTrue);
    expect(tester.takeException(), isNull);
  });

  testWidgets('opening local details during a transfer leaves the session intact', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(390, 844);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(workspaceFixture(defaultTargetPlatform, []));
    await tester.pumpAndSettle();
    final ref = tester.element(find.byType(TransferWorkspace)).ref;
    final server = ref.notifier(serverProvider) as _Server;
    final session = _incomingFile(SessionStatus.sending);
    server.show(session);
    ref.notifier(fileTransferProvider).setStatus(sessionId: session.sessionId, fileId: _sampleFile.id, status: FileStatus.sending);
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip(t.sendTab.thisDevice));
    await tester.pumpAndSettle();
    expect(find.text(t.sendTab.mobile.receiverInUse), findsOneWidget);
    expect(tester.widget<SwitchListTile>(find.byType(SwitchListTile)).onChanged, isNull);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(ref.read(serverProvider)?.session, same(session));
    expect(server.receiverChanges, 0);
    expect(find.byType(TransferBanner), findsNothing);
  }, variant: phones);

  testWidgets('a short phone keeps the local port visible and updates a covered send without replacing the sheet', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(568, 320);
    tester.view.padding = const FakeViewPadding(top: 24, bottom: 20);
    addTearDown(tester.view.reset);
    final sender = _PhoneSender();
    await tester.pumpWidget(workspaceFixture(defaultTargetPlatform, [], localIps: [_ips.first], sender: sender, liveSelection: true));
    await tester.pumpAndSettle();
    final ref = tester.element(find.byType(TransferWorkspace)).ref;
    await tester.tap(find.byTooltip(t.sendTab.thisDevice));
    await tester.pumpAndSettle();
    final sheet = find.byType(BottomSheet);
    final toggle = find.byType(SwitchListTile);
    final route = ModalRoute.of(tester.element(sheet));
    expect(find.byTooltip(t.general.copy).hitTestable(), findsOneWidget);
    expect(tester.getBottomLeft(find.text(defaultPort.toString())).dy, lessThanOrEqualTo(300));
    expect(tester.widget<SwitchListTile>(toggle).onChanged, isNotNull);
    ref.redux(selectedSendingFilesProvider).dispatch(AddMessageAction(message: 'keep sending'));
    final sending = sender.startSession(target: _peer, files: ref.read(selectedSendingFilesProvider), background: false);
    await tester.pumpAndSettle();
    expect(tester.widget<SwitchListTile>(toggle).onChanged, isNull);
    tester.view.physicalSize = const Size(720, 960);
    await tester.pumpAndSettle();
    expect(ModalRoute.of(tester.element(sheet)), same(route));
    expect(toggle, findsNothing);
    expect(find.descendant(of: sheet, matching: find.byTooltip(t.general.settings)), findsOneWidget);
    sender.respond('peer', SessionStatus.finished);
    await sending;
    tester.view.physicalSize = const Size(390, 844);
    await tester.pumpAndSettle();
    expect(ModalRoute.of(tester.element(sheet)), same(route));
    expect(tester.widget<SwitchListTile>(toggle).onChanged, isNotNull);
    expect(tester.takeException(), isNull);
  }, variant: phones);

  testWidgets('history and settings keep the active page across phone and tablet widths', (tester) async {
    final platform = defaultTargetPlatform;
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(390, 844);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(workspaceFixture(platform, [], liveSelection: true));
    await tester.pumpAndSettle();
    final ref = tester.element(find.byType(TransferWorkspace)).ref;
    ref.redux(selectedSendingFilesProvider).dispatch(AddMessageAction(message: 'kept'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip(t.receiveHistoryPage.title));
    await tester.pumpAndSettle();
    expect(find.text(t.receiveHistoryPage.empty), findsOneWidget);
    tester.view.physicalSize = const Size(720, 900);
    await tester.pumpAndSettle();
    final rail = find.byType(nav.NavigationRail);
    expect(tester.widget<nav.NavigationRail>(rail).selectedIndex, 1);
    expect(find.byType(nav.NavigationBar), findsNothing);
    expect(find.byType(BackButton), findsNothing);
    expect(find.text(t.receiveHistoryPage.empty), findsOneWidget);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(tester.widget<nav.NavigationRail>(rail).selectedIndex, 0);
    await tester.tap(find.descendant(of: rail, matching: find.text(t.settingsTab.title)));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    expect(rail, findsOneWidget);
    await tester.pumpAndSettle();
    expect(tester.widget<nav.NavigationRail>(rail).selectedIndex, 2);
    final heading = find.text(t.settingsTab.advancedSettings);
    await tester.ensureVisible(heading);
    await tester.pumpAndSettle();
    await tester.tap(heading);
    await tester.pumpAndSettle();
    tester.view.physicalSize = const Size(390, 844);
    await tester.pumpAndSettle();
    expect(rail, findsNothing);
    expect(find.byType(BackButton), findsOneWidget);
    expect(find.byType(SettingsSection), findsWidgets);
    expect(find.descendant(of: find.byType(SettingsDisclosure), matching: find.text(t.settingsTab.network.port)), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.textContaining(t.sendTab.mobile.selected(n: 1)), findsOneWidget);
  }, variant: phones);

  testWidgets('tablet favorites group live devices and choosing a favorite never sends or deselects it', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(840, 680);
    addTearDown(tester.view.reset);
    final other = _peer.copyWith(alias: 'Study', fingerprint: 'second', ip: '192.168.1.3');
    final sent = <Device>[];
    await tester.pumpWidget(
      workspaceFixture(defaultTargetPlatform, [], peers: [other, _peer], liveSelection: true, onSend: (_, device) async => sent.add(device)),
    );
    await tester.pumpAndSettle();
    final ref = tester.element(find.byType(TransferWorkspace)).ref;
    ref.redux(selectedSendingFilesProvider).dispatch(AddMessageAction(message: 'draft'));
    await tester.pumpAndSettle();
    final pane = find.byKey(const ValueKey('devices-surface'));
    final star = find.descendant(of: pane, matching: find.byTooltip(t.deviceDetailsPage.favorite));
    final checks = find.descendant(of: pane, matching: find.byType(Checkbox));
    final favorites = find.descendant(of: pane, matching: find.byTooltip(t.dialogs.favoriteDialog.title));
    expect(favorites, findsNothing);
    expect(find.descendant(of: pane, matching: find.byTooltip(t.sendTab.scan)).hitTestable(), findsOneWidget);
    await tester.tap(star.last);
    await tester.pumpAndSettle();
    expect(find.byType(FavoriteEditDialog), findsOneWidget);
    await tester.tap(find.text(t.general.cancel));
    await tester.pumpAndSettle();
    expect(tester.widget<Checkbox>(checks.last).value, isFalse);
    final saved = FavoriteDevice.fromValues(fingerprint: _peer.fingerprint, ip: _peer.ip!, port: _peer.port, alias: _peer.alias);
    await ref.redux(favoritesProvider).dispatchAsync(AddFavoriteAction(saved));
    await tester.pumpAndSettle();
    expect(tester.getTopLeft(find.text(t.favoriteDevices.section)).dy, lessThan(tester.getTopLeft(find.text(_peer.alias)).dy));
    expect(tester.getTopLeft(find.text(_peer.alias)).dy, lessThan(tester.getTopLeft(find.text(other.alias)).dy));
    await tester.tap(find.text(_peer.alias));
    await tester.pumpAndSettle();
    expect(find.byType(FavoritesDialog), findsNothing);
    tester.view.physicalSize = const Size(680, 840);
    await tester.pumpAndSettle();
    expect(find.text(t.sendTab.sendTo(device: _peer.alias)), findsOneWidget);
    tester.view.physicalSize = const Size(840, 680);
    await tester.pumpAndSettle();
    expect(tester.widget<Checkbox>(checks.first).value, isTrue);
    expect(tester.widget<Checkbox>(checks.last).value, isFalse);
    expect(sent, isEmpty);
    await tester.tap(star.first);
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, t.favoriteDevices.removeFavorite));
    await tester.pumpAndSettle();
    expect(ref.read(favoritesProvider), isEmpty);
    expect(tester.widget<Checkbox>(checks.last).value, isTrue);
    expect(sent, isEmpty);
  }, variant: phones);

  testWidgets('tablet Send opens a bottom sheet, preserves the draft on back and confirms after rotation', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(1180, 820);
    addTearDown(tester.view.reset);
    final sent = <Device>[];
    await tester.pumpWidget(workspaceFixture(defaultTargetPlatform, [], liveSelection: true, onSend: (_, device) async => sent.add(device)));
    await tester.pumpAndSettle();
    final ref = tester.element(find.byType(TransferWorkspace)).ref;
    final files = ref.redux(selectedSendingFilesProvider);
    final pane = find.byKey(const ValueKey('devices-surface'));
    final check = find.descendant(of: pane, matching: find.byType(Checkbox));
    expect(find.descendant(of: pane, matching: find.byTooltip(t.deviceDetailsPage.favorite)), findsOneWidget);
    await tester.tap(find.text(_peer.ip!));
    await tester.pumpAndSettle();
    expect(tester.widget<Checkbox>(check).value, isTrue);
    await tester.tap(find.byTooltip(t.deviceDetailsPage.title));
    await tester.pumpAndSettle();
    expect(find.byType(DeviceDetailsPage), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(tester.widget<Checkbox>(check).value, isTrue);
    await tester.tap(find.text(_peer.alias));
    await tester.pumpAndSettle();
    expect(tester.widget<Checkbox>(check).value, isFalse);
    files.dispatch(AddMessageAction(message: 'tablet draft'));
    await tester.pumpAndSettle();
    final picker = find.byType(RecipientPicker);
    final send = find.widgetWithText(FilledButton, t.sendTab.chooseDevice);
    for (final back in [true, false]) {
      await tester.tap(send);
      await tester.pumpAndSettle();
      expect(find.byType(AlertDialog), findsNothing);
      final sheet = find.byType(BottomSheet);
      expect(find.descendant(of: sheet, matching: picker), findsOneWidget);
      expect(tester.getBottomLeft(sheet).dy, closeTo(tester.view.physicalSize.height, .5));
      expect(tester.getTopLeft(sheet).dy, greaterThan(0));
      await tester.tap(find.descendant(of: picker, matching: find.text(_peer.alias)));
      await tester.pumpAndSettle();
      expect(sent, isEmpty);
      if (back) {
        await tester.binding.handlePopRoute();
        await tester.pumpAndSettle();
        expect(picker, findsNothing);
        expect(tester.widget<Checkbox>(check).value, isFalse);
        expect(find.text('tablet draft'), findsOneWidget);
      } else {
        tester.view.physicalSize = const Size(390, 844);
        await tester.pumpAndSettle();
        await tester.tap(
          find.descendant(
            of: picker,
            matching: find.text(t.sendTab.sendTo(device: _peer.alias)),
          ),
        );
        await tester.pumpAndSettle();
        expect(picker, findsNothing);
        expect(sent, [_peer]);
      }
    }
  }, variant: phones);

  testWidgets('tablet recipient sheet sends one batch to both devices only after confirmation', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(840, 680);
    addTearDown(tester.view.reset);
    final second = _peer.copyWith(alias: 'Study', fingerprint: 'second', ip: '192.168.1.3');
    final sender = _PhoneSender();
    await tester.pumpWidget(workspaceFixture(defaultTargetPlatform, [], liveSelection: true, peers: [_peer, second], sender: sender));
    await tester.pumpAndSettle();
    final ref = tester.element(find.byType(TransferWorkspace)).ref;
    ref.redux(selectedSendingFilesProvider).dispatch(AddMessageAction(message: 'tablet batch'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, t.sendTab.chooseDevice));
    await tester.pumpAndSettle();
    final picker = find.byType(RecipientPicker);
    for (final device in [_peer, second]) {
      await tester.tap(find.descendant(of: picker, matching: find.text(device.alias)));
      await tester.pumpAndSettle();
    }
    expect(sender.batches, isEmpty);
    await tester.tap(find.descendant(of: picker, matching: find.text(t.sendTab.mobile.several(n: 2))));
    await tester.pumpAndSettle();
    expect(picker, findsNothing);
    expect(sender.batches.keys, unorderedEquals(['peer', 'second']));
    sender.respond('peer', SessionStatus.finished);
    sender.respond('second', SessionStatus.declined);
    await tester.pumpAndSettle();
    expect(ref.read(selectedSendingFilesProvider), isNotEmpty);
  }, variant: phones);

  testWidgets('tablet recipient sheet dismisses on replacement and never sends the new draft', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(840, 680);
    addTearDown(tester.view.reset);
    final sent = <Device>[];
    await tester.pumpWidget(workspaceFixture(defaultTargetPlatform, [], liveSelection: true, onSend: (_, device) async => sent.add(device)));
    await tester.pumpAndSettle();
    final ref = tester.element(find.byType(TransferWorkspace)).ref;
    final files = ref.redux(selectedSendingFilesProvider);
    files.dispatch(AddMessageAction(message: 'one'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, t.sendTab.chooseDevice));
    await tester.pumpAndSettle();
    await tester.tap(find.descendant(of: find.byType(RecipientPicker), matching: find.text(_peer.alias)));
    await tester.pumpAndSettle();
    files.dispatch(AddMessageAction(message: 'two', replace: true));
    await tester.pumpAndSettle();
    expect(find.byType(BottomSheet), findsNothing);
    expect(find.text('two'), findsOneWidget);
    expect(sent, isEmpty);
  }, variant: phones);

  testWidgets('a single-pane tablet shows all sources before nearby devices even when discovery fills the page', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(640, 1138);
    addTearDown(tester.view.reset);
    final devices = [for (var i = 1; i <= 24; i++) _peer.copyWith(alias: 'Device $i', fingerprint: 'peer$i', ip: '192.168.1.$i')];
    final peers = StateProvider<List<Device>>((_) => []);
    await tester.pumpWidget(workspaceFixture(defaultTargetPlatform, [], liveSelection: true, changingPeers: peers));
    await tester.pumpAndSettle();
    final ref = tester.element(find.byType(TransferWorkspace)).ref;
    final sources = [
      t.sendTab.mobile.browse,
      t.sendTab.mobile.folder,
      for (final option in FilePickerOption.mediaSources(defaultTargetPlatform)) option.label,
      t.sendTab.picker.text,
      FilePickerOption.clipboard.label,
    ];
    final initial = [for (final source in sources) tester.getRect(find.text(source).hitTestable())];
    ref.notifier(peers).setState((_) => devices);
    await tester.pumpAndSettle();
    final heading = tester.getTopLeft(find.text(t.sendTab.nearbyDevices)).dy;
    for (final (i, source) in sources.indexed) {
      final rect = tester.getRect(find.text(source).hitTestable());
      expect(rect, initial[i]);
      expect(rect.bottom, lessThan(heading));
    }
    await tester.tap(find.text(t.sendTab.picker.text));
    await tester.pumpAndSettle();
    expect(find.byType(TextFormField), findsOneWidget);
    expect(find.byType(BottomSheet), findsOneWidget);
    expect(find.byType(AlertDialog), findsNothing);
    await tester.tap(find.text(t.general.cancel));
    await tester.pumpAndSettle();
    await tester.drag(find.text(devices.first.alias), const Offset(0, -1200));
    await tester.pumpAndSettle();
    expect(find.text(devices.last.alias).hitTestable(), findsOneWidget);
  }, variant: phones);

  testWidgets('a tablet keeps the selection and recipient through rotation and split view', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(820, 1180);
    addTearDown(tester.view.reset);
    final sent = <Device>[];
    await tester.pumpWidget(workspaceFixture(defaultTargetPlatform, [], liveSelection: true, onSend: (_, device) async => sent.add(device)));
    await tester.pumpAndSettle();
    final rail = find.byType(nav.NavigationRail);
    final devices = find.byKey(const ValueKey('devices-surface'));
    final transfer = find.byKey(const ValueKey('transfer-surface'));
    expect(rail, findsOneWidget);
    expect(devices, findsNothing);
    expect(find.byTooltip(t.settingsTab.title), findsNothing);
    await tester.tap(find.text(t.sendTab.picker.text));
    await tester.pumpAndSettle();
    expect(find.byType(BottomSheet), findsOneWidget);
    expect(find.byType(AlertDialog), findsNothing);
    await tester.enterText(find.byType(TextFormField), 'tablet draft');
    await tester.pump();
    await tester.tap(find.text(t.general.confirm));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('recipient-strip')), findsOneWidget);
    expect(tester.widget<FilledButton>(find.widgetWithText(FilledButton, t.sendTab.chooseDevice)).onPressed, isNotNull);
    await tester.tap(find.text(_peer.alias));
    await tester.pumpAndSettle();
    final send = find.text(t.sendTab.sendTo(device: _peer.alias));
    for (final size in [const Size(1180, 820), const Size(840, 680), const Size(600, 900), const Size(430, 820), const Size(1024, 1366)]) {
      tester.view.physicalSize = size;
      await tester.pumpAndSettle();
      expect(rail, size.width >= 600 ? findsOneWidget : findsNothing);
      expect(send.hitTestable(), findsOneWidget);
      expect(find.textContaining('tablet draft').hitTestable(), findsOneWidget);
      if (size.width >= 840) {
        expect(tester.getTopRight(devices).dx, lessThan(tester.getTopLeft(transfer).dx));
        final left = find.descendant(of: devices, matching: find.byType(TransferSectionHeader));
        final right = find.descendant(of: transfer, matching: find.byType(TransferSectionHeader));
        expect(tester.getTopLeft(left).dy, closeTo(tester.getTopLeft(right).dy, .5));
        expect(find.descendant(of: devices, matching: find.text(_peer.alias)).hitTestable(), findsOneWidget);
        expect(find.byType(FileSources), findsNothing);
      } else {
        expect(devices, findsNothing);
        expect(find.byKey(const ValueKey('recipient-strip')), findsOneWidget);
      }
    }
    expect(sent, isEmpty);
    await tester.tap(send);
    await tester.pumpAndSettle();
    expect(sent, [_peer]);
  }, variant: phones);

  testWidgets('tablet sources stay native and a picker survives narrowing the window', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(1180, 820);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(workspaceFixture(defaultTargetPlatform, [], liveSelection: true));
    await tester.pumpAndSettle();
    expect(find.text(t.sendTab.mobile.browse).hitTestable(), findsOneWidget);
    expect(find.text(t.sendTab.mobile.folder).hitTestable(), findsOneWidget);
    expect(find.text(t.sendTab.picker.camera).hitTestable(), findsOneWidget);
    expect(find.text(t.sendTab.dropHere), findsNothing);
    if (defaultTargetPlatform == TargetPlatform.iOS) expect(find.text(FilePickerOption.app.label), findsNothing);
    final ref = tester.element(find.byType(TransferWorkspace)).ref;
    ref.redux(selectedSendingFilesProvider).dispatch(AddMessageAction(message: 'keep draft'));
    await tester.pumpAndSettle();
    await tester.tap(find.descendant(of: find.byKey(const ValueKey('devices-surface')), matching: find.byType(Checkbox)));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip(t.general.add));
    await tester.pumpAndSettle();
    final settings = find.descendant(of: find.byType(nav.NavigationRail), matching: find.text(t.settingsTab.title));
    expect(tester.getCenter(find.byType(BottomSheet)).dx, closeTo(tester.view.physicalSize.width / 2, .5));
    expect(settings.hitTestable(), findsNothing);
    tester.view.physicalSize = const Size(390, 844);
    await tester.pumpAndSettle();
    expect(find.byType(BottomSheet), findsOneWidget);
    expect(
      find.descendant(
        of: find.byType(BottomSheet),
        matching: find.text(t.sendTab.sendTo(device: _peer.alias)),
      ),
      findsOneWidget,
    );
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.byType(BottomSheet), findsNothing);
    expect(find.byType(nav.NavigationRail), findsNothing);
  }, variant: phones);

  testWidgets('resizing a tablet during a system share preserves both selections independently', (tester) async {
    final platform = defaultTargetPlatform;
    const channel = MethodChannel('org.localsend.localsend_app/localsend');
    final calls = <String>[];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(channel, (call) async {
      calls.add(call.method);
      return null;
    });
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(1180, 820);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(workspaceFixture(platform, [], liveSelection: true));
    await tester.pumpAndSettle();
    final ref = tester.element(find.byType(TransferWorkspace)).ref;
    ref.redux(selectedSendingFilesProvider).dispatch(AddMessageAction(message: 'private draft'));
    await tester.pumpAndSettle();
    await tester.tap(find.descendant(of: find.byKey(const ValueKey('devices-surface')), matching: find.byType(Checkbox)));
    await tester.pumpAndSettle();
    if (platform == TargetPlatform.iOS) {
      await ref.global.dispatchAsync(HandleIosShareAction(IosSharePayload(content: 'shared text', attachmentPaths: const [])));
    } else {
      await ref.global.dispatchAsync(HandleAndroidShareAction(AndroidShare.fromMap({'text': 'shared text', 'files': [], 'skipped': 0})));
    }
    await tester.pumpAndSettle();
    final sheet = find.byType(BottomSheet);
    final send = find.text(t.sendTab.sendTo(device: _peer.alias));
    expect(sheet, findsOneWidget);
    expect(find.descendant(of: sheet, matching: find.byKey(const ValueKey('recipient-strip'))), findsOneWidget);
    final choose = find.descendant(of: sheet, matching: find.widgetWithText(FilledButton, t.sendTab.title));
    expect(tester.widget<FilledButton>(choose).onPressed, isNull);
    await tester.tap(find.descendant(of: sheet, matching: find.text(_peer.alias)));
    await tester.pumpAndSettle();
    for (final size in [const Size(820, 1180), const Size(460, 820), const Size(568, 320), const Size(1024, 768)]) {
      tester.view.physicalSize = size;
      await tester.pumpAndSettle();
      expect(sheet, findsOneWidget);
      expect(tester.getTopLeft(sheet).dy, greaterThanOrEqualTo(size.height * .1 - .5));
      expect(find.text('shared text').hitTestable(), findsOneWidget);
      expect(find.descendant(of: sheet, matching: send).hitTestable(), findsOneWidget);
      if (platform == TargetPlatform.android) expect(find.byType(nav.NavigationRail), findsNothing);
    }
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(calls, [if (platform == TargetPlatform.android) 'returnFromShare']);
    expect(sheet, findsNothing);
    expect(find.byType(nav.NavigationRail), findsOneWidget);
    expect(find.text('private draft').hitTestable(), findsOneWidget);
    expect(send.hitTestable(), findsOneWidget);
  }, variant: phones);

  testWidgets('device details disclose individual HTTP and HTTPS addresses and direction states in place', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(360, 760);
    addTearDown(tester.view.reset);
    final secure = HttpChannel(host: 'fe80::1%3', port: 53317, https: true, outbound: ChannelOutbound.reachable, inbound: DateTime(2026, 12, 25));
    const plain = HttpChannel(host: '192.168.1.2', port: 53318, https: false, outbound: ChannelOutbound.failed);
    final peer = _peer.copyWith(channels: [secure, plain]);
    await tester.pumpWidget(workspaceFixture(TargetPlatform.android, [], peers: [peer], scale: 1.25));
    await tester.pumpAndSettle();
    await tester.tap(find.text(peer.alias).first);
    await tester.pumpAndSettle();
    expect(find.byType(DeviceDetailsPage), findsOneWidget);
    final httpsCard = find.byKey(const ValueKey('device_details.http_channels.HTTPS'));
    final httpCard = find.byKey(const ValueKey('device_details.http_channels.HTTP'));
    expect(httpsCard, findsNothing);
    expect(httpCard, findsNothing);
    expect(find.text(t.failures.logs), findsNothing);
    final summary = find.text(t.deviceDetailsPage.channels.mixed);
    await tester.ensureVisible(summary);
    await tester.tap(summary);
    await tester.pumpAndSettle();
    expect(find.descendant(of: httpsCard, matching: find.text(t.deviceDetailsPage.channels.works)), findsNWidgets(2));
    expect(find.descendant(of: httpCard, matching: find.text(t.deviceDetailsPage.channels.failed)), findsOneWidget);
    expect(find.descendant(of: httpCard, matching: find.text(t.deviceDetailsPage.channels.notSeen)), findsOneWidget);
    expect(find.byType(BottomSheet), findsNothing);
    expect(find.byType(AlertDialog), findsNothing);
    expect(find.descendant(of: httpsCard, matching: find.text('HTTPS · [fe80::1%3]:53317')), findsOneWidget);
    expect(find.descendant(of: httpCard, matching: find.text('HTTP · 192.168.1.2:53318')), findsOneWidget);
    expect(tester.takeException(), isNull);
    final logHeader = find.text(t.deviceDetailsPage.logs.title);
    await tester.ensureVisible(logHeader);
    await tester.tap(logHeader);
    await tester.pumpAndSettle();
    final logError = find.text(t.failures.logs);
    await tester.ensureVisible(logError);
    expect(logError, findsOneWidget);
    final logGroup = find.byKey(const ValueKey('device_details.logs'));
    final errorIcon = find.descendant(of: logGroup, matching: find.byIcon(Symbols.error_rounded));
    final errorBounds = tester.getRect(errorIcon).expandToInclude(tester.getRect(logError));
    expect(errorBounds.center.dx, closeTo(tester.getCenter(logGroup).dx, .5));
    expect(tester.getCenter(errorIcon).dy, closeTo(tester.getCenter(logError).dy, .5));
    final retry = find.byTooltip(t.progressPage.retry);
    expect(find.text(t.progressPage.retry), findsNothing);
    expect(retry, findsOneWidget);
    expect(tester.getCenter(retry).dy, closeTo(tester.getCenter(logHeader).dy, 2));
    expect(tester.getSize(retry).shortestSide, greaterThanOrEqualTo(kMinInteractiveDimension));
    expect(find.byTooltip(t.deviceDetailsPage.logs.refresh), findsNothing);
    expect(find.byTooltip(t.deviceDetailsPage.logs.copy), findsNothing);
    expect(find.byTooltip(t.deviceDetailsPage.channels.copy), findsNWidgets(2));
    expect(find.text(t.deviceDetailsPage.logs.empty), findsNothing, reason: 'unavailable discovery is a failed read, not an empty log');
  });

  testWidgets('device details read history on demand, keep it when refresh fails and show only one retry', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(1060, 720);
    addTearDown(tester.view.reset);
    final discovery = _DeviceObservations();
    await prepareHistory(tester);
    final writes = <String>[];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(SystemChannels.platform, (call) async {
      if (call.method == 'Clipboard.setData') {
        writes.add((call.arguments as Map)['text'] as String);
        if (writes.length == 1) throw PlatformException(code: 'fixture-denied');
      }
      return null;
    });
    await tester.pumpWidget(SDTFScope(child: workspaceFixture(TargetPlatform.windows, [], observations: discovery)));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip(t.deviceDetailsPage.title).first);
    await tester.pumpAndSettle();
    final header = find.text(t.deviceDetailsPage.logs.title);
    final row = find.text(t.deviceDetailsPage.logs.multicastInbound(host: _peer.ip!));
    final refresh = find.byTooltip(t.deviceDetailsPage.logs.refresh);
    final retry = find.byTooltip(t.progressPage.retry);
    final copy = find.byTooltip(t.deviceDetailsPage.logs.copy);
    expect(discovery.reads, isEmpty);
    expect(refresh, findsNothing);
    expect(copy, findsNothing);
    expect(tester.getCenter(find.text(_peer.alias)).dx, lessThan(tester.getTopLeft(header).dx));
    await tester.tap(header);
    await tester.pumpAndSettle();
    expect(discovery.reads, [_peer.fingerprint]);
    expect(row, findsOneWidget);
    final copyRect = tester.getRect(copy);
    expect(copyRect.shortestSide, greaterThanOrEqualTo(kMinInteractiveDimension));
    expect(copyRect.center.dy, closeTo(tester.getCenter(header).dy, 2));
    expect(copyRect.center.dy, closeTo(tester.getCenter(refresh).dy, 1));
    expect(copyRect.right, lessThanOrEqualTo(tester.getTopLeft(refresh).dx));
    await tester.tap(copy);
    await tester.pumpAndSettle();
    expect(writes, ['[16:34] ${t.deviceDetailsPage.logs.multicastInbound(host: _peer.ip!)}']);
    final failedCopy = find.text(t.failures.copy);
    expect(tester.getCenter(failedCopy).dy, inExclusiveRange(copyRect.bottom, tester.getTopLeft(row).dy));
    expect(find.byType(SnackBar), findsNothing);
    expect(tester.getRect(copy), copyRect);
    await tester.tap(copy);
    await tester.pumpAndSettle();
    expect(writes, [writes.first, writes.first]);
    expect(failedCopy, findsNothing);
    expect(row, findsOneWidget);
    expect(discovery.reads, [_peer.fingerprint]);
    discovery.offline = true;
    final refreshRect = tester.getRect(refresh);
    await tester.tap(refresh);
    await tester.pumpAndSettle();
    expect(row, findsOneWidget);
    expect(find.textContaining('unavailable-driver-internal'), findsNothing);
    expect(find.text(t.failures.logs), findsNothing);
    expect(find.text(t.failures.refreshLogs), findsOneWidget);
    final notice = find.ancestor(of: find.text(t.failures.refreshLogs), matching: find.byType(TransferNotice));
    expect(tester.widget<TransferNotice>(notice).centered, isFalse);
    expect(copy, findsOneWidget);
    expect(refresh, findsNothing);
    expect(retry, findsOneWidget);
    expect(tester.getRect(retry), refreshRect);
    expect(tester.getRect(copy), copyRect);
    discovery.offline = false;
    final response = discovery.gate = Completer<void>();
    await tester.tap(retry);
    await tester.pump();
    await tester.tap(retry);
    await tester.pump(const Duration(milliseconds: 300));
    expect(discovery.reads, List.filled(3, _peer.fingerprint));
    expect(row, findsOneWidget);
    expect(retry, findsOneWidget);
    response.complete();
    await tester.pumpAndSettle();
    expect(row, findsOneWidget);
    expect(retry, findsNothing);
    expect(refresh, findsOneWidget);
    expect(find.text(t.failures.logs), findsNothing);
    expect(find.text(t.failures.refreshLogs), findsNothing);
    await tester.tap(header);
    await tester.pumpAndSettle();
    expect(refresh, findsNothing);
    expect(copy, findsNothing);
    await tester.tap(header);
    await tester.pumpAndSettle();
    expect(discovery.reads, List.filled(3, _peer.fingerprint));
    discovery.empty = true;
    await tester.tap(refresh);
    await tester.pumpAndSettle();
    expect(find.text(t.deviceDetailsPage.logs.empty), findsOneWidget);
    expect(copy, findsNothing);
    expect(tester.getRect(refresh), refreshRect);
    expect(tester.takeException(), isNull);
  });

  testWidgets('narrow device history keeps large text above a single row of independent actions', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(640, 1000);
    addTearDown(tester.view.reset);
    await prepareHistory(tester);
    final discovery = _DeviceObservations();
    await tester.pumpWidget(SDTFScope(child: workspaceFixture(TargetPlatform.android, [], scale: 2, observations: discovery)));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text(_peer.alias));
    await tester.tap(find.text(_peer.alias));
    await tester.pumpAndSettle();
    tester.view.physicalSize = const Size(320, 620);
    await tester.pumpAndSettle();
    final header = find.text(t.deviceDetailsPage.logs.title);
    await tester.ensureVisible(header);
    await tester.pumpAndSettle();
    await tester.tap(header);
    await tester.pumpAndSettle();
    final group = find.byKey(const ValueKey('device_details.logs'));
    final copy = find.byTooltip(t.deviceDetailsPage.logs.copy);
    final refresh = find.byTooltip(t.deviceDetailsPage.logs.refresh);
    final arrow = find.descendant(of: group, matching: find.byType(DisclosureArrow));
    await tester.ensureVisible(copy);
    await tester.pumpAndSettle();
    expect(tester.getBottomLeft(header).dy, lessThanOrEqualTo(tester.getTopLeft(copy).dy));
    expect(tester.getCenter(copy).dy, closeTo(tester.getCenter(refresh).dy, 1));
    expect(tester.getCenter(copy).dy, closeTo(tester.getCenter(arrow).dy, 1));
    expect(tester.getRect(copy).overlaps(tester.getRect(refresh)), isFalse);
    for (final control in [copy, refresh]) {
      expect(control.hitTestable(), findsOneWidget);
      expect(tester.getSize(control).shortestSide, greaterThanOrEqualTo(kMinInteractiveDimension));
    }
    await tester.tap(refresh);
    await tester.pumpAndSettle();
    expect(discovery.reads, List.filled(2, _peer.fingerprint));
    expect(copy, findsOneWidget);
    await tester.tap(arrow);
    await tester.pumpAndSettle();
    expect(copy, findsNothing);
    expect(refresh, findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('device details recheck clipboard permission on connection changes and allow revocation after downgrade', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(390, 844);
    addTearDown(tester.view.reset);
    final storage = MockPersistenceService();
    final saving = Completer<void>();
    when(storage.setClipboardPeers(any)).thenAnswer((_) => saving.future);
    await tester.pumpWidget(workspaceFixture(TargetPlatform.android, [], preferences: storage));
    await tester.pumpAndSettle();
    final ref = tester.element(find.byType(TransferWorkspace)).ref;
    await tester.tap(find.text(_peer.alias));
    await tester.pumpAndSettle();
    final setting = find.byKey(const ValueKey('device_details.clipboard'));
    SettingsSwitch readSetting() => tester.widget<SettingsSwitch>(setting);
    expect(readSetting().value, isFalse);
    await tester.tap(setting);
    await tester.pump();
    expect(readSetting().onChanged, isNull);
    expect(ref.read(clipboardPeersProvider).enabled, isEmpty);
    saving.completeError(StateError('settings-internal'));
    await tester.pumpAndSettle();
    expect(find.text(t.deviceDetailsPage.clipboardNotSaved), findsOneWidget);
    expect(find.textContaining('settings-internal'), findsNothing);
    final retry = find.text(t.progressPage.retry);
    when(storage.setClipboardPeers(any)).thenAnswer((_) async {});
    await tester.tap(retry);
    await tester.pumpAndSettle();
    expect(readSetting().value, isTrue);
    expect(ref.read(clipboardPeersProvider).enabled, {_peer.fingerprint});
    expect(retry, findsNothing);
    ref.redux(nearbyDevicesProvider).dispatch(RegisterDeviceAction(_peer.copyWith(https: false)));
    await tester.pumpAndSettle();
    expect(find.text(t.deviceDetailsPage.clipboardUnavailable), findsOneWidget);
    expect(find.text(t.deviceDetailsPage.channels.unencrypted), findsOneWidget);
    expect(readSetting().onChanged, isNotNull);
    final revoke = Completer<void>();
    when(storage.setClipboardPeers(any)).thenAnswer((_) => revoke.future);
    await tester.tap(setting);
    await tester.pump();
    expect(ref.read(clipboardPeersProvider).enabled, isEmpty);
    expect(readSetting().value, isFalse);
    revoke.completeError(StateError('settings-internal'));
    await tester.pumpAndSettle();
    expect(find.text(t.deviceDetailsPage.clipboardRevokePending), findsOneWidget);
    expect(readSetting().onChanged, isNull);
    when(storage.setClipboardPeers(any)).thenAnswer((_) async {});
    await tester.tap(retry);
    await tester.pumpAndSettle();
    expect(ref.read(clipboardPeersProvider).unsaved, isEmpty);
    expect(readSetting().onChanged, isNull);
    expect(readSetting().value, isFalse);
    expect(retry, findsNothing);
    ref.redux(nearbyDevicesProvider).dispatch(RegisterDeviceAction(_peer));
    await tester.pumpAndSettle();
    expect(readSetting().onChanged, isNotNull);
    ref.redux(nearbyDevicesProvider).dispatch(InvalidateNetworkDevices());
    await tester.pumpAndSettle();
    expect(readSetting().onChanged, isNull);
    verifyNever(storage.setFavorites(any));
  });

  testWidgets('device details drop stale addresses on disconnect and ignore a namesake on the old IP', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(390, 844);
    addTearDown(tester.view.reset);
    Device peerAt(String ip) => _peer.copyWith(
      ip: ip,
      channels: [HttpChannel(host: ip, https: true, port: 53317, outbound: ChannelOutbound.reachable)],
    );
    final original = peerAt(_peer.ip!);
    final moved = peerAt('192.168.1.48');
    final namesake = original.copyWith(fingerprint: 'another');
    await tester.pumpWidget(workspaceFixture(TargetPlatform.android, [], peers: [original]));
    await tester.pumpAndSettle();
    final ref = tester.element(find.byType(TransferWorkspace)).ref;
    await tester.tap(find.text(original.alias));
    await tester.pumpAndSettle();
    await tester.tap(find.text(t.deviceDetailsPage.channels.title));
    await tester.pumpAndSettle();
    final copy = find.byTooltip(t.deviceDetailsPage.channels.copy);
    final star = find.byTooltip(t.deviceDetailsPage.favorite);
    expect(find.text('HTTPS · ${original.ip}:53317'), findsOneWidget);
    expect(star, findsOneWidget);
    ref.redux(nearbyDevicesProvider).dispatch(RegisterDeviceAction(moved));
    await tester.pumpAndSettle();
    expect(find.text('HTTPS · ${moved.ip}:53317'), findsOneWidget);
    expect(find.textContaining(original.ip!), findsNothing);
    expect(copy, findsOneWidget);
    ref.redux(nearbyDevicesProvider).dispatch(InvalidateNetworkDevices());
    ref.redux(nearbyDevicesProvider).dispatch(RegisterDeviceAction(namesake));
    await tester.pumpAndSettle();
    expect(find.textContaining(original.ip!), findsNothing);
    expect(find.textContaining(moved.ip!), findsNothing);
    expect(find.text(t.deviceDetailsPage.channels.works), findsNothing);
    expect(star, findsNothing);
    expect(copy, findsNothing);
    expect(find.text(t.general.offline), findsWidgets);
    ref.redux(nearbyDevicesProvider).dispatch(RegisterDeviceAction(moved));
    await tester.pumpAndSettle();
    expect(star, findsOneWidget);
    expect(find.text('HTTPS · ${moved.ip}:53317'), findsOneWidget);
  });

  testWidgets('device details retire a committed nickname editor after a covering request leaves', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(390, 844);
    addTearDown(tester.view.reset);
    final storage = MockPersistenceService();
    final gate = Completer<void>();
    when(storage.setDeviceNicknames(any)).thenAnswer((_) => gate.future);
    await tester.pumpWidget(workspaceFixture(TargetPlatform.android, [], preferences: storage));
    await tester.pumpAndSettle();
    await tester.tap(find.text(_peer.alias));
    await tester.pumpAndSettle();
    await tester.tap(find.text(t.deviceDetailsPage.nickname));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField), 'Library');
    await tester.tap(find.text(t.general.confirm));
    await tester.pump();
    final editor = ModalRoute.of(tester.element(find.byType(TextFormField)))!;
    expect(editor.isCurrent, isTrue);
    unawaited(
      showDialog<void>(
        useRootNavigator: false,
        context: tester.element(find.byType(TextFormField)),
        builder: (_) => const AlertDialog(title: Text('Incoming request')),
      ),
    );
    await tester.pump();
    expect(editor.isCurrent, isFalse);
    gate.complete();
    await tester.pumpAndSettle();
    expect(find.text('Incoming request'), findsOneWidget);
    expect(editor.isActive, isTrue);
    Navigator.of(tester.element(find.text('Incoming request'))).pop();
    await tester.pumpAndSettle();
    expect(editor.isActive, isFalse);
    expect(find.byType(BottomSheet), findsNothing);
    expect(find.text(t.deviceDetailsPage.nameWithNickname(nickname: 'Library', name: _peer.alias)), findsOneWidget);
    verify(storage.setDeviceNicknames({_peer.fingerprint: 'Library'})).called(1);
  });

  testWidgets('device details keep a failed name in a single editor and apply it only on successful retry', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(390, 844);
    addTearDown(tester.view.reset);
    final storage = MockPersistenceService();
    when(storage.setDeviceNicknames(any)).thenThrow(StateError('storage-internal'));
    await tester.pumpWidget(workspaceFixture(TargetPlatform.android, [], preferences: storage));
    await tester.pumpAndSettle();
    await tester.tap(find.text(_peer.alias));
    await tester.pumpAndSettle();
    await tester.tap(find.text(t.deviceDetailsPage.nickname));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField), 'Library');
    await tester.tap(find.text(t.general.confirm));
    await tester.pumpAndSettle();
    expect(find.text(t.failures.nickname), findsOneWidget);
    expect(find.text('Library'), findsOneWidget);
    expect(find.textContaining('storage-internal'), findsNothing);
    expect(find.byType(BottomSheet), findsOneWidget);
    expect(find.byType(AlertDialog), findsNothing);
    expect(find.text(t.general.confirm), findsNothing);
    when(storage.setDeviceNicknames(any)).thenAnswer((_) async {});
    await tester.tap(find.text(t.progressPage.retry));
    await tester.pumpAndSettle();
    expect(find.byType(BottomSheet), findsNothing);
    expect(find.text(t.deviceDetailsPage.nameWithNickname(nickname: 'Library', name: _peer.alias)), findsOneWidget);
    verifyNever(storage.setClipboardPeers(any));
    verifyNever(storage.setFavorites(any));
  });

  testWidgets('device details rename a peer locally without changing favorites or send targets', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(390, 844);
    addTearDown(tester.view.reset);
    final other = _peer.copyWith(ip: '192.168.1.4', fingerprint: 'other');
    await tester.pumpWidget(workspaceFixture(TargetPlatform.android, [], peers: [_peer, other]));
    await tester.pumpAndSettle();
    final ref = tester.element(find.byType(TransferWorkspace)).ref;
    Future<void> rename(String from, String to, {bool cancel = false}) async {
      await tester.tap(find.text(from).first);
      await tester.pumpAndSettle();
      expect(find.byType(DeviceDetailsPage), findsOneWidget);
      await tester.tap(find.text(t.deviceDetailsPage.nickname));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextFormField), to);
      await tester.pump();
      await tester.tap(find.text(cancel ? t.general.cancel : t.general.confirm));
      await tester.pumpAndSettle();
      final expected = cancel ? from : to.trim();
      expect(
        find.text(expected.isEmpty ? _peer.alias : t.deviceDetailsPage.nameWithNickname(nickname: expected, name: _peer.alias)),
        findsOneWidget,
      );
      await tester.tap(find.byType(BackButton));
      await tester.pumpAndSettle();
    }

    await rename(_peer.alias, '  Library  ');
    expect(find.text('Library'), findsOneWidget);
    expect(find.text(other.alias), findsOneWidget);
    expect(ref.read(favoritesProvider), isEmpty);
    expect(ref.read(deviceNicknamesProvider), {'peer': 'Library'});
    expect(ref.read(sendTabVmProvider).nearbyDevices.first.alias, _peer.alias);
    await rename('Library', 'Other', cancel: true);
    expect(find.text('Library'), findsOneWidget);
    await rename('Library', ' ');
    expect(find.text(_peer.alias), findsNWidgets(2));
    expect(ref.read(deviceNicknamesProvider), isEmpty);
  });

  testWidgets('device details leave the draft alone and only Send starts a transfer', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(390, 844);
    addTearDown(tester.view.reset);
    final sent = <Device>[];
    await tester.pumpWidget(workspaceFixture(TargetPlatform.android, [], liveSelection: true, onSend: (_, device) async => sent.add(device)));
    await tester.pumpAndSettle();
    final ref = tester.element(find.byType(TransferWorkspace)).ref;
    await tester.tap(find.text(_peer.alias));
    await tester.pumpAndSettle();
    expect(find.byType(DeviceDetailsPage), findsOneWidget);
    expect(find.byType(BottomSheet), findsNothing);
    expect(sent, isEmpty);
    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.tap(find.text(t.sendTab.mobile.chooseContent));
    await tester.pumpAndSettle();
    expect(find.byType(BottomSheet), findsOneWidget);
    expect(find.text(t.sendTab.sendTo(device: _peer.alias)), findsNothing);
    Future<void> addText(String message) async {
      await tester.tap(find.text(t.sendTab.picker.text).hitTestable().last);
      await tester.pumpAndSettle();
      expect(find.byType(BottomSheet), findsOneWidget);
      expect(find.byType(AlertDialog), findsNothing);
      await tester.enterText(find.byType(TextFormField), message);
      await tester.pump();
      await tester.tap(find.text(t.general.confirm));
      await tester.pumpAndSettle();
    }

    await addText('first note');
    await addText('second note');
    expect(ref.read(selectedSendingFilesProvider), hasLength(2));
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.textContaining(t.sendTab.mobile.selected(n: 2)), findsOneWidget);
    expect(find.textContaining('second note'), findsOneWidget);
    await tester.tap(find.text('first note'));
    await tester.pumpAndSettle();
    expect(ref.read(selectedSendingFilesProvider), hasLength(2));
    await tester.tap(find.byTooltip(t.sendTab.selection.remove).first);
    await tester.pumpAndSettle();
    expect(ref.read(selectedSendingFilesProvider), hasLength(1));
    await tester.tap(find.text(_peer.alias));
    await tester.pumpAndSettle();
    expect(sent, isEmpty);
    await tester.tap(find.text(t.sendTab.sendTo(device: _peer.alias)));
    await tester.pumpAndSettle();
    expect(sent, [_peer]);
    await tester.tap(find.text(t.sendTab.mobile.clear));
    await tester.pumpAndSettle();
    expect(find.text(t.sendTab.nearbyDevices), findsOneWidget);
    expect(ref.read(selectedSendingFilesProvider), isEmpty);
  });

  testWidgets('phone drafts offer a recipient sheet without committing a canceled choice', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(360, 720);
    addTearDown(tester.view.reset);
    final sent = <Device>[];
    await tester.pumpWidget(workspaceFixture(defaultTargetPlatform, [], liveSelection: true, onSend: (_, device) async => sent.add(device)));
    await tester.pumpAndSettle();
    final ref = tester.element(find.byType(TransferWorkspace)).ref;
    ref.redux(selectedSendingFilesProvider).dispatch(AddMessageAction(message: 'phone draft'));
    await tester.pumpAndSettle();
    final choose = find.widgetWithText(FilledButton, t.sendTab.chooseDevice);
    final sheet = find.byType(BottomSheet);
    for (final cancel in [true, false]) {
      await tester.tap(choose);
      await tester.pumpAndSettle();
      expect(sheet, findsOneWidget);
      await tester.tap(find.descendant(of: sheet, matching: find.text(_peer.alias)));
      await tester.pumpAndSettle();
      expect(sent, isEmpty);
      if (cancel) {
        await tester.binding.handlePopRoute();
        await tester.pumpAndSettle();
        expect(choose.hitTestable(), findsOneWidget);
        expect(find.text('phone draft'), findsOneWidget);
      } else {
        await tester.tap(
          find.descendant(
            of: sheet,
            matching: find.text(t.sendTab.sendTo(device: _peer.alias)),
          ),
        );
        await tester.pumpAndSettle();
      }
    }
    expect(sent, [_peer]);
    expect(sheet, findsNothing);
  }, variant: phones);

  testWidgets('mobile remembered recipient follows live authenticated discovery and respects explicit deselection', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(390, 844);
    addTearDown(tester.view.reset);
    final peers = StateProvider<List<Device>>((_) => []);
    final sent = <Device>[];
    await tester.pumpWidget(
      workspaceFixture(
        TargetPlatform.android,
        [],
        liveSelection: true,
        changingPeers: peers,
        rememberedRecipients: ['peer'],
        onSend: (_, device) async => sent.add(device),
      ),
    );
    await tester.pumpAndSettle();
    final ref = tester.element(find.byType(TransferWorkspace)).ref;
    // The two-pane tablet shows the device list before the user selects content.
    tester.view.physicalSize = const Size(1138, 640);
    ref.notifier(peers).setState((_) => [_peer]);
    await tester.pumpAndSettle();
    final check = find.descendant(of: find.byKey(const ValueKey('devices-surface')), matching: find.byType(Checkbox));
    expect(tester.widget<Checkbox>(check).value, isTrue);
    expect(sent, isEmpty);
    ref.notifier(peers).setState((_) => []);
    await tester.pumpAndSettle();
    tester.view.physicalSize = const Size(390, 844);
    ref.redux(selectedSendingFilesProvider).dispatch(AddMessageAction(message: 'memory fixture'));
    await tester.pumpAndSettle();
    expect(find.widgetWithText(FilledButton, t.sendTab.chooseDevice), findsOneWidget);
    ref.notifier(peers).setState((_) => [_peer.copyWith(https: false)]);
    await tester.pumpAndSettle();
    expect(find.widgetWithText(FilledButton, t.sendTab.chooseDevice), findsOneWidget);
    final livePeer = _peer.copyWith(ip: '192.168.1.10');
    ref.notifier(peers).setState((_) => [livePeer]);
    await tester.pumpAndSettle();
    final send = find.widgetWithText(FilledButton, t.sendTab.sendTo(device: livePeer.alias));
    expect(send, findsOneWidget);
    expect(sent, isEmpty);
    await tester.tap(find.text(livePeer.alias));
    await tester.pumpAndSettle();
    ref.notifier(peers).setState((_) => [livePeer.copyWith(ip: '192.168.1.11')]);
    await tester.pumpAndSettle();
    expect(find.widgetWithText(FilledButton, t.sendTab.chooseDevice), findsOneWidget);
    expect(sent, isEmpty);
    await tester.tap(find.text(livePeer.alias));
    await tester.pumpAndSettle();
    // A manual choice still follows the authenticated device across a network change.
    final moved = livePeer.copyWith(ip: '192.168.2.20', alias: 'Studio');
    ref.notifier(peers).setState((_) => [moved]);
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, t.sendTab.sendTo(device: moved.alias)));
    await tester.pumpAndSettle();
    expect(sent.single, same(moved));
  });

  testWidgets('mobile external share uses the same remembered device without sending automatically', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(390, 844);
    addTearDown(tester.view.reset);
    final sender = _PhoneSender();
    final peers = StateProvider<List<Device>>((_) => [_peer]);
    await tester.pumpWidget(workspaceFixture(TargetPlatform.android, [], sender: sender, changingPeers: peers, rememberedRecipients: ['peer']));
    await tester.pumpAndSettle();
    final ref = tester.element(find.byType(TransferWorkspace)).ref;
    await ref.global.dispatchAsync(HandleAndroidShareAction(AndroidShare.fromMap({'text': 'share fixture', 'files': [], 'skipped': 0})));
    await tester.pumpAndSettle();
    expect(find.byType(BottomSheet), findsOneWidget);
    expect(find.widgetWithText(FilledButton, t.sendTab.sendTo(device: _peer.alias)), findsOneWidget);
    expect(sender.batches, isEmpty);
    await tester.tap(find.text(_peer.alias));
    await tester.pumpAndSettle();
    expect(find.widgetWithText(FilledButton, t.sendTab.title), findsOneWidget);
    expect(sender.batches, isEmpty);
    await tester.tap(find.text(_peer.alias));
    await tester.pumpAndSettle();
    ref.notifier(peers).setState((_) => [_peer.copyWith(https: false)]);
    await tester.pumpAndSettle();
    final choose = find.widgetWithText(FilledButton, t.sendTab.title);
    expect(tester.widget<FilledButton>(choose).onPressed, isNull);
    expect(sender.batches, isEmpty);
  });

  testWidgets('mobile Back clears only the active draft and Undo restores the message and recipient', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(390, 844);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(workspaceFixture(defaultTargetPlatform, [], liveSelection: true));
    final ref = tester.element(find.byType(TransferWorkspace)).ref;
    ref.redux(selectedSendingFilesProvider).dispatch(AddMessageAction(message: 'unsent message'));
    await tester.pumpAndSettle();
    await tester.tap(find.text(_peer.alias));
    await tester.pumpAndSettle();
    expect(await tester.binding.handlePopRoute(), isTrue);
    await tester.pumpAndSettle();
    expect(ref.read(selectedSendingFilesProvider), isEmpty);
    expect(find.text(t.sendTab.mobile.chooseContent), findsOneWidget);
    await tester.tap(find.text(t.sendTab.mobile.undo));
    await tester.pumpAndSettle();
    expect(find.textContaining('unsent message'), findsOneWidget);
    expect(find.text(t.sendTab.sendTo(device: _peer.alias)), findsOneWidget);
    tester.view.physicalSize = const Size(844, 390);
    await tester.pumpAndSettle();
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    final undoBar = find.descendant(of: find.byType(SnackBar), matching: find.byType(Material)).first;
    expect(tester.getSize(undoBar).width, 480);
    expect(tester.getCenter(undoBar).dx, 422);
    tester.view.physicalSize = const Size(390, 844);
    await tester.pumpAndSettle();
    expect(tester.getSize(undoBar).width, 358);
    expect(tester.getCenter(undoBar).dx, 195);
    expect(tester.takeException(), isNull);
    ref.redux(selectedSendingFilesProvider).dispatch(AddMessageAction(message: 'new draft'));
    await tester.pumpAndSettle();
    await tester.tap(find.text(t.sendTab.mobile.undo));
    await tester.pumpAndSettle();
    expect(find.textContaining('new draft'), findsOneWidget);
    expect(find.textContaining('unsent message'), findsNothing);
  }, variant: phones);

  testWidgets('share failure feedback floats clear of the edges through rotation and tablet resizing', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(390, 844);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(workspaceFixture(defaultTargetPlatform, []));
    await tester.pumpAndSettle();
    tester.element(find.byType(TransferWorkspace)).showSnackBar(t.sendTab.shareFailed);
    final surface = find.descendant(of: find.byType(SnackBar), matching: find.byType(Material)).first;
    for (final size in [const Size(390, 844), const Size(844, 390), const Size(768, 1024), const Size(1200, 800)]) {
      tester.view.physicalSize = size;
      await tester.pumpAndSettle();
      final material = tester.widget<Material>(surface);
      expect(material.elevation, 0);
      expect(material.shape, const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(16))));
      final bounds = tester.getRect(surface);
      expect(bounds.center.dx, closeTo(size.width / 2, .5));
      expect(bounds.width, size.width < 512 ? size.width - 32 : 480);
      expect(bounds.bottom, lessThanOrEqualTo(size.height - 16));
      expect(find.text(t.sendTab.shareFailed), findsOneWidget);
    }
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();
    expect(find.byType(SnackBar), findsNothing);
  }, variant: phones);

  testWidgets('the device picker keeps its recipient until the last dismissal frame', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(390, 844);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(workspaceFixture(defaultTargetPlatform, [], liveSelection: true));
    await tester.pumpAndSettle();
    final sheet = find.byType(BottomSheet);
    final heading = find.descendant(
      of: sheet,
      matching: find.text(t.sendTab.sendTo(device: _peer.alias)),
    );
    final ref = tester.element(find.byType(TransferWorkspace)).ref;
    ref.redux(selectedSendingFilesProvider).dispatch(AddMessageAction(message: 'draft'));
    await tester.pumpAndSettle();
    await tester.tap(find.text(_peer.alias));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip(t.general.add));
    await tester.pumpAndSettle();
    expect(heading, findsOneWidget);
    await tester.tapAt(const Offset(12, 12));
    await tester.pump();
    for (var frame = 0; frame < 30 && sheet.evaluate().isNotEmpty; frame++) {
      expect(heading, findsOneWidget, reason: 'dismissal frame $frame');
      await tester.pump(const Duration(milliseconds: 16));
    }
    expect(sheet, findsNothing);
    await tester.tap(find.text(t.sendTab.mobile.clear));
    await tester.pumpAndSettle();
    await tester.tap(find.text(t.sendTab.mobile.chooseContent));
    await tester.pumpAndSettle();
    expect(heading, findsNothing);
    expect(find.descendant(of: sheet, matching: find.text(t.sendTab.mobile.chooseContent)), findsOneWidget);
  }, variant: phones);

  testWidgets('editing a message preserves the recipient and never changes a replacement draft', (tester) async {
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final desktop = defaultTargetPlatform == TargetPlatform.windows;
    tester.view.physicalSize = desktop ? const Size(1000, 680) : const Size(360, 720);
    await tester.pumpWidget(workspaceFixture(defaultTargetPlatform, [], liveSelection: true));
    await tester.pumpAndSettle();
    final ref = tester.element(find.byType(TransferWorkspace)).ref;
    final selection = ref.redux(selectedSendingFilesProvider);
    selection.dispatch(AddMessageAction(message: 'original'));
    await tester.pumpAndSettle();
    await tester.tap(find.text(_peer.alias));
    await tester.pumpAndSettle();
    for (final replace in [false, true]) {
      await tester.tap(find.byTooltip(t.general.edit));
      await tester.pumpAndSettle();
      expect(find.byType(desktop ? Dialog : BottomSheet), findsOneWidget);
      final edit = replace ? 'stale edit' : 'edited';
      await tester.enterText(find.byType(TextFormField), edit);
      if (!desktop) tester.view.physicalSize = replace ? const Size(360, 720) : const Size(1100, 744);
      if (replace) selection.dispatch(AddMessageAction(message: 'new draft', replace: true));
      await tester.pumpAndSettle();
      expect(find.text(edit), findsOneWidget);
      await tester.tap(find.text(t.general.confirm));
      await tester.pumpAndSettle();
      expect(find.text(replace ? 'new draft' : 'edited'), findsOneWidget);
      expect(find.text(t.sendTab.sendTo(device: _peer.alias)).hitTestable(), findsOneWidget);
      expect(ref.read(selectedSendingFilesProvider), hasLength(1));
    }
  }, variant: const TargetPlatformVariant({TargetPlatform.windows, TargetPlatform.android, TargetPlatform.iOS}));

  testWidgets('content sheet confirmation expires on a recipient transition or a replacement draft', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(390, 780);
    addTearDown(tester.view.reset);
    final sent = <Device>[];
    await tester.pumpWidget(workspaceFixture(defaultTargetPlatform, [], liveSelection: true, onSend: (_, device) async => sent.add(device)));
    await tester.pumpAndSettle();
    final ref = tester.element(find.byType(TransferWorkspace)).ref;
    final selection = ref.redux(selectedSendingFilesProvider);
    selection.dispatch(AddMessageAction(message: 'selected'));
    await tester.pumpAndSettle();
    await tester.tap(find.text(_peer.alias));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip(t.general.add));
    await tester.pumpAndSettle();
    final sheet = find.byType(BottomSheet);
    final submit = find.descendant(of: sheet, matching: find.widgetWithText(FilledButton, t.sendTab.title));
    final held = await tester.startGesture(tester.getCenter(submit));
    final recipient = find.descendant(
      of: sheet,
      matching: find.text(t.sendTab.sendTo(device: _peer.alias)),
    );
    await tester.tap(recipient);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 50));
    expect(submit.hitTestable(), findsNothing);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(submit.hitTestable(), findsOneWidget);
    await held.up();
    await tester.pumpAndSettle();
    expect(sheet, findsOneWidget);
    expect(sent, isEmpty);
    await tester.tap(submit);
    await tester.pump();
    expect(sheet, findsOneWidget);
    selection.dispatch(AddMessageAction(message: 'replacement', replace: true));
    await tester.pumpAndSettle();
    expect(sheet, findsNothing);
    expect(sent, isEmpty);
    expect(find.text('replacement'), findsOneWidget);
    await tester.tap(find.byTooltip(t.general.add));
    await tester.pumpAndSettle();
    await tester.tap(submit);
    await tester.pumpAndSettle();
    expect(sent, [_peer]);
  }, variant: phones);

  testWidgets('content, text and recipients share one sheet and Back returns to the draft', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(360, 720);
    addTearDown(tester.view.reset);
    final second = _peer.copyWith(fingerprint: 'second', alias: 'Second', ip: '192.168.1.3');
    await tester.pumpWidget(workspaceFixture(defaultTargetPlatform, [], liveSelection: true, peers: [_peer, second]));
    await tester.pumpAndSettle();
    final ref = tester.element(find.byType(TransferWorkspace)).ref;
    ref.redux(selectedSendingFilesProvider).dispatch(AddMessageAction(message: 'initial'));
    await tester.pumpAndSettle();
    await tester.tap(find.text(_peer.alias));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip(t.general.add));
    await tester.pumpAndSettle();
    final sheet = find.byType(BottomSheet);
    final route = ModalRoute.of(tester.element(sheet));
    final selected = find.descendant(
      of: sheet,
      matching: find.text(t.sendTab.sendTo(device: _peer.alias)),
    );
    final heading = find.ancestor(of: selected, matching: find.bySubtype<TextButton>());
    final arrow = find.descendant(of: heading, matching: find.byType(DisclosureArrow));
    expect(tester.widget<DisclosureArrow>(arrow).expanded, isFalse);
    final initialHeading = tester.element(selected);
    final start = tester.getCenter(selected);
    final submit = find.descendant(of: sheet, matching: find.widgetWithText(FilledButton, t.sendTab.title));
    // Back before the first rendered frame must not leave input blocked.
    await tester.tap(arrow);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(submit.hitTestable(), findsOneWidget);
    await tester.tap(arrow);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 80));
    final during = tester.getCenter(selected);
    expect(tester.element(selected), same(initialHeading));
    expect(submit.hitTestable(), findsNothing);
    await tester.pumpAndSettle();
    expect(tester.widget<DisclosureArrow>(arrow).expanded, isTrue);
    expect(during.dy, inExclusiveRange(start.dy, tester.getCenter(selected).dy));
    expect(during.dx, closeTo(start.dx, .5));
    expect(sheet, findsOneWidget);
    expect(find.descendant(of: sheet, matching: find.text(_peer.alias)), findsOneWidget);
    await tester.tap(find.descendant(of: sheet, matching: find.text(second.alias)));
    await tester.pumpAndSettle();
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(selected.hitTestable(), findsOneWidget);
    expect(tester.element(selected), same(initialHeading));
    expect(tester.getCenter(selected), start);
    await tester.tap(find.text(t.sendTab.picker.text).hitTestable());
    await tester.pumpAndSettle();
    tester.view.viewInsets = const FakeViewPadding(bottom: 268);
    await tester.enterText(find.byType(TextFormField), 'cancel this edit');
    await tester.pumpAndSettle();
    expect(ModalRoute.of(tester.element(find.byType(TextFormField))), same(route));
    expect(tester.getBottomLeft(find.text(t.general.confirm)).dy, lessThanOrEqualTo(452));
    await tester.tap(find.text(t.general.cancel));
    tester.view.resetViewInsets();
    await tester.pumpAndSettle();
    expect(selected.hitTestable(), findsOneWidget);
    expect(ref.read(selectedSendingFilesProvider), hasLength(1));
    addTearDown(tester.platformDispatcher.clearAccessibilityFeaturesTestValue);
    tester.platformDispatcher.accessibilityFeaturesTestValue = const FakeAccessibilityFeatures(reduceMotion: true);
    await tester.pumpAndSettle();
    await tester.tap(selected);
    await tester.pump();
    expect(find.descendant(of: sheet, matching: find.byType(AnimatedCrossFade)), findsNothing);
    await tester.tap(find.descendant(of: sheet, matching: find.text(second.alias)));
    await tester.pumpAndSettle();
    await tester.tap(find.descendant(of: sheet, matching: find.text(t.general.done)));
    await tester.pumpAndSettle();
    final multiple = find.text(t.sendTab.mobile.several(n: 2));
    expect(find.descendant(of: sheet, matching: multiple).hitTestable(), findsOneWidget);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(sheet, findsNothing);
    expect(multiple.hitTestable(), findsOneWidget);
    expect(find.text('initial'), findsOneWidget);
  }, variant: phones);

  testWidgets('external share keeps the same sheet through IP entry, link preview and Back', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(390, 844);
    addTearDown(tester.view.reset);
    final sender = _PhoneSender();
    await tester.pumpWidget(workspaceFixture(TargetPlatform.android, [], liveSelection: true, sender: sender));
    await tester.pumpAndSettle();
    final ref = tester.element(find.byType(TransferWorkspace)).ref;
    await ref.global.dispatchAsync(HandleAndroidShareAction(AndroidShare.fromMap({'text': 'share text', 'files': [], 'skipped': 0})));
    await tester.pumpAndSettle();
    final sheet = find.byType(BottomSheet);
    final route = ModalRoute.of(tester.element(sheet));
    await tester.tap(find.text(_peer.alias));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip(t.sendTab.mobile.newDevice));
    await tester.pumpAndSettle();
    await tester.tap(find.text(t.sendTab.connectByIp));
    await tester.pumpAndSettle();
    expect(sheet, findsOneWidget);
    expect(find.byType(AlertDialog), findsNothing);
    expect(ModalRoute.of(tester.element(find.byType(AddressInputDialog))), same(route));
    for (var i = 0; i < 2; i++) {
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
    }
    await tester.tap(find.byTooltip(t.sendTab.sendModes.link));
    await tester.pumpAndSettle();
    expect(sheet, findsOneWidget);
    expect(find.byType(WebSharePage), findsOneWidget);
    expect(ref.read(serverProvider)?.web, isNotNull);
    await tester.tap(find.byTooltip(t.dialogs.qr.title).first);
    await tester.pumpAndSettle();
    expect(find.byType(AlertDialog), findsNothing);
    expect(find.text(t.dialogs.qr.title), findsOneWidget);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(ref.read(serverProvider)?.web, isNotNull);
    expect(find.byType(WebSharePage), findsOneWidget);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(ref.read(serverProvider)?.web, isNull);
    expect(find.text('share text'), findsOneWidget);
    expect((ref.notifier(serverProvider) as _Server).restores, 1);
    expect(find.text(t.sendTab.sendTo(device: _peer.alias)).hitTestable(), findsOneWidget);
    expect(sender.batches, isEmpty);
  });

  for (final preparing in [false, true]) {
    testWidgets('replacing an external share retires its download link, preparing=$preparing', (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(390, 844);
      addTearDown(tester.view.reset);
      await tester.pumpWidget(workspaceFixture(TargetPlatform.android, [], liveSelection: true));
      await tester.pumpAndSettle();
      final ref = tester.element(find.byType(TransferWorkspace)).ref;
      final server = ref.notifier(serverProvider) as _Server;
      if (preparing) server.prepareTime = const Duration(seconds: 2);
      Future<void> share(String text) async {
        await ref.global.dispatchAsync(HandleAndroidShareAction(AndroidShare.fromMap({'text': text, 'files': [], 'skipped': 0})));
        await tester.pumpAndSettle();
      }

      await share('old file');
      await tester.tap(find.byTooltip(t.sendTab.sendModes.link));
      await tester.pump();
      if (!preparing) {
        await tester.pumpAndSettle();
        expect(ref.read(serverProvider)?.web, isNotNull);
        await tester.tap(find.byTooltip(t.dialogs.qr.title).first);
        await tester.pumpAndSettle();
        expect(find.text(t.dialogs.qr.title), findsOneWidget);
      }
      await share('new file');
      await tester.pump(const Duration(seconds: 3));
      await tester.pumpAndSettle();
      expect(find.byType(BottomSheet), findsOneWidget);
      expect(find.text('new file'), findsOneWidget);
      expect(server.restores, 1);
      expect(ref.read(serverProvider)?.web, isNull);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('dismissing an Android share never reveals the draft while returning to the source', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(390, 844);
    addTearDown(tester.view.reset);
    const channel = MethodChannel('org.localsend.localsend_app/localsend');
    final hidden = Completer<void>();
    final calls = <String>[];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(channel, (call) async {
      calls.add(call.method);
      await hidden.future;
      return null;
    });
    await tester.pumpWidget(workspaceFixture(TargetPlatform.android, [], liveSelection: true));
    await tester.pumpAndSettle();
    final ref = tester.element(find.byType(TransferWorkspace)).ref;
    ref.redux(selectedSendingFilesProvider).dispatch(AddMessageAction(message: 'private draft'));
    await ref.global.dispatchAsync(HandleAndroidShareAction(AndroidShare.fromMap({'text': 'photo', 'files': [], 'skipped': 0})));
    await tester.pumpAndSettle();
    await tester.binding.handlePopRoute();
    await tester.pump();
    for (var frame = 0; frame < 30; frame++) {
      expect(find.byType(TransferAppBar), findsNothing, reason: 'dismissal frame $frame');
      expect(find.text('private draft'), findsNothing);
      if (find.byType(BottomSheet).evaluate().isNotEmpty) expect(calls, isEmpty);
      await tester.pump(const Duration(milliseconds: 16));
    }
    expect(find.byType(BottomSheet), findsNothing);
    expect(calls, ['returnFromShare']);
    hidden.complete();
    await tester.pumpAndSettle();
    expect(find.text('private draft'), findsOneWidget);
    expect(ref.read(homePageControllerProvider).sharedFiles, isNull);
  });

  testWidgets('a late Android window callback cannot close a new share with motion disabled', (tester) async {
    const channel = MethodChannel('org.localsend.localsend_app/localsend');
    final returning = Completer<void>();
    var returns = 0;
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(channel, (call) async {
      if (returns++ == 0) await returning.future;
      return null;
    });
    await tester.pumpWidget(workspaceFixture(TargetPlatform.android, [], animations: false));
    await tester.pumpAndSettle();
    final ref = tester.element(find.byType(TransferWorkspace)).ref;
    Future<void> share(String text) async {
      await ref.global.dispatchAsync(HandleAndroidShareAction(AndroidShare.fromMap({'text': text, 'files': [], 'skipped': 0})));
      await tester.pumpAndSettle();
    }

    await share('first');
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(returns, 1);
    await share('replacement');
    returning.complete();
    await tester.pumpAndSettle();
    expect(find.text('replacement'), findsOneWidget);
    expect(find.byType(TransferAppBar), findsNothing);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(returns, 2);
    expect(ref.read(homePageControllerProvider).sharedFiles, isNull);
  });

  testWidgets('an unreadable replacement share retires the previous sheet and preserves the local draft', (tester) async {
    final platform = defaultTargetPlatform;
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(390, 844);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(workspaceFixture(platform, [], liveSelection: true));
    await tester.pumpAndSettle();
    final ref = tester.element(find.byType(TransferWorkspace)).ref;
    ref.redux(selectedSendingFilesProvider).dispatch(AddMessageAction(message: 'local note'));
    final local = ref.read(selectedSendingFilesProvider);
    Future<void> receive(String? text) async {
      if (platform == TargetPlatform.android) {
        await handleAndroidShareEvent(ref, AndroidShareSignal.reading);
        await tester.pump();
        await handleAndroidShareEvent(ref, AndroidShare.fromMap({'text': text, 'files': [], 'skipped': text == null ? 1 : 0}));
      } else {
        await ref.global.dispatchAsync(HandleIosShareAction(IosSharePayload(content: text, attachmentPaths: const [])));
      }
      await tester.pumpAndSettle();
    }

    await receive('previous share');
    expect(find.text('previous share'), findsOneWidget);
    await receive(null);
    expect(ref.read(homePageControllerProvider).sharedFiles, isNull);
    expect(find.byType(BottomSheet), findsNothing);
    expect(find.text('previous share'), findsNothing);
    expect(ref.read(selectedSendingFilesProvider), same(local));
    expect(find.text('local note'), findsOneWidget);
    await receive('next share');
    expect(find.byType(BottomSheet), findsOneWidget);
    expect(find.text('next share'), findsOneWidget);
    expect(tester.takeException(), isNull);
  }, variant: phones);

  testWidgets('a partial system share shows the skipped attachment warning above the sheet actions', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(390, 844);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(workspaceFixture(TargetPlatform.android, [], liveSelection: true));
    await tester.pumpAndSettle();
    final context = tester.element(find.byType(TransferWorkspace));
    final skipped = await handleAndroidShareEvent(context.ref, AndroidShare.fromMap({'text': 'ready item', 'files': [], 'skipped': 1}));
    expect(skipped, 0, reason: 'the sheet owns this warning');
    await tester.pumpAndSettle();
    expect(find.text('ready item'), findsOneWidget);
    final warning = find.text(t.sendTab.shareFailed);
    expect(warning, findsOneWidget);
    expect(warning.hitTestable(), findsOneWidget);
    expect(find.descendant(of: find.byType(BottomSheet), matching: warning), findsOneWidget);
    tester.view.physicalSize = const Size(740, 360);
    await tester.pumpAndSettle();
    expect(warning.hitTestable(), findsOneWidget);
    await handleAndroidShareEvent(context.ref, AndroidShare.fromMap({'text': 'next item', 'files': [], 'skipped': 0}));
    await tester.pumpAndSettle();
    expect(warning, findsNothing);
    expect(find.text('next item'), findsOneWidget);
  });

  testWidgets('a new share replaces only the external batch and Back keeps the in-app draft', (tester) async {
    final platform = defaultTargetPlatform;
    const channel = MethodChannel('org.localsend.localsend_app/localsend');
    final calls = <String>[];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(channel, (call) async {
      calls.add(call.method);
      return null;
    });
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(390, 844);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(workspaceFixture(platform, [], liveSelection: true));
    await tester.pumpAndSettle();
    final ref = tester.element(find.byType(TransferWorkspace)).ref;
    ref.redux(selectedSendingFilesProvider).dispatch(AddMessageAction(message: 'private draft'));
    for (final text in ['one', 'two']) {
      if (platform == TargetPlatform.iOS) {
        await ref.global.dispatchAsync(HandleIosShareAction(IosSharePayload(content: text, attachmentPaths: const [])));
      } else {
        await ref.global.dispatchAsync(HandleAndroidShareAction(AndroidShare.fromMap({'text': text, 'files': [], 'skipped': 0})));
      }
      await tester.pumpAndSettle();
      expect(find.byType(BottomSheet), findsOneWidget);
      expect(find.text(text), findsOneWidget);
      expect(find.text('private draft'), findsNothing);
      expect(ref.read(selectedSendingFilesProvider), hasLength(1));
    }
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(calls, [if (platform == TargetPlatform.android) 'returnFromShare']);
    expect(ref.read(homePageControllerProvider).sharedFiles, isNull);
    expect(find.byType(BottomSheet), findsNothing);
    expect(String.fromCharCodes(ref.read(selectedSendingFilesProvider).single.bytes!), 'private draft');
  }, variant: phones);

  testWidgets('empty device actions align with the title and hints stay centered', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(390, 844);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(workspaceFixture(TargetPlatform.android, [], peers: []));
    await tester.pumpAndSettle();
    final heading = tester.getCenter(find.text(t.sendTab.nearbyDevices));
    final add = tester.getCenter(find.byTooltip(t.sendTab.mobile.newDevice));
    expect(add.dy, closeTo(heading.dy, 1));
    expect(add.dx, greaterThan(heading.dx));
    for (final label in [t.sendTab.noDevices, t.sendTab.discoveryHint]) {
      expect(tester.widget<Text>(find.text(label)).textAlign, TextAlign.center);
      expect(tester.getCenter(find.text(label)).dx, closeTo(195, 1));
    }
  });

  testWidgets('a canceled document pick leaves the sheet and selection intact, then a directory keeps paths', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(390, 844);
    addTearDown(tester.view.reset);
    const channel = MethodChannel('org.localsend.localsend_app/localsend');
    const tree = 'content://com.android.providers.downloads.documents/tree/msd%3A905';
    var picks = 0;
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(channel, (call) async {
      if (call.method == 'pickFiles') {
        if (++picks == 2) throw PlatformException(code: 'CANCELED');
        return [_document['uri']];
      }
      expect(call.method, 'pickDirectory');
      return tree;
    });
    const reader = MethodChannel('org.localsend.localsend_app/localsend/documents');
    var directories = 0;
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(reader, (call) async {
      if (call.method == 'readFiles') {
        return [
          {..._document, 'name': 'notes.txt'},
        ];
      }
      expect(call.method, 'readDirectory');
      expect(call.arguments, tree);
      if (++directories == 2) return [];
      return [
        {..._document, 'name': 'Project/Part A/test.pdf', 'uri': '$tree/document/msf%3A908'},
      ];
    });
    await tester.pumpWidget(workspaceFixture(TargetPlatform.android, [], liveSelection: true));
    await tester.pumpAndSettle();
    final ref = tester.element(find.byType(TransferWorkspace)).ref;
    await tester.tap(find.text(t.sendTab.mobile.chooseContent));
    await tester.pumpAndSettle();
    for (final label in [t.sendTab.mobile.browse, t.sendTab.mobile.browse, t.sendTab.mobile.folder]) {
      await tester.tap(find.text(label));
      await tester.pumpAndSettle();
      expect(find.byType(BottomSheet), findsOneWidget);
    }
    expect(picks, 2);
    await tester.tap(find.text(t.sendTab.mobile.folder));
    await tester.pumpAndSettle();
    expect(find.text(t.sendTab.mobile.emptyFolder), findsOneWidget);
    await tester.tap(find.text(t.general.close));
    await tester.pumpAndSettle();
    expect(find.byType(BottomSheet), findsOneWidget);
    final files = ref.read(selectedSendingFilesProvider);
    expect(files.map((file) => file.name), ['notes.txt', 'Project/Part A/test.pdf']);
    expect(files.last.path, '$tree/document/msf%3A908');
    await tester.tap(find.text(t.general.done));
    await tester.pumpAndSettle();
    expect(find.text('test'), findsOneWidget);
    expect(find.text('.pdf'), findsOneWidget);
    expect(find.byWidgetPredicate((widget) => widget is Tooltip && widget.message == 'Project/Part A/test.pdf'), findsOneWidget);
    final details = tester.widget<Text>(find.textContaining(' · Project/Part A'));
    expect(details.maxLines, 1);
    expect(ref.read(selectedSendingFilesProvider).last.name, 'Project/Part A/test.pdf');
  });

  testWidgets('short phone windows pair content with recipients and preserve the draft on rotation', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(568, 320);
    tester.view.padding = const FakeViewPadding(top: 24, bottom: 20);
    addTearDown(tester.view.reset);
    final sent = <Device>[];
    await tester.pumpWidget(workspaceFixture(defaultTargetPlatform, [], liveSelection: true, onSend: (_, device) async => sent.add(device)));
    await tester.pumpAndSettle();
    final peer = find.text(_peer.alias);
    final choose = find.text(t.sendTab.mobile.chooseContent);
    expect(find.byType(nav.NavigationRail), findsNothing);
    expect(peer.hitTestable(), findsOneWidget);
    expect(tester.getCenter(choose).dx, lessThan(tester.getCenter(peer).dx));
    await tester.tap(choose);
    await tester.pumpAndSettle();
    final folder = find.text(t.sendTab.mobile.folder);
    final camera = find.text(t.sendTab.picker.camera);
    expect(find.text(t.sendTab.mobile.browse).hitTestable(), findsOneWidget);
    expect(camera.hitTestable(), findsOneWidget);
    expect(tester.getCenter(folder).dx, lessThan(tester.getCenter(camera).dx));
    await tester.ensureVisible(folder);
    await tester.pumpAndSettle();
    expect(folder.hitTestable(), findsOneWidget);
    final sheet = find.byType(BottomSheet);
    final gap = tester.getTopLeft(sheet).dy - tester.view.padding.top;
    expect(gap, greaterThanOrEqualTo(28));
    await tester.tapAt(Offset(284, tester.view.padding.top + gap / 2));
    await tester.pumpAndSettle();
    expect(sheet, findsNothing);
    final ref = tester.element(find.byType(TransferWorkspace)).ref;
    for (int i = 0; i < 20; i++) {
      ref.redux(selectedSendingFilesProvider).dispatch(AddMessageAction(message: 'Note $i'));
    }
    await tester.pumpAndSettle();
    final strip = find.byKey(const ValueKey('recipient-strip'));
    final target = tester.getTopLeft(strip);
    expect(find.text('Note 0').hitTestable(), findsOneWidget);
    expect(tester.getCenter(find.text('Note 0')).dx, lessThan(target.dx));
    await tester.tap(peer);
    await tester.pumpAndSettle();
    final send = find.text(t.sendTab.sendTo(device: _peer.alias));
    final button = tester.getCenter(send);
    await tester.drag(find.text('Note 0'), const Offset(0, -1800));
    await tester.pumpAndSettle();
    expect(find.text('Note 19').hitTestable(), findsOneWidget);
    expect(tester.getTopLeft(strip), target);
    expect(tester.getCenter(send), button);
    tester.view.physicalSize = const Size(360, 780);
    await tester.pumpAndSettle();
    expect(tester.getCenter(strip).dx, closeTo(180, .5));
    expect(send.hitTestable(), findsOneWidget);
    tester.view.physicalSize = const Size(844, 390);
    tester.view.padding = const FakeViewPadding(left: 47, right: 47, bottom: 21);
    await tester.pumpAndSettle();
    expect(tester.getTopLeft(strip).dx, greaterThan(422));
    expect(tester.getTopRight(strip).dx, lessThanOrEqualTo(844 - 47));
    expect(tester.getBottomLeft(send).dy, lessThan(390 - 21));
    expect(ref.read(selectedSendingFilesProvider), hasLength(20));
    await tester.tap(send);
    await tester.pumpAndSettle();
    expect(sent, [_peer]);
  }, variant: phones);

  testWidgets('a short phone shows the file and its active progress together', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(568, 320);
    tester.view.padding = const FakeViewPadding(top: 24, bottom: 20);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(workspaceFixture(TargetPlatform.android, []));
    await tester.pumpAndSettle();
    final ref = tester.element(find.byType(TransferWorkspace)).ref;
    final server = ref.notifier(serverProvider) as _Server;
    server.show(_incomingFile(SessionStatus.sending));
    final progress = ref.notifier(fileTransferProvider);
    progress.setStatus(sessionId: 'receive', fileId: _sampleFile.id, status: FileStatus.sending);
    progress.setProgress(sessionId: 'receive', fileId: _sampleFile.id, progress: .45);
    await tester.pumpAndSettle();
    expect(find.byType(TransferSummary), findsOneWidget);
    final file = find.byType(TransferFileName);
    final cancel = find.text(t.general.cancel);
    expect(file.hitTestable(), findsOneWidget);
    expect(cancel.hitTestable(), findsOneWidget);
    expect(tester.getTopRight(file).dx, lessThan(tester.getTopLeft(cancel).dx));
    expect(tester.getBottomLeft(find.byType(LinearProgressIndicator)).dy, lessThan(300));
    server.show(_incomingFile(SessionStatus.finished));
    await tester.pumpAndSettle();
    await tester.tap(find.text(t.general.done));
    await tester.pumpAndSettle();
    expect(find.byType(TransferSummary), findsNothing);
    expect(find.text(t.sendTab.nearbyDevices).hitTestable(), findsOneWidget);
  });

  testWidgets('a landscape phone keeps a language result above the keyboard and share actions above the system bar', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(812, 375);
    tester.view.padding = const FakeViewPadding(top: 24);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(workspaceFixture(TargetPlatform.android, [], liveSelection: true));
    await tester.pumpAndSettle();
    final ref = tester.element(find.byType(TransferWorkspace)).ref;
    await tester.tap(find.byTooltip(t.settingsTab.title));
    await tester.pumpAndSettle();
    final language = find.descendant(of: find.byType(LanguageSetting), matching: find.byType(SettingsValueButton));
    await tester.ensureVisible(language);
    await tester.pumpAndSettle();
    await tester.tap(language);
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const ValueKey('language-search')), 'English');
    tester.view.viewInsets = const FakeViewPadding(bottom: 194);
    await tester.pumpAndSettle();
    final result = find.byKey(const ValueKey('locale-en'));
    expect(result.hitTestable(), findsOneWidget);
    expect(tester.getBottomLeft(result).dy, lessThanOrEqualTo(tester.view.physicalSize.height - tester.view.viewInsets.bottom));
    tester.view.resetViewInsets();
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    await tester.pageBack();
    await tester.pumpAndSettle();
    tester.view.padding = const FakeViewPadding(top: 24, bottom: 20);
    await ref.global.dispatchAsync(
      HandleAndroidShareAction(
        AndroidShare.fromMap({
          'skipped': 0,
          'files': [
            for (var i = 0; i < 12; i++) {..._document, 'name': 'file-$i.pdf', 'uri': 'content://docs/$i'},
          ],
        }),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byType(nav.NavigationRail), findsNothing);
    final heading = find.text(t.sendTab.mobile.to);
    expect(tester.getTopLeft(find.byType(BottomSheet)).dy - tester.view.padding.top, greaterThanOrEqualTo(35));
    expect(tester.getBottomLeft(heading).dy, lessThan(tester.getTopLeft(find.byKey(const ValueKey('recipient-strip'))).dy));
    await tester.tap(find.text(_peer.alias));
    await tester.pumpAndSettle();
    final send = find.ancestor(
      of: find.text(t.sendTab.sendTo(device: _peer.alias)),
      matching: find.bySubtype<FilledButton>(),
    );
    expect(send.hitTestable(), findsOneWidget);
    expect(tester.getBottomLeft(send).dy, lessThanOrEqualTo(tester.view.physicalSize.height - tester.view.padding.bottom));
    expect(find.text(t.sendTab.selection.pending).hitTestable(), findsOneWidget);
    final first = find.byKey(const ValueKey('shared-file-0'));
    expect(first.hitTestable(), findsOneWidget);
    final row = tester.widget<CheckboxListTile>(find.descendant(of: first, matching: find.byType(CheckboxListTile)));
    expect(row.shape, isA<RoundedRectangleBorder>());
    expect(tester.getTopRight(first).dx, lessThan(tester.getTopLeft(heading).dx));
    final position = tester.getCenter(send);
    final list = find.byKey(const PageStorageKey('shared-file-list'));
    final last = find.byKey(const ValueKey('shared-file-11'));
    await tester.scrollUntilVisible(
      last,
      140,
      scrollable: find.descendant(of: list, matching: find.byType(Scrollable)).first,
    );
    await tester.pumpAndSettle();
    expect(last.hitTestable(), findsOneWidget);
    expect(tester.getCenter(send), position);
    expect(send.hitTestable(), findsOneWidget);
  });

  testWidgets('a short share keeps scaled device labels clear of the send actions', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(568, 320);
    tester.view.padding = const FakeViewPadding(top: 24, bottom: 20);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(workspaceFixture(TargetPlatform.android, [], liveSelection: true, scale: 2));
    await tester.pumpAndSettle();
    final ref = tester.element(find.byType(TransferWorkspace)).ref;
    await ref.global.dispatchAsync(HandleAndroidShareAction(AndroidShare.fromMap({'text': 'shared', 'files': [], 'skipped': 0})));
    await tester.pumpAndSettle();
    final alias = find.text(_peer.alias);
    expect(alias.hitTestable(), findsOneWidget);
    await tester.tap(alias);
    await tester.pumpAndSettle();
    final link = find.byTooltip(t.sendTab.sendModes.link);
    expect(tester.getBottomLeft(alias).dy, lessThan(tester.getTopLeft(link).dy));
    expect(tester.getBottomLeft(link).dy, lessThanOrEqualTo(300));
    expect(tester.getTopLeft(find.byType(BottomSheet)).dy, greaterThan(52));
  });

  testWidgets('a large Android share stays scrollable and selectable while thumbnails are pending', (tester) async {
    const shareChannel = MethodChannel('org.localsend.localsend_app/localsend');
    final shareMessenger = tester.binding.defaultBinaryMessenger;
    shareMessenger.setMockMethodCallHandler(shareChannel, (call) async => call.method == 'beginShareSend' ? true : null);
    addTearDown(() => shareMessenger.setMockMethodCallHandler(shareChannel, null));
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(390, 844);
    addTearDown(tester.view.reset);
    const channel = MethodChannel('org.localsend.localsend_app/localsend/thumbnails');
    final preview = File('assets/img/logo-128.png').readAsBytesSync();
    final requests = <String>[];
    final thumbnails = Completer<void>();
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(channel, (call) async {
      expect(call.method, 'loadThumbnail');
      requests.add(call.arguments as String);
      await thumbnails.future;
      return call.arguments == 'content://media/photos/0' ? null : preview;
    });
    final sender = _PhoneSender();
    await tester.pumpWidget(workspaceFixture(TargetPlatform.android, [], liveSelection: true, sender: sender));
    await tester.pumpAndSettle();
    final ref = tester.element(find.byType(TransferWorkspace)).ref;
    final batch = AndroidShare.fromMap({
      'skipped': 0,
      'files': [
        for (var i = 0; i < 100; i++)
          {
            ..._document,
            'uri': 'content://media/photos/$i',
            'name': 'photo-$i.jpg',
            'size': 8000000,
            'lastModified': DateTime.utc(2021, 1, 1, 0, i).toIso8601String(),
          },
      ],
    });
    await ref.global.dispatchAsync(HandleAndroidShareAction(batch));
    await tester.pumpAndSettle();
    expect(requests.first, 'content://media/photos/0');
    final initialRequests = requests.length;
    expect(initialRequests, lessThan(10));
    await tester.tap(find.byKey(const ValueKey('shared-file-0')));
    await tester.pumpAndSettle();
    expect(requests.where((uri) => uri == 'content://media/photos/0'), hasLength(1));
    final list = find.ancestor(of: find.byType(CheckboxListTile).first, matching: find.byType(ListView)).first;
    await tester.drag(list, const Offset(0, -640));
    await tester.pumpAndSettle();
    expect(find.text('photo-0.jpg'), findsNothing);
    expect(requests.length, greaterThan(initialRequests));
    expect(requests, isNot(contains('content://media/photos/99')));
    thumbnails.complete();
    await tester.pumpAndSettle();
    final visiblePreview = find.descendant(
      of: find.byType(CheckboxListTile).hitTestable(),
      matching: find.byWidgetPredicate((widget) => widget is RawImage && widget.image != null),
    );
    for (var i = 0; i < 20 && visiblePreview.evaluate().isEmpty; i++) {
      await tester.runAsync(() => Future<void>.delayed(Duration.zero));
      await tester.pump();
    }
    expect(visiblePreview, findsWidgets);
    await tester.tap(find.text(_peer.alias));
    await tester.pumpAndSettle();
    await tester.tap(find.text(t.sendTab.sendTo(device: _peer.alias)));
    await tester.pumpAndSettle();
    final sent = sender.batches['peer']!;
    expect(sent, hasLength(99));
    expect(sent.first.path, 'content://media/photos/1');
    expect(sent.first.size, 8000000);
    expect(sent.map((file) => file.lastModified), [for (var i = 1; i < 100; i++) DateTime.utc(2021, 1, 1, 0, i).toIso8601String()]);
    sender.respond('peer', SessionStatus.declined);
    await tester.pumpAndSettle();
  });

  testWidgets('sharing sends only checked items to both targets and stays visible on refusal', (tester) async {
    const shareChannel = MethodChannel('org.localsend.localsend_app/localsend');
    final messenger = tester.binding.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(shareChannel, (call) async => call.method == 'beginShareSend' ? true : null);
    addTearDown(() => messenger.setMockMethodCallHandler(shareChannel, null));
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(390, 844);
    addTearDown(tester.view.reset);
    final sender = _PhoneSender();
    final peer2 = _peer.copyWith(fingerprint: 'peer2', alias: 'Tablet', ip: '192.168.1.3');
    await tester.pumpWidget(workspaceFixture(TargetPlatform.android, [], liveSelection: true, sender: sender, peers: [_peer, peer2]));
    await tester.pumpAndSettle();
    final ref = tester.element(find.byType(TransferWorkspace)).ref;
    ref.redux(selectedSendingFilesProvider).dispatch(AddMessageAction(message: 'draft'));
    await ref.global.dispatchAsync(
      HandleAndroidShareAction(
        AndroidShare.fromMap({
          'text': 'caption',
          'files': [
            {..._document, 'name': 'share.pdf'},
          ],
          'skipped': 0,
        }),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Kaze'), findsNothing);
    expect(find.byType(TransferAppBar), findsNothing);
    expect(
      tester.widget<Scaffold>(find.ancestor(of: find.byType(TransferWorkspace), matching: find.byType(Scaffold)).first).backgroundColor,
      Colors.transparent,
    );
    expect(find.text(t.sendTab.selection.pending), findsOneWidget);
    expect(tester.getCenter(find.byType(Checkbox).first).dx, closeTo(tester.getCenter(find.byTooltip(t.sendTab.mobile.newDevice)).dx, .5));
    final fileRow = find.byKey(const ValueKey('shared-file-0'));
    final rowBounds = tester.getRect(fileRow);
    final thumbnail = find.descendant(of: fileRow, matching: find.byType(SmartFileThumbnail));
    final leadingSpace = tester.getTopLeft(thumbnail).dx - rowBounds.left;
    final trailingSpace = rowBounds.right - tester.getCenter(find.byType(Checkbox).first).dx - 9;
    expect(leadingSpace, closeTo(trailingSpace, 1));
    await tester.tap(find.byKey(const ValueKey('shared-file-0')));
    await tester.tap(find.text(_peer.alias));
    await tester.tap(find.text(peer2.alias));
    await tester.pumpAndSettle();
    expect(sender.batches, isEmpty);
    await tester.tap(find.text(t.sendTab.mobile.several(n: 2)));
    await tester.pumpAndSettle();
    expect(sender.batches.keys, unorderedEquals(['peer', 'peer2']));
    for (final files in sender.batches.values) {
      expect(files.single.name, 'share.pdf');
      expect(files.single.lastModified, _timestamp);
    }
    expect(find.text(t.sendPage.waiting), findsNWidgets(2));
    expect(find.byType(CheckboxListTile), findsNothing);
    expect(find.text(t.sendTab.selection.pending), findsNothing);
    expect(find.text('share'), findsNWidgets(2));
    expect(find.text('caption'), findsNothing);
    sender.respond('peer', SessionStatus.declined);
    sender.respond('peer2', SessionStatus.recipientBusy);
    await tester.pumpAndSettle();
    expect(find.text(t.sendPage.rejected), findsOneWidget);
    expect(find.text(t.sendPage.busy), findsOneWidget);
    expect(ref.read(selectedSendingFilesProvider), hasLength(1));
    expect(find.text(t.sendTab.selection.pending), findsNothing);
    await tester.tap(find.text(t.general.close).first);
    await tester.pumpAndSettle();
    expect(find.text(t.sendTab.selection.pending), findsNothing);
    await tester.tap(find.text(t.general.close));
    await tester.pumpAndSettle();
    expect(find.byType(BottomSheet), findsNothing);
    expect(ref.read(homePageControllerProvider).sharedFiles, isNull);
    expect(find.text('draft'), findsOneWidget);
  });

  testWidgets('finishing an iOS share during a stop confirmation closes the entire sheet', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(390, 844);
    addTearDown(tester.view.reset);
    final sender = _PhoneSender();
    await tester.pumpWidget(workspaceFixture(TargetPlatform.iOS, [], liveSelection: true, sender: sender));
    await tester.pumpAndSettle();
    final ref = tester.element(find.byType(TransferWorkspace)).ref;
    await ref.global.dispatchAsync(HandleIosShareAction(IosSharePayload(content: 'from Photos', attachmentPaths: const [])));
    await tester.pumpAndSettle();
    final sheet = find.byType(BottomSheet);
    await tester.tap(find.descendant(of: sheet, matching: find.text(_peer.alias)));
    await tester.pumpAndSettle();
    await tester.tap(
      find.descendant(
        of: sheet,
        matching: find.text(t.sendTab.sendTo(device: _peer.alias)),
      ),
    );
    await tester.pumpAndSettle();
    sender.respond('peer', SessionStatus.sending);
    await tester.pumpAndSettle();
    await tester.tap(find.descendant(of: sheet, matching: find.text(t.general.cancel)));
    await tester.pumpAndSettle();
    expect(find.byType(Dialog), findsNothing);
    expect(find.descendant(of: sheet, matching: find.text(t.general.stop)), findsOneWidget);
    sender.respond('peer', SessionStatus.finished);
    await tester.pumpAndSettle();
    expect(sheet, findsNothing);
    expect(ref.read(homePageControllerProvider).sharedFiles, isNull);
    expect(find.text(t.sendTab.mobile.chooseContent).hitTestable(), findsOneWidget);
  }, variant: const TargetPlatformVariant({TargetPlatform.iOS}));

  testWidgets('a share host that has already closed cannot start sending', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(390, 844);
    addTearDown(tester.view.reset);
    const channel = MethodChannel('org.localsend.localsend_app/localsend');
    final calls = <String>[];
    final messenger = tester.binding.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(channel, (call) async {
      calls.add(call.method);
      return call.method == 'beginShareSend' ? false : null;
    });
    addTearDown(() => messenger.setMockMethodCallHandler(channel, null));
    final sender = _PhoneSender();
    await tester.pumpWidget(workspaceFixture(TargetPlatform.android, [], liveSelection: true, sender: sender));
    await tester.pumpAndSettle();
    final ref = tester.element(find.byType(TransferWorkspace)).ref;
    await ref.global.dispatchAsync(HandleAndroidShareAction(AndroidShare.fromMap({'text': 'hello', 'files': [], 'skipped': 0})));
    await tester.pumpAndSettle();
    await tester.tap(find.text(_peer.alias));
    await tester.pumpAndSettle();
    await tester.tap(find.text(t.sendTab.sendTo(device: _peer.alias)));
    await tester.pumpAndSettle();
    expect(calls, ['beginShareSend']);
    expect(sender.batches, isEmpty);
    expect(find.descendant(of: find.byType(BottomSheet), matching: find.text(t.failures.share)), findsOneWidget);
    expect(find.byType(SnackBar), findsNothing);
    expect(ref.read(homePageControllerProvider).sharedFiles, isNotNull);
    expect(find.byType(BottomSheet), findsOneWidget);
  });

  testWidgets('a sent Android share opens the transfer workspace and Back preserves the active transfer', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(390, 844);
    addTearDown(tester.view.reset);
    const channel = MethodChannel('org.localsend.localsend_app/localsend');
    final calls = <String>[];
    final handoff = Completer<void>();
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(channel, (call) async {
      calls.add(call.method);
      if (call.method == 'promoteFromShare') await handoff.future;
      return null;
    });
    final sender = _PhoneSender();
    await tester.pumpWidget(workspaceFixture(TargetPlatform.android, [], liveSelection: true, sender: sender));
    await tester.pumpAndSettle();
    final ref = tester.element(find.byType(TransferWorkspace)).ref;
    await ref.global.dispatchAsync(HandleAndroidShareAction(AndroidShare.fromMap({'text': 'hello', 'files': [], 'skipped': 0})));
    await tester.pumpAndSettle();
    await tester.tap(find.text(_peer.alias));
    await tester.pumpAndSettle();
    await tester.tap(find.text(t.sendTab.sendTo(device: _peer.alias)));
    await tester.pump();
    expect(sender.batches, isEmpty);
    expect(calls, ['beginShareSend', 'promoteFromShare']);
    handoff.complete();
    await tester.pumpAndSettle();
    expect(calls, ['beginShareSend', 'promoteFromShare']);
    expect(find.byType(BottomSheet), findsNothing);
    expect(find.byType(TransferAppBar), findsOneWidget);
    expect(ref.read(homePageControllerProvider).sharedFiles, isNull);
    expect(ref.read(sendProvider)['peer']?.status, SessionStatus.waiting);
    sender.respond('peer', SessionStatus.sending);
    await tester.pumpAndSettle();
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(calls, ['beginShareSend', 'promoteFromShare', 'backgroundTransfer']);
    ref.redux(homePageControllerProvider).dispatch(ChangeTabAction(HomeTab.settings));
    await tester.pumpAndSettle();
    await handleAndroidShareEvent(ref, AndroidShareSignal.home);
    await tester.pumpAndSettle();
    expect(ref.read(homePageControllerProvider).currentTab, HomeTab.send);
    expect(find.byType(BottomSheet), findsNothing);
    expect(ref.read(sendProvider)['peer']?.status, SessionStatus.sending);
    expect(sender.batches.keys, ['peer']);
    sender.respond('peer', SessionStatus.finished);
    await tester.pump();
    expect(ref.read(sendProvider)['peer']?.status, SessionStatus.finished);
    expect(find.byType(BottomSheet), findsNothing);
    final completion = find.widgetWithText(FilledButton, t.general.done);
    expect(completion, findsOneWidget);
    expect(find.ancestor(of: completion, matching: find.byType(CustomScrollView)), findsNothing);
    final summary = find.byType(TransferSummary);
    expect(find.descendant(of: summary, matching: completion), findsNothing);
    expect(tester.getTopLeft(completion).dy, greaterThan(tester.getBottomLeft(summary).dy));
    expect(tester.getSize(completion).width, greaterThan(300));
    await tester.tap(completion);
    await tester.pumpAndSettle();
    expect(ref.read(sendProvider), isEmpty);
  });

  testWidgets('receiver cancellation Back retires the share and displays neutral outgoing history', (tester) async {
    await prepareHistory(tester);
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(390, 844);
    addTearDown(tester.view.reset);
    const channel = MethodChannel('org.localsend.localsend_app/localsend');
    final messenger = tester.binding.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(channel, (_) async => null);
    addTearDown(() => messenger.setMockMethodCallHandler(channel, null));
    final sender = _PhoneSender();
    await tester.pumpWidget(SDTFScope(child: workspaceFixture(TargetPlatform.android, [], liveSelection: true, sender: sender)));
    await tester.pumpAndSettle();
    final ref = tester.element(find.byType(TransferWorkspace)).ref;
    await ref.global.dispatchAsync(HandleAndroidShareAction(AndroidShare.fromMap({'text': 'canceled share', 'files': [], 'skipped': 0})));
    await tester.pumpAndSettle();
    await tester.tap(find.text(_peer.alias));
    await tester.pumpAndSettle();
    await tester.tap(find.text(t.sendTab.sendTo(device: _peer.alias)));
    await tester.pumpAndSettle();
    sender.respond('peer', SessionStatus.sending);
    ref.notifier(fileTransferProvider).setStatus(sessionId: 'peer', fileId: '0', status: FileStatus.canceled);
    sender.respond('peer', SessionStatus.canceledByReceiver);
    await tester.pumpAndSettle();
    expect(find.text(t.progressPage.total.title.canceledReceiver), findsOneWidget);
    expect(find.textContaining(t.general.error), findsNothing);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(ref.read(sendProvider), isEmpty);
    expect(ref.read(homePageControllerProvider).sharedFiles, isNull);
    expect(find.byType(BottomSheet), findsNothing);
    expect(find.text(t.sendTab.mobile.chooseContent), findsOneWidget);
    await tester.tap(find.byTooltip(t.receiveHistoryPage.title));
    await tester.pumpAndSettle();
    expect(find.text(_peer.alias), findsOneWidget);
    expect(find.textContaining(t.progressPage.total.title.canceledReceiver), findsOneWidget);
    expect(ref.read(receiveHistoryProvider).single.outgoingFileStatus, 'canceled');
  });

  testWidgets('an Android share that finishes before the first transfer frame still opens Kaze', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(1000, 700);
    addTearDown(tester.view.reset);
    const channel = MethodChannel('org.localsend.localsend_app/localsend');
    final calls = <String>[];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(channel, (call) async {
      calls.add(call.method);
      return null;
    });
    final sender = _PhoneSender();
    await tester.pumpWidget(workspaceFixture(TargetPlatform.android, [], liveSelection: true, sender: sender));
    await tester.pumpAndSettle();
    final ref = tester.element(find.byType(TransferWorkspace)).ref;
    await ref.global.dispatchAsync(HandleAndroidShareAction(AndroidShare.fromMap({'text': 'tiny', 'files': [], 'skipped': 0})));
    await tester.pumpAndSettle();
    await tester.tap(find.text(_peer.alias));
    await tester.pumpAndSettle();
    await tester.tap(find.text(t.sendTab.sendTo(device: _peer.alias)));
    await tester.idle();
    sender.respond('peer', SessionStatus.finished);
    await tester.pumpAndSettle();
    expect(calls, ['beginShareSend', 'promoteFromShare']);
    expect(find.byType(BottomSheet), findsNothing);
    expect(find.byType(TransferAppBar), findsOneWidget);
    expect(ref.read(homePageControllerProvider).sharedFiles, isNull);
    expect(sender.batches.keys, ['peer']);
    final completion = find.widgetWithText(FilledButton, t.general.done);
    expect(completion, findsOneWidget);
    expect(find.ancestor(of: completion, matching: find.byType(CustomScrollView)), findsNothing);
    expect(tester.getSize(completion).width, lessThanOrEqualTo(280));
    await tester.tap(completion);
    await tester.pumpAndSettle();
    expect(ref.read(sendProvider), isEmpty);
  });

  testWidgets('the file list scrolls independently of the bottom avatar strip and trailing controls align', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(390, 844);
    addTearDown(tester.view.reset);
    final peers = [for (int i = 0; i < 10; i++) _peer.copyWith(alias: 'Peer $i', fingerprint: 'device-$i', ip: '192.168.0.${i + 2}')];
    await tester.pumpWidget(workspaceFixture(TargetPlatform.android, [], liveSelection: true, peers: peers));
    await tester.pumpAndSettle();
    final ref = tester.element(find.byType(TransferWorkspace)).ref;
    for (int i = 0; i < 25; i++) {
      ref.redux(selectedSendingFilesProvider).dispatch(AddMessageAction(message: 'Note $i'));
    }
    await tester.pumpAndSettle();
    final strip = find.byKey(const ValueKey('recipient-strip'));
    final start = tester.getTopLeft(strip);
    final addX = tester.getCenter(find.byTooltip(t.general.add)).dx;
    expect(tester.getCenter(find.byTooltip(t.sendTab.mobile.newDevice)).dx, closeTo(addX, .5));
    expect(tester.getCenter(find.byTooltip(t.sendTab.selection.remove).first).dx, closeTo(addX, .5));
    expect(tester.getSize(strip).height, lessThan(88));
    expect(tester.getCenter(find.byTooltip(t.settingsTab.title)).dx, closeTo(addX, .5));
    expect(find.byTooltip(t.sendTab.sendModes.link), findsOneWidget);
    expect(find.text(t.sendTab.mobile.link), findsNothing);
    await tester.tap(find.text('Peer 0'));
    await tester.drag(strip, const Offset(-820, 0));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Peer 9'));
    await tester.pumpAndSettle();
    expect(find.text(t.sendTab.mobile.several(n: 2)), findsOneWidget);
    await tester.drag(find.text('Note 0'), const Offset(0, -2200));
    await tester.pumpAndSettle();
    expect(find.text('Note 24').hitTestable(), findsOneWidget);
    expect(tester.getTopLeft(strip), start);
    expect(find.textContaining(t.sendTab.mobile.selected(n: 25)), findsOneWidget);
  });

  testWidgets('the phone picker leaves room for long source labels and mirrors its actions in RTL', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(320, 640);
    addTearDown(tester.view.reset);
    final previous = LocaleSettings.currentLocale;
    addTearDown(() async => LocaleSettings.setLocale(previous));

    for (final locale in [AppLocale.de, AppLocale.ar]) {
      await tester.runAsync(() => LocaleSettings.setLocale(locale));
      await tester.pumpWidget(workspaceFixture(TargetPlatform.android, []));
      await tester.pumpAndSettle();
      await tester.tap(find.text(t.sendTab.mobile.chooseContent));
      await tester.pumpAndSettle();
      final clipboard = find.text(t.sendTab.picker.clipboard);
      final text = find.text(t.sendTab.picker.text);
      await tester.ensureVisible(clipboard);
      await tester.pumpAndSettle();
      expect(clipboard.hitTestable(), findsOneWidget);
      if (locale == AppLocale.de) {
        expect(tester.getSize(clipboard).height, tester.getSize(text).height);
      } else {
        expect(tester.getCenter(text).dx, greaterThan(tester.getCenter(clipboard).dx));
      }
      await tester.tap(text);
      await tester.pumpAndSettle();
      expect(find.byType(TextFormField), findsOneWidget);
      await tester.pumpWidget(const SizedBox.shrink());
    }
  });

  testWidgets('a compact phone at 200 percent text scale still exposes file and folder picks', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(320, 640);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(workspaceFixture(TargetPlatform.android, [], scale: 2));
    await tester.pumpAndSettle();
    await tester.tap(find.text(t.sendTab.mobile.chooseContent));
    await tester.pumpAndSettle();
    expect(tester.getTopLeft(find.byType(BottomSheet)).dy, greaterThanOrEqualTo(63.5));
    expect(find.text(t.sendTab.mobile.browse).hitTestable(), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text(t.sendTab.mobile.folder),
      100,
      scrollable: find.descendant(of: find.byType(BottomSheet), matching: find.byType(Scrollable)).first,
    );
    await tester.pumpAndSettle();
    expect(find.text(t.sendTab.mobile.folder).hitTestable(), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
