import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:localsend_app/util/shared_preferences/shared_preferences_file.dart';
import 'package:localsend_app/util/shared_preferences/shared_preferences_portable.dart';
import 'package:path/path.dart' as path;

void main() {
  test('should put settings.json next to the executable', () {
    expect(
      buildSettingsPath(
        executablePath: path.join('opt', 'localsend', 'localsend_app'),
        fallbackDirectory: () => fail('The fallback should not be used when the executable is known'),
      ),
      path.join('opt', 'localsend', 'settings.json'),
    );
  });

  test('should fall back to the working directory when the executable is unknown', () {
    // https://github.com/localsend/localsend/issues/3021
    expect(
      buildSettingsPath(
        executablePath: null,
        fallbackDirectory: () => path.join('home', 'user'),
      ),
      path.join('home', 'user', 'settings.json'),
    );
  });

  group('desktop file store', () {
    late Directory profile;
    late File file;
    late SharedPreferencesFile store;

    setUp(() async {
      profile = await Directory.systemTemp.createTemp('kaze-prefs-test-');
      file = File(path.join(profile.path, 'settings.json'));
      store = SharedPreferencesFile(filePath: file.path, beautify: true);
    });
    tearDown(() => profile.delete(recursive: true));

    test('a damaged profile survives initialization and later writes without exposing its contents', () async {
      const invalid = '{"flutter.key":"private-fixture",';
      await file.writeAsString(invalid);
      final failure = throwsA(isA<FormatException>().having((error) => error.toString(), 'diagnostic', isNot(contains('private-fixture'))));
      await expectLater(store.getAll(), failure);
      await expectLater(store.setValue('Int', 'flutter.version', 1), failure);
      expect(await file.readAsString(), invalid);
    });

    test('an empty portable marker accepts ordered writes and a reset survives the next update', () async {
      await file.create();
      expect(await store.getAll(), isEmpty);
      await Future.wait([
        store.setValue('Int', 'flutter.old', 1),
        store.clear(),
        store.setValue('Bool', 'flutter.enabled', true),
        store.setValue('String', 'flutter.name', 'Device'),
        store.remove('flutter.enabled'),
      ]);
      final expected = {'flutter.name': 'Device'};
      expect(await store.getAll(), expected);
      expect(jsonDecode(await file.readAsString()), expected);
      expect(await profile.list().map((item) => item.path).toList(), [file.path]);
    });

    test('a failed write cannot leak into a later save', () async {
      await store.setValue('Int', 'flutter.first', 1);
      await expectLater(store.setValue('Double', 'flutter.bad', double.nan), throwsA(isA<JsonUnsupportedObjectError>()));
      await store.setValue('Int', 'flutter.last', 2);
      expect(await SharedPreferencesFile(filePath: file.path).getAll(), {'flutter.first': 1, 'flutter.last': 2});
    });
  });
}
