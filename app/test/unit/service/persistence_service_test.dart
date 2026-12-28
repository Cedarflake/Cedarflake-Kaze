import 'dart:convert';
import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:localsend_app/model/persistence/quick_save_mode.dart';
import 'package:localsend_app/model/persistence/receive_history_entry.dart';
import 'package:localsend_app/provider/favorites_provider.dart';
import 'package:localsend_app/provider/persistence_provider.dart';
import 'package:localsend_isolates/model/file_type.dart';
import 'package:refena_flutter/refena_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_platform_interface.dart';

class _RejectingStore extends InMemorySharedPreferencesStore {
  _RejectingStore() : super.empty();

  bool reject = true;
  int attempts = 0;

  @override
  Future<bool> setValue(String valueType, String key, Object value) async {
    attempts++;
    if (reject) return false;
    return super.setValue(valueType, key, value);
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  Future<PersistenceService> load(Map<String, Object> values) {
    // Select the mock preference store, never the physical Windows or portable
    // profile. Preseed the identity so bootstrap does not query the host.
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
    SharedPreferences.setMockInitialValues({
      'ls_security_context': '{}',
      'ls_locale': 'en',
      'ls_alias': 'Fixture',
      'kaze_use_device_name': false,
      'ls_show_token': 'fixture-show-token',
      ...values,
    });
    return PersistenceService.initialize(supportsDynamicColors: false);
  }

  test('a rejected nickname write stays retryable and rejected recipient memory does not interrupt the send', () async {
    final service = await load({'ls_version': 4});
    final previous = SharedPreferencesStorePlatform.instance;
    final store = _RejectingStore();
    SharedPreferencesStorePlatform.instance = store;
    addTearDown(() => SharedPreferencesStorePlatform.instance = previous);
    final ref = RefenaContainer(overrides: [persistenceProvider.overrideWithValue(service)]);
    addTearDown(ref.disposeContainer);
    final names = ref.notifier(deviceNicknamesProvider);
    await expectLater(names.rename('peer', 'Study'), throwsStateError);
    expect(ref.read(deviceNicknamesProvider), isEmpty);
    await service.setDesktopRecipients(['peer']);
    expect(await store.getAll(), isEmpty);
    store.reject = false;
    await names.rename('peer', 'Study');
    expect(ref.read(deviceNicknamesProvider), {'peer': 'Study'});
    expect(await store.getAll(), containsPair('flutter.kaze_device_nicknames', '{"peer":"Study"}'));
    expect(store.attempts, 3);
  });

  test('version two migration preserves paired semantics and upgrades HTTPS', () async {
    final service = await load({
      'ls_version': 2,
      'ls_quick_save': false,
      'ls_quick_save_from_favorites': true,
      'ls_https': false,
    });
    final preferences = await SharedPreferences.getInstance();
    expect(preferences.getInt('ls_version'), 4);
    expect(service.getQuickSave(), QuickSaveMode.paired);
    expect(service.isHttps(), true);
    expect(preferences.containsKey('ls_quick_save_from_favorites'), false);
    expect(service.isFirstAppStart, false);
  });

  test('version three boolean is repaired without repeating the HTTPS migration', () async {
    final service = await load({'ls_version': 3, 'ls_quick_save': true, 'ls_https': false});
    final preferences = await SharedPreferences.getInstance();
    expect(preferences.getInt('ls_version'), 4);
    expect(service.getQuickSave(), QuickSaveMode.on);
    expect(service.isHttps(), false);
  });

  test('unversioned current-profile string remains unchanged and startup injects its service instance', () async {
    final service = await load({'ls_quick_save': 'off', 'ls_https': false});
    final ref = RefenaContainer(overrides: [persistenceProvider.overrideWithValue(service)]);
    addTearDown(ref.disposeContainer);
    expect(ref.read(persistenceProvider), same(service));
    expect(service.getQuickSave(), QuickSaveMode.off);
    expect(service.isHttps(), false);
    expect((await SharedPreferences.getInstance()).getInt('ls_version'), 4);
  });

  test('desktop placement accepts integer JSON numbers and ignores an unusable frame without changing settings', () async {
    final service = await load({
      'ls_window_offset_x': -1200,
      'ls_window_offset_y': 36.5,
      'ls_window_width': 1080,
      'ls_window_height': 692,
    });
    final prefs = await SharedPreferences.getInstance();
    expect(service.getWindowLastDimensions()!.position, const Offset(-1200, 36.5));
    expect(service.getWindowLastDimensions()!.size, const Size(1080, 692));
    expect(prefs.getInt('ls_window_width'), 1080);
    await prefs.setString('ls_window_width', 'unknown');
    expect(service.getWindowLastDimensions(), isNull);
    await prefs.setDouble('ls_window_width', double.infinity);
    expect(service.getWindowLastDimensions(), isNull);
    expect(prefs.getString('ls_alias'), 'Fixture');
  });

  test('preserves existing serialized batch, recipient identities and window geometry schema', () async {
    final service = await load({'ls_version': 4});
    final entry = ReceiveHistoryEntry(
      id: 'file-receipt',
      batchId: 'batch-identity',
      fileName: 'fixture.txt',
      fileType: FileType.text,
      path: 'fixture.txt',
      savedToGallery: false,
      isMessage: false,
      fileSize: 12,
      senderAlias: 'Fixture',
      timestamp: DateTime.utc(2026, 1, 2),
    );
    await service.setReceiveHistory([entry]);
    await service.setDesktopRecipients(['fingerprint']);
    await service.setWindowOffsetX(80);
    await service.setWindowOffsetY(90);
    await service.setWindowWidth(1000);
    await service.setWindowHeight(680);
    final preferences = await SharedPreferences.getInstance();
    final serialized = jsonDecode(preferences.getStringList('ls_receive_history')!.single) as Map<String, dynamic>;
    expect(serialized['id'], 'file-receipt');
    expect(serialized['batchId'], 'batch-identity');
    expect(service.getReceiveHistory().single, entry);
    expect(preferences.getStringList('kaze_desktop_recipients'), ['fingerprint']);
    expect(service.getDesktopRecipients(), ['fingerprint']);
    expect(service.getWindowLastDimensions()!.position, const Offset(80, 90));
    expect(service.getWindowLastDimensions()!.size, const Size(1000, 680));
  });
}
