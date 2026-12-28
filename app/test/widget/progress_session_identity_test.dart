import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:localsend_app/feature/transfer/application/session_commands.dart';
import 'package:localsend_app/feature/transfer/application/transfer_feedback.dart';
import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/model/state/send/send_session_state.dart';
import 'package:localsend_app/model/state/send/sending_file.dart';
import 'package:localsend_app/model/state/server/receive_session_state.dart';
import 'package:localsend_app/model/state/server/receiving_file.dart';
import 'package:localsend_app/model/state/server/server_state.dart';
import 'package:localsend_app/model/state/settings_state.dart';
import 'package:localsend_app/model/transport/worker_configuration.dart';
import 'package:localsend_app/pages/progress_page.dart';
import 'package:localsend_app/pages/transfer/router_transfer_presentation.dart';
import 'package:localsend_app/provider/favorites_provider.dart';
import 'package:localsend_app/provider/file_transfer_provider.dart';
import 'package:localsend_app/provider/network/send_provider.dart';
import 'package:localsend_app/provider/network/server/server_provider.dart';
import 'package:localsend_app/provider/settings_provider.dart';
import 'package:localsend_app/provider/transport_provider.dart';
import 'package:localsend_app/util/ui/transfer_prompt_routes.dart';
import 'package:localsend_app/widget/dialogs/cancel_session_dialog.dart';
import 'package:localsend_app/widget/dialogs/open_file_dialog.dart';
import 'package:localsend_app/widget/transfer_activity.dart';
import 'package:localsend_app/widget/transfer_estimate.dart';
import 'package:localsend_isolates/model/device.dart';
import 'package:localsend_isolates/model/dto/file_dto.dart';
import 'package:localsend_isolates/model/file_status.dart';
import 'package:localsend_isolates/model/file_type.dart';
import 'package:localsend_isolates/model/session_status.dart';
import 'package:material_ui/material_ui.dart';
import 'package:refena_flutter/addons.dart';
import 'package:refena_flutter/refena_flutter.dart';
import 'package:routerino/routerino.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

import '../mocks.mocks.dart';

FileDto _file(String name, String id, {int size = 1}) =>
    FileDto(id: id, fileName: name, size: size, fileType: FileType.other, hash: null, preview: null, metadata: null);

ReceiveSessionState _incoming(String id, {String fileId = 'incoming-file', SessionStatus status = SessionStatus.sending, int size = 1}) {
  final file = _file('$id.bin', fileId, size: size);
  return ReceiveSessionState(
    sessionId: id,
    status: status,
    sender: Device.empty,
    senderAlias: id,
    files: {file.id: ReceivingFile(file: file, token: 'fixture', desiredName: file.fileName, path: null, savedToGallery: false, errorMessage: null)},
    startTime: null,
    endTime: null,
    destinationDirectory: 'fixture',
    cacheDirectory: 'fixture-cache',
    saveToGallery: false,
    createdDirectories: {},
  );
}

SendSessionState _outgoing(String id, {SessionStatus status = SessionStatus.sending, int size = 1}) {
  final file = _file('$id.bin', 'outgoing-file', size: size);
  return SendSessionState(
    sessionId: id,
    remoteSessionId: 'fixture-remote',
    background: false,
    status: status,
    target: Device.empty,
    files: {file.id: SendingFile(file: file, token: 'fixture', thumbnail: null, asset: null, path: null, bytes: null, errorMessage: null)},
    hashedFileCount: 1,
    startTime: null,
    endTime: null,
    sendingTasks: [],
  );
}

class _ScreenLock extends Fake implements WakelockPlusWindowsPlugin {
  final changes = <bool>[];

  @override
  Future<void> toggle({required bool enable}) async => changes.add(enable);
}

class _Settings extends Fake implements SettingsState {
  _Settings(this.autoFinish);
  @override
  final bool autoFinish;
  @override
  String get alias => 'fixture';
  @override
  int get port => 53317;
  @override
  bool get https => true;
}

class _SettingsService extends SettingsService {
  _SettingsService(this.autoFinish) : super(MockPersistenceService());
  final bool autoFinish;
  @override
  SettingsState init() => _Settings(autoFinish);
}

class _Names extends DeviceNicknames {
  @override
  Map<String, String> init() => const {};
}

class _Config extends Fake implements WorkerConfiguration {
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

class _Server extends ServerService {
  _Server(this.initial);
  final ReceiveSessionState? initial;
  final canceled = <String>[];
  final closed = <String>[];
  @override
  ServerState init() => ServerState(alias: 'fixture', port: 53317, https: true, session: initial, web: null);
  void show(ReceiveSessionState? value) => state = state!.copyWith(session: value);
  @override
  void cancelSession(String sessionId) {
    if (state?.session?.sessionId != sessionId) return;
    canceled.add(state!.session!.sessionId);
    show(null);
  }

  @override
  void closeSession(String sessionId) {
    if (state?.session?.sessionId != sessionId) return;
    closed.add(state!.session!.sessionId);
    show(null);
  }
}

class _Sender extends SendNotifier {
  _Sender(this.initial);
  final Map<String, SendSessionState> initial;
  final canceled = <String>[];
  final closed = <String>[];
  final retries = <(String, SendingFile)>[];

  void show(SendSessionState session) => state = {...state, session.sessionId: session};

  @override
  Future<void> retryFile({required String sessionId, required SendingFile file}) async => retries.add((sessionId, file));

  @override
  Map<String, SendSessionState> init() => initial;

  @override
  void cancelSession(String sessionId) {
    canceled.add(sessionId);
    state = {...state}..remove(sessionId);
  }

  @override
  void closeSession(String sessionId) {
    closed.add(sessionId);
    state = {...state}..remove(sessionId);
  }
}

Future<RefenaContainer> _mount(
  WidgetTester tester,
  _Server server,
  _Sender sender,
  String id,
  ProgressDirection direction, {
  bool autoFinish = false,
  bool openInitial = true,
}) async {
  debugDefaultTargetPlatformOverride = TargetPlatform.android;
  addTearDown(() => debugDefaultTargetPlatformOverride = null);
  final ref = RefenaContainer(
    overrides: [
      deviceNicknamesProvider.overrideWithNotifier((_) => _Names()),
      serverProvider.overrideWithNotifier((_) => server),
      sendProvider.overrideWithNotifier((_) => sender),
      fileTransferProvider.overrideWithNotifier(
        (_) => FileTransferNotifier(elapsedMilliseconds: () => tester.binding.clock.now().millisecondsSinceEpoch),
      ),
      settingsProvider.overrideWithNotifier((_) => _SettingsService(autoFinish)),
      workerConfigurationProvider.overrideWithValue(_Config()),
    ],
  );
  addTearDown(ref.disposeContainer);
  ref.notifier(serverProvider);
  ref.notifier(sendProvider);
  await tester.pumpWidget(
    RefenaScope.withContainer(
      container: ref,
      ownsContainer: false,
      child: MaterialApp(
        navigatorKey: ref.read(navigationProvider).key,
        theme: ThemeData(platform: TargetPlatform.android),
        home: Scaffold(
          body: Builder(
            builder: (context) => TextButton(
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => ProgressPage(showAppBar: true, closeSessionOnClose: true, sessionId: id, direction: direction),
                ),
              ),
              child: const Text('open progress'),
            ),
          ),
        ),
      ),
    ),
  );
  if (openInitial) {
    await tester.tap(find.text('open progress'));
    await tester.pumpAndSettle();
  }
  return ref;
}

void main() {
  testWidgets('multi-send keeps the screen awake until the last upload ends without closing background results', (tester) async {
    final original = wakelockPlusPlatformInstance;
    final lock = _ScreenLock();
    wakelockPlusPlatformInstance = lock;
    addTearDown(() => wakelockPlusPlatformInstance = original);
    final sender = _Sender({});
    final ref = await _mount(tester, _Server(null), sender, 'A', ProgressDirection.outgoing, openInitial: false, autoFinish: true);
    debugDefaultTargetPlatformOverride = TargetPlatform.linux;
    await tester.pumpWidget(
      RefenaScope.withContainer(
        container: ref,
        ownsContainer: false,
        child: const TransferMonitor(child: SizedBox.shrink()),
      ),
    );
    final first = _outgoing('A').copyWith(background: true);
    final second = _outgoing('B').copyWith(background: true);
    sender.show(first.copyWith(status: SessionStatus.waiting));
    await tester.pump();
    expect(lock.changes, isEmpty);
    sender.show(first);
    sender.show(second);
    await tester.pump();
    expect(lock.changes, [true]);
    sender.show(first.copyWith(status: SessionStatus.finished));
    await tester.pump();
    await tester.pump(const Duration(seconds: 4));
    expect(lock.changes, [true]);
    expect(sender.closed, isEmpty);
    sender.show(second.copyWith(status: SessionStatus.canceledByReceiver));
    await tester.pump();
    expect(lock.changes, [true, false]);
  });

  testWidgets('workspace receive estimates expire three seconds after actual growth without rebuilding the list', (tester) async {
    const id = 'incoming-A';
    const file = 'incoming-file';
    final incoming = _incoming(id, size: 4000000).copyWith(startTime: DateTime.now().millisecondsSinceEpoch - 2000);
    final server = _Server(incoming);
    final ref = await _mount(tester, server, _Sender({}), id, ProgressDirection.incoming, openInitial: false);
    Navigator.of(tester.element(find.text('open progress'))).push(
      MaterialPageRoute<void>(
        builder: (context) => Scaffold(
          body: CustomScrollView(slivers: [TransferSection(receive: context.watch(serverProvider)!.session)]),
        ),
      ),
    );
    await tester.pumpAndSettle();
    final progress = ref.notifier(fileTransferProvider);
    void report(double value) => progress.setProgress(sessionId: id, fileId: file, progress: value);
    final speedAndEta = find.textContaining('/s · ');
    progress.beginFile(sessionId: id, fileId: file, size: 4000000);
    report(0.25);
    await tester.pump();
    expect(speedAndEta, findsOneWidget);
    await tester.pump(const Duration(seconds: 2));
    report(0.5);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    report(0.25);
    report(0.5);
    report(0.5);
    progress
      ..beginFile(sessionId: 'other', fileId: file, size: 1500000)
      ..setProgress(sessionId: 'other', fileId: file, progress: 1)
      ..beginFile(sessionId: id, fileId: 'empty', size: 0)
      ..setProgress(sessionId: id, fileId: 'empty', progress: 1);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 2499));
    expect(speedAndEta, findsOneWidget);
    final row = tester.widget<ListTile>(find.byType(ListTile).last);
    final bar = tester.widget<LinearProgressIndicator>(find.byType(LinearProgressIndicator));
    await tester.pump(const Duration(milliseconds: 1));
    expect(find.text('2.0 MB / 4.0 MB'), findsOneWidget);
    expect(find.textContaining('/s'), findsNothing);
    expect(tester.widget<ListTile>(find.byType(ListTile).last), same(row));
    expect(tester.widget<LinearProgressIndicator>(find.byType(LinearProgressIndicator)), same(bar));
    expect(bar.value, 0.5);
    await tester.pump(const Duration(minutes: 1));
    report(0.5);
    await tester.pump();
    expect(speedAndEta, findsNothing);
    report(0.75);
    await tester.pump();
    expect(speedAndEta, findsOneWidget);

    progress.beginReceive(sessionId: id, fileIds: [file]);
    server.show(incoming.copyWith(batchId: 'next', attemptId: 'next'));
    await tester.pump();
    expect(progress.timeSinceProgress(id), isNull);
    expect(find.text('0 B / 4.0 MB'), findsOneWidget);
    await tester.pump(const Duration(seconds: 1));
    progress.beginFile(sessionId: id, fileId: file, size: 4000000);
    report(0.25);
    await tester.pump();
    await tester.pump(const Duration(seconds: 2));
    expect(speedAndEta, findsOneWidget);
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 4));
    expect(tester.takeException(), isNull);
  });

  testWidgets('standalone send hides stalled estimates and retries wait for new progress despite completed siblings', (tester) async {
    const id = 'outgoing-A';
    const file = 'outgoing-file';
    final initial = _outgoing(id, size: 4000000);
    final sibling = initial.files[file]!.copyWith(file: _file('done.bin', 'done', size: 1000000));
    final start = DateTime.now().millisecondsSinceEpoch - 5000;
    final sending = initial.copyWith(startTime: start, files: {...initial.files, 'done': sibling});
    final sender = _Sender({id: sending});
    final ref = await _mount(tester, _Server(null), sender, id, ProgressDirection.outgoing);
    await tester.tap(find.text(t.general.advanced));
    await tester.pumpAndSettle();
    final progress = ref.notifier(fileTransferProvider);
    final speed = find.textContaining('/s');
    progress
      ..setStatus(sessionId: id, fileId: 'done', status: FileStatus.finished)
      ..setProgress(sessionId: id, fileId: 'done', progress: 1)
      ..beginFile(sessionId: id, fileId: file, size: 4000000)
      ..setProgress(sessionId: id, fileId: file, progress: 0.5);
    await tester.pump();
    expect(speed, findsOneWidget);
    expect(find.text('60%'), findsNothing);
    final list = tester.widget<ListView>(find.byType(ListView));
    await tester.pump(const Duration(seconds: 3));
    expect(speed, findsNothing);
    expect(find.text('60%'), findsOneWidget);
    expect(find.text(t.progressPage.total.size(curr: '3.0 MB', n: '5.0 MB')), findsOneWidget);
    expect(tester.widget<ListView>(find.byType(ListView)), same(list));
    progress.setProgress(sessionId: id, fileId: file, progress: 0.75);
    await tester.pump();
    expect(speed, findsOneWidget);
    progress.setStatus(sessionId: id, fileId: file, status: FileStatus.failed);
    sender.show(sending.copyWith(status: SessionStatus.finishedWithErrors, endTime: start + 1000));
    await tester.pump();
    expect(speed, findsOneWidget);

    sender.show(sending.copyWith(attemptId: 'retry', endTime: start));
    progress
      ..setStatus(sessionId: id, fileId: file, status: FileStatus.queue)
      ..setProgress(sessionId: id, fileId: file, progress: 0);
    await tester.pump();
    expect(find.text(t.progressPage.total.size(curr: '1.0 MB', n: '5.0 MB')), findsOneWidget);
    expect(speed, findsNothing);
    expect(find.text('20%'), findsOneWidget);
    progress
      ..beginFile(sessionId: id, fileId: file, size: 4000000)
      ..setProgress(sessionId: id, fileId: file, progress: 0.25);
    await tester.pump();
    expect(speed, findsOneWidget);
    expect(find.text('40%'), findsNothing);
    // A checksum mismatch restarts the same file without a failed status.
    progress
      ..setProgress(sessionId: id, fileId: file, progress: 1)
      ..beginFile(sessionId: id, fileId: file, size: 4000000)
      ..setProgress(sessionId: id, fileId: file, progress: 0.25);
    await tester.pump();
    await tester.pump(const Duration(seconds: 3));
    expect(speed, findsNothing);
    progress.setProgress(sessionId: id, fileId: file, progress: 0.5);
    await tester.pump();
    expect(speed, findsOneWidget);
    // The newer file restarts, leaving only the older file's active sample.
    await tester.pump(const Duration(milliseconds: 500));
    progress
      ..beginFile(sessionId: id, fileId: 'done', size: 1000000)
      ..setProgress(sessionId: id, fileId: 'done', progress: 0.75);
    await tester.pump(const Duration(milliseconds: 2300));
    progress.setProgress(sessionId: id, fileId: file, progress: 1);
    await tester.pump(const Duration(milliseconds: 300));
    progress.beginFile(sessionId: id, fileId: file, size: 4000000);
    await tester.pump();
    expect(speed, findsOneWidget);
    await tester.pump(const Duration(milliseconds: 400));
    expect(speed, findsNothing);
    expect(find.text('15%'), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 4));
    expect(tester.takeException(), isNull);
  });

  for (final workspace in [false, true]) {
    testWidgets('progress ignores stale skipped bytes and counts completed files without a final tick, workspace=$workspace', (tester) async {
      const id = 'outgoing';
      final initial = _outgoing(id, size: 20);
      final file = initial.files.values.single;
      final session = initial.copyWith(
        files: {
          ...initial.files,
          'skip': file.copyWith(file: _file('skip.bin', 'skip', size: 1000), token: null),
        },
      );
      final ref = await _mount(tester, _Server(null), _Sender({id: session}), id, ProgressDirection.outgoing, openInitial: false);
      final progress = ref.notifier(fileTransferProvider)
        ..setStatus(sessionId: id, fileId: 'skip', status: FileStatus.skipped)
        ..setProgress(sessionId: id, fileId: 'skip', progress: 1)
        ..setProgress(sessionId: id, fileId: file.file.id, progress: 0.25);
      if (workspace) {
        Navigator.of(tester.element(find.text('open progress'))).push(
          MaterialPageRoute<void>(
            builder: (context) => Scaffold(
              body: CustomScrollView(slivers: [TransferSection(send: context.watch(sendProvider)[id])]),
            ),
          ),
        );
      } else {
        await tester.tap(find.text('open progress'));
      }
      await tester.pumpAndSettle();
      TransferEstimate estimate() => tester.widget<TransferEstimate>(find.byType(TransferEstimate));
      expect((estimate().bytes, estimate().totalBytes), (5, 20));
      progress.setStatus(sessionId: id, fileId: file.file.id, status: FileStatus.finished);
      await tester.pump();
      expect((estimate().bytes, estimate().totalBytes), (20, 20));
    });

    testWidgets('a retry appears only for a settled failed file with a valid request, workspace=$workspace', (tester) async {
      const id = 'outgoing-A';
      final failed = _outgoing(id, status: SessionStatus.finishedWithErrors);
      final file = failed.files.values.single;
      final sender = _Sender({
        id: failed.copyWith(sendingTasks: [SendingTask(taskId: 1)]),
      });
      final ref = await _mount(tester, _Server(null), sender, id, ProgressDirection.outgoing, openInitial: !workspace);
      if (workspace) {
        final navigator = Navigator.of(tester.element(find.text('open progress')));
        navigator.push(
          MaterialPageRoute<void>(
            builder: (context) => Scaffold(
              body: CustomScrollView(slivers: [TransferSection(send: context.watch(sendProvider)[id], showSummary: false)]),
            ),
          ),
        );
        await tester.pumpAndSettle();
      }
      final progress = ref.notifier(fileTransferProvider);
      final retry = find.byTooltip(t.progressPage.retry);
      progress.setStatus(sessionId: id, fileId: file.file.id, status: FileStatus.failed);
      await tester.pumpAndSettle();
      expect(retry, findsNothing);
      sender.show(failed.copyWith(files: {file.file.id: file.copyWith(token: null)}));
      await tester.pumpAndSettle();
      expect(retry, findsNothing);
      sender.show(failed);
      await tester.pumpAndSettle();
      expect(retry, findsOneWidget);
      await tester.tap(retry);
      expect(sender.retries.single.$1, id);
      expect(sender.retries.single.$2, same(file));
      progress.setStatus(sessionId: id, fileId: file.file.id, status: FileStatus.finished);
      await tester.pumpAndSettle();
      expect(retry, findsNothing);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('standalone outgoing route shows only its own file while another device sends incoming', (tester) async {
    final server = _Server(_incoming('incoming-B'));
    final sender = _Sender({'outgoing-A': _outgoing('outgoing-A')});
    await _mount(tester, server, sender, 'outgoing-A', ProgressDirection.outgoing);
    expect(find.text('outgoing-A.bin'), findsOneWidget);
    expect(find.text('incoming-B.bin'), findsNothing);
    expect(find.text(t.progressPage.titleSending), findsOneWidget);
    expect(tester.takeException(), isNull);
    await tester.tap(find.text(t.general.cancel));
    await tester.pumpAndSettle();
    await tester.tap(find.descendant(of: find.byType(CancelSessionDialog), matching: find.text(t.general.stop)));
    await tester.pumpAndSettle();
    expect(sender.canceled, ['outgoing-A']);
    expect(server.canceled, isEmpty);
    expect(server.closed, isEmpty);
  });

  testWidgets('cancel confirmation opened for A cannot cancel incoming B after replacement', (tester) async {
    final server = _Server(_incoming('incoming-A'));
    final sender = _Sender({});
    await _mount(tester, server, sender, 'incoming-A', ProgressDirection.incoming);
    await tester.tap(find.text(t.general.cancel));
    await tester.pumpAndSettle();
    expect(find.byType(CancelSessionDialog), findsOneWidget);
    server.show(_incoming('incoming-B'));
    await tester.pumpAndSettle();
    expect(find.byType(CancelSessionDialog), findsNothing);
    expect(find.byType(ProgressPage), findsNothing);
    expect(server.canceled, isEmpty);
    expect(server.closed, isEmpty);
    expect(tester.takeException(), isNull);
  });

  testWidgets('a retry retires the old stop sheet without dismissing an unrelated route', (tester) async {
    final original = _outgoing('outgoing-A');
    final sender = _Sender({'outgoing-A': original});
    final ref = await _mount(tester, _Server(null), sender, 'outgoing-A', ProgressDirection.outgoing);
    await tester.tap(find.text(t.general.cancel));
    await tester.pumpAndSettle();
    sender.show(original.copyWith(hashedFileCount: 0));
    await tester.pumpAndSettle();
    expect(find.byType(CancelSessionDialog), findsOneWidget);
    final navigator = ref.read(navigationProvider).key.currentState!;
    navigator.push(MaterialPageRoute<void>(builder: (_) => const Scaffold(body: Text('another route'))));
    await tester.pumpAndSettle();
    sender.show(original.copyWith(attemptId: 'retry'));
    await tester.pumpAndSettle();
    expect(find.text('another route'), findsOneWidget);
    navigator.pop();
    await tester.pumpAndSettle();
    expect(find.byType(CancelSessionDialog), findsNothing);
    expect(find.text('outgoing-A.bin'), findsOneWidget);
    expect(sender.canceled, isEmpty);
    expect(sender.closed, isEmpty);
    expect(tester.takeException(), isNull);
  });

  testWidgets('empty live progress never starts a cancellation or auto-finish timer result, and replacement preserves the upper route', (
    tester,
  ) async {
    final server = _Server(_incoming('incoming-A'));
    final sender = _Sender({'outgoing-B': _outgoing('outgoing-B')});
    final ref = await _mount(tester, server, sender, 'incoming-A', ProgressDirection.incoming, autoFinish: true);
    await tester.pump(const Duration(seconds: 4));
    expect(find.byType(ProgressPage), findsOneWidget);
    expect(find.byType(CancelSessionDialog), findsNothing);
    expect(server.closed, isEmpty);
    final navigator = ref.read(navigationProvider).key.currentState!;
    navigator.push(
      MaterialPageRoute<void>(
        builder: (_) =>
            const ProgressPage(showAppBar: true, closeSessionOnClose: true, sessionId: 'outgoing-B', direction: ProgressDirection.outgoing),
      ),
    );
    server.show(_incoming('incoming-new', fileId: 'new-id'));
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 4));
    expect(find.text('outgoing-B.bin'), findsOneWidget);
    expect(server.canceled, isEmpty);
    expect(server.closed, isEmpty);
    expect(sender.closed, isEmpty);
    expect(sender.canceled, isEmpty);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('only successful exact finished file can auto-finish its own route', (tester) async {
    final server = _Server(_incoming('incoming-A', status: SessionStatus.finished));
    final sender = _Sender({});
    final ref = await _mount(tester, server, sender, 'incoming-A', ProgressDirection.incoming, autoFinish: true);
    for (var i = 0; i < 4; i++) {
      await tester.pump(const Duration(seconds: 1));
    }
    expect(server.closed, isEmpty);
    ref.notifier(fileTransferProvider).setStatus(sessionId: 'incoming-A', fileId: 'incoming-file', status: FileStatus.finished);
    for (var i = 0; i < 4; i++) {
      await tester.pump(const Duration(seconds: 1));
    }
    await tester.pumpAndSettle();
    expect(server.closed, ['incoming-A']);
    expect(server.canceled, isEmpty);
    expect(find.text('open progress'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('retiring a waiting route removes only the exact direction and ID below another session', (tester) async {
    final routes = TransferPromptRoutes();
    final navigatorKey = GlobalKey<NavigatorState>();
    await tester.pumpWidget(
      MaterialApp(
        navigatorKey: navigatorKey,
        home: const Scaffold(body: Text('root')),
      ),
    );
    final context = navigatorKey.currentContext!;
    const a = (direction: ProgressDirection.incoming, sessionId: 'same-id');
    const b = (direction: ProgressDirection.outgoing, sessionId: 'same-id');
    final first = routes.push(context, a, TransferPromptRole.waiting, () => const Scaffold(body: Text('prompt-A')));
    await tester.pumpAndSettle();
    final second = routes.push(context, b, TransferPromptRole.waiting, () => const Scaffold(body: Text('prompt-B')));
    await tester.pumpAndSettle();
    routes.retire(a, TransferPromptRole.waiting);
    await tester.pumpAndSettle();
    await first;
    expect(find.text('prompt-B'), findsOneWidget);
    navigatorKey.currentState!.pop();
    await tester.pumpAndSettle();
    await second;
    expect(find.text('root'), findsOneWidget);
  });
  testWidgets('quick-receive A completion leaves an upper outgoing B route current', (tester) async {
    final server = _Server(_incoming('incoming-A'));
    final sender = _Sender({'outgoing-B': _outgoing('outgoing-B')});
    final ref = await _mount(tester, server, sender, 'incoming-A', ProgressDirection.incoming, openInitial: false);
    final previousKey = Routerino.navigatorKey;
    Routerino.navigatorKey = ref.read(navigationProvider).key;
    addTearDown(() => Routerino.navigatorKey = previousKey);
    final presentation = RouterTransferPresentation(ref);
    presentation.showQuickReceiveProgress('incoming-A');
    await tester.pumpAndSettle();
    expect(find.text('incoming-A.bin'), findsOneWidget);
    final navigator = Routerino.navigatorKey.currentState!;
    final b = MaterialPageRoute<void>(
      builder: (_) => const ProgressPage(
        showAppBar: true,
        closeSessionOnClose: true,
        sessionId: 'outgoing-B',
        direction: ProgressDirection.outgoing,
      ),
    );
    navigator.push(b);
    await tester.pumpAndSettle();
    expect(b.isCurrent, isTrue);
    expect(find.text('outgoing-B.bin'), findsOneWidget);
    server.show(null); // A's exact owner retired after publication.
    try {
      presentation.showReceiveCompletion(
        const ReceiveCompletion(
          sessionId: 'incoming-A',
          inline: false,
          senderAlias: 'fixture sender A',
          fileCount: 1,
          destinationDirectory: 'fixture',
          filePath: 'fixture/received-A.bin',
          fileName: 'incoming-A.bin',
          fileType: FileType.other,
          savedToGallery: false,
        ),
      );
      // Assert immediately, before a wrongly-pushed HomePage could build its
      // production startup dependencies in this isolated route fixture.
      expect(b.isCurrent, isTrue);
      await tester.pumpAndSettle();
      expect(find.text('outgoing-B.bin'), findsOneWidget);
      expect(find.byType(OpenFileDialog), findsNothing);
      expect(find.byType(SnackBarAction), findsOneWidget);
      expect(sender.closed, isEmpty);
      expect(sender.canceled, isEmpty);
    } finally {
      await tester.pumpWidget(const SizedBox());
    }
  });
  testWidgets('top quick-receive A retires its route and retains the existing timed open prompt over the original home', (tester) async {
    final server = _Server(_incoming('incoming-A'));
    final sender = _Sender({});
    final ref = await _mount(tester, server, sender, 'incoming-A', ProgressDirection.incoming, openInitial: false);
    final previousKey = Routerino.navigatorKey;
    Routerino.navigatorKey = ref.read(navigationProvider).key;
    addTearDown(() => Routerino.navigatorKey = previousKey);
    final presentation = RouterTransferPresentation(ref);
    presentation.showQuickReceiveProgress('incoming-A');
    await tester.pumpAndSettle();
    expect(find.text('incoming-A.bin'), findsOneWidget);
    server.show(null);
    presentation.showReceiveCompletion(
      const ReceiveCompletion(
        sessionId: 'incoming-A',
        inline: false,
        senderAlias: 'fixture sender A',
        fileCount: 1,
        destinationDirectory: 'fixture',
        filePath: 'fixture/received-A.bin',
        fileName: 'incoming-A.bin',
        fileType: FileType.other,
        savedToGallery: false,
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byType(ProgressPage), findsNothing);
    expect(find.byType(OpenFileDialog), findsOneWidget);
    expect(find.text('open progress'), findsOneWidget);
    expect(sender.closed, isEmpty);
    expect(sender.canceled, isEmpty);
    // Do not trigger any open/reveal action against a synthetic path.
    await tester.pumpWidget(const SizedBox());
  });
}
