import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart' show MethodChannel;
import 'package:flutter_test/flutter_test.dart';
import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/model/cross_file.dart';
import 'package:localsend_app/model/persistence/favorite_device.dart';
import 'package:localsend_app/model/transport/peer_transport.dart';
import 'package:localsend_app/pages/tabs/transfer_workspace.dart';
import 'package:localsend_app/provider/favorites_provider.dart';
import 'package:localsend_app/provider/network/nearby_devices_provider.dart';
import 'package:localsend_app/provider/network/send_provider.dart';
import 'package:localsend_app/provider/selection/desktop_recipient_provider.dart';
import 'package:localsend_app/provider/selection/selected_sending_files_provider.dart';
import 'package:localsend_app/provider/share_intake_provider.dart';
import 'package:localsend_app/service/network/peer_registration.dart';
import 'package:localsend_app/util/native/channel/android_channel.dart';
import 'package:localsend_app/widget/animations/kaze_motion.dart';
import 'package:localsend_app/widget/dialogs/address_input_dialog.dart';
import 'package:localsend_app/widget/dialogs/favorite_edit_dialog.dart';
import 'package:localsend_app/widget/dialogs/recipient_picker.dart';
import 'package:localsend_isolates/constants.dart';
import 'package:localsend_isolates/model/device.dart';
import 'package:localsend_isolates/model/file_type.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mockito/mockito.dart';
import 'package:refena_flutter/refena_flutter.dart';

import '../mocks.mocks.dart';
import 'native_transfer_test.dart' show workspaceFixture;

final _mac = Device.empty.copyWith(alias: '书房电脑', ip: '192.168.1.12', port: defaultPort, fingerprint: 'study', https: true);
final _phone = _mac.copyWith(alias: '山茶', ip: '192.168.1.23', fingerprint: 'phone', deviceType: DeviceType.mobile, deviceModel: 'Redmi K80');
final _laptop = _mac.copyWith(alias: '旅行笔记本', ip: '192.168.1.32', fingerprint: 'laptop', port: 53518);
final _other = _mac.copyWith(alias: '客厅平板', ip: '192.168.1.58', fingerprint: 'pad', deviceType: DeviceType.mobile);
final _extra = _mac.copyWith(alias: '工作室', ip: '192.168.1.66', fingerprint: 'office', port: 54969);
final _saved = [
  for (final device in [_mac, _laptop, _phone])
    FavoriteDevice(id: device.fingerprint, fingerprint: device.fingerprint, ip: device.ip!, port: device.port, alias: device.alias),
];
final _files = [
  for (final (name, size) in [('周末行程.pdf', 1283550), ('山间散步.zip', 8203000), ('开支明细.xlsx', 93500)])
    CrossFile(
      name: name,
      size: size,
      fileType: FileType.other,
      path: null,
      bytes: null,
      thumbnail: null,
      asset: null,
      lastModified: null,
      lastAccessed: null,
    ),
];

class _RecordingSender extends SendNotifier {
  final recipients = <Device>[];

  @override
  Future<void> startSession({
    required Device target,
    required List<CrossFile> files,
    required bool background,
    ValueChanged<String>? onSessionCreated,
    ValueChanged<String>? onDelivered,
  }) async {
    recipients.add(target);
  }
}

class _Peers extends Fake implements PeerTransport {
  final sender = _RecordingSender();
  Device? reply = _laptop;
  Completer<void>? gate;
  final calls = <(String, int, String?)>[];
  final answers = <String, Device?>{};

  @override
  Future<Device> register({
    required Device sender,
    required String ip,
    required int port,
    required bool https,
    required String? expectedFingerprint,
    required String mismatchMessage,
  }) async {
    calls.add((ip, port, expectedFingerprint));
    await gate?.future;
    final result = answers.containsKey(ip) ? answers[ip] : reply;
    if (result == null) throw StateError('connection refused');
    if (expectedFingerprint != null && result.fingerprint != expectedFingerprint) throw StateError(mismatchMessage);
    return result.copyWith(ip: ip, port: port, https: https);
  }
}

Future<Ref> _mount(
  WidgetTester tester,
  Size size,
  _Peers transport, {
  Brightness brightness = Brightness.dark,
  AppLocale locale = AppLocale.zhCn,
  List<Device>? live,
  List<FavoriteDevice>? saved,
  bool draft = false,
  double scale = 1,
  List<String> selected = const [],
  bool animations = false,
}) async {
  tester.view.devicePixelRatio = 1;
  tester.view.physicalSize = size;
  addTearDown(tester.view.reset);
  final previousLocale = LocaleSettings.currentLocale;
  await tester.runAsync(() => LocaleSettings.setLocale(locale));
  addTearDown(() => LocaleSettings.setLocaleSync(previousLocale));
  final persistence = MockPersistenceService();
  when(persistence.getFavorites()).thenReturn(saved ?? _saved);
  when(persistence.getDeviceNicknames()).thenReturn({'phone': '我的手机'});
  final service = PeerRegistrationService(
    https: () => true,
    sender: () => Device.empty.copyWith(fingerprint: 'local'),
    transport: () => transport,
  );
  await tester.pumpWidget(
    workspaceFixture(
      defaultTargetPlatform,
      [],
      peers: live ?? [_other, _phone, _mac],
      preferences: persistence,
      brightness: brightness,
      registration: service,
      rememberedRecipients: selected,
      sender: transport.sender,
      scale: scale,
      animations: animations,
    ),
  );
  await tester.pumpAndSettle();
  final home = tester.element(find.byType(TransferWorkspace));
  final ref = home.ref;
  if (draft) {
    ref.redux(selectedSendingFilesProvider).dispatch(RestoreSelectionAction(_files));
    await tester.pumpAndSettle();
  }
  return ref;
}

void _setLive(Ref ref, List<Device> devices) {
  final nearby = ref.redux(nearbyDevicesProvider);
  nearby.dispatch(InvalidateNetworkDevices());
  for (final d in devices) {
    nearby.dispatch(RegisterDeviceAction(d));
  }
}

Future<void> _tap(WidgetTester tester, Finder target) async {
  await tester.ensureVisible(target);
  await tester.pumpAndSettle();
  await tester.tap(target);
  await tester.pumpAndSettle();
}

Finder _notification(String text) => find.descendant(of: find.byType(SnackBar), matching: find.textContaining(text));

Finder get _disclosure => find.byKey(const ValueKey('show-unavailable-favorites'));
Finder get _refresh => find.byKey(const ValueKey('refresh-unavailable-favorites'));
Finder _status(String text) => find.descendant(of: _disclosure, matching: find.textContaining(text));
Finder _details(String text) =>
    find.descendant(of: _disclosure, matching: find.byWidgetPredicate((widget) => widget is Tooltip && widget.message == text));

Future<void> _settleNotice(WidgetTester tester) async {
  await tester.pump(const Duration(milliseconds: 500));
  await tester.pumpAndSettle();
}

Future<void> _shareText(WidgetTester tester, Ref ref) async {
  const channel = MethodChannel('org.localsend.localsend_app/localsend');
  final messenger = tester.binding.defaultBinaryMessenger;
  messenger.setMockMethodCallHandler(channel, (call) async => call.method == 'beginShareSend' ? true : null);
  addTearDown(() => messenger.setMockMethodCallHandler(channel, null));
  await ref.global.dispatchAsync(HandleAndroidShareAction(AndroidShare.fromMap({'text': 'Shared text', 'files': [], 'skipped': 0})));
  await tester.pumpAndSettle();
}

void main() {
  const desktop = TargetPlatformVariant({TargetPlatform.windows});
  const mobile = TargetPlatformVariant({TargetPlatform.android});

  testWidgets('reconnect failures merge without moving other favorites or queuing extra notices', (tester) async {
    final transport = _Peers()..reply = null;
    final phone = defaultTargetPlatform == TargetPlatform.android;
    await _mount(tester, phone ? const Size(390, 844) : const Size(1176, 720), transport, live: [_other]);
    final last = find.byKey(const ValueKey('reconnect-phone'));
    final top = tester.getTopLeft(last);
    expect(find.byType(SnackBar), findsNothing);
    await tester.tap(find.text(_mac.alias));
    await tester.pump();
    expect(tester.getTopLeft(last), top);
    await tester.pump(const Duration(milliseconds: 180));
    await tester.tap(find.text(_laptop.alias));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 250));
    expect(find.byType(SnackBar), findsNothing);
    await _settleNotice(tester);
    final notice = find.byType(SnackBar);
    final original = tester.element(notice);
    expect(_notification(t.favoriteDevices.reconnectFailed(n: 2)), findsOneWidget);
    expect(tester.getTopLeft(last), top);
    await _tap(tester, find.text(_laptop.alias));
    await _settleNotice(tester);
    expect(tester.element(notice), same(original));
    expect(_notification(t.favoriteDevices.reconnectFailed(n: 2)), findsOneWidget);
    await _tap(tester, last);
    await _settleNotice(tester);
    expect(tester.element(notice), same(original));
    expect(_notification(t.favoriteDevices.reconnectFailed(n: 3)), findsOneWidget);
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();
    expect(notice, findsNothing);
    expect(transport.sender.recipients, isEmpty);
  }, variant: const TargetPlatformVariant({TargetPlatform.windows, TargetPlatform.android}));

  testWidgets('a mixed refresh reports identity problems in place and keeps the picker usable', (tester) async {
    final transport = _Peers()..reply = null;
    transport.answers[_laptop.ip!] = _other;
    await _mount(tester, const Size(1176, 720), transport, draft: true, live: [_other]);
    await _tap(tester, find.widgetWithText(FilledButton, t.sendTab.chooseDevice));
    final picker = find.byType(RecipientPicker);
    final refresh = find.descendant(of: picker, matching: _refresh);
    final before = tester.getCenter(refresh);
    await _tap(tester, refresh);
    await _settleNotice(tester);
    expect(transport.calls, hasLength(3));
    expect(_status(t.failures.identity), findsOneWidget);
    expect(_details('${t.failures.identity} · ${_laptop.alias}\n${t.failures.identityHint}'), findsOneWidget);
    expect(find.byType(SnackBar), findsNothing);
    expect(tester.getCenter(refresh), before);
    await _tap(tester, find.descendant(of: picker, matching: _disclosure));
    expect(find.descendant(of: picker, matching: find.byKey(const ValueKey('reconnect-laptop'))), findsOneWidget);
    expect(picker, findsOneWidget);
    await _tap(tester, find.descendant(of: picker, matching: find.text(_other.alias)));
    expect(
      find.descendant(
        of: picker,
        matching: find.text(t.sendTab.sendTo(device: _other.alias)),
      ),
      findsOneWidget,
    );
    await tester.tapAt(const Offset(24, 24));
    await tester.pumpAndSettle();
    expect(find.byType(SnackBar), findsNothing);
    expect(picker, findsNothing);
    expect(transport.sender.recipients, isEmpty);
  }, variant: const TargetPlatformVariant({TargetPlatform.windows, TargetPlatform.android}));

  testWidgets('a system share shows a single failure by nickname and keeps the send action available', (tester) async {
    final transport = _Peers()..reply = null;
    final ref = await _mount(tester, const Size(390, 844), transport, live: [_other, _laptop, _mac]);
    await _shareText(tester, ref);
    final panel = find.byType(BottomSheet);
    Finder within(Finder child) => find.descendant(of: panel, matching: child);
    await _tap(tester, within(find.text(_mac.alias)));
    final send = within(find.widgetWithText(FilledButton, t.sendTab.sendTo(device: _mac.alias)));
    final position = tester.getTopLeft(send);
    final refresh = within(_refresh);
    final arrow = find.descendant(of: within(_disclosure), matching: find.byType(DisclosureArrow));
    final before = (tester.getRect(panel), tester.getCenter(refresh), tester.getCenter(arrow));
    await _tap(tester, refresh);
    await _settleNotice(tester);
    expect(_status('我的手机'), findsOneWidget);
    final explanation = _details('${t.failures.address} · 我的手机\n${t.failures.addressHint}');
    expect(explanation, findsOneWidget);
    expect(find.byType(SnackBar), findsNothing);
    expect((tester.getRect(panel), tester.getCenter(refresh), tester.getCenter(arrow)), before);
    expect(tester.getTopLeft(send), position);
    expect(send.hitTestable(), findsOneWidget);
    expect(transport.sender.recipients, isEmpty);
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();
    expect(explanation, findsNothing);
    expect(_status(t.favoriteDevices.offlineGroup(n: 1)), findsOneWidget);
    expect((tester.getRect(panel), tester.getCenter(refresh), tester.getCenter(arrow)), before);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.byType(SnackBar), findsNothing);
  }, variant: mobile);

  testWidgets('landscape reconnect feedback stays clear of the send controls', (tester) async {
    final transport = _Peers()..reply = null;
    await _mount(tester, const Size(844, 390), transport, draft: true, live: [_other]);
    final button = find.widgetWithText(FilledButton, t.sendTab.chooseDevice);
    final before = (tester.getRect(_disclosure), tester.getCenter(_refresh), tester.getRect(button));
    await _tap(tester, _refresh);
    await _settleNotice(tester);
    expect(_status(t.favoriteDevices.reconnectFailed(n: 3)), findsOneWidget);
    expect(find.byType(SnackBar), findsNothing);
    expect((tester.getRect(_disclosure), tester.getCenter(_refresh), tester.getRect(button)), before);
    expect(button.hitTestable(), findsOneWidget);
    await _tap(tester, button);
    expect(find.byType(RecipientPicker), findsOneWidget);
    expect(find.byType(SnackBar), findsNothing);
    expect(transport.sender.recipients, isEmpty);
  }, variant: mobile);

  testWidgets('recovery and network changes discard delayed reconnect errors', (tester) async {
    final transport = _Peers()..reply = null;
    final ref = await _mount(tester, const Size(1216, 768), transport, live: [_other]);
    await tester.tap(find.text(_laptop.alias));
    await tester.pump();
    ref.redux(nearbyDevicesProvider).dispatch(RegisterDeviceAction(_laptop));
    await _settleNotice(tester);
    expect(find.byType(SnackBar), findsNothing);
    await tester.tap(find.text(_mac.alias));
    await tester.pump();
    ref.redux(nearbyDevicesProvider).dispatch(InvalidateNetworkDevices());
    await _settleNotice(tester);
    expect(find.byType(SnackBar), findsNothing);
    expect(transport.calls, hasLength(2));
  }, variant: desktop);

  testWidgets('a pending retry suppresses the old error until the new attempt settles', (tester) async {
    final transport = _Peers()..reply = null;
    await _mount(tester, const Size(1176, 720), transport);
    final row = find.byKey(const ValueKey('reconnect-laptop'));
    await tester.tap(row);
    await tester.pump();
    transport.gate = Completer<void>();
    await tester.tap(row);
    await tester.pump(const Duration(milliseconds: 600));
    expect(transport.calls, hasLength(2));
    expect(find.byType(SnackBar), findsNothing);
    transport.gate!.complete();
    await tester.pump();
    await _settleNotice(tester);
    expect(_notification(_laptop.alias), findsOneWidget);
  }, variant: desktop);

  testWidgets('reconnect feedback never takes away Undo for a cleared draft', (tester) async {
    final transport = _Peers()..reply = null;
    final ref = await _mount(tester, const Size(390, 844), transport, draft: true);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(ref.read(selectedSendingFilesProvider), isEmpty);
    await _tap(tester, find.byKey(const ValueKey('reconnect-laptop')));
    await _settleNotice(tester);
    expect(transport.calls, hasLength(1));
    expect(find.byType(SnackBar), findsOneWidget);
    await _tap(tester, find.text(t.sendTab.mobile.undo));
    expect(ref.read(selectedSendingFilesProvider), _files);
    expect(transport.sender.recipients, isEmpty);
  }, variant: mobile);

  testWidgets('saved order and remembered checks survive reconnect while only online devices receive', (tester) async {
    final transport = _Peers();
    final ref = await _mount(tester, const Size(1216, 768), transport);
    final laptop = find.text(_laptop.alias);
    final mobileRow = find.text('我的手机（山茶）');
    expect(tester.getTopLeft(find.text(_mac.alias)).dy, lessThan(tester.getTopLeft(laptop).dy));
    expect(tester.getTopLeft(laptop).dy, lessThan(tester.getTopLeft(mobileRow).dy));
    final location = tester.getCenter(mobileRow).dy;

    await _tap(tester, laptop);
    expect(transport.calls.single, (_laptop.ip!, _laptop.port, _laptop.fingerprint));
    expect(tester.getCenter(mobileRow).dy, closeTo(location, 1));
    expect(ref.read(desktopRecipientProvider).count, 0);
    await _tap(tester, laptop);
    await _tap(tester, find.text(_mac.alias));
    ref.redux(selectedSendingFilesProvider).dispatch(RestoreSelectionAction(_files));
    await tester.pumpAndSettle();

    _setLive(ref, [_phone, _mac, _other]);
    await tester.pumpAndSettle();
    expect(ref.read(desktopRecipientProvider).count, 2);
    final sendToMac = find.widgetWithText(FilledButton, t.sendTab.sendTo(device: _mac.alias));
    expect(tester.widget<FilledButton>(sendToMac).onPressed, isNotNull);
    final grey = find.descendant(of: find.byKey(const ValueKey('reconnect-laptop')), matching: find.byType(Checkbox));
    expect(tester.widget<Checkbox>(grey).onChanged, isNull);
    expect(tester.widget<Checkbox>(grey).value, isTrue);

    _setLive(ref, [_mac, _other]);
    await tester.pumpAndSettle();

    await _tap(tester, sendToMac);
    expect(transport.sender.recipients, [_mac]);
    _setLive(ref, [_phone, _other]);
    await tester.pumpAndSettle();
    expect(tester.widget<FilledButton>(find.widgetWithText(FilledButton, t.sendTab.title)).onPressed, isNull);

    _setLive(ref, [_mac, _other]);
    await tester.pumpAndSettle();
    final press = tester.widget<FilledButton>(sendToMac).onPressed!;
    await _tap(tester, laptop);
    expect(find.text(t.sendTab.mobile.several(n: 2)), findsOneWidget);
    expect(transport.sender.recipients, [_mac]);
    press();
    await tester.pumpAndSettle();
    expect(transport.sender.recipients, [_mac, _mac]);
    expect(ref.read(selectedSendingFilesProvider), hasLength(3));
    _setLive(ref, [_phone, _mac, _other]);
    await tester.pumpAndSettle();
    expect(ref.read(desktopRecipientProvider).fingerprints, {_mac.fingerprint, _laptop.fingerprint});
    expect(ref.read(favoritesProvider), hasLength(3));
    expect(ref.read(selectedSendingFilesProvider), hasLength(3));
    expect(find.text(t.sendTab.sendTo(device: _mac.alias)), findsOneWidget);
  }, variant: desktop);

  testWidgets('phone home, pending recipients and reconnection use the same saved devices', (tester) async {
    final transport = _Peers();
    final ref = await _mount(tester, const Size(390, 844), transport, brightness: Brightness.light);

    ref.redux(selectedSendingFilesProvider).dispatch(RestoreSelectionAction(_files));
    await tester.pumpAndSettle();
    await _tap(tester, find.text('我的手机'));

    await _tap(tester, find.byKey(const ValueKey('show-unavailable-favorites')));

    await _tap(tester, find.text(_laptop.alias));
    expect(transport.calls, hasLength(1));
    await _tap(tester, find.text(_laptop.alias));
    expect(find.text(t.sendTab.mobile.several(n: 2)), findsOneWidget);
    _setLive(ref, [_mac, _phone, _other]);
    await tester.pumpAndSettle();
    expect(find.text(t.sendTab.sendTo(device: '我的手机')), findsOneWidget);
    await _tap(tester, find.byKey(const ValueKey('show-unavailable-favorites')));

    await _tap(tester, find.widgetWithText(FilledButton, t.sendTab.sendTo(device: '我的手机')));
    expect(transport.sender.recipients, [_phone]);
    _setLive(ref, [_mac, _other]);
    await tester.pumpAndSettle();
    expect(tester.widget<FilledButton>(find.widgetWithText(FilledButton, t.sendTab.title)).onPressed, isNull);
  }, variant: mobile);

  testWidgets('unavailable favorites share a single row, refresh by identity and restore only remembered recipients', (tester) async {
    final transport = _Peers()..answers.addAll({_laptop.ip!: _laptop, _phone.ip!: _phone});
    final ref = await _mount(tester, const Size(390, 844), transport, draft: true, brightness: Brightness.light);
    await _tap(tester, find.text(_mac.alias));
    await _tap(tester, find.text('我的手机'));
    final disclosure = find.byKey(const ValueKey('show-unavailable-favorites'));
    final refresh = find.byKey(const ValueKey('refresh-unavailable-favorites'));
    final offline = find.byKey(const ValueKey('offline-recipient-strip'));
    await _tap(tester, disclosure);
    final height = tester.getSize(offline).height;
    expect(height, 64);
    final top = tester.getTopLeft(offline);
    _setLive(ref, [_mac, _other]);
    await tester.pumpAndSettle();
    expect(find.text(t.sendTab.sendTo(device: _mac.alias)), findsOneWidget);
    expect(tester.getSize(offline).height, height);
    expect(tester.getTopLeft(offline), top);
    expect(tester.getCenter(find.text(_laptop.alias)).dy, tester.getCenter(find.text('我的手机')).dy);
    expect(tester.getCenter(refresh).dx, closeTo(tester.getCenter(find.byTooltip(t.sendTab.mobile.newDevice)).dx, 1));
    expect(find.byTooltip(t.dialogs.favoriteEditDialog.titleEdit), findsNothing);

    await _tap(tester, refresh);
    expect(transport.calls.toSet(), {(_laptop.ip!, _laptop.port, _laptop.fingerprint), (_phone.ip!, _phone.port, _phone.fingerprint)});
    expect(offline, findsNothing);
    expect(find.text(t.sendTab.mobile.several(n: 2)), findsOneWidget);
    expect(transport.sender.recipients, isEmpty);

    await _tap(tester, find.widgetWithText(FilledButton, t.sendTab.mobile.several(n: 2)));
    expect(transport.sender.recipients.map((device) => device.fingerprint).toSet(), {_phone.fingerprint, _mac.fingerprint});
  }, variant: mobile);

  testWidgets('unavailable favorites refresh is bounded, ignores repeated taps and skips a removed address', (tester) async {
    final transport = _Peers()
      ..gate = Completer<void>()
      ..reply = null;
    final peers = [
      for (var i = 0; i < 7; i++)
        FavoriteDevice(
          id: 'item-$i',
          fingerprint: 'peer-$i',
          ip: '192.168.1.${80 + i}',
          port: defaultPort + i,
          alias: ['旅行笔记本', '我的手机', '游戏机', '餐厅平板', '客厅电视', '另一台笔记本电脑', '书房平板'][i],
        ),
    ];
    final ref = await _mount(tester, const Size(390, 844), transport, live: [_extra], saved: peers, draft: true, brightness: Brightness.light);
    await _tap(tester, find.text(_extra.alias));
    final disclosure = find.byKey(const ValueKey('show-unavailable-favorites'));
    final refresh = find.byKey(const ValueKey('refresh-unavailable-favorites'));
    final offline = find.byKey(const ValueKey('offline-recipient-strip'));
    await _tap(tester, disclosure);
    expect(tester.getSize(offline).height, 64);

    await tester.drag(offline, const Offset(-650, 0));
    await tester.pumpAndSettle();
    expect(find.text(peers.last.alias).hitTestable(), findsOneWidget);
    await _tap(tester, disclosure);
    await tester.tap(refresh);
    await tester.pump();
    await tester.tap(refresh);
    await tester.pump(const Duration(milliseconds: 520));
    expect(transport.calls, hasLength(3));
    expect(offline, findsNothing);
    expect(find.byType(SnackBar), findsNothing);
    await ref.redux(favoritesProvider).dispatchAsync(RemoveFavoriteAction(deviceFingerprint: peers[4].fingerprint));
    await tester.pump();
    transport.gate!.complete();
    await tester.pumpAndSettle();
    expect(transport.calls, [
      for (final peer in peers)
        if (peer != peers[4]) (peer.ip, peer.port, peer.fingerprint),
    ]);
    await _settleNotice(tester);
    expect(find.byType(SnackBar), findsNothing);
    expect(_status(t.favoriteDevices.reconnectFailed(n: 6)), findsOneWidget);
    expect(find.text(t.sendTab.sendTo(device: _extra.alias)), findsOneWidget);
    expect(find.textContaining('connection refused'), findsNothing);
    expect(transport.sender.recipients, isEmpty);
  }, variant: mobile);

  testWidgets('unavailable favorites reject another identity and a retry never sends automatically', (tester) async {
    final transport = _Peers()..reply = _other;
    final ref = await _mount(tester, const Size(320, 640), transport, scale: 1.5, draft: true);
    await _tap(tester, find.byKey(const ValueKey('show-unavailable-favorites')));
    final item = find.byKey(const ValueKey('reconnect-laptop'));
    await _tap(tester, item);
    await _settleNotice(tester);
    expect(_status(t.failures.identity), findsOneWidget);
    expect(find.byType(SnackBar), findsNothing);
    expect(ref.read(nearbyDevicesProvider).devices.containsKey(_laptop.fingerprint), isFalse);
    expect(transport.calls.single, (_laptop.ip!, _laptop.port, _laptop.fingerprint));
    transport.reply = _laptop;
    await _tap(tester, item);
    expect(find.byType(SnackBar), findsNothing);
    expect(ref.read(nearbyDevicesProvider).devices.containsKey(_laptop.fingerprint), isTrue);
    expect(transport.sender.recipients, isEmpty);
    expect(ref.read(selectedSendingFilesProvider), hasLength(3));
  }, variant: mobile);

  testWidgets('tablet keeps favorites and explicit choices across widths', (tester) async {
    final ref = await _mount(tester, const Size(1138, 720), _Peers());
    await _tap(tester, find.text(_mac.alias));

    ref.redux(selectedSendingFilesProvider).dispatch(RestoreSelectionAction(_files));
    await tester.pumpAndSettle();
    tester.view.physicalSize = const Size(720, 1056);
    await tester.pumpAndSettle();
    expect(find.text(t.sendTab.sendTo(device: _mac.alias)), findsOneWidget);
  }, variant: mobile);

  testWidgets('direct IP connection selects once without saving or sending', (tester) async {
    final transport = _Peers()..reply = _extra;
    final phone = defaultTargetPlatform == TargetPlatform.android;
    final ref = await _mount(
      tester,
      phone ? const Size(390, 844) : const Size(1216, 768),
      transport,
      draft: true,
      brightness: phone ? Brightness.light : Brightness.dark,
    );
    final favorites = ref.read(favoritesProvider);
    final nicknames = ref.read(deviceNicknamesProvider);
    if (phone) await _tap(tester, find.byTooltip(t.sendTab.mobile.newDevice));
    await _tap(tester, find.text(t.sendTab.connectByIp));
    final save = find.byKey(const ValueKey('save-connected-device'));
    expect(tester.widget<Semantics>(save).properties.toggled, isFalse);
    final fields = find.byType(TextFormField);
    await tester.enterText(fields.first, _extra.ip!);
    await tester.enterText(fields.last, _extra.port.toString());
    await tester.pumpAndSettle();

    await _tap(tester, find.text(t.favoriteDevices.connect));
    expect(transport.calls.single, (_extra.ip!, _extra.port, null));
    expect(find.byType(AddressInputDialog), findsNothing);
    expect(find.byType(BottomSheet), findsNothing);
    expect(find.byType(AlertDialog), findsNothing);
    expect(find.text(t.sendTab.sendTo(device: _extra.alias)), findsOneWidget);
    expect(ref.read(favoritesProvider), same(favorites));
    expect(ref.read(deviceNicknamesProvider), same(nicknames));
    expect(ref.read(selectedSendingFilesProvider), hasLength(3));
    expect(transport.sender.recipients, isEmpty);

    if (phone) {
      final disclosure = find.byKey(const ValueKey('show-unavailable-favorites'));
      final send = find.text(t.sendTab.sendTo(device: _extra.alias));
      final position = tester.getCenter(send);
      await _tap(tester, disclosure);
      expect(find.text(_laptop.alias), findsOneWidget);
      expect(find.byTooltip(t.favoriteDevices.refresh).hitTestable(), findsOneWidget);
      expect(find.byTooltip(t.dialogs.favoriteEditDialog.titleEdit), findsNothing);
      expect(tester.getCenter(find.text(_mac.alias)).dx, closeTo(tester.getCenter(find.text(_laptop.alias)).dx, .5));
      expect(tester.getCenter(send), position);

      await _tap(tester, disclosure);
      expect(find.text(_laptop.alias), findsNothing);
      expect(tester.getCenter(send), position);
      expect(transport.calls, hasLength(1));
      expect(transport.sender.recipients, isEmpty);
    }
  }, variant: const TargetPlatformVariant({TargetPlatform.windows, TargetPlatform.android}));

  testWidgets('direct IP lookup only updates a saved address after explicit confirmation', (tester) async {
    final transport = _Peers()..reply = _phone;
    final ref = await _mount(tester, const Size(1216, 768), transport, draft: true, live: [_mac, _other]);
    final original = ref.read(favoritesProvider).last;
    final save = find.byKey(const ValueKey('save-connected-device'));
    Future<void> open() async {
      await _tap(tester, find.text(t.sendTab.connectByIp));
      await tester.enterText(find.byType(TextFormField).first, _extra.ip!);
      await tester.enterText(find.byType(TextFormField).last, _extra.port.toString());
      await tester.pumpAndSettle();
      expect(tester.widget<Semantics>(save).properties.toggled, isFalse);
    }

    await open();
    await _tap(tester, find.text(t.favoriteDevices.connect));
    expect(ref.read(favoritesProvider).last, original);
    expect(find.text(t.sendTab.sendTo(device: '我的手机')), findsOneWidget);
    await open();
    await _tap(tester, save);
    await _tap(tester, find.text(t.favoriteDevices.check));
    expect(find.text(t.favoriteDevices.updateHint), findsOneWidget);
    expect(ref.read(favoritesProvider).last, original);

    transport.gate = Completer<void>();
    await tester.tap(find.text(t.favoriteDevices.update));
    await tester.pump();
    final renamed = _phone.copyWith(alias: 'Camellia');
    transport.reply = renamed;
    ref.redux(nearbyDevicesProvider).dispatch(RegisterDeviceAction(renamed));
    await tester.pump();
    expect(ref.read(favoritesProvider).last, original.copyWith(alias: renamed.alias));
    transport.gate!.complete();
    await tester.pumpAndSettle();
    expect(transport.calls.last, (_extra.ip!, _extra.port, _phone.fingerprint));
    expect(ref.read(favoritesProvider).last, original.copyWith(ip: _extra.ip, port: _extra.port, alias: renamed.alias));
    expect(ref.read(deviceNicknamesProvider)['phone'], '我的手机');
    expect(ref.read(favoritesProvider), hasLength(3));
    await open();
    await _tap(tester, save);
    await _tap(tester, find.text(t.favoriteDevices.check));
    expect(find.byType(AddressInputDialog), findsNothing);
    expect(find.text(t.favoriteDevices.updateHint), findsNothing);
    expect(ref.read(favoritesProvider), hasLength(3));
    expect(transport.sender.recipients, isEmpty);
  }, variant: desktop);

  testWidgets('direct IP lookup with a late response cannot select after cancellation', (tester) async {
    final transport = _Peers()
      ..reply = _extra
      ..gate = Completer<void>();
    final ref = await _mount(tester, const Size(1100, 700), transport, draft: true);
    await _tap(tester, find.text(t.sendTab.connectByIp));
    await tester.enterText(find.byType(TextFormField).first, _extra.ip!);
    await tester.pumpAndSettle();
    await tester.tap(find.text(t.favoriteDevices.connect));
    await tester.pump();
    expect(transport.calls, hasLength(1));
    await tester.tap(find.text(t.general.cancel));
    await tester.pumpAndSettle();
    transport.gate!.complete();
    await tester.pumpAndSettle();
    expect(ref.read(desktopRecipientProvider).count, 0);
    expect(ref.read(favoritesProvider), hasLength(3));
    expect(ref.read(nearbyDevicesProvider).devices.containsKey(_extra.fingerprint), isFalse);
    expect(transport.sender.recipients, isEmpty);
  }, variant: desktop);

  testWidgets('direct IP retry in a recipient picker keeps the draft and the original route', (tester) async {
    final transport = _Peers()..reply = null;
    final ref = await _mount(tester, const Size(1120, 736), transport, draft: true);
    await _tap(tester, find.widgetWithText(FilledButton, t.sendTab.chooseDevice));
    final route = ModalRoute.of(tester.element(find.byType(RecipientPicker)));
    await _tap(tester, find.byTooltip(t.sendTab.connectByIp));
    await tester.enterText(find.byType(TextFormField).first, _extra.ip!);
    await tester.enterText(find.byType(TextFormField).last, _extra.port.toString());
    await _tap(tester, find.text(t.favoriteDevices.connect));
    expect(find.byType(AlertDialog), findsOneWidget);
    expect(find.textContaining('connection refused'), findsNothing);
    expect(transport.calls, hasLength(1));
    expect(tester.widget<TextFormField>(find.byType(TextFormField).last).controller!.text, _extra.port.toString());

    transport.reply = _extra;
    await _tap(tester, find.text(t.favoriteDevices.connect));
    expect(find.byType(AlertDialog), findsOneWidget);
    expect(ModalRoute.of(tester.element(find.byType(RecipientPicker))), same(route));
    expect(find.byType(AddressInputDialog), findsNothing);
    expect(find.widgetWithText(FilledButton, t.sendTab.sendTo(device: _extra.alias)), findsOneWidget);
    expect(ref.read(favoritesProvider), hasLength(3));
    expect(transport.sender.recipients, isEmpty);
    expect(transport.calls, hasLength(2));
    await _tap(tester, find.text(t.general.cancel));
    expect(ref.read(selectedSendingFilesProvider), hasLength(3));
    expect(ref.read(desktopRecipientProvider).count, 0);
    expect(transport.sender.recipients, isEmpty);
  }, variant: desktop);

  testWidgets('an IP lookup can save a verified peer at a custom port in place', (tester) async {
    final transport = _Peers()..reply = _extra;
    final phone = defaultTargetPlatform == TargetPlatform.android;
    final ref = await _mount(
      tester,
      phone ? const Size(390, 844) : const Size(1216, 768),
      transport,
      brightness: phone ? Brightness.light : Brightness.dark,
    );
    if (phone) await _tap(tester, find.byTooltip(t.sendTab.mobile.newDevice));
    await _tap(tester, find.text(t.sendTab.connectByIp));
    final route = ModalRoute.of(tester.element(find.byType(AddressInputDialog)));
    final fields = find.byType(TextFormField);
    expect(fields, findsNWidgets(2));
    expect(tester.widget<TextFormField>(fields.last).controller!.text, defaultPort.toString());
    await tester.enterText(fields.first, _extra.ip!);
    await tester.pumpAndSettle();

    await tester.enterText(fields.last, '65536');
    await _tap(tester, find.text(t.favoriteDevices.connect));
    expect(find.text(t.dialogs.favoriteEditDialog.invalidPort), findsOneWidget);
    expect(
      tester.getTopLeft(find.text(t.dialogs.favoriteEditDialog.invalidPort)).dy - tester.getBottomLeft(fields.last).dy,
      greaterThanOrEqualTo(12),
    );

    expect(transport.calls, isEmpty);
    await tester.enterText(fields.last, _extra.port.toString());
    await tester.pumpAndSettle();

    final save = find.byKey(const ValueKey('save-connected-device'));
    expect(tester.getCenter(save).dx, lessThan(tester.getCenter(find.text(t.general.cancel)).dx));
    expect(tester.getCenter(save).dy, closeTo(tester.getCenter(find.text(t.favoriteDevices.connect)).dy, 2));
    expect(tester.widget<Semantics>(save).properties.toggled, isFalse);
    await _tap(tester, save);
    expect(tester.widget<Semantics>(save).properties.toggled, isTrue);

    await _tap(tester, find.text(t.favoriteDevices.check));
    expect(transport.calls.single, (_extra.ip!, _extra.port, null));
    expect(find.text(_extra.alias), findsOneWidget);
    expect(find.byType(AlertDialog), phone ? findsNothing : findsOneWidget);
    expect(ModalRoute.of(tester.element(find.text(_extra.alias))), same(route));
    expect(find.byType(TextFormField), findsNothing);
    expect(find.byKey(const ValueKey('save-connected-device')), findsNothing);
    expect(ref.read(favoritesProvider), hasLength(3));

    await _tap(tester, find.text(t.favoriteDevices.saveAndSelect));
    expect(transport.calls.last, (_extra.ip!, _extra.port, _extra.fingerprint));
    expect(ref.read(favoritesProvider).last.fingerprint, _extra.fingerprint);
    expect(ref.read(favoritesProvider).last.port, _extra.port);
    expect(ref.read(favoritesProvider), hasLength(4));
    expect(find.byType(AddressInputDialog), findsNothing);

    expect(transport.sender.recipients, isEmpty);
  }, variant: const TargetPlatformVariant({TargetPlatform.windows, TargetPlatform.android}));

  testWidgets('saved addresses and notes remain editable while offline', (tester) async {
    final transport = _Peers();
    final phone = defaultTargetPlatform == TargetPlatform.android;
    final ref = await _mount(tester, phone ? const Size(360, 800) : const Size(1216, 768), transport);
    await _tap(tester, find.byTooltip(t.dialogs.favoriteEditDialog.titleEdit));
    expect(find.byType(FavoriteEditDialog), findsOneWidget);
    final fields = find.byType(TextFormField);
    expect(fields, findsNWidgets(3));
    await tester.enterText(fields.at(0), '笔记本');
    await tester.enterText(fields.at(1), '192.168.1.91');
    await tester.enterText(fields.at(2), '0');
    await _tap(tester, find.widgetWithText(FilledButton, t.general.save));
    expect(find.text(t.dialogs.favoriteEditDialog.invalidPort), findsOneWidget);
    await tester.enterText(fields.at(2), '54968');
    tester.testTextInput.hide();
    FocusManager.instance.primaryFocus?.unfocus();
    await tester.pumpAndSettle();

    await _tap(tester, find.widgetWithText(FilledButton, t.general.save));
    final entry = ref.read(favoritesProvider)[1];
    expect(entry.id, _saved[1].id);
    expect(entry.fingerprint, _laptop.fingerprint);
    expect(entry.ip, '192.168.1.91');
    expect(entry.port, 54968);

    expect(ref.read(deviceNicknamesProvider)[entry.fingerprint], '笔记本');
    expect(transport.calls, isEmpty);
    await _tap(tester, find.byTooltip(t.favoriteDevices.reconnect));
    expect(transport.calls.single, (entry.ip, entry.port, entry.fingerprint));
    expect(transport.sender.recipients, isEmpty);
  }, variant: const TargetPlatformVariant({TargetPlatform.windows, TargetPlatform.android}));

  testWidgets('a different identity at the saved address is rejected and retry clears its notice', (tester) async {
    final transport = _Peers()..reply = _other;
    final ref = await _mount(tester, const Size(1176, 720), transport, draft: true, selected: ['laptop']);
    await _tap(tester, find.text(_laptop.alias));
    await _settleNotice(tester);
    expect(_notification(t.failures.identity), findsOneWidget);
    expect(_notification(_laptop.alias), findsOneWidget);
    expect(find.byType(AlertDialog), findsNothing);
    expect(tester.widget<FilledButton>(find.widgetWithText(FilledButton, t.sendTab.title)).onPressed, isNull);

    transport.reply = _laptop;
    await _tap(tester, find.text(_laptop.alias));
    expect(find.byType(SnackBar), findsNothing);
    expect(find.text(t.sendTab.sendTo(device: _laptop.alias)), findsOneWidget);
    expect(ref.read(favoritesProvider), hasLength(3));
    expect(transport.sender.recipients, isEmpty);
  }, variant: desktop);

  testWidgets('pending registration cannot replace an edited or removed favorite', (tester) async {
    final transport = _Peers()..gate = Completer<void>();
    final ref = await _mount(tester, const Size(1100, 684), transport);
    await tester.tap(find.text(_laptop.alias));
    await tester.pump();
    await tester.tap(find.text(_laptop.alias));
    await tester.pump(const Duration(milliseconds: 620));
    expect(transport.calls, hasLength(1));
    await ref.redux(favoritesProvider).dispatchAsync(UpdateFavoriteAction(_saved[1].copyWith(port: 51823)));
    await tester.pump();
    transport.gate!.complete();
    await tester.pumpAndSettle();
    expect(ref.read(nearbyDevicesProvider).devices.containsKey(_laptop.fingerprint), isFalse);
    expect(ref.read(favoritesProvider)[1].port, 51823);
  }, variant: desktop);

  testWidgets('mixed selection excludes recovered peers during dispatch and the empty picker still works', (tester) async {
    final transport = _Peers();
    final ref = await _mount(tester, const Size(1060, 696), transport, draft: true, animations: true);
    await _tap(tester, find.widgetWithText(FilledButton, t.sendTab.chooseDevice));
    expect(find.byType(RecipientPicker), findsOneWidget);
    await _tap(tester, find.text(_mac.alias).last);
    await _tap(tester, find.text('我的手机').last);
    _setLive(ref, [_other, _mac]);
    await tester.pumpAndSettle();
    final confirm = find.widgetWithText(FilledButton, t.sendTab.sendTo(device: _mac.alias));
    await tester.tap(confirm);
    await tester.pump();
    _setLive(ref, [_other, _mac, _phone]);
    await tester.pumpAndSettle();
    expect(transport.sender.recipients, [_mac]);
    expect(ref.read(desktopRecipientProvider).fingerprints, {_mac.fingerprint, _phone.fingerprint});
    expect(find.text(t.sendTab.mobile.several(n: 2)), findsOneWidget);
  }, variant: desktop);

  testWidgets('the mobile picker keeps a missing favorite in the draft without sending to it', (tester) async {
    final transport = _Peers();
    final ref = await _mount(tester, const Size(390, 844), transport, draft: true);
    await _tap(tester, find.widgetWithText(FilledButton, t.sendTab.chooseDevice));
    final picker = find.byType(RecipientPicker);
    await _tap(tester, find.descendant(of: picker, matching: find.text(_mac.alias)));
    await _tap(tester, find.descendant(of: picker, matching: find.text('我的手机')));
    _setLive(ref, [_other, _mac]);
    await tester.pumpAndSettle();
    await _tap(
      tester,
      find.descendant(
        of: picker,
        matching: find.text(t.sendTab.sendTo(device: _mac.alias)),
      ),
    );
    expect(transport.sender.recipients, [_mac]);
    expect(ref.read(desktopRecipientProvider).fingerprints, isEmpty);
    _setLive(ref, [_other, _mac, _phone.copyWith(ip: '192.168.1.115')]);
    await tester.pumpAndSettle();
    expect(find.text(t.sendTab.mobile.several(n: 2)), findsOneWidget);
    expect(transport.sender.recipients, [_mac]);
  }, variant: mobile);

  testWidgets('a peer returning during a press cannot join that send', (tester) async {
    final transport = _Peers();
    final desktop = defaultTargetPlatform == TargetPlatform.windows;
    final ref = await _mount(tester, desktop ? const Size(1100, 700) : const Size(390, 844), transport, draft: true);
    await _tap(tester, find.text(_mac.alias));
    await _tap(tester, find.text(desktop ? '我的手机（山茶）' : '我的手机'));
    _setLive(ref, [_mac, _other]);
    await tester.pumpAndSettle();
    final send = find.widgetWithText(FilledButton, t.sendTab.sendTo(device: _mac.alias));
    final press = await tester.startGesture(tester.getCenter(send));
    await tester.pump(const Duration(milliseconds: 65));
    ref.redux(nearbyDevicesProvider).dispatch(RegisterDeviceAction(_phone));
    await tester.pump(const Duration(milliseconds: 16));
    expect(find.text(t.sendTab.mobile.several(n: 2)), findsOneWidget);
    await press.up();
    await tester.pumpAndSettle();
    expect(transport.sender.recipients, isEmpty);
  }, variant: const TargetPlatformVariant({TargetPlatform.windows, TargetPlatform.android}));

  testWidgets('a change of recipients during a picker or system share press requires a fresh confirmation', (tester) async {
    final transport = _Peers();
    final share = defaultTargetPlatform == TargetPlatform.android;
    final ref = await _mount(tester, share ? const Size(390, 844) : const Size(1100, 700), transport, draft: !share);
    if (share) {
      await _shareText(tester, ref);
    } else {
      await _tap(tester, find.widgetWithText(FilledButton, t.sendTab.chooseDevice));
    }
    final panel = find.byType(share ? BottomSheet : RecipientPicker);
    Finder within(Finder child) => find.descendant(of: panel, matching: child);
    await _tap(tester, within(find.text(_mac.alias)));
    await _tap(tester, within(find.text('我的手机')));
    _setLive(ref, [_mac, _other]);
    await tester.pumpAndSettle();
    final send = within(find.widgetWithText(FilledButton, t.sendTab.sendTo(device: _mac.alias)));
    final press = await tester.startGesture(tester.getCenter(send));
    await tester.pump(const Duration(milliseconds: 65));
    ref.redux(nearbyDevicesProvider).dispatch(RegisterDeviceAction(_phone));
    await tester.pump(const Duration(milliseconds: 16));
    expect(within(find.text(t.sendTab.mobile.several(n: 2))), findsOneWidget);
    await press.up();
    await tester.pumpAndSettle();
    expect(transport.sender.recipients, isEmpty);
    expect(panel, findsOneWidget);
    await _tap(tester, within(find.text('我的手机')));
    await _tap(tester, send);
    expect(transport.sender.recipients, [_mac]);
  }, variant: const TargetPlatformVariant({TargetPlatform.windows, TargetPlatform.android}));

  testWidgets('all selected favorites vanishing during picker dismissal retain their checks without sending', (tester) async {
    final transport = _Peers();
    final ref = await _mount(tester, const Size(1100, 700), transport, draft: true, animations: true);
    await _tap(tester, find.widgetWithText(FilledButton, t.sendTab.chooseDevice));
    await _tap(tester, find.descendant(of: find.byType(RecipientPicker), matching: find.text(_mac.alias)));
    await tester.tap(find.widgetWithText(FilledButton, t.sendTab.sendTo(device: _mac.alias)));
    await tester.pump();
    _setLive(ref, [_other]);
    await tester.pumpAndSettle();
    expect(ref.read(desktopRecipientProvider).fingerprints, {_mac.fingerprint});
    expect(tester.widget<FilledButton>(find.widgetWithText(FilledButton, t.sendTab.title)).onPressed, isNull);
    final moved = _mac.copyWith(ip: '192.168.1.107');
    ref.redux(nearbyDevicesProvider).dispatch(RegisterDeviceAction(moved));
    await tester.pumpAndSettle();
    expect(transport.sender.recipients, isEmpty);
    await _tap(tester, find.widgetWithText(FilledButton, t.sendTab.sendTo(device: _mac.alias)));
    expect(transport.sender.recipients, [moved]);
  }, variant: desktop);

  testWidgets('changing the address and reported name of the same authenticated recipient keeps a press valid', (tester) async {
    final transport = _Peers();
    final ref = await _mount(tester, const Size(1100, 700), transport, draft: true, selected: [_mac.fingerprint]);
    final send = find.widgetWithText(FilledButton, t.sendTab.sendTo(device: _mac.alias));
    final press = await tester.startGesture(tester.getCenter(send));
    await tester.pump(const Duration(milliseconds: 65));
    final moved = _mac.copyWith(ip: '192.168.1.118', alias: 'Study');
    ref.redux(nearbyDevicesProvider).dispatch(RegisterDeviceAction(moved));
    await tester.pump(const Duration(milliseconds: 16));
    await press.up();
    await tester.pumpAndSettle();
    expect(transport.sender.recipients, [moved]);
  }, variant: desktop);

  testWidgets('a peer returning during a press on the chooser cannot convert it to Send', (tester) async {
    final transport = _Peers();
    final ref = await _mount(tester, const Size(1100, 700), transport, draft: true, selected: [_other.fingerprint], live: [_mac]);
    final choose = find.widgetWithText(FilledButton, t.sendTab.chooseDevice);
    final press = await tester.startGesture(tester.getCenter(choose));
    await tester.pump(const Duration(milliseconds: 65));
    ref.redux(nearbyDevicesProvider).dispatch(RegisterDeviceAction(_other));
    await tester.pump(const Duration(milliseconds: 16));
    expect(find.text(t.sendTab.sendTo(device: _other.alias)), findsOneWidget);
    await press.up();
    await tester.pumpAndSettle();
    expect(transport.sender.recipients, isEmpty);
  }, variant: desktop);

  testWidgets('a network change during reconnection drops the stale peer and permits retry', (tester) async {
    final transport = _Peers()..gate = Completer<void>();
    final ref = await _mount(tester, const Size(1100, 700), transport, draft: true, selected: [_laptop.fingerprint]);
    await tester.tap(find.text(_laptop.alias));
    await tester.pump();
    expect(transport.calls, hasLength(1));
    ref.redux(nearbyDevicesProvider).dispatch(InvalidateNetworkDevices());
    transport.gate!.complete();
    await tester.pumpAndSettle();
    expect(ref.read(nearbyDevicesProvider).devices, isEmpty);
    expect(tester.widget<FilledButton>(find.widgetWithText(FilledButton, t.sendTab.title)).onPressed, isNull);
    await _tap(tester, find.text(_laptop.alias));
    expect(find.text(t.sendTab.sendTo(device: _laptop.alias)), findsOneWidget);
    expect(transport.sender.recipients, isEmpty);
  }, variant: desktop);

  testWidgets('a network change while resolving a manual address cannot select the stale device', (tester) async {
    final transport = _Peers()
      ..reply = _extra
      ..gate = Completer<void>();
    final ref = await _mount(tester, const Size(1100, 700), transport, draft: true);
    await _tap(tester, find.text(t.sendTab.connectByIp));
    await tester.enterText(find.byType(TextFormField).first, _extra.ip!);
    await tester.pumpAndSettle();
    await tester.tap(find.text(t.favoriteDevices.connect));
    await tester.pump();
    ref.redux(nearbyDevicesProvider).dispatch(InvalidateNetworkDevices());
    transport.gate!.complete();
    await tester.pumpAndSettle();
    expect(ref.read(nearbyDevicesProvider).devices, isEmpty);
    expect(ref.read(desktopRecipientProvider).count, 0);
    expect(find.text(t.failures.address), findsOneWidget);
    await _tap(tester, find.text(t.favoriteDevices.connect));
    expect(find.text(t.sendTab.sendTo(device: _extra.alias)), findsOneWidget);
    expect(transport.sender.recipients, isEmpty);
  }, variant: desktop);

  testWidgets('a refresh never turns a press on a star into a reconnect', (tester) async {
    final transport = _Peers();
    final ref = await _mount(tester, const Size(1120, 714), transport, live: [_mac, _phone, _laptop, _other], animations: true);
    final saved = find.byKey(const ValueKey('saved-laptop'));
    final star = find.descendant(of: saved, matching: find.byTooltip(t.deviceDetailsPage.favorite));
    final origin = tester.getCenter(star);
    final y = tester.getTopLeft(find.text('我的手机（山茶）')).dy;
    final press = await tester.startGesture(origin);
    _setLive(ref, [_mac, _phone, _other]);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 50));
    await press.up();
    await tester.pumpAndSettle();
    expect(transport.calls, isEmpty);
    expect(tester.getCenter(star), origin);
    expect(tester.getTopLeft(find.text('我的手机（山茶）')).dy, closeTo(y, .5));
    expect(find.byType(AlertDialog), findsNothing);
  }, variant: desktop);

  testWidgets('small phones and landscape keep controls reachable with large text', (tester) async {
    final transport = _Peers();
    final ref = await _mount(tester, const Size(320, 620), transport, scale: 1.4);

    tester.view.physicalSize = const Size(812, 375);
    await tester.pumpAndSettle();
    ref.redux(selectedSendingFilesProvider).dispatch(RestoreSelectionAction(_files));
    await tester.pumpAndSettle();
    await _tap(tester, find.text(_mac.alias));
    expect(find.widgetWithText(FilledButton, t.sendTab.sendTo(device: _mac.alias)).hitTestable(), findsOneWidget);
  }, variant: mobile);

  testWidgets('all favorites remain present when discovery is empty, without selecting unknown devices', (tester) async {
    final transport = _Peers();
    final phone = defaultTargetPlatform == TargetPlatform.android;
    final ref = await _mount(tester, phone ? const Size(390, 844) : const Size(1216, 768), transport);
    _setLive(ref, []);
    await tester.pumpAndSettle();
    expect(find.textContaining(t.favoriteDevices.missing), findsNWidgets(3));
    expect(find.text(t.favoriteDevices.other), findsNothing);

    expect(ref.read(desktopRecipientProvider).count, 0);
    expect(transport.sender.recipients, isEmpty);
  }, variant: const TargetPlatformVariant({TargetPlatform.windows, TargetPlatform.android}));

  testWidgets('a phone edits the selected favorite without changing its original identity, selection or draft', (tester) async {
    final transport = _Peers();
    final ref = await _mount(tester, const Size(390, 844), transport, draft: true, brightness: Brightness.light);
    await _tap(tester, find.text('我的手机'));
    await tester.longPress(find.text('我的手机'));
    await tester.pumpAndSettle();
    await _tap(tester, find.text(t.dialogs.favoriteEditDialog.titleEdit));
    expect(find.byType(FavoriteEditDialog), findsOneWidget);
    await tester.enterText(find.byType(TextFormField).first, '随身手机');
    await _tap(tester, find.widgetWithText(FilledButton, t.general.save));
    expect(find.text('随身手机（山茶）', findRichText: true), findsWidgets);
    expect(ref.read(favoritesProvider)[2].alias, _phone.alias);
    expect(ref.read(favoritesProvider)[2].fingerprint, _phone.fingerprint);
    expect(ref.read(favoritesProvider), hasLength(3));
    expect(ref.read(deviceNicknamesProvider)['phone'], '随身手机');

    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    expect(find.text(t.sendTab.sendTo(device: '随身手机')), findsOneWidget);
    expect(ref.read(selectedSendingFilesProvider), hasLength(3));
    expect(transport.sender.recipients, isEmpty);
  }, variant: mobile);

  testWidgets('editing a found address preserves both fields and rejects a changed fingerprint', (tester) async {
    final transport = _Peers()..reply = _extra;
    final ref = await _mount(tester, const Size(1152, 742), transport);
    await _tap(tester, find.text(t.sendTab.connectByIp));
    final fields = find.byType(TextFormField);
    await tester.enterText(fields.first, _extra.ip!);
    await tester.enterText(fields.last, '53931');
    await _tap(tester, find.byKey(const ValueKey('save-connected-device')));
    await _tap(tester, find.text(t.favoriteDevices.check));
    await _tap(tester, find.text(t.favoriteDevices.editAddress));
    expect(tester.widget<TextFormField>(fields.first).controller!.text, _extra.ip!);
    expect(tester.widget<TextFormField>(fields.last).controller!.text, '53931');
    await _tap(tester, find.text(t.favoriteDevices.check));
    transport.reply = _other;
    await _tap(tester, find.text(t.favoriteDevices.saveAndSelect));
    expect(find.text(t.failures.identity), findsOneWidget);
    expect(ref.read(favoritesProvider), hasLength(3));
    expect(ref.read(desktopRecipientProvider).count, 0);
    expect(transport.sender.recipients, isEmpty);
  }, variant: desktop);

  testWidgets('the IP sheet follows each keyboard frame without resizing the transfer workspace', (tester) async {
    await _mount(tester, const Size(412, 900), _Peers(), animations: true);
    final workspace = find.byType(TransferWorkspace);
    final initialSize = tester.getSize(workspace);
    await _tap(tester, find.byTooltip(t.sendTab.mobile.newDevice));
    final sheet = find.byType(BottomSheet);
    final menuTop = tester.getTopLeft(sheet).dy;
    await _tap(tester, find.text(t.sendTab.connectByIp));
    final field = find.byType(TextFormField).first;
    final formTop = tester.getTopLeft(sheet).dy;
    await tester.enterText(field, _extra.ip!);
    await tester.pumpAndSettle();
    final input = tester.widget<EditableText>(find.byType(EditableText).first);
    for (final inset in [48.0, 125.0, 218.0, 310.0]) {
      tester.view.viewInsets = FakeViewPadding(bottom: inset);
      await tester.pump(const Duration(milliseconds: 16));
      expect(tester.getTopLeft(sheet).dy, closeTo(formTop - inset, .5));
      expect(tester.getSize(workspace), initialSize);
      expect(input.focusNode.hasFocus, isTrue);
      expect(input.controller.text, _extra.ip);
    }
    await tester.tap(find.text(t.general.cancel));
    await tester.pumpAndSettle();
    expect(tester.getTopLeft(sheet).dy, closeTo(menuTop - 310, .5));
    for (final inset in [190.0, 64.0, 0.0]) {
      tester.view.viewInsets = FakeViewPadding(bottom: inset);
      await tester.pump(const Duration(milliseconds: 16));
      expect(tester.getTopLeft(sheet).dy, closeTo(menuTop - inset, .5));
    }
    expect(find.text(t.sendTab.connectByIp).hitTestable(), findsOneWidget);
  }, variant: mobile);

  testWidgets('direct IP controls stay reachable on landscape phones with the keyboard open', (tester) async {
    final transport = _Peers()..reply = _extra;
    final ref = await _mount(tester, const Size(812, 375), transport, scale: 1.3, draft: true, brightness: Brightness.light);
    await _tap(tester, find.byTooltip(t.sendTab.mobile.newDevice));
    await _tap(tester, find.text(t.sendTab.connectByIp));
    final fields = find.byType(TextFormField);
    await tester.enterText(fields.first, _extra.ip!);
    await tester.enterText(fields.last, _extra.port.toString());
    tester.view.viewInsets = const FakeViewPadding(bottom: 168);
    await tester.pumpAndSettle();
    final save = find.byKey(const ValueKey('save-connected-device'));
    await _tap(tester, save);
    expect(tester.widget<Semantics>(save).properties.toggled, isTrue);
    expect(tester.getBottomLeft(save).dy, lessThanOrEqualTo(208));
    tester.view.resetViewInsets();
    await tester.pumpAndSettle();
    final check = find.text(t.favoriteDevices.check);
    final mode = find.byKey(const ValueKey('change-address-mode'));
    expect(tester.getTopLeft(fields.first).dy, closeTo(tester.getTopLeft(fields.last).dy, .5));
    expect(save.hitTestable(), findsOneWidget);
    expect(mode.hitTestable(), findsOneWidget);
    expect(tester.getTopLeft(mode).dy, greaterThanOrEqualTo(tester.getBottomLeft(fields.last).dy));
    expect(tester.getBottomRight(mode).dy, lessThanOrEqualTo(tester.getTopLeft(save).dy));
    expect(tester.getCenter(save).dy, closeTo(tester.getCenter(check).dy, 3));

    await _tap(tester, find.text(t.favoriteDevices.check));
    await _tap(tester, find.text(t.favoriteDevices.saveAndSelect));
    expect(ref.read(favoritesProvider).last.fingerprint, _extra.fingerprint);
    expect(find.text(t.sendTab.sendTo(device: _extra.alias)), findsOneWidget);
    expect(transport.sender.recipients, isEmpty);
  }, variant: mobile);

  for (final (locale, width, scale) in [
    (AppLocale.ar, 360.0, 1.3),
    (AppLocale.de, 320.0, 1.5),
    (AppLocale.filPh, 360.0, 1.2),
    (AppLocale.ml, 390.0, 1.3),
    (AppLocale.ja, 390.0, 1.0),
  ]) {
    testWidgets('a saved address stays accessible in ${locale.name} at width $width', (tester) async {
      final transport = _Peers()..reply = _extra;
      final ref = await _mount(tester, Size(width, 760), transport, locale: locale, scale: scale, draft: true);
      await _tap(tester, find.byKey(const ValueKey('show-unavailable-favorites')));
      expect(find.text(_laptop.alias), findsOneWidget);
      await _tap(tester, find.byTooltip(t.sendTab.mobile.newDevice));
      await _tap(tester, find.text(t.sendTab.connectByIp));
      final fields = find.byType(TextFormField);
      await tester.enterText(fields.first, _extra.ip!);
      await tester.enterText(fields.last, _extra.port.toString());
      await tester.pumpAndSettle();
      final save = find.byKey(const ValueKey('save-connected-device'));
      final rtl = locale == AppLocale.ar;
      expect(Directionality.of(tester.element(save)), rtl ? TextDirection.rtl : TextDirection.ltr);
      final cancelX = tester.getCenter(find.text(t.general.cancel)).dx;
      expect(tester.getCenter(save).dx, rtl ? greaterThan(cancelX) : lessThan(cancelX));
      await _tap(tester, save);
      expect(tester.widget<Semantics>(save).properties.toggled, isTrue);
      await _tap(tester, find.text(t.favoriteDevices.check));
      await _tap(tester, find.text(t.favoriteDevices.saveAndSelect));
      expect(ref.read(favoritesProvider).last.fingerprint, _extra.fingerprint);
      expect(transport.sender.recipients, isEmpty);
      expect(tester.takeException(), isNull);
    }, variant: mobile);
  }

  testWidgets('IP suffix entry remains usable on a narrow phone under text scaling', (tester) async {
    final transport = _Peers()..reply = _extra;
    await _mount(tester, const Size(320, 620), transport, scale: 1.5);
    await _tap(tester, find.byTooltip(t.sendTab.mobile.newDevice));
    await _tap(tester, find.text(t.sendTab.connectByIp));
    await _tap(tester, find.byKey(const ValueKey('change-address-mode')));
    await tester.enterText(find.byType(TextFormField).first, '66');
    await tester.pumpAndSettle();
    expect(find.text('192.168.1.66'), findsOneWidget);
    await _tap(tester, find.byKey(const ValueKey('save-connected-device')));

    await _tap(tester, find.text(t.favoriteDevices.check));
    expect(find.byType(AlertDialog), findsNothing);
    expect(find.byType(BottomSheet), findsOneWidget);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.byType(AddressInputDialog), findsOneWidget);
    expect(tester.widget<TextFormField>(find.byType(TextFormField).first).controller!.text, '66');
  }, variant: mobile);
}
