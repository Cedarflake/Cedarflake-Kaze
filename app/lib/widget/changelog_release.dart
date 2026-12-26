import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/model/changelog.dart';
import 'package:localsend_app/util/system_date_time_formatter.dart';
import 'package:localsend_app/widget/device_bage.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

class ChangelogReleaseTitle extends StatelessWidget {
  const ChangelogReleaseTitle({required this.release, this.title, super.key});

  final ChangelogRelease release;
  final String? title;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title ?? release.version, style: title == null ? theme.textTheme.titleMediumEmphasized : null),
        if (release.date case final date?)
          Text(SystemDateTimeFormatter.date(context, date), style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
      ],
    );
  }
}

String _scopeLabel(String scope) => switch (scope.toLowerCase()) {
  'android' => 'Android',
  'ios' => 'iOS',
  'macos' || 'mac' => 'macOS',
  'windows' => 'Windows',
  'linux' => 'Linux',
  'cli' => 'CLI',
  'desktop' => t.changelogPage.desktop,
  'mobile' => t.changelogPage.mobile,
  'i18n' => t.changelogPage.translation,
  _ => scope,
};

class ChangelogReleaseBody extends StatelessWidget {
  const ChangelogReleaseBody({required this.release, super.key});

  final ChangelogRelease release;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final labels = t.changelogPage;
    final copy = labels.notes[release.version];
    // New entries can ship before the translations. Never attach an older
    // translation to the wrong bullet, platform tag or breaking change.
    final localized = copy != null && copy.length == release.entries.length ? copy : null;
    final grouped = release.entries.any((entry) => entry.category != ChangelogCategory.other);
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 12,
      children: [
        if (release.notes.isNotEmpty) Text(release.notes, style: theme.textTheme.bodyLarge),
        for (final (category, icon, label) in [
          (ChangelogCategory.feature, Symbols.auto_awesome_rounded, labels.features),
          (ChangelogCategory.security, Symbols.shield_rounded, labels.security),
          (ChangelogCategory.performance, Symbols.speed_rounded, labels.performance),
          (ChangelogCategory.fix, Symbols.bug_report_rounded, labels.fixes),
          (ChangelogCategory.other, Symbols.more_horiz_rounded, labels.other),
        ])
          if (release.entries.any((entry) => entry.category == category)) ...[
            if (grouped)
              Semantics(
                header: true,
                child: Row(
                  spacing: 8,
                  children: [
                    Icon(icon, size: 20, color: colors.primary),
                    Expanded(
                      child: Text(label, style: theme.textTheme.titleSmallEmphasized?.copyWith(color: colors.primary)),
                    ),
                  ],
                ),
              ),
            for (final (index, entry) in release.entries.indexed)
              if (entry.category == category) _ReleaseEntry(entry: entry, text: localized?[index] ?? entry.text),
          ],
      ],
    );
  }
}

class _ReleaseEntry extends StatelessWidget {
  const _ReleaseEntry({required this.entry, required this.text});

  final ChangelogEntry entry;
  final String text;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final code = TextStyle(
      fontFamily: switch (theme.platform) {
        TargetPlatform.iOS || TargetPlatform.macOS => 'Menlo',
        TargetPlatform.windows => 'Consolas',
        _ => 'monospace',
      },
    );
    final style = theme.textTheme.bodyMedium?.copyWith(color: colors.onSurface);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 12,
      children: [
        ExcludeSemantics(
          child: Text('•', style: style?.copyWith(color: colors.primary)),
        ),
        Expanded(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 4,
            children: [
              if (entry.scopes.isNotEmpty || entry.breaking)
                Wrap(
                  spacing: 4,
                  runSpacing: 4,
                  children: [
                    for (final scope in entry.scopes)
                      DeviceBadge(
                        backgroundColor: colors.secondaryContainer,
                        foregroundColor: colors.onSecondaryContainer,
                        label: _scopeLabel(scope),
                      ),
                    if (entry.breaking)
                      DeviceBadge(backgroundColor: colors.errorContainer, foregroundColor: colors.onErrorContainer, label: t.changelogPage.breaking),
                  ],
                ),
              Text.rich(
                TextSpan(
                  children: [
                    for (final (index, segment) in text.split('`').indexed)
                      if (index.isOdd)
                        TextSpan(text: segment, style: code)
                      else
                        for (final (i, part) in segment.split('**').indexed)
                          TextSpan(
                            text: part,
                            style: i.isOdd ? const TextStyle(fontWeight: FontWeight.w600) : null,
                          ),
                  ],
                ),
                style: style,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
