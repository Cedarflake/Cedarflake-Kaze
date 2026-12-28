import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:localsend_app/config/theme.dart';
import 'package:localsend_app/feature/transfer/application/session_commands.dart';
import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/model/persistence/color_mode.dart';
import 'package:localsend_app/model/state/server/receive_session_state.dart';
import 'package:localsend_app/model/state/server/receiving_file.dart';
import 'package:localsend_app/model/state/server/server_state.dart';
import 'package:localsend_app/model/state/settings_state.dart';
import 'package:localsend_app/model/transport/worker_configuration.dart';
import 'package:localsend_app/pages/receive_options_page.dart';
import 'package:localsend_app/pages/receive_page.dart';
import 'package:localsend_app/pages/verify_page.dart';
import 'package:localsend_app/provider/network/server/server_provider.dart';
import 'package:localsend_app/provider/persistence_provider.dart';
import 'package:localsend_app/provider/selection/selected_receiving_files_provider.dart';
import 'package:localsend_app/provider/settings_provider.dart';
import 'package:localsend_app/provider/transport_provider.dart';
import 'package:localsend_app/provider/tv_provider.dart';
import 'package:localsend_app/util/ui/transfer_prompt_routes.dart';
import 'package:localsend_app/widget/custom_checkbox.dart';
import 'package:localsend_app/widget/dialogs/file_name_input_dialog.dart';
import 'package:localsend_app/widget/dialogs/quick_actions_dialog.dart';
import 'package:localsend_app/widget/list_tile/device_list_tile.dart';
import 'package:localsend_app/widget/transfer_controls.dart';
import 'package:localsend_isolates/model/device.dart';
import 'package:localsend_isolates/model/dto/file_dto.dart';
import 'package:localsend_isolates/model/file_type.dart';
import 'package:localsend_isolates/model/session_status.dart';
import 'package:localsend_isolates/model/stored_security_context.dart';
import 'package:localsend_isolates/rust/frb_generated.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mockito/mockito.dart';
import 'package:refena_flutter/addons.dart';
import 'package:refena_flutter/refena_flutter.dart';

import '../mocks.mocks.dart';
import 'support/transfer_menu.dart';

class _Settings extends Fake implements SettingsState {
  @override
  ColorMode get colorMode => ColorMode.system;
}

class _TestSettingsService extends SettingsService {
  _TestSettingsService(super.persistence);

  @override
  SettingsState init() => _Settings();
}

class _EditorNames extends Fake implements RustLibApi {
  @override
  bool crateApiFilenameIsValidFileName({required String name}) =>
      const {'old-edit.txt', 'receipt', 'receipt.txt', r'other\receipt', 'project-'}.contains(name);
}

class _TestSelection extends SelectedReceivingFilesNotifier {
  final Map<String, String> files;

  _TestSelection(this.files);

  @override
  Map<String, String> init() => files;
}

class _OptionsServer extends ServerService {
  _OptionsServer(this.initial);
  final ServerState initial;

  @override
  ServerState? init() => initial;

  void replace(ServerState next) => state = next;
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

const _file = FileDto(
  id: 'file-id',
  fileName: 'hello.txt',
  size: 25,
  fileType: FileType.text,
  hash: null,
  preview: null,
  metadata: null,
);

const _sender = Device(
  signalingId: null,
  ip: '192.168.1.2',
  version: '2.2',
  port: 53317,
  https: true,
  fingerprint: 'sender',
  alias: 'CLI Test',
  deviceModel: 'CLI',
  deviceType: DeviceType.headless,
  download: false,
  channels: [],
);

final _detailFixture = ServerState(
  alias: 'A',
  port: 53317,
  https: false,
  session: ReceiveSessionState(
    sessionId: 'reused-id',
    status: SessionStatus.waiting,
    sender: _sender,
    senderAlias: _sender.alias,
    files: const {'file-id': ReceivingFile(file: _file, token: null, desiredName: null, path: null, savedToGallery: false, errorMessage: null)},
    startTime: null,
    endTime: null,
    destinationDirectory: '/synthetic-a',
    cacheDirectory: '/synthetic-cache',
    saveToGallery: false,
    createdDirectories: {},
  ),
  web: null,
);

void main() {
  setUpAll(() => RustLib.initMock(api: _EditorNames()));

  late int accepted;
  late int declined;
  late int closed;

  setUp(() {
    accepted = 0;
    declined = 0;
    closed = 0;
  });

  Future<void> pumpReceivePage(WidgetTester tester, {bool fileSelected = true}) async {
    final persistence = MockPersistenceService();
    when(persistence.getFavorites()).thenReturn([]);

    await tester.pumpWidget(
      RefenaScope(
        overrides: [
          persistenceProvider.overrideWithValue(persistence),
          settingsProvider.overrideWithNotifier((_) => _TestSettingsService(persistence)),
          selectedReceivingFilesProvider.overrideWithNotifier((_) => _TestSelection(fileSelected ? {_file.id: _file.fileName} : {})),
        ],
        child: MaterialApp(
          builder: (context, child) => withKazeSnackBars(context, child!),
          home: ReceivePage(
            ViewProvider(
              (_) => ReceivePageVm(
                status: SessionStatus.waiting,
                sender: _sender,
                showSenderInfo: true,
                files: const [_file],
                message: null,
                onAccept: () => accepted++,
                onDecline: () => declined++,
                onClose: () {},
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  Future<void> openRequest(
    WidgetTester tester, {
    bool desktop = false,
    String? message,
    String? terminalError,
    SessionStatus status = SessionStatus.waiting,
    ViewProvider<ReceivePageVm>? provider,
    ThemeData? theme,
    Future<void> Function()? restoreFolder,
  }) async {
    final persistence = MockPersistenceService();
    when(persistence.getFavorites()).thenReturn([]);
    when(persistence.getDeviceNicknames()).thenReturn({});
    when(persistence.getSecurityContext())
        .thenReturn(const StoredSecurityContext(privateKey: '', publicKey: '', certificate: '', certificateHash: 'fixture'));
    await tester.pumpWidget(
      RefenaScope(
        overrides: [
          persistenceProvider.overrideWithValue(persistence),
          selectedReceivingFilesProvider.overrideWithNotifier((_) => _TestSelection({_file.id: _file.fileName})),
          serverProvider.overrideWithNotifier((_) => _OptionsServer(_detailFixture)),
          workerConfigurationProvider.overrideWithValue(_NoWorkerConfiguration()),
          tvProvider.overrideWithValue(false),
        ],
        child: MaterialApp(
          theme: theme,
          home: Scaffold(
            body: Builder(
              builder: (context) => FilledButton(
                onPressed: () => showReceiveRequest(
                  context,
                  desktop: desktop,
                  provider ??
                      ViewProvider(
                        (_) => ReceivePageVm(
                          status: status,
                          sender: _sender,
                          showSenderInfo: true,
                          files: const [_file],
                          message: message,
                          terminalError: terminalError,
                          destinationDirectory: restoreFolder == null
                              ? null
                              : '/very/long/path/to/the/project/NextBatch with a very long folder name',
                          restoreDefaultFolder: restoreFolder,
                          onAccept: () => accepted++,
                          onDecline: () => declined++,
                          onClose: () => closed++,
                        ),
                      ),
                ),
                child: const Text('open'),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    final request = find.byType(desktop ? Dialog : BottomSheet);
    expect(request, findsOneWidget);
    expect(ModalRoute.of(tester.element(request))?.settings.name, '$ReceivePage');
    expect(find.text(_sender.alias), findsOneWidget);
  }

  Future<NavigatorState> mountOwnedReceiveRoute(WidgetTester tester, ReceivePageVm? vm, {ViewProvider<ReceivePageVm>? provider}) async {
    final persistence = MockPersistenceService();
    when(persistence.getFavorites()).thenReturn([]);
    when(persistence.getDeviceNicknames()).thenReturn({});
    when(persistence.getSecurityContext())
        .thenReturn(const StoredSecurityContext(privateKey: '', publicKey: '', certificate: '', certificateHash: 'fixture'));
    final ref = RefenaContainer(
      overrides: [
        persistenceProvider.overrideWithValue(persistence),
        settingsProvider.overrideWithNotifier((_) => _TestSettingsService(persistence)),
        selectedReceivingFilesProvider.overrideWithNotifier((_) => _TestSelection({_file.id: _file.fileName})),
        serverProvider.overrideWithNotifier((_) => _OptionsServer(_detailFixture)),
        workerConfigurationProvider.overrideWithValue(_NoWorkerConfiguration()),
        tvProvider.overrideWithValue(false),
      ],
    );
    addTearDown(ref.disposeContainer);
    final key = ref.read(navigationProvider).key;
    await tester.pumpWidget(
      RefenaScope.withContainer(
        container: ref,
        ownsContainer: false,
        child: MaterialApp(
          navigatorKey: key,
          home: const Scaffold(body: Text('root')),
        ),
      ),
    );
    final navigator = key.currentState!;
    unawaited(
      navigator.push<void>(
        MaterialPageRoute(
          settings: const RouteSettings(name: 'WebSharePage'),
          builder: (_) => const Scaffold(body: Text('web anchor')),
        ),
      ),
    );
    await tester.pumpAndSettle();
    unawaited(navigator.push<void>(MaterialPageRoute(builder: (_) => const Scaffold(body: Text('retained anchor')))));
    await tester.pumpAndSettle();
    unawaited(
      navigator.push<void>(
        MaterialPageRoute(
          builder: (_) => ReceivePage(provider ?? ViewProvider((_) => vm!)),
        ),
      ),
    );
    await tester.pumpAndSettle();
    return navigator;
  }

  // Retain the actual button callback and change only the authority or the
  // Navigator stack. Platform calls use synthetic method-channel fixtures.
  for (final desktop in [true, false]) {
    for (final terminal in [SessionStatus.canceledBySender, SessionStatus.finishedWithErrors]) {
      testWidgets('modal dismissal reads authoritative terminal without repaint ($desktop, $terminal)', (tester) async {
        var current = SessionStatus.waiting;
        final vm = ReceivePageVm(
          sessionId: 'same-id',
          status: SessionStatus.waiting,
          sender: _sender,
          showSenderInfo: true,
          files: const [_file],
          message: null,
          readCurrentStatus: () => current,
          onAccept: () => accepted++,
          onDecline: () {
            if (current == SessionStatus.waiting) declined++;
          },
          onClose: () => closed++,
        );
        await openRequest(tester, desktop: desktop, provider: ViewProvider((_) => vm));
        final navigator = Navigator.of(tester.element(find.byType(desktop ? Dialog : BottomSheet)));
        current = terminal;
        await navigator.maybePop();
        await tester.pumpAndSettle();
        expect(find.text('open'), findsOneWidget);
        expect(find.byType(desktop ? Dialog : BottomSheet), findsNothing);
        expect(closed, 1, reason: 'terminal A must be retired even when its waiting view did not rebuild');
        expect(declined, 0);
        expect(accepted, 0);
      });
    }
    for (final action in ['copy', 'open', 'inline close', 'decline', 'terminal close']) {
      for (final covered in [false, true]) {
        testWidgets('modal $action stale same ID or covered route cannot act ($desktop, covered=$covered)', (tester) async {
          var live = true;
          var platformCalls = 0;
          const launcher = MethodChannel('plugins.flutter.io/url_launcher');
          tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(SystemChannels.platform, (call) async {
            if (call.method == 'Clipboard.setData') platformCalls++;
            return null;
          });
          tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(launcher, (call) async {
            platformCalls++;
            return true;
          });
          addTearDown(() {
            tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(SystemChannels.platform, null);
            tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(launcher, null);
          });
          final vm = ReceivePageVm(
            sessionId: 'reused-id',
            status: action == 'terminal close' ? SessionStatus.canceledBySender : SessionStatus.waiting,
            sender: _sender,
            showSenderInfo: true,
            files: const [_file],
            message: ['copy', 'open', 'inline close'].contains(action) ? 'https://example.org/fixture' : null,
            isCurrentRequest: () => live,
            onAccept: () {
              if (live) accepted++;
            },
            onDecline: () {
              if (live) declined++;
            },
            onClose: () {
              if (live) closed++;
            },
          );
          await openRequest(tester, desktop: desktop, provider: ViewProvider((_) => vm));
          final modal = find.byType(desktop ? Dialog : BottomSheet);
          final route = ModalRoute.of(tester.element(modal))!;
          final navigator = route.navigator!;
          final callback = switch (action) {
            'copy' => tester.widget<FilledButton>(find.widgetWithText(FilledButton, t.general.copy)).onPressed!,
            'open' => tester.widget<FilledButton>(find.widgetWithText(FilledButton, t.general.open)).onPressed!,
            'inline close' => tester.widget<TextButton>(find.widgetWithText(TextButton, t.general.close)).onPressed!,
            'decline' when desktop => tester.widget<TextButton>(find.widgetWithText(TextButton, t.general.decline)).onPressed!,
            'decline' => tester.widget<FilledButton>(find.widgetWithText(FilledButton, t.general.decline)).onPressed!,
            _ => tester.widget<FilledButton>(find.widgetWithText(FilledButton, t.general.close)).onPressed!,
          };
          final b = MaterialPageRoute<void>(builder: (_) => const Scaffold(body: Text('modal cover B')));
          if (covered) {
            unawaited(navigator.push(b));
            await tester.pumpAndSettle();
          } else {
            live = false;
          }
          callback();
          await tester.pumpAndSettle();
          expect(covered ? b.isCurrent : route.isCurrent, isTrue);
          expect(route.isActive, isTrue);
          expect(platformCalls, 0);
          expect(accepted, 0);
          expect(declined, 0);
          expect(closed, 0);
        });
      }
    }
    for (final openLink in [false, true]) {
      testWidgets('modal async platform action completion must not accept or notify covered B ($desktop, open=$openLink)', (tester) async {
        final result = Completer<Object?>();
        var operations = 0;
        const raw = '  https://example.org/fixture  ';
        const launcher = MethodChannel('plugins.flutter.io/url_launcher');
        tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(SystemChannels.platform, (call) {
          if (call.method == 'Clipboard.setData') {
            expect(call.arguments['text'], raw);
            operations++;
            return result.future;
          }
          return Future<Object?>.value();
        });
        tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(launcher, (call) {
          expect(call.arguments['url'], raw.trim());
          operations++;
          return result.future;
        });
        addTearDown(() {
          tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(SystemChannels.platform, null);
          tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(launcher, null);
        });
        await openRequest(tester, desktop: desktop, message: raw);
        final navigator = Navigator.of(tester.element(find.byType(desktop ? Dialog : BottomSheet)));
        final action = tester.widget<FilledButton>(find.widgetWithText(FilledButton, openLink ? t.general.open : t.general.copy)).onPressed!;
        action();
        action();
        await tester.pump();
        expect(operations, 1);
        expect(accepted, 0);
        final b = MaterialPageRoute<void>(builder: (_) => const Scaffold(body: Text('modal async B')));
        unawaited(navigator.push(b));
        await tester.pumpAndSettle();
        result.complete(openLink ? false : null);
        await tester.pumpAndSettle();
        expect(b.isCurrent, isTrue);
        expect(accepted, 0);
        expect(find.byType(SnackBar), findsNothing);
        expect(declined, 0);
        expect(closed, 0);
      });
    }
  }

  for (final desktop in [true, false]) {
    for (final action in ['copy', 'open', 'inline close', 'decline', 'selection']) {
      testWidgets('modal stale waiting $action cannot act before the same-generation cancellation paints ($desktop)', (tester) async {
        var current = SessionStatus.waiting;
        var calls = 0;
        const launcher = MethodChannel('plugins.flutter.io/url_launcher');
        tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(SystemChannels.platform, (call) async {
          if (call.method == 'Clipboard.setData') calls++;
          return null;
        });
        tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(launcher, (_) async {
          calls++;
          return true;
        });
        addTearDown(() {
          tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(SystemChannels.platform, null);
          tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(launcher, null);
        });
        final vm = ReceivePageVm(
          sessionId: 'same-id',
          status: SessionStatus.waiting,
          sender: _sender,
          showSenderInfo: true,
          files: const [_file],
          message: ['copy', 'open', 'inline close'].contains(action) ? 'https://example.org/fixture' : null,
          readCurrentStatus: () => current,
          onAccept: () => accepted++,
          onDecline: () => declined++,
          onClose: () => closed++,
        );
        await openRequest(tester, desktop: desktop, provider: ViewProvider((_) => vm));
        final modal = find.byType(desktop ? Dialog : BottomSheet);
        final route = ModalRoute.of(tester.element(modal))!;
        final selection = tester.element(modal).ref.read(selectedReceivingFilesProvider);
        final callback = switch (action) {
          'copy' => tester.widget<FilledButton>(find.widgetWithText(FilledButton, t.general.copy)).onPressed!,
          'open' => tester.widget<FilledButton>(find.widgetWithText(FilledButton, t.general.open)).onPressed!,
          'inline close' => tester.widget<TextButton>(find.widgetWithText(TextButton, t.general.close)).onPressed!,
          'decline' when desktop => tester.widget<TextButton>(find.widgetWithText(TextButton, t.general.decline)).onPressed!,
          'decline' => tester.widget<FilledButton>(find.widgetWithText(FilledButton, t.general.decline)).onPressed!,
          _ => () => tester.widget<CheckboxListTile>(find.byType(CheckboxListTile)).onChanged!(false),
        };
        current = SessionStatus.canceledBySender;
        callback();
        await tester.pumpAndSettle();
        expect(route.isCurrent, isTrue);
        expect(tester.element(modal).ref.read(selectedReceivingFilesProvider), selection);
        expect(calls, 0);
        expect(accepted, 0);
        expect(declined, 0);
        expect(closed, 0);
        await route.navigator!.maybePop();
        await tester.pumpAndSettle();
        expect(closed, 1);
        expect(declined, 0);
      });
    }

    for (final action in ['inline close', 'decline', 'terminal close']) {
      testWidgets('modal authorized $action may synchronously cover A and only A retires ($desktop)', (tester) async {
        late NavigatorState navigator;
        final b = MaterialPageRoute<void>(builder: (_) => const Scaffold(body: Text('synchronous B')));
        void submit() {
          unawaited(navigator.push(b));
        }

        final vm = ReceivePageVm(
          sessionId: 'A',
          status: action == 'terminal close' ? SessionStatus.canceledBySender : SessionStatus.waiting,
          sender: _sender,
          showSenderInfo: true,
          files: const [_file],
          message: action == 'inline close' ? 'fixture' : null,
          onAccept: () {
            accepted++;
            submit();
          },
          onDecline: () {
            declined++;
            submit();
          },
          onClose: () {
            closed++;
            submit();
          },
        );
        await openRequest(tester, desktop: desktop, provider: ViewProvider((_) => vm));
        final route = ModalRoute.of(tester.element(find.byType(desktop ? Dialog : BottomSheet)))!;
        navigator = route.navigator!;
        final label = action == 'decline' ? t.general.decline : t.general.close;
        await tester.tap(find.text(label));
        await tester.pumpAndSettle();
        expect(b.isCurrent, isTrue);
        expect(route.isActive, isFalse);
        expect(accepted, action == 'inline close' ? 1 : 0);
        expect(declined, action == 'decline' ? 1 : 0);
        expect(closed, action == 'terminal close' ? 1 : 0);
        navigator.pop();
        await tester.pumpAndSettle();
        expect(find.text('open'), findsOneWidget);
        expect(find.byType(desktop ? Dialog : BottomSheet), findsNothing);
      });
    }

    testWidgets('modal late platform completion after dismissal cannot consult retired authority or accept ($desktop)', (tester) async {
      final operation = Completer<Object?>();
      var retired = false;
      var readsAfterRetirement = 0;
      var started = false;
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(SystemChannels.platform, (call) {
        if (call.method == 'Clipboard.setData') {
          started = true;
          return operation.future;
        }
        return Future<Object?>.value();
      });
      addTearDown(() => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(SystemChannels.platform, null));
      final vm = ReceivePageVm(
        sessionId: 'A',
        status: SessionStatus.waiting,
        sender: _sender,
        showSenderInfo: true,
        files: const [_file],
        message: 'fixture',
        isCurrentRequest: () {
          if (retired) readsAfterRetirement++;
          return !retired;
        },
        onAccept: () => accepted++,
        onDecline: () => declined++,
        onClose: () => closed++,
      );
      await openRequest(tester, desktop: desktop, provider: ViewProvider((_) => vm));
      final navigator = Navigator.of(tester.element(find.byType(desktop ? Dialog : BottomSheet)));
      await tester.tap(find.text(t.general.copy));
      await tester.pump();
      expect(started, isTrue);
      await navigator.maybePop();
      await tester.pumpAndSettle();
      expect(declined, 1);
      retired = true;
      final b = MaterialPageRoute<void>(builder: (_) => const Scaffold(body: Text('later B')));
      unawaited(navigator.push(b));
      await tester.pumpAndSettle();
      operation.complete(null);
      await tester.pumpAndSettle();
      expect(b.isCurrent, isTrue);
      expect(readsAfterRetirement, 0);
      expect(accepted, 0);
      expect(declined, 1);
      expect(closed, 0);
      expect(find.byType(SnackBar), findsNothing);
    });
  }

  for (final host in ['standalone', 'desktop', 'phone']) {
    testWidgets('retiring a prompt under a new receive removes only the old route ($host)', (tester) async {
      final active = StateProvider<bool>((_) => true);
      final provider = ViewProvider((ref) {
        final live = ref.watch(active);
        return ReceivePageVm(
          sessionId: 'reused-id',
          status: live ? SessionStatus.canceledBySender : null,
          sender: _sender,
          showSenderInfo: true,
          files: const [_file],
          message: null,
          isCurrentRequest: () => ref.read(active),
          onAccept: () => accepted++,
          onDecline: () => declined++,
          onClose: () => closed++,
        );
      });
      if (host == 'standalone') {
        await mountOwnedReceiveRoute(tester, null, provider: provider);
      } else {
        await openRequest(tester, desktop: host == 'desktop', provider: provider);
      }
      final prompt = tester.element(
        find.byType(switch (host) {
          'standalone' => ReceivePage,
          'desktop' => Dialog,
          _ => BottomSheet,
        }),
      );
      final route = ModalRoute.of(prompt)!;
      final navigator = route.navigator!;
      prompt.ref.notifier(active).setState((_) => false);
      final b = MaterialPageRoute<void>(builder: (_) => const Scaffold(body: Text('same-ID B')));
      unawaited(navigator.push(b));
      await tester.pumpAndSettle();
      expect(b.isCurrent, isTrue);
      expect(route.isActive, isFalse);
      navigator.pop();
      await tester.pumpAndSettle();
      expect(find.text(host == 'standalone' ? 'retained anchor' : 'open'), findsOneWidget);
      final scope = navigator.context.ref.container;
      expect(scope.exists(provider), isFalse);
      if (host == 'standalone') {
        // The presenter reads the prompt before pushing it. It can already be stale at first build.
        scope.read(provider);
        unawaited(navigator.push<void>(MaterialPageRoute(builder: (_) => ReceivePage(provider))));
        await tester.pumpAndSettle();
        expect(scope.exists(provider), isFalse);
        expect(find.text('retained anchor'), findsOneWidget);
      }
      expect([accepted, declined, closed], [0, 0, 0]);
    });

    for (final detail in ['verify', 'inline verify', 'options']) {
      for (final invalidation in ['covered', 'retired', 'cancel-before-frame', 'valid']) {
        testWidgets('$host stale $detail action cannot open a route ($invalidation)', (tester) async {
          var live = true;
          var current = SessionStatus.waiting;
          final vm = ReceivePageVm(
            sessionId: 'reused-id',
            status: SessionStatus.waiting,
            sender: _sender,
            showSenderInfo: true,
            files: const [_file],
            message: detail == 'inline verify' ? 'fixture' : null,
            isCurrentRequest: () => live,
            readCurrentStatus: () => current,
            onAccept: () => accepted++,
            onDecline: () => declined++,
            onClose: () => closed++,
          );
          late NavigatorState navigator;
          late ModalRoute<dynamic> route;
          late VoidCallback action;
          if (host == 'standalone') {
            navigator = await mountOwnedReceiveRoute(tester, vm);
            route = ModalRoute.of(tester.element(find.byType(ReceivePage)))!;
            final label = detail == 'options' ? t.receiveOptionsPage.title : t.verifyPage.title;
            final type = detail == 'inline verify' ? ElevatedButton : TextButton;
            final button = tester.widget<ButtonStyleButton>(find.widgetWithText(type, label));
            action = button.onPressed!;
          } else {
            final desktop = host == 'desktop';
            await openRequest(tester, desktop: desktop, provider: ViewProvider((_) => vm));
            route = ModalRoute.of(tester.element(find.byType(desktop ? Dialog : BottomSheet)))!;
            navigator = route.navigator!;
            action = tester
                .widget<IconButton>(
                  find.byWidgetPredicate(
                    (widget) => widget is IconButton && widget.tooltip == (detail == 'options' ? t.receiveOptionsPage.title : t.verifyPage.title),
                  ),
                )
                .onPressed!;
          }
          final b = MaterialPageRoute<void>(builder: (_) => const Scaffold(body: Text('details cover B')));
          if (invalidation == 'covered') {
            unawaited(navigator.push(b));
            await tester.pumpAndSettle();
          } else if (invalidation == 'retired') {
            live = false;
          } else if (invalidation == 'cancel-before-frame') {
            current = SessionStatus.canceledBySender;
          }
          action();
          await tester.pumpAndSettle();
          if (invalidation == 'valid') {
            expect(detail == 'options' ? find.byType(ReceiveOptionsPage) : find.byType(VerifyPage), findsOneWidget);
            expect(route.isActive, isTrue);
            final routes = navigator.context.ref.read(transferPromptRoutesProvider);
            if (detail == 'options' && host != 'standalone') {
              final edit = host == 'desktop' ? find.byTooltip(t.dialogs.quickActions.title) : find.byTooltip(t.dialogs.fileNameInput.title);
              await tester.ensureVisible(edit);
              await tester.tap(edit);
              await tester.pumpAndSettle();
              expect(find.byType(host == 'desktop' ? QuickActionsDialog : FileNameInputDialog), findsOneWidget);
            }
            unawaited(navigator.push(b));
            await tester.pumpAndSettle();
            routes.retire((direction: ProgressDirection.incoming, sessionId: 'reused-id'), TransferPromptRole.receiveOptions);
            await tester.pumpAndSettle();
            expect(b.isCurrent, isTrue);
            navigator.pop();
            await tester.pumpAndSettle();
            expect(find.byType(QuickActionsDialog), findsNothing);
            expect(find.byType(FileNameInputDialog), findsNothing);
          }
          expect(invalidation == 'covered' ? b.isCurrent : route.isCurrent, isTrue);
          expect(find.byType(VerifyPage), findsNothing);
          expect(find.byType(ReceiveOptionsPage), findsNothing);
          expect(accepted, 0);
          expect(declined, 0);
          expect(closed, 0);
        });
      }
    }
  }

  for (final action in ['inline close', 'copy', 'open', 'decline', 'canceled close']) {
    for (final replaced in [false, true]) {
      testWidgets('standalone owned route delayed $action cannot affect covered B (replaced=$replaced)', (tester) async {
        var live = true;
        var clipboardWrites = 0;
        var launches = 0;
        const launcher = MethodChannel('plugins.flutter.io/url_launcher');
        tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(SystemChannels.platform, (call) async {
          if (call.method == 'Clipboard.setData') clipboardWrites++;
          return null;
        });
        tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(launcher, (call) async {
          launches++;
          return true;
        });
        addTearDown(() {
          tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(SystemChannels.platform, null);
          tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(launcher, null);
        });
        final inline = action == 'inline close' || action == 'copy' || action == 'open';
        final vm = ReceivePageVm(
          sessionId: 'same-id',
          status: action == 'canceled close' ? SessionStatus.canceledBySender : SessionStatus.waiting,
          sender: _sender,
          showSenderInfo: true,
          files: const [_file],
          message: inline ? 'https://example.org/fixture' : null,
          isCurrentRequest: () => live,
          onAccept: () {
            if (live) accepted++;
          },
          onDecline: () {
            if (live) declined++;
          },
          onClose: () {
            if (live) closed++;
          },
        );
        final navigator = await mountOwnedReceiveRoute(tester, vm);
        final actionButton = switch (action) {
          'inline close' => tester.widget<TextButton>(find.widgetWithText(TextButton, t.general.close)).onPressed!,
          'copy' => tester.widget<ElevatedButton>(find.widgetWithText(ElevatedButton, t.general.copy)).onPressed!,
          'open' => tester.widget<ElevatedButton>(find.widgetWithText(ElevatedButton, t.general.open)).onPressed!,
          'decline' => tester.widget<ElevatedButton>(find.widgetWithText(ElevatedButton, t.general.decline)).onPressed!,
          _ => tester.widget<ElevatedButton>(find.widgetWithText(ElevatedButton, t.general.close)).onPressed!,
        };
        if (replaced) live = false;
        final b = MaterialPageRoute<void>(builder: (_) => const Scaffold(body: Text('outgoing B')));
        unawaited(navigator.push(b));
        await tester.pumpAndSettle();
        actionButton();
        await tester.pumpAndSettle();
        expect(b.isCurrent, isTrue, reason: 'old standalone callback must not pop an unrelated transfer route');
        expect(find.text('outgoing B'), findsOneWidget);
        expect(accepted, 0);
        expect(declined, 0);
        expect(closed, 0);
        expect(clipboardWrites, 0);
        expect(launches, 0);
      });
    }
  }

  for (final action in ['inline close', 'copy', 'open', 'decline', 'Escape', 'canceled close', 'expired close', 'canceled Back']) {
    testWidgets('standalone owned route current $action retires only itself once', (tester) async {
      var clipboardWrites = 0;
      var launches = 0;
      const launcher = MethodChannel('plugins.flutter.io/url_launcher');
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(SystemChannels.platform, (call) async {
        if (call.method == 'Clipboard.setData') clipboardWrites++;
        return null;
      });
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(launcher, (call) async {
        launches++;
        return true;
      });
      addTearDown(() {
        tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(SystemChannels.platform, null);
        tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(launcher, null);
      });
      final inline = ['inline close', 'copy', 'open'].contains(action);
      final terminal = ['canceled close', 'expired close', 'canceled Back'].contains(action);
      final vm = ReceivePageVm(
        sessionId: 'A',
        status: action == 'expired close'
            ? SessionStatus.finishedWithErrors
            : terminal
            ? SessionStatus.canceledBySender
            : SessionStatus.waiting,
        sender: _sender,
        showSenderInfo: true,
        files: const [_file],
        message: inline ? 'https://example.org/fixture' : null,
        onAccept: () => accepted++,
        onDecline: () => declined++,
        onClose: () => closed++,
      );
      final navigator = await mountOwnedReceiveRoute(tester, vm);
      if (action == 'Escape') {
        await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      } else if (action == 'canceled Back') {
        await navigator.maybePop();
      } else {
        final label = switch (action) {
          'copy' => t.general.copy,
          'open' => t.general.open,
          'decline' => t.general.decline,
          _ => t.general.close,
        };
        await tester.tap(find.text(label));
      }
      await tester.pumpAndSettle();
      expect(find.text('retained anchor'), findsOneWidget, reason: 'closing A must preserve its preceding route');
      expect(find.byType(ReceivePage), findsNothing);
      expect(accepted, inline ? 1 : 0);
      expect(declined, !inline && !terminal ? 1 : 0);
      expect(closed, terminal ? 1 : 0);
      expect(clipboardWrites, action == 'copy' ? 1 : 0);
      expect(launches, action == 'open' ? 1 : 0);
    });
  }

  for (final action in ['copy', 'open']) {
    testWidgets('standalone owned route waits for $action result and rechecks ownership before accepting', (tester) async {
      var live = true;
      final operation = Completer<Object?>();
      var started = false;
      const launcher = MethodChannel('plugins.flutter.io/url_launcher');
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(SystemChannels.platform, (call) {
        if (call.method == 'Clipboard.setData') {
          started = true;
          return operation.future;
        }
        return Future<Object?>.value();
      });
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(launcher, (call) {
        started = true;
        return operation.future;
      });
      addTearDown(() {
        tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(SystemChannels.platform, null);
        tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(launcher, null);
      });
      final navigator = await mountOwnedReceiveRoute(
        tester,
        ReceivePageVm(
          sessionId: 'same-id',
          status: SessionStatus.waiting,
          sender: _sender,
          showSenderInfo: true,
          files: const [_file],
          message: 'https://example.org/fixture',
          isCurrentRequest: () => live,
          onAccept: () {
            if (live) accepted++;
          },
          onDecline: () {
            if (live) declined++;
          },
          onClose: () {
            if (live) closed++;
          },
        ),
      );
      await tester.tap(find.text(action == 'copy' ? t.general.copy : t.general.open));
      await tester.pumpAndSettle();
      final acceptedBeforeResult = accepted;
      final stayedUntilResult = find.byType(ReceivePage).evaluate().isNotEmpty;
      final b = MaterialPageRoute<void>(builder: (_) => const Scaffold(body: Text('replacement progress')));
      live = false;
      unawaited(navigator.push(b));
      await tester.pumpAndSettle();
      operation.complete(action == 'open' ? true : null);
      await tester.pumpAndSettle();
      expect(started, isTrue);
      expect(acceptedBeforeResult, 0, reason: 'a pending platform operation is not acceptance');
      expect(stayedUntilResult, isTrue);
      expect(b.isCurrent, isTrue);
      expect(accepted, 0);
      expect(declined, 0);
      expect(closed, 0);
    });
  }

  testWidgets('standalone owned route accepting files cannot issue a second decline when progress replaces it', (tester) async {
    late NavigatorState navigator;
    final vm = ReceivePageVm(
      sessionId: 'A',
      status: SessionStatus.waiting,
      sender: _sender,
      showSenderInfo: true,
      files: const [_file],
      message: null,
      onAccept: () {
        accepted++;
        navigator.pop();
        unawaited(navigator.push<void>(MaterialPageRoute(builder: (_) => const Scaffold(body: Text('incoming progress A')))));
      },
      onDecline: () => declined++,
      onClose: () => closed++,
    );
    navigator = await mountOwnedReceiveRoute(tester, vm);
    await tester.tap(find.text(t.general.accept));
    await tester.pumpAndSettle();
    expect(find.text('incoming progress A'), findsOneWidget);
    expect(accepted, 1);
    expect(declined, 0);
    expect(closed, 0);
  });

  testWidgets('standalone owned route rejects stale generation even when still foreground and Back may only dismiss it', (tester) async {
    var live = true;
    final navigator = await mountOwnedReceiveRoute(
      tester,
      ReceivePageVm(
        sessionId: 'reused-id',
        status: SessionStatus.waiting,
        sender: _sender,
        showSenderInfo: true,
        files: const [_file],
        message: 'fixture',
        isCurrentRequest: () => live,
        onAccept: () => accepted++,
        onDecline: () => declined++,
        onClose: () => closed++,
      ),
    );
    final close = tester.widget<TextButton>(find.widgetWithText(TextButton, t.general.close)).onPressed!;
    live = false;
    close();
    await tester.pumpAndSettle();
    expect(find.byType(ReceivePage), findsOneWidget);
    expect(accepted, 0);
    await navigator.maybePop();
    await tester.pumpAndSettle();
    expect(find.text('retained anchor'), findsOneWidget);
    expect(accepted, 0);
    expect(declined, 0);
    expect(closed, 0);
  });

  testWidgets('standalone owned route delayed callback must not dismiss a covering dialog', (tester) async {
    final navigator = await mountOwnedReceiveRoute(
      tester,
      ReceivePageVm(
        sessionId: 'A',
        status: SessionStatus.waiting,
        sender: _sender,
        showSenderInfo: true,
        files: const [_file],
        message: null,
        onAccept: () => accepted++,
        onDecline: () => declined++,
        onClose: () => closed++,
      ),
    );
    final oldDecline = tester.widget<ElevatedButton>(find.widgetWithText(ElevatedButton, t.general.decline)).onPressed!;
    unawaited(
      showDialog<void>(
        context: navigator.context,
        builder: (_) => const AlertDialog(title: Text('B confirm dialog')),
      ),
    );
    await tester.pumpAndSettle();
    oldDecline();
    await tester.pumpAndSettle();
    expect(find.text('B confirm dialog'), findsOneWidget);
    expect(declined, 0);
  });

  testWidgets('standalone owned route synchronous decision may replace its own page without popping new B', (tester) async {
    late NavigatorState navigator;
    final b = MaterialPageRoute<void>(builder: (_) => const Scaffold(body: Text('replacement B')));
    navigator = await mountOwnedReceiveRoute(
      tester,
      ReceivePageVm(
        sessionId: 'A',
        status: SessionStatus.waiting,
        sender: _sender,
        showSenderInfo: true,
        files: const [_file],
        message: null,
        onAccept: () => accepted++,
        onDecline: () {
          declined++;
          unawaited(navigator.push(b));
        },
        onClose: () => closed++,
      ),
    );
    await tester.tap(find.text(t.general.decline));
    await tester.pumpAndSettle();
    expect(b.isCurrent, isTrue);
    expect(declined, 1);
    expect(find.byType(ReceivePage, skipOffstage: false), findsNothing);
    navigator.pop();
    await tester.pumpAndSettle();
    expect(find.text('retained anchor'), findsOneWidget);
  });

  testWidgets('standalone owned route stale waiting actions do not act on the same generation after cancellation', (tester) async {
    final status = StateProvider<SessionStatus>((_) => SessionStatus.waiting);
    var clipboardWrites = 0;
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(SystemChannels.platform, (call) async {
      if (call.method == 'Clipboard.setData') clipboardWrites++;
      return null;
    });
    addTearDown(() => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(SystemChannels.platform, null));
    final provider = ViewProvider(
      (ref) => ReceivePageVm(
        sessionId: 'same-generation',
        status: ref.watch(status),
        readCurrentStatus: () => ref.read(status),
        sender: _sender,
        showSenderInfo: true,
        files: const [_file],
        message: 'fixture',
        onAccept: () {
          if (ref.read(status) == SessionStatus.waiting) accepted++;
        },
        onDecline: () {
          if (ref.read(status) == SessionStatus.waiting) declined++;
        },
        onClose: () => closed++,
        acceptLiveSelection: (_, begin) {
          if (ref.read(status) != SessionStatus.waiting) return false;
          begin();
          accepted++;
          return true;
        },
      ),
    );
    await mountOwnedReceiveRoute(tester, null, provider: provider);
    final oldCopy = tester.widget<ElevatedButton>(find.widgetWithText(ElevatedButton, t.general.copy)).onPressed!;
    final oldAccept = tester.widget<TextButton>(find.widgetWithText(TextButton, t.general.close)).onPressed!;
    final ref = tester.element(find.byType(ReceivePage)).ref;
    ref.notifier(status).setState((_) => SessionStatus.canceledBySender);
    await tester.pumpAndSettle();
    oldCopy();
    oldAccept();
    await tester.pumpAndSettle();
    expect(clipboardWrites, 0);
    expect(accepted, 0);
    expect(declined, 0);
    expect(find.text(t.receivePage.canceled), findsOneWidget);
    await tester.tap(find.widgetWithText(ElevatedButton, t.general.close));
    await tester.pumpAndSettle();
    expect(find.text('retained anchor'), findsOneWidget);
    expect(closed, 1);
  });

  testWidgets('standalone owned route stale decline cannot dismiss a newly canceled generation state', (tester) async {
    final status = StateProvider<SessionStatus>((_) => SessionStatus.waiting);
    final provider = ViewProvider(
      (ref) => ReceivePageVm(
        sessionId: 'same-generation',
        status: ref.watch(status),
        readCurrentStatus: () => ref.read(status),
        sender: _sender,
        showSenderInfo: true,
        files: const [_file],
        message: null,
        onAccept: () {},
        onDecline: () {
          if (ref.read(status) == SessionStatus.waiting) declined++;
        },
        onClose: () => closed++,
      ),
    );
    await mountOwnedReceiveRoute(tester, null, provider: provider);
    final oldDecline = tester.widget<ElevatedButton>(find.widgetWithText(ElevatedButton, t.general.decline)).onPressed!;
    tester.element(find.byType(ReceivePage)).ref.notifier(status).setState((_) => SessionStatus.canceledBySender);
    await tester.pumpAndSettle();
    oldDecline();
    await tester.pumpAndSettle();
    expect(find.text(t.receivePage.canceled), findsOneWidget);
    expect(declined, 0);
    await tester.tap(find.widgetWithText(ElevatedButton, t.general.close));
    await tester.pumpAndSettle();
    expect(find.text('retained anchor'), findsOneWidget);
    expect(closed, 1);
  });

  testWidgets('standalone owned route Back uses the same generation latest terminal even before rebuilding', (tester) async {
    final status = StateProvider<SessionStatus>((_) => SessionStatus.waiting);
    final provider = ViewProvider(
      (ref) => ReceivePageVm(
        sessionId: 'same-generation',
        status: ref.watch(status),
        readCurrentStatus: () => ref.read(status),
        sender: _sender,
        showSenderInfo: true,
        files: const [_file],
        message: null,
        onAccept: () => accepted++,
        onDecline: () => declined++,
        onClose: () => closed++,
      ),
    );
    final navigator = await mountOwnedReceiveRoute(tester, null, provider: provider);
    final ref = tester.element(find.byType(ReceivePage)).ref;
    ref.notifier(status).setState((_) => SessionStatus.canceledBySender);
    expect(ref.read(status), SessionStatus.canceledBySender);
    // The old PopScope callback is still mounted; no frame has rebuilt it.
    await navigator.maybePop();
    await tester.pumpAndSettle();
    expect(find.text('retained anchor'), findsOneWidget);
    expect(closed, 1);
    expect(declined, 0);
    expect(accepted, 0);
  });

  testWidgets('standalone expired receive closes its own route once and never a covering route', (tester) async {
    final persistence = MockPersistenceService();
    when(persistence.getFavorites()).thenReturn([]);
    final navigator = GlobalKey<NavigatorState>();
    await tester.pumpWidget(
      RefenaScope(
        overrides: [
          persistenceProvider.overrideWithValue(persistence),
          settingsProvider.overrideWithNotifier((_) => _TestSettingsService(persistence)),
          selectedReceivingFilesProvider.overrideWithNotifier((_) => _TestSelection({_file.id: _file.fileName})),
        ],
        child: MaterialApp(
          navigatorKey: navigator,
          home: Scaffold(
            body: FilledButton(
              onPressed: () => navigator.currentState!.push(
                MaterialPageRoute(
                  builder: (_) => ReceivePage(
                    ViewProvider(
                      (_) => ReceivePageVm(
                        status: SessionStatus.finishedWithErrors,
                        sender: _sender,
                        showSenderInfo: true,
                        files: const [_file],
                        message: null,
                        terminalError: 'Receive request expired',
                        onAccept: () => accepted++,
                        onDecline: () => declined++,
                        onClose: () => closed++,
                      ),
                    ),
                  ),
                ),
              ),
              child: const Text('workspace'),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('workspace'));
    await tester.pumpAndSettle();
    expect(find.textContaining(t.failures.expiredHint), findsOneWidget);
    expect(find.textContaining('Receive request expired'), findsNothing);
    final expiredButton = find.widgetWithText(ElevatedButton, t.general.close);
    expect(expiredButton, findsOneWidget);
    final delayed = tester.widget<ElevatedButton>(expiredButton).onPressed!;
    navigator.currentState!.push(MaterialPageRoute(builder: (_) => const Scaffold(body: Text('other active transfer'))));
    await tester.pumpAndSettle();
    delayed();
    await tester.pumpAndSettle();
    expect(find.text('other active transfer'), findsOneWidget);
    expect(closed, 0);
    navigator.currentState!.pop();
    await tester.pumpAndSettle();
    await tester.tap(expiredButton);
    await tester.pumpAndSettle();
    expect(find.text('workspace'), findsOneWidget);
    expect(closed, 1);
    expect(accepted, 0);
    expect(declined, 0);
  });

  testWidgets('receive options align the file controls and apply visible edits at phone size', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(360, 740);
    tester.platformDispatcher.textScaleFactorTestValue = 1.3;
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    final vm = ReceivePageVm(
      sessionId: _detailFixture.session!.sessionId,
      status: SessionStatus.waiting,
      sender: _sender,
      showSenderInfo: true,
      files: const [_file],
      message: null,
      onAccept: () {},
      onDecline: () {},
      onClose: () {},
    );
    await openRequest(
      tester,
      provider: ViewProvider((_) => vm),
      theme: getTheme(ColorMode.localsend, Colors.blue, Brightness.light, null, isTv: false),
    );
    await tester.tap(find.byTooltip(t.receiveOptionsPage.title));
    await tester.pumpAndSettle();
    final box = find.byType(CustomCheckbox);
    final edit = find.byTooltip(t.dialogs.fileNameInput.title);
    final batch = find.byTooltip(t.dialogs.quickActions.title);
    final selection = tester.element(box).ref.notifier(selectedReceivingFilesProvider);
    expect(tester.getCenter(box).dx, closeTo(tester.getCenter(find.byTooltip(t.general.reset)).dx, .5));
    expect(tester.getCenter(edit).dx, closeTo(tester.getCenter(batch).dx, .5));
    await tester.tap(edit);
    await tester.pumpAndSettle();
    expect(find.byType(BottomSheet), findsOneWidget);
    expect(find.byType(AlertDialog), findsNothing);
    await tester.enterText(find.byType(TextFormField), '');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pumpAndSettle();
    expect(find.text(t.sanitization.empty), findsOneWidget);
    expect(tester.widget<EditableText>(find.byType(EditableText)).focusNode.hasFocus, isTrue);
    expect(tester.widget<FilledButton>(find.widgetWithText(FilledButton, t.general.confirm)).onPressed, isNull);
    expect(selection.state, {_file.id: _file.fileName});
    await tester.enterText(find.byType(TextFormField), 'receipt');
    await tester.pumpAndSettle();
    expect(find.text(t.sanitization.empty), findsNothing);
    await tester.tap(find.text(t.general.confirm));
    await tester.pumpAndSettle();
    expect(selection.state, {_file.id: 'receipt.txt'});

    await tester.tap(batch);
    await tester.pumpAndSettle();
    expect(find.byType(BottomSheet), findsOneWidget);
    expect(find.byType(AlertDialog), findsNothing);
    expect(find.textContaining('1.txt'), findsOneWidget);
    await tester.enterText(find.byType(TextFormField), 'project-');
    await tester.pumpAndSettle();
    expect(find.textContaining('project-1.txt'), findsOneWidget);
    await tester.tap(find.text(t.dialogs.quickActions.random));
    await tester.pumpAndSettle();
    await tester.tap(find.text(t.dialogs.quickActions.counter));
    await tester.pumpAndSettle();
    expect(tester.widget<EditableText>(find.byType(EditableText)).controller.text, 'project-');
    tester.view.viewInsets = const FakeViewPadding(bottom: 240);
    await tester.pumpAndSettle();
    expect(tester.getBottomRight(find.text(t.general.confirm)).dy, lessThan(500));
    await tester.tap(find.text(t.general.confirm));
    await tester.pumpAndSettle();
    expect(selection.state, {_file.id: 'project-1.txt'});
    tester.view.resetViewInsets();
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip(t.general.reset));
    await tester.pumpAndSettle();
    expect(selection.state, {_file.id: _file.fileName});
    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.tap(find.text(t.general.decline));
    await tester.pumpAndSettle();
  });

  testWidgets('receive options edit only the leaf inside a dotted folder', (tester) async {
    const nested = FileDto(id: 'file-id', fileName: 'docs.v1/README', size: 25, fileType: FileType.text, hash: null, preview: null, metadata: null);
    Map<String, String>? acceptedFiles;
    final vm = ReceivePageVm(
      sessionId: _detailFixture.session!.sessionId,
      status: SessionStatus.waiting,
      sender: _sender,
      showSenderInfo: true,
      files: const [nested],
      message: null,
      acceptLiveSelection: (files, begin) {
        acceptedFiles = files;
        begin();
        return true;
      },
      onAccept: () {},
      onDecline: () {},
      onClose: () {},
    );
    await openRequest(tester, provider: ViewProvider((_) => vm));
    await tester.tap(find.byTooltip(t.receiveOptionsPage.title));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip(t.general.reset));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip(t.dialogs.fileNameInput.title));
    await tester.pumpAndSettle();
    expect(tester.widget<EditableText>(find.byType(EditableText)).controller.text, 'README');
    await tester.enterText(find.byType(TextFormField), r'other\receipt');
    await tester.pumpAndSettle();
    expect(find.text(t.sanitization.invalid), findsOneWidget);
    expect(tester.widget<FilledButton>(find.widgetWithText(FilledButton, t.general.confirm)).onPressed, isNull);
    await tester.enterText(find.byType(TextFormField), 'receipt');
    await tester.pumpAndSettle();
    await tester.tap(find.text(t.general.confirm));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip(t.dialogs.quickActions.title));
    await tester.pumpAndSettle();
    expect(find.textContaining('docs.v1/1'), findsOneWidget);
    await tester.tap(find.text(t.general.cancel));
    await tester.pumpAndSettle();
    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.tap(find.text(t.general.accept));
    await tester.pumpAndSettle();
    expect(acceptedFiles, {nested.id: 'docs.v1/receipt'});
  });

  testWidgets('an old options checkbox cannot modify a replacement receive with the same IDs', (tester) async {
    final persistence = MockPersistenceService();
    final initial = ServerState(
      alias: 'A',
      port: 53317,
      https: false,
      session: ReceiveSessionState(
        sessionId: 'same-id',
        status: SessionStatus.waiting,
        sender: _sender,
        senderAlias: _sender.alias,
        files: const {
          'file-id': ReceivingFile(file: _file, token: null, desiredName: null, path: null, savedToGallery: false, errorMessage: null),
        },
        startTime: null,
        endTime: null,
        destinationDirectory: '/synthetic-a',
        cacheDirectory: '/synthetic-cache',
        saveToGallery: false,
        createdDirectories: {},
      ),
      web: null,
    );
    final server = _OptionsServer(initial);
    var live = true;
    await tester.pumpWidget(
      RefenaScope(
        overrides: [
          persistenceProvider.overrideWithValue(persistence),
          settingsProvider.overrideWithNotifier((_) => _TestSettingsService(persistence)),
          selectedReceivingFilesProvider.overrideWithNotifier((_) => _TestSelection({_file.id: _file.fileName})),
          serverProvider.overrideWithNotifier((_) => server),
          workerConfigurationProvider.overrideWithValue(_NoWorkerConfiguration()),
          tvProvider.overrideWithValue(false),
        ],
        child: MaterialApp(
          home: ReceiveOptionsPage(
            ReceivePageVm(
              sessionId: 'same-id',
              status: SessionStatus.waiting,
              sender: _sender,
              showSenderInfo: true,
              files: const [_file],
              message: null,
              isCurrentRequest: () => live,
              onAccept: () {},
              onDecline: () {},
              onClose: () {},
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    final checkbox = find.byType(CustomCheckbox);
    expect(checkbox, findsOneWidget);
    final selection = tester.element(checkbox).ref.notifier(selectedReceivingFilesProvider);
    final delayedA = tester.widget<CustomCheckbox>(checkbox).onChanged!;
    await tester.tap(find.byTooltip(t.dialogs.fileNameInput.title));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField), 'old-edit');
    live = false;
    server.replace(
      initial.copyWith(
        alias: 'B',
        session: initial.session!.copyWith(destinationDirectory: '/synthetic-b'),
      ),
    );
    await tester.tap(find.text(t.general.confirm));
    await tester.pumpAndSettle();
    expect(selection.state, {_file.id: _file.fileName});
    selection.rename(_file.id, 'b-renamed.txt');
    delayedA(false);
    expect(selection.state, {_file.id: 'b-renamed.txt'});
    await tester.pumpAndSettle();
    expect(checkbox, findsNothing);
  });

  testWidgets('the standalone receive page uses the sender emblem without enlarging its slot', (tester) async {
    await pumpReceivePage(tester);
    final sender = find.descendant(of: find.byType(ReceivePage), matching: find.byType(TransferEmblem));
    expect(tester.getSize(sender), const Size.square(64));
  });

  testWidgets('standalone receive rejects an unknown selection rather than accepting it', (tester) async {
    await pumpReceivePage(tester);
    final page = find.byType(ReceivePage);
    final selection = tester.element(page).ref.notifier(selectedReceivingFilesProvider);
    selection.select(const FileDto(id: 'old-id', fileName: 'old.bin', size: 1, fileType: FileType.other, hash: null, preview: null, metadata: null));
    await tester.pumpAndSettle();
    await tester.tap(find.text(t.general.accept));
    await tester.pumpAndSettle();
    expect(accepted, 0);
    expect(declined, 0);
    expect(find.byType(ReceivePage), findsOneWidget);
    expect(tester.getBottomLeft(find.byType(SnackBar)).dy, lessThanOrEqualTo(tester.getTopLeft(find.text(t.general.accept)).dy));
    selection.unselect('old-id');
    await tester.pumpAndSettle();
    await tester.tap(find.text(t.general.accept));
    await tester.pumpAndSettle();
    expect(accepted, 1);
  });

  testWidgets('desktop receives over the current workspace and Enter accepts exactly once', (tester) async {
    await openRequest(tester, desktop: true);
    expect(find.text('open'), findsOneWidget);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(accepted, 1);
    expect(declined, 0);
    expect(find.byType(Dialog), findsNothing);
  });

  for (final desktop in [true, false]) {
    testWidgets('the receive ${desktop ? "dialog" : "sheet"} aligns sender, file and action columns', (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = desktop ? const Size(1180, 800) : const Size(390, 844);
      addTearDown(tester.view.reset);
      final restoring = Completer<void>();
      await openRequest(
        tester,
        desktop: desktop,
        restoreFolder: desktop ? () => restoring.future : null,
        theme: getTheme(ColorMode.localsend, Colors.blue, desktop ? Brightness.dark : Brightness.light, null, isTv: false),
      );
      final avatar = find.byType(DeviceAvatar);
      final fileIcon = find.descendant(of: find.byType(CheckboxListTile), matching: find.byType(Icon));
      final summary = find.textContaining(t.sendTab.mobile.selected(n: 1));
      final verify = find.byTooltip(t.verifyPage.title);
      final options = find.byTooltip(t.receiveOptionsPage.title);
      final checkbox = find.byType(Checkbox);
      expect(tester.getCenter(fileIcon).dx, closeTo(tester.getCenter(avatar).dx, .5));
      expect(tester.getTopLeft(find.text('hello')).dx, closeTo(tester.getTopLeft(find.text(_sender.alias)).dx, .5));
      expect(tester.getTopLeft(summary).dx, closeTo(tester.getTopLeft(find.text(t.sendTab.mobile.receive)).dx, .5));
      expect(tester.getCenter(options).dx, closeTo(tester.getCenter(verify).dx, .5));
      expect(tester.getCenter(checkbox).dx, closeTo(tester.getCenter(verify).dx, .5));
      final inset = tester.getCenter(avatar).dx - tester.getTopLeft(summary).dx;
      expect(inset, closeTo(kMinInteractiveDimension / 2, .5));
      expect(tester.getTopRight(find.byType(CheckboxListTile)).dx - tester.getCenter(checkbox).dx, closeTo(inset, .5));
      if (desktop) {
        final folder = find.text('NextBatch with a very long folder name');
        expect(tester.getCenter(find.byIcon(Symbols.folder_open_rounded)).dx, closeTo(tester.getCenter(avatar).dx, .5));
        expect(tester.getCenter(folder).dy, closeTo(tester.getCenter(find.text(t.general.accept)).dy, 1));
        expect(tester.getTopRight(folder).dx, lessThan(tester.getTopLeft(find.text(t.general.decline)).dx));
        expect(tester.widget<Text>(folder).maxLines, 1);
        await checkTransferMenu(tester, trigger: folder, item: t.sendTab.restoreFolder);
        expect(declined, 0);
        await tester.tap(folder);
        await tester.pumpAndSettle();
        expect(find.textContaining('project', findRichText: true), findsOneWidget);
        await tester.tap(find.text(t.sendTab.restoreFolder));
        await tester.pump();
        await tester.sendKeyEvent(LogicalKeyboardKey.enter);
        await tester.tap(find.text(t.general.accept));
        expect(accepted, 0);
        restoring.complete();
        await tester.pumpAndSettle();
      } else {
        tester.view.physicalSize = const Size(820, 1180);
        await tester.pumpAndSettle();
        expect(tester.getCenter(verify).dx, closeTo(tester.getCenter(checkbox).dx, .5));
        expect(tester.getCenter(avatar).dx, closeTo(tester.getCenter(fileIcon).dx, .5));
      }
      await tester.tap(find.text(t.general.decline));
      await tester.pumpAndSettle();
    }, variant: TargetPlatformVariant({desktop ? TargetPlatform.windows : TargetPlatform.android}));

    testWidgets('an expired receive request is closable and does not claim sender cancellation', (tester) async {
      await openRequest(
        tester,
        desktop: desktop,
        status: SessionStatus.finishedWithErrors,
        terminalError: 'Receive request expired while waiting for a decision',
      );
      expect(find.text(t.failures.expired), findsOneWidget);
      expect(find.text(t.failures.expiredHint), findsOneWidget);
      expect(find.textContaining('expired while waiting for a decision'), findsNothing);
      expect(find.text(t.receivePage.canceled), findsNothing);
      expect(find.text(t.general.accept), findsNothing);
      await tester.tap(find.text(t.general.close));
      await tester.pumpAndSettle();
      expect(find.byType(desktop ? Dialog : BottomSheet), findsNothing);
      expect(closed, 1);
      expect(accepted, 0);
      expect(declined, 0);
    });

    testWidgets('stale selected IDs cannot dismiss the current receive prompt', (tester) async {
      await openRequest(tester, desktop: desktop);
      final row = find.byType(CheckboxListTile);
      final selection = tester.element(row).ref.notifier(selectedReceivingFilesProvider);
      selection.select(
        const FileDto(id: 'old-id', fileName: 'old.bin', size: 1, fileType: FileType.other, hash: null, preview: null, metadata: null),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text(t.general.accept));
      await tester.pumpAndSettle();

      expect(find.byType(desktop ? Dialog : BottomSheet), findsOneWidget);
      expect(accepted, 0);
      expect(declined, 0);
      selection.unselect('old-id');
      await tester.pumpAndSettle();
      await tester.tap(find.text(t.general.accept));
      await tester.pumpAndSettle();
      expect(find.byType(desktop ? Dialog : BottomSheet), findsNothing);
      expect(accepted, 1);
      expect(declined, 0);
    });

    testWidgets('an invalid selection can still be declined without accepting it', (tester) async {
      await openRequest(tester, desktop: desktop);
      final selection = tester.element(find.byType(CheckboxListTile)).ref.notifier(selectedReceivingFilesProvider);
      selection.select(
        const FileDto(id: 'old-id', fileName: 'old.bin', size: 1, fileType: FileType.other, hash: null, preview: null, metadata: null),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text(t.general.accept));
      await tester.pumpAndSettle();
      expect(accepted, 0);
      await tester.tap(find.text(t.general.decline));
      await tester.pumpAndSettle();
      expect(find.byType(desktop ? Dialog : BottomSheet), findsNothing);
      expect(declined, 1);
      expect(accepted, 0);
    });

    testWidgets('clearing the session does not uncheck a closing receive ${desktop ? "dialog" : "sheet"}', (tester) async {
      await openRequest(tester, desktop: desktop);
      final checkbox = find.byType(CheckboxListTile);
      final selection = tester.element(checkbox).ref.notifier(selectedReceivingFilesProvider);
      await tester.tap(find.text(t.general.decline));
      await tester.pump();
      expect(declined, 1);
      selection.setFiles([]);
      await tester.pump(const Duration(milliseconds: 32));
      expect(tester.widget<CheckboxListTile>(checkbox).value, isTrue);
      await tester.pumpAndSettle();
      expect(checkbox, findsNothing);
    });

    testWidgets('copy failure stays beside the selectable message and the same request can retry (desktop=$desktop)', (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = desktop ? const Size(1180, 800) : const Size(360, 640);
      addTearDown(tester.view.reset);
      const content = 'A line of text\nwith two lines';
      var attempts = 0;
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(SystemChannels.platform, (call) async {
        if (call.method == 'Clipboard.setData' && attempts++ == 0) {
          throw PlatformException(code: 'fixture_clipboard_denied');
        }
        return null;
      });
      await openRequest(tester, desktop: desktop, message: content);
      final panel = find.byType(desktop ? Dialog : BottomSheet);
      final copy = find.text(t.general.copy);
      final source = find.text(_sender.alias);
      expect(tester.getBottomLeft(find.byType(SelectableText)).dy, lessThan(tester.getTopLeft(source).dy));
      if (desktop) {
        final sender = tester.getRect(find.widgetWithText(ListTile, _sender.alias));
        final close = tester.getRect(find.widgetWithText(TextButton, t.general.close));
        expect(close.left - sender.right, closeTo(12, .5), reason: 'Short actions must leave the remaining width to the sender');
      }
      await tester.tap(copy);
      await tester.pumpAndSettle();
      expect(find.descendant(of: panel, matching: find.text(t.failures.copy)), findsOneWidget);
      expect(find.textContaining('fixture_clipboard_denied'), findsNothing);
      expect(find.byType(SnackBar), findsNothing);
      expect(accepted, 0);
      expect(declined, 0);
      await tester.tap(copy);
      await tester.pumpAndSettle();
      expect(attempts, 2);
      expect(accepted, 1);
      expect(declined, 0);
      expect(panel, findsNothing);
    });

    testWidgets('a link opens only on request and can be copied from the ${desktop ? 'dialog' : 'sheet'}', (tester) async {
      for (final content in ['example-app:document', 'file:///sample.txt', 'https://name@example.org/']) {
        await openRequest(tester, desktop: desktop, message: content);
        expect(find.text(t.general.open), findsNothing);
        expect(find.text(t.general.copy), findsOneWidget);
        await tester.tap(find.text(t.general.close));
        await tester.pumpAndSettle();
      }
      accepted = 0;
      const url = 'https://example.org/item#receipts';
      String? copied;
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(SystemChannels.platform, (call) async {
        if (call.method == 'Clipboard.setData') copied = (call.arguments as Map)['text'] as String;
        return null;
      });
      await openRequest(tester, desktop: desktop, message: url);
      expect(find.byType(SelectableText), findsOneWidget);
      expect(find.byType(CheckboxListTile), findsNothing);
      expect(find.text(t.general.open), findsOneWidget);
      if (desktop) {
        final close = tester.getCenter(find.text(t.general.close));
        expect(tester.getCenter(find.text(t.general.open)).dy, closeTo(close.dy, .5));
      }
      expect(accepted, 0);
      await tester.tap(find.text(t.general.copy));
      await tester.pumpAndSettle();
      expect(copied, url);
      expect(accepted, 1);
      expect(declined, 0);
    });
  }

  testWidgets('a renamed file keeps its row height and suffix and reveals the full name on long press', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(360, 740);
    addTearDown(tester.view.reset);
    await openRequest(tester);

    final row = find.byType(CheckboxListTile);
    final height = tester.getSize(row).height;
    final selection = tester.element(row).ref.notifier(selectedReceivingFilesProvider);
    const stem = 'Graduation project - architectural drawings and site survey';
    const name = '$stem.PDF';
    selection.rename(_file.id, name);
    await tester.pumpAndSettle();

    expect(tester.getSize(row).height, height);
    expect(tester.getCenter(find.text('.PDF')).dy, closeTo(tester.getCenter(find.text(stem)).dy, .5));
    expect(tester.getTopRight(find.text('.PDF')).dx, lessThan(tester.getTopLeft(find.byType(Checkbox)).dx));
    await tester.longPress(find.text(stem));
    await tester.pumpAndSettle();
    expect(find.text(name, findRichText: true), findsOneWidget);
    expect(selection.state[_file.id], name);
    await tester.tap(find.text(t.general.decline));
    await tester.pumpAndSettle();
  });

  testWidgets('Escape dismisses only the desktop request and declines it once', (tester) async {
    await openRequest(tester, desktop: true);
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    expect(find.byType(Dialog), findsNothing);
    expect(find.text('open'), findsOneWidget);
    expect(accepted, 0);
    expect(declined, 1);
  });

  testWidgets('a long phone message keeps the sender and actions visible while reading', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(360, 720);
    addTearDown(tester.view.reset);
    await openRequest(tester, message: List.filled(48, 'Please review the highlighted changes.').join('\n'));
    final source = find.text(_sender.alias);
    final action = find.text(t.general.copy);
    final viewport = find.ancestor(of: find.byType(SelectableText), matching: find.byType(SingleChildScrollView)).first;
    expect(source.hitTestable(), findsOneWidget);
    expect(action.hitTestable(), findsOneWidget);
    final before = tester.getRect(source);
    final top = tester.getTopLeft(find.byType(SelectableText)).dy;
    await tester.drag(viewport, const Offset(0, -220));
    await tester.pumpAndSettle();
    expect(tester.getTopLeft(find.byType(SelectableText)).dy, lessThan(top));
    expect(tester.getRect(source), before);
    expect(action.hitTestable(), findsOneWidget);
    await tester.tap(find.text(t.general.close));
    await tester.pumpAndSettle();
    expect(declined, 0);
  });

  testWidgets('a large type link at 320 wide leaves a readable line and reachable actions', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(320, 480);
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await openRequest(tester, message: 'https://example.org/project/weekly-summary');
    final link = find.byType(SelectableText);
    final viewport = find.ancestor(of: link, matching: find.byType(SingleChildScrollView)).first;
    expect(tester.getRect(link).intersect(tester.getRect(viewport)).height, greaterThan(30));
    expect(find.text(t.general.open).hitTestable(), findsOneWidget);
    expect(find.text(t.general.copy).hitTestable(), findsOneWidget);
    await tester.tap(find.text(t.general.close));
    await tester.pumpAndSettle();
    expect(declined, 0);
  });

  testWidgets('a short receive sheet pairs files with the sender and preserves the selection on rotation', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(568, 320);
    tester.view.padding = const FakeViewPadding(top: 24, bottom: 20);
    addTearDown(tester.view.reset);
    await openRequest(tester);
    final file = find.byType(CheckboxListTile);
    final sender = find.text(_sender.alias);
    expect(tester.getTopLeft(find.byType(BottomSheet)).dy - tester.view.padding.top, greaterThanOrEqualTo(28));
    expect(file.hitTestable(), findsOneWidget);
    expect(sender.hitTestable(), findsOneWidget);
    expect(tester.getTopRight(file).dx, lessThan(tester.getTopLeft(sender).dx));
    expect(tester.getCenter(find.byType(Checkbox)).dx, closeTo(tester.getCenter(find.byTooltip(t.receiveOptionsPage.title)).dx, .5));
    expect(find.text(t.general.accept).hitTestable(), findsOneWidget);
    await tester.tap(file);
    await tester.pumpAndSettle();
    tester.view.physicalSize = const Size(360, 740);
    await tester.pumpAndSettle();
    expect(tester.getTopLeft(file).dy, greaterThan(tester.getBottomLeft(sender).dy));
    expect(tester.widget<CheckboxListTile>(file).value, isFalse);
    await tester.tap(file);
    await tester.pumpAndSettle();
    await tester.tap(find.text(t.general.accept));
    await tester.pumpAndSettle();
    expect(accepted, 1);
    expect(declined, 0);
  });

  testWidgets('Android file request requires a selection and accepts once', (tester) async {
    await openRequest(tester);
    await tester.tap(find.text('hello'));
    await tester.pumpAndSettle();
    await tester.tap(find.text(t.general.accept));
    expect(accepted, 0);
    await tester.tap(find.text('hello'));
    await tester.pumpAndSettle();
    final accept = tester.getCenter(find.text(t.general.accept));
    await tester.tapAt(accept);
    await tester.tapAt(accept);
    await tester.pumpAndSettle();
    expect(accepted, 1);
    expect(declined, 0);
  });

  for (final back in [true, false]) {
    testWidgets('Android declines exactly once via ${back ? "Back" : "the decline button"}', (tester) async {
      await openRequest(tester);
      if (back) {
        await tester.binding.handlePopRoute();
      } else {
        await tester.tap(find.text(t.general.decline));
      }
      await tester.pumpAndSettle();
      expect(find.byType(BottomSheet), findsNothing);
      expect(accepted, 0);
      expect(declined, 1);
    });
  }

  testWidgets('a canceled phone request cannot be accepted', (tester) async {
    await openRequest(tester, status: SessionStatus.canceledBySender);
    expect(find.text(t.general.accept), findsNothing);
    expect(find.text(t.receivePage.canceled), findsOneWidget);
    await tester.tap(find.text(t.general.close));
    await tester.pumpAndSettle();
    expect(accepted, 0);
    expect(declined, 0);
  });

  // A TV sends these as Android key events: the D-pad center (OK) key arrives as select.
  Future<void> press(WidgetTester tester, LogicalKeyboardKey key) async {
    await tester.sendKeyEvent(key, platform: 'android');
    await tester.pumpAndSettle();
  }

  FocusNode buttonFocus(WidgetTester tester, String label) => Focus.of(tester.element(find.text(label)));

  for (final key in [LogicalKeyboardKey.select, LogicalKeyboardKey.enter, LogicalKeyboardKey.numpadEnter]) {
    testWidgets('${key.keyLabel} accepts while no button is focused', (tester) async {
      await pumpReceivePage(tester);
      expect(buttonFocus(tester, t.general.accept).hasPrimaryFocus, isFalse);
      expect(buttonFocus(tester, t.general.decline).hasPrimaryFocus, isFalse);

      await press(tester, key);
      expect(accepted, 1);
      expect(declined, 0);
    });
  }

  testWidgets('Escape declines', (tester) async {
    await pumpReceivePage(tester);
    await press(tester, LogicalKeyboardKey.escape);
    expect(declined, 1);
    expect(accepted, 0);
  });

  testWidgets('D-pad reaches the buttons and OK presses the focused one', (tester) async {
    await pumpReceivePage(tester);

    await press(tester, LogicalKeyboardKey.arrowRight);
    expect(buttonFocus(tester, t.general.decline).hasPrimaryFocus, isTrue);

    await press(tester, LogicalKeyboardKey.arrowRight);
    expect(buttonFocus(tester, t.general.accept).hasPrimaryFocus, isTrue);

    await press(tester, LogicalKeyboardKey.select);
    expect(accepted, 1);
    expect(declined, 0);
  });

  testWidgets('OK on a focused Decline declines instead of accepting', (tester) async {
    await pumpReceivePage(tester);

    await press(tester, LogicalKeyboardKey.arrowRight);
    expect(buttonFocus(tester, t.general.decline).hasPrimaryFocus, isTrue);

    await press(tester, LogicalKeyboardKey.select);
    expect(declined, 1);
    expect(accepted, 0);
  });

  testWidgets('without a selected file, OK does not accept', (tester) async {
    await pumpReceivePage(tester, fileSelected: false);

    await press(tester, LogicalKeyboardKey.select);
    expect(accepted, 0);
  });
}
