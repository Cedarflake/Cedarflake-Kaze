import 'package:flutter_test/flutter_test.dart';
import 'package:localsend_app/config/theme.dart';
import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/model/persistence/color_mode.dart';
import 'package:localsend_app/model/persistence/favorite_device.dart';
import 'package:localsend_app/model/state/settings_state.dart';
import 'package:localsend_app/provider/favorites_provider.dart';
import 'package:localsend_app/provider/peer_registration_provider.dart';
import 'package:localsend_app/provider/persistence_provider.dart';
import 'package:localsend_app/provider/settings_provider.dart';
import 'package:localsend_app/service/network/peer_registration.dart';
import 'package:localsend_app/widget/dialogs/favorite_dialog.dart';
import 'package:localsend_app/widget/dialogs/favorite_edit_dialog.dart';
import 'package:localsend_app/widget/dialogs/transfer_sheet.dart';
import 'package:localsend_app/widget/transfer_notice.dart';
import 'package:localsend_isolates/model/device.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mockito/mockito.dart';
import 'package:refena_flutter/refena_flutter.dart';

import '../mocks.mocks.dart';

const _saved = FavoriteDevice(id: 'first', fingerprint: 'saved-peer', alias: 'Tablet', ip: '192.0.2.1', port: 53317);
const _newIp = '192.0.2.2';
const _otherIp = '192.0.2.3';

class _Settings extends Fake implements SettingsState {
  @override
  int get port => _saved.port;
}

class _SettingsService extends SettingsService {
  _SettingsService(super.persistence);

  @override
  SettingsState init() => _Settings();
}

class _Registration extends Fake implements PeerRegistrationService {
  @override
  Future<Device> identifyForFavorite({required String ip, required int port, String? expectedFingerprint}) async =>
      Device.empty.copyWith(ip: ip, port: port, alias: _saved.alias, fingerprint: ip == _otherIp ? 'other-peer' : _saved.fingerprint);
}

void main() {
  late MockPersistenceService storage;
  final editor = find.byType(FavoriteEditDialog);
  final notice = find.text(t.dialogs.favoriteEditDialog.alreadySaved);
  final confirm = find.byType(FilledButton);
  final nickname = find.byType(TextFormField).first;
  final ip = find.byType(TextFormField).at(1);
  final port = find.byType(TextFormField).last;

  Future<void> openEditor(WidgetTester tester, {bool mobile = false}) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = mobile ? const Size(360, 740) : const Size(1000, 680);
    addTearDown(tester.view.reset);
    storage = MockPersistenceService();
    when(storage.getFavorites()).thenReturn([_saved]);
    when(storage.getDeviceNicknames()).thenReturn({_saved.fingerprint: 'Study'});
    await tester.pumpWidget(
      RefenaScope(
        overrides: [
          persistenceProvider.overrideWithValue(storage),
          settingsProvider.overrideWithNotifier((_) => _SettingsService(storage)),
          peerRegistrationProvider.overrideWithValue(_Registration()),
        ],
        child: MaterialApp(
          theme: getTheme(ColorMode.localsend, Colors.blue, mobile ? Brightness.light : Brightness.dark, null, isTv: false).copyWith(
            platform: mobile ? TargetPlatform.android : TargetPlatform.windows,
          ),
          home: Builder(
            builder: (context) => TextButton(
              onPressed: () => openTransferPanel<Device>(context, const FavoritesDialog()),
              child: const Text('Open favorites'),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Open favorites'));
    await tester.pumpAndSettle();
    await tester.tap(find.text(t.dialogs.favoriteDialog.addFavorite));
    await tester.pumpAndSettle();
    await tester.enterText(ip, _newIp);
    await tester.pump();
  }

  Future<void> submit(WidgetTester tester) async {
    await tester.tap(confirm);
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  }

  testWidgets('a duplicate shows the saved name in the same editor before applying a typed replacement', (tester) async {
    await openEditor(tester);
    final route = ModalRoute.of(tester.element(editor));
    await tester.enterText(nickname, 'New study');
    final firstPress = tester.widget<FilledButton>(confirm).onPressed!;
    await submit(tester);
    expect(ModalRoute.of(tester.element(editor)), same(route));
    expect(find.byType(AlertDialog), findsOneWidget);
    expect(notice, findsOneWidget);
    expect(find.widgetWithText(FilledButton, t.general.save), findsOneWidget);
    expect(find.descendant(of: find.byType(TransferNotice), matching: find.text('Study')), findsOneWidget);
    expect(tester.widget<TextFormField>(nickname).controller!.text, 'New study');
    firstPress();
    await tester.pumpAndSettle();
    verifyNever(storage.setFavorites(any));
    verifyNever(storage.setDeviceNicknames(any));

    await submit(tester);
    expect(editor, findsNothing);
    verify(storage.setFavorites([_saved.copyWith(ip: _newIp)])).called(1);
    verify(storage.setDeviceNicknames({_saved.fingerprint: 'New study'})).called(1);
  });

  testWidgets('an address update in a single sheet retains the saved nickname through a write failure and retry', (tester) async {
    await openEditor(tester, mobile: true);
    await submit(tester);
    expect(notice, findsOneWidget);
    expect(find.byType(BottomSheet), findsOneWidget);
    expect(find.byType(AlertDialog), findsNothing);
    expect(tester.widget<TextFormField>(nickname).controller!.text, 'Study');
    when(storage.setFavorites(any)).thenAnswer((_) async => throw StateError('private fixture detail'));
    await submit(tester);
    expect(find.text(t.failures.favorite), findsOneWidget);
    expect(find.textContaining('private fixture detail'), findsNothing);
    expect(tester.widget<TextFormField>(ip).controller!.text, _newIp);
    expect(tester.element(editor).ref.read(favoritesProvider), [_saved]);
    when(storage.setFavorites(any)).thenAnswer((_) async {});
    await submit(tester);
    expect(editor, findsNothing);
    expect(tester.element(find.byType(FavoritesDialog)).ref.read(favoritesProvider), [_saved.copyWith(ip: _newIp)]);
    verifyNever(storage.setDeviceNicknames(any));
  });

  testWidgets('retrying a combined edit writes only the changes that still need saving', (tester) async {
    await openEditor(tester);
    await tester.enterText(nickname, 'Study PC');
    await submit(tester);
    final ref = tester.element(editor).ref;
    when(storage.setFavorites(any)).thenAnswer((_) async => throw StateError('storage'));
    await submit(tester);
    expect(find.text(t.failures.favorite), findsOneWidget);
    verifyNever(storage.setDeviceNicknames(any));
    expect(ref.read(favoritesProvider), [_saved]);
    when(storage.setFavorites(any)).thenAnswer((_) async {});
    when(storage.setDeviceNicknames(any)).thenAnswer((_) async => throw StateError('storage'));
    await submit(tester);
    expect(find.text(t.failures.nickname), findsOneWidget);
    expect(ref.read(favoritesProvider), [_saved.copyWith(ip: _newIp)]);
    expect(ref.read(deviceNicknamesProvider)[_saved.fingerprint], 'Study');
    clearInteractions(storage);
    when(storage.setDeviceNicknames(any)).thenAnswer((_) async {});
    await submit(tester);
    expect(editor, findsNothing);
    verifyNever(storage.setFavorites(any));
    verify(storage.setDeviceNicknames({_saved.fingerprint: 'Study PC'})).called(1);
  });

  testWidgets('changing the address invalidates the match and never gives a same-named peer the old nickname', (tester) async {
    await openEditor(tester);
    await submit(tester);
    expect(notice, findsOneWidget);
    await tester.enterText(port, '53318');
    await tester.pumpAndSettle();
    expect(notice, findsNothing);
    await submit(tester);
    expect(notice, findsOneWidget);
    final previousConfirmation = tester.widget<FilledButton>(confirm).onPressed!;
    await tester.enterText(ip, _otherIp);
    await tester.pumpAndSettle();
    expect(notice, findsNothing);
    expect(tester.widget<TextFormField>(nickname).controller!.text, isEmpty);
    previousConfirmation();
    await tester.pumpAndSettle();
    verifyNever(storage.setFavorites(any));
    await submit(tester);
    final saved = tester.element(find.byType(FavoritesDialog)).ref.read(favoritesProvider);
    expect(saved, hasLength(2));
    expect(saved.first, _saved);
    expect(saved.last.fingerprint, 'other-peer');
    expect(saved.last.alias, _saved.alias);
    expect(saved.last.port, 53318);
    verifyNever(storage.setDeviceNicknames(any));
  });

  testWidgets('canceling a duplicate leaves its saved name and address untouched', (tester) async {
    await openEditor(tester);
    await submit(tester);
    await tester.enterText(nickname, 'Draft');
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(editor, findsNothing);
    expect(find.byType(FavoritesDialog), findsOneWidget);
    verifyNever(storage.setFavorites(any));
    verifyNever(storage.setDeviceNicknames(any));
  });

  testWidgets('a stale confirmation cannot overwrite a removed and re-added favorite with the same fingerprint', (tester) async {
    await openEditor(tester);
    await submit(tester);
    await tester.enterText(nickname, 'Draft');
    final ref = tester.element(find.byType(MaterialApp)).ref;
    await ref.redux(favoritesProvider).dispatchAsync(RemoveFavoriteAction(deviceFingerprint: _saved.fingerprint));
    final replacement = _saved.copyWith(id: 'replacement');
    await ref.redux(favoritesProvider).dispatchAsync(AddFavoriteAction(replacement));
    await tester.pumpAndSettle();
    clearInteractions(storage);
    await submit(tester);
    expect(editor, findsNothing);
    expect(ref.read(favoritesProvider), [replacement]);
    verifyNever(storage.setFavorites(any));
    verifyNever(storage.setDeviceNicknames(any));
  });
}
