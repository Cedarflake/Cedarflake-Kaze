// Modified by Cedarflake for Kaze: keep language selection in the settings workspace.
import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/provider/settings_provider.dart';
import 'package:localsend_app/provider/tv_provider.dart';
import 'package:localsend_app/util/i18n.dart';
import 'package:localsend_app/util/native/platform_check.dart';
import 'package:localsend_app/widget/animations/kaze_motion.dart';
import 'package:localsend_app/widget/kaze_scroll_behavior.dart';
import 'package:localsend_app/widget/settings_section.dart';
import 'package:localsend_app/widget/tv_focus_ring.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';
import 'package:refena_flutter/refena_flutter.dart';

class LanguageSetting extends StatefulWidget {
  const LanguageSetting({required this.onOpenPage, super.key});

  final VoidCallback onOpenPage;

  @override
  State<LanguageSetting> createState() => _LanguageSettingState();
}

class _LanguageSettingState extends State<LanguageSetting> {
  final _focus = FocusNode();
  bool _open = false;

  @override
  void dispose() {
    _focus.dispose();
    super.dispose();
  }

  Future<void> _showSheet() async {
    final desktop = Theme.of(context).platform.isKazeDesktop;
    setState(() => _open = true);
    try {
      await showModalBottomSheet<void>(
        context: context,
        useRootNavigator: !desktop,
        isScrollControlled: true,
        useSafeArea: true,
        showDragHandle: true,
        sheetAnimationStyle: KazeMotion.reveal(context),
        builder: (context) => Padding(
          padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
          child: SafeArea(
            top: false,
            child: SizedBox(
              height: desktop ? 360 : math.min(600, MediaQuery.sizeOf(context).height * .76),
              child: _LanguageList(close: () => Navigator.pop(context), desktop: desktop),
            ),
          ),
        ),
      );
    } finally {
      if (mounted) setState(() => _open = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final locale = context.watch(settingsProvider.select((s) => s.locale));
    final tv = context.watch(tvProvider);
    final label = t.settingsTab.general.language;
    final value = locale?.getLocaleName() ?? t.settingsTab.general.languageOptions.system;
    return SettingsRow(
      label: label,
      icon: Symbols.translate_rounded,
      trailing: SettingsValueButton(
        label: label,
        focusNode: _focus,
        value: Text(value),
        icon: tv ? const Icon(Symbols.chevron_right_rounded, size: 20) : DisclosureArrow(expanded: _open, size: 20),
        onPressed: tv ? widget.onOpenPage : _showSheet,
      ),
    );
  }
}

/// TV retains a full-size list for directional navigation.
class LanguagePage extends StatelessWidget {
  const LanguagePage({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(Translations.of(context).settingsTab.general.language)),
    body: _LanguageList(tv: true, close: () => Navigator.pop(context)),
  );
}

class _LanguageList extends StatefulWidget {
  const _LanguageList({required this.close, this.desktop = false, this.tv = false});

  final VoidCallback close;
  final bool desktop;
  final bool tv;

  @override
  State<_LanguageList> createState() => _LanguageListState();
}

class _LanguageListState extends State<_LanguageList> {
  final _query = TextEditingController();
  final _scroll = ScrollController();
  final _first = FocusNode();
  final _search = FocusNode();

  @override
  void dispose() {
    _query.dispose();
    _scroll.dispose();
    _first.dispose();
    _search.dispose();
    super.dispose();
  }

  Future<void> _select(AppLocale? locale) async {
    final route = ModalRoute.of(context);
    if (route == null || !route.isCurrent) return;
    final settings = context.ref.notifier(settingsProvider);
    widget.close();
    if (settings.state.locale == locale) return;
    await route.completed;
    await settings.setLocale(locale);
    if (locale == null) {
      await LocaleSettings.useDeviceLocale();
    } else {
      await LocaleSettings.setLocale(locale);
    }
  }

  void _filter(String _) {
    if (_scroll.hasClients) _scroll.jumpTo(0);
    setState(() {});
  }

  void _focusFirst() {
    if (_scroll.hasClients) _scroll.jumpTo(0);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && _first.context != null) _first.requestFocus();
    });
  }

  @override
  Widget build(BuildContext context) {
    final active = context.watch(settingsProvider.select((s) => s.locale));
    final theme = Theme.of(context);
    final compact = !widget.desktop && MediaQuery.sizeOf(context).height < 480;
    final labels = t.settingsTab.general.languageOptions;
    final filter = _query.text.trim().toLowerCase().replaceAll('_', '-');
    final choices = <AppLocale?>[
      if (filter.isEmpty || labels.system.toLowerCase().contains(filter)) null,
      for (final locale in orderedLanguages(active ?? LocaleSettings.currentLocale))
        if (locale.getLocaleName().toLowerCase().contains(filter) || locale.languageTag.toLowerCase().contains(filter)) locale,
    ];
    final items = SliverChildBuilderDelegate((context, index) {
      final locale = choices[index];
      const shape = RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(12)));
      final tile = ListTile(
        key: ValueKey('locale-${locale?.languageTag ?? "system"}'),
        focusNode: index == 0 ? _first : null,
        autofocus: widget.tv && index == 0,
        shape: shape,
        selected: locale == active,
        contentPadding: const EdgeInsetsDirectional.only(start: 12, end: 16),
        minLeadingWidth: SettingsSelectionDot.width,
        horizontalTitleGap: 12,
        minTileHeight: widget.tv ? 56 : 48,
        leading: SettingsSelectionDot(selected: locale == active),
        title: Text(locale?.getLocaleName() ?? labels.system),
        trailing: locale == null
            ? null
            : Text(locale.languageTag, style: theme.textTheme.labelSmall?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
        onTap: () => _select(locale),
      );
      return widget.tv ? TvFocusRing.around(shape: shape, child: tile) : tile;
    }, childCount: choices.length);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (!widget.tv) ...[
          if (!compact)
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 16),
              child: Semantics(
                header: true,
                child: Text(t.settingsTab.general.language, style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w600)),
              ),
            ),
          Padding(
            padding: EdgeInsets.fromLTRB(16, 0, 16, compact ? 0 : 8),
            child: CallbackShortcuts(
              bindings: {
                const SingleActivator(LogicalKeyboardKey.arrowDown): _focusFirst,
                const SingleActivator(LogicalKeyboardKey.escape): widget.close,
              },
              child: SearchBar(
                key: const ValueKey('language-search'),
                constraints: compact ? const BoxConstraints(minHeight: kMinInteractiveDimension) : null,
                focusNode: _search,
                controller: _query,
                autoFocus: widget.desktop,
                hintText: labels.search,
                leading: const Icon(Symbols.search_rounded),
                textInputAction: TextInputAction.search,
                onChanged: _filter,
                onSubmitted: (_) {
                  if (choices.length == 1) {
                    _select(choices.single); // ignore: discarded_futures
                  } else {
                    _focusFirst();
                  }
                },
                trailing: [
                  if (_query.text.isNotEmpty)
                    IconButton(
                      tooltip: MaterialLocalizations.of(context).clearButtonTooltip,
                      icon: const Icon(Symbols.close_rounded),
                      onPressed: () {
                        _query.clear();
                        _filter('');
                        _search.requestFocus();
                      },
                    ),
                ],
              ),
            ),
          ),
        ],
        Expanded(
          child: choices.isEmpty
              ? Center(
                  child: Text(labels.noResults, style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
                )
              : ScrollConfiguration(
                  behavior: const KazeScrollBehavior(),
                  child: CustomScrollView(
                    controller: _scroll,
                    slivers: [
                      SliverPadding(
                        padding: const EdgeInsets.fromLTRB(8, 0, 8, 8),
                        sliver: widget.desktop && MediaQuery.textScalerOf(context).scale(16) <= 20
                            ? SliverGrid(
                                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 2,
                                  mainAxisExtent: 48,
                                  crossAxisSpacing: 16,
                                ),
                                delegate: items,
                              )
                            : SliverList(delegate: items),
                      ),
                    ],
                  ),
                ),
        ),
      ],
    );
  }
}
