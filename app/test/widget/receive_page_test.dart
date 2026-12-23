import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/model/persistence/color_mode.dart';
import 'package:localsend_app/model/state/settings_state.dart';
import 'package:localsend_app/pages/receive_page.dart';
import 'package:localsend_app/provider/persistence_provider.dart';
import 'package:localsend_app/provider/selection/selected_receiving_files_provider.dart';
import 'package:localsend_app/provider/settings_provider.dart';
import 'package:localsend_isolates/model/device.dart';
import 'package:localsend_isolates/model/dto/file_dto.dart';
import 'package:localsend_isolates/model/file_type.dart';
import 'package:localsend_isolates/model/session_status.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mockito/mockito.dart';
import 'package:refena_flutter/refena_flutter.dart';

import '../mocks.mocks.dart';

class _Settings extends Fake implements SettingsState {
  @override
  ColorMode get colorMode => ColorMode.system;
}

class _TestSettingsService extends SettingsService {
  _TestSettingsService(super.persistence);

  @override
  SettingsState init() => _Settings();
}

class _TestSelection extends SelectedReceivingFilesNotifier {
  final Map<String, String> files;

  _TestSelection(this.files);

  @override
  Map<String, String> init() => files;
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

void main() {
  late int accepted;
  late int declined;

  setUp(() {
    accepted = 0;
    declined = 0;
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

  Future<void> openRequest(WidgetTester tester, {bool desktop = false, String? message, SessionStatus status = SessionStatus.waiting}) async {
    final persistence = MockPersistenceService();
    when(persistence.getFavorites()).thenReturn([]);
    await tester.pumpWidget(
      RefenaScope(
        overrides: [
          persistenceProvider.overrideWithValue(persistence),
          selectedReceivingFilesProvider.overrideWithNotifier((_) => _TestSelection({_file.id: _file.fileName})),
        ],
        child: MaterialApp(
          home: Scaffold(
            body: Builder(
              builder: (context) => FilledButton(
                onPressed: () => showReceiveRequest(
                  context,
                  desktop: desktop,
                  ViewProvider(
                    (_) => ReceivePageVm(
                      status: status,
                      sender: _sender,
                      showSenderInfo: true,
                      files: const [_file],
                      message: message,
                      onAccept: () => accepted++,
                      onDecline: () => declined++,
                      onClose: () {},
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
      await openRequest(tester, desktop: desktop);
      final avatar = find.byType(CircleAvatar);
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
      expect(tester.getTopRight(find.byType(CheckboxListTile)).dx - tester.getCenter(checkbox).dx, closeTo(inset, .5));
      await tester.tap(find.text(t.general.decline));
      await tester.pumpAndSettle();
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

    testWidgets('a link opens only on request and can be copied from the ${desktop ? 'dialog' : 'sheet'}', (tester) async {
      const url = 'https://example.org/item';
      String? copied;
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(SystemChannels.platform, (call) async {
        if (call.method == 'Clipboard.setData') copied = (call.arguments as Map)['text'] as String;
        return null;
      });
      await openRequest(tester, desktop: desktop, message: url);
      expect(find.byType(SelectableText), findsOneWidget);
      expect(find.byType(CheckboxListTile), findsNothing);
      expect(find.text(t.general.open), findsOneWidget);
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
