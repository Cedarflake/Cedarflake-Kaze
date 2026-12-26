import 'dart:convert';

import 'package:collection/collection.dart';
import 'package:localsend_app/model/changelog.dart';

final _heading = RegExp(r'^(?:# Cedarflake Kaze |## )(\d+(?:\.\d+)+(?:-[\w.-]+)?(?:\+[\w.-]+)?)(?: \(([^)]+)\))?\s*$', multiLine: true);
final _entry = RegExp(r'^(\w+)(?:\((.+?)\))?(!)?: (.+)$');

const _categories = {
  'feat': ChangelogCategory.feature,
  'i18n': ChangelogCategory.feature,
  'security': ChangelogCategory.security,
  'perf': ChangelogCategory.performance,
  'fix': ChangelogCategory.fix,
};

List<ChangelogRelease> parseChangelog(String markdown) {
  final headings = _heading.allMatches(markdown).toList();
  return [
    for (final (index, heading) in headings.indexed)
      _parseRelease(
        heading,
        const LineSplitter().convert(markdown.substring(heading.end, headings.elementAtOrNull(index + 1)?.start).trim()),
      ),
  ];
}

ChangelogRelease _parseRelease(Match heading, List<String> lines) {
  final notes = <String>[];
  final entries = <String>[];
  for (final line in lines.where((line) => line.isNotEmpty)) {
    if (line.startsWith('- ')) {
      entries.add(line.substring(2));
    } else if (line.startsWith(' ') && entries.isNotEmpty) {
      // An indented line continues the entry above it.
      entries.last = '${entries.last} ${line.trim()}';
    } else {
      notes.add(line);
    }
  }
  return ChangelogRelease(
    version: heading.group(1)!,
    date: DateTime.tryParse(heading.group(2) ?? ''),
    notes: notes.join('\n'),
    entries: entries.map(_parseEntry).toList(),
  );
}

ChangelogEntry _parseEntry(String entry) {
  final match = _entry.firstMatch(entry);
  if (match == null) {
    return ChangelogEntry(category: ChangelogCategory.other, scopes: const [], breaking: false, text: entry);
  }
  final type = match.group(1)!;
  final category = _categories[type];
  return ChangelogEntry(
    category: category ?? ChangelogCategory.other,
    scopes: [
      // A translation is a feature to the user, the badge keeps the context that the `i18n:` prefix gave.
      if (type == 'i18n') type,
      ...?match.group(2)?.split(',').map((scope) => scope.trim()),
    ],
    breaking: match.group(3) != null,
    // Types without a group of their own (e.g. `docs:`) keep their prefix, the text is not self-explanatory without it.
    text: category == null ? '$type: ${match.group(4)}' : match.group(4)!,
  );
}

/// The platform can omit Kaze's preview suffix. Only the leading bundled
/// Kaze entry may supply it, never a past release with the same base version.
ChangelogRelease? installedRelease(String version, String markdown) {
  final installed = version.split('+').first;
  final releases = parseChangelog(markdown);
  final exact = releases.firstWhereOrNull((release) => release.version.split('+').first == installed);
  if (exact != null) return exact;
  final latest = releases.firstOrNull;
  if (latest == null || installed.contains('-') || !markdown.trimLeft().startsWith('# Cedarflake Kaze ')) return null;
  return latest.version.startsWith('$installed-') ? latest : null;
}

/// Compare the app's dotted releases and numbered preview tags. A build
/// number by itself never announces a new release.
bool isNewerVersion(String version, String other) {
  final a = version.split('+').first.split('-');
  final b = other.split('+').first.split('-');
  final base = compareNatural(a.first, b.first);
  if (base != 0) return base > 0;
  if (a.length == 1 || b.length == 1) return a.length < b.length;
  return compareNatural(a.skip(1).join('-'), b.skip(1).join('-')) > 0;
}
