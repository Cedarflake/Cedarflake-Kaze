import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:localsend_app/gen/strings.g.dart';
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

    test('Chinese Kaze screens have translations without relying on the English fallback', () async {
      // Slang can compile a missing string by inheriting it from the base locale.
      Future<Set<String>> screenKeys(String locale) async {
        final source = await File('assets/i18n/$locale.json').readAsString();
        final translations = jsonDecode(source) as Map<String, dynamic>;
        final keys = <String>{};
        void collect(String path, Object? value) {
          if (value is Map<String, dynamic>) {
            for (final entry in value.entries) {
              if (!entry.key.startsWith('@')) collect('$path.${entry.key}', entry.value);
            }
          } else if (value is String && value.trim().isNotEmpty || value is List && value.isNotEmpty) {
            keys.add(path);
          }
        }

        for (final screen in ['sendTab', 'receiveTab', 'settingsTab', 'receiveHistoryPage', 'aboutPage', 'changelogPage']) {
          collect(screen, translations[screen]);
        }
        return keys;
      }

      final english = await screenKeys('en');
      expect(english, isNotEmpty);
      for (final locale in ['zh-CN', 'zh-HK', 'zh-TW']) {
        expect(english.difference(await screenKeys(locale)), isEmpty, reason: locale);
      }
    });
  });
}
