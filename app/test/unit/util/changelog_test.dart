import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/model/changelog.dart';
import 'package:localsend_app/util/changelog.dart';

void main() {
  test('each locale has a translation for every entry in every bundled Kaze release', () async {
    final source = await File('assets/CHANGELOG.md').readAsString();
    final releases = parseChangelog(source);
    final versions = RegExp(r'^# Cedarflake Kaze (\S+)', multiLine: true).allMatches(source).map((match) => match.group(1));
    expect(versions, isNotEmpty);
    expect(releases.map((release) => release.version), versions);
    expect(releases.expand((release) => release.entries).length, RegExp(r'^- ', multiLine: true).allMatches(source).length);
    for (final locale in AppLocale.values.where((locale) => locale != AppLocale.en)) {
      final translations = (await locale.build()).changelogPage.notes;
      for (final release in releases) {
        final entries = translations[release.version];
        expect(entries, hasLength(release.entries.length), reason: '$locale ${release.version}');
        expect(entries!.every((line) => line.trim().isNotEmpty), isTrue);
      }
    }
  });

  test('parseChangelog splits releases into categorized entries', () {
    final releases = parseChangelog('''
## 1.19.0 (2026-11-21)

- feat(cli)!: replace `--file` with the `send` command (@otanim)
- fix(android, ios): keep file names
  when saving (@Tienisto)
- i18n: add Kyrgyz (@nidara-duo)

## 1.18.1

Android+iOS only hotfix update.

- Initial Release
''');

    expect(releases.map((r) => r.version), ['1.19.0', '1.18.1']);
    expect(releases[0].date, DateTime(2026, 11, 21));
    expect(releases[1].date, null);
    expect(releases[1].notes, 'Android+iOS only hotfix update.');

    final [feature, fix, i18n] = releases[0].entries;
    expect((feature.category, feature.breaking), (ChangelogCategory.feature, true));
    expect(feature.scopes, ['cli']);
    expect(feature.text, 'replace `--file` with the `send` command (@otanim)');
    expect((fix.category, fix.breaking), (ChangelogCategory.fix, false));
    expect(fix.scopes, ['android', 'ios']);
    expect(fix.text, 'keep file names when saving (@Tienisto)');
    expect((i18n.category, i18n.text), (ChangelogCategory.feature, 'add Kyrgyz (@nidara-duo)'));
    expect(i18n.scopes, ['i18n']);
    expect((releases[1].entries.single.category, releases[1].entries.single.text), (ChangelogCategory.other, 'Initial Release'));
  });

  test('the numeric host version resolves only the current matching Kaze preview', () {
    const notes = '# Cedarflake Kaze 0.1.0-alpha.10\n- Current\n# Cedarflake Kaze 0.0.9-alpha.1\n- Older';
    final current = installedRelease('0.1.0+74', notes)!;
    expect(current.version, '0.1.0-alpha.10');
    expect(isNewerVersion(current.version, '0.1.0'), isFalse);
    expect(isNewerVersion(current.version, '0.1.0-alpha.9'), isTrue);
    expect(installedRelease('0.0.9', notes), isNull);
    expect(installedRelease('0.1.0-alpha.8', notes), isNull);
    expect(installedRelease('0.1.0', '## 0.1.0-alpha.10'), isNull);
    expect(installedRelease('0.1.0', ''), isNull);
    expect(installedRelease('0.1.0', '$notes\n# Cedarflake Kaze 0.1.0')?.version, '0.1.0');
    expect(installedRelease('0.0.9-alpha.1', notes)?.version, '0.0.9-alpha.1');
  });

  test('isNewerVersion compares numerically', () {
    expect(isNewerVersion('0.1.0-beta.1', '0.1.0-alpha.8'), true);
    expect(isNewerVersion('0.1.0-alpha.8', '0.1.0-beta.1'), false);
    expect(isNewerVersion('0.1.0-alpha.10', '0.1.0-alpha.9'), true);
    expect(isNewerVersion('0.1.0', '0.1.0-alpha.9'), true);
    expect(isNewerVersion('0.1.0-alpha.9', '0.1.0'), false);
    expect(isNewerVersion('0.1.0+74', '0.1.0+73'), false);
    expect(isNewerVersion('1.10.0', '1.9.2'), true);
    expect(isNewerVersion('1.19.0', '1.19.0'), false);
    expect(isNewerVersion('1.18.2', '1.19.0'), false);
  });
}
