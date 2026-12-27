import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/util/i18n.dart';
import 'package:localsend_app/util/notification_strings.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  group('i18n', () {
    test('Should compile', () {
      // The following test will fail if the i18n file is either not compiled
      // or there are compile-time errors.
      expect(AppLocale.en.translations.general.accept, 'Accept');
    });

    test('All locales should be supported by Flutter', () {
      for (final locale in AppLocale.values) {
        expect(kMaterialSupportedLanguages, contains(locale.languageCode));
      }
    });

    test('all Kaze screens have translations without relying on the English fallback', () async {
      // Slang can compile a missing string by inheriting it from the base locale.
      Future<Set<String>> screenKeys(String locale) async {
        final source = await File('assets/i18n/$locale.json').readAsString();
        final translations = jsonDecode(source) as Map<String, dynamic>;
        final keys = <String>{};
        void collect(String path, Object? value) {
          if (value is Map<String, dynamic>) {
            // A language can use fewer or more plural forms than English.
            if (value.containsKey('other') && value.keys.every(const {'zero', 'one', 'two', 'few', 'many', 'other'}.contains)) {
              collect(path, value['other']);
              return;
            }
            for (final entry in value.entries) {
              if (entry.key.startsWith('@') || entry.key.startsWith('_') || entry.key.contains('ignoreMissing')) continue;
              collect('$path.${entry.key.split('(').first}', entry.value);
            }
          } else if (value is String && value.trim().isNotEmpty ||
              value is List && value.isNotEmpty && value.every((s) => s is String && s.trim().isNotEmpty)) {
            keys.add(path);
          }
        }

        collect('', translations);
        return keys;
      }

      final english = await screenKeys('en');
      expect(english, isNotEmpty);
      for (final locale in AppLocaleUtils.supportedLocalesRaw) {
        expect(english.difference(await screenKeys(locale)), isEmpty, reason: locale);
      }
    });

    test('a running notification follows locale switches and file counts use the local plural rules', () async {
      final previous = LocaleSettings.currentLocale;
      addTearDown(() async => LocaleSettings.setLocale(previous));
      await initI18n();
      final notification = notificationStrings;
      await LocaleSettings.setLocale(AppLocale.ru);
      final receiving = notification.titleReceiving;
      expect(receiving, t.progressPage.titleReceiving);
      expect(t.progressPage.fileCount(n: 2), '2 файла');
      expect(t.progressPage.fileCount(n: 11), '11 файлов');
      expect(t.progressPage.fileCount(n: 21), '21 файл');
      await LocaleSettings.setLocale(AppLocale.ar);
      expect(t.progressPage.fileCount(n: 2), 'ملفان');
      expect(t.progressPage.fileCount(n: 3), '3 ملفات');
      await LocaleSettings.setLocale(AppLocale.zhCn);
      expect(notification.titleReceiving, isNot(receiving));
      expect(notification.titleReceiving, t.progressPage.titleReceiving);
      expect(notification.remainingTimeLong(h: 1, m: 0), '1小时');
      expect(notification.remainingTimeLong(h: 2, m: 5), t.progressPage.remainingTime.hours(h: 2, m: 5));
    });
  });
}
