// Modified by Cedarflake for Kaze: searchable Android app selection with per-app checkboxes.
import 'package:device_apps/device_apps.dart';
import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/provider/apk_provider.dart';
import 'package:localsend_app/provider/selection/selected_sending_files_provider.dart';
import 'package:localsend_app/util/native/cross_file_converters.dart';
import 'package:localsend_app/util/ui/snackbar.dart';
import 'package:localsend_app/widget/animations/kaze_motion.dart';
import 'package:localsend_app/widget/file_thumbnail.dart';
import 'package:localsend_app/widget/loading_content.dart';
import 'package:localsend_app/widget/transfer_controls.dart';
import 'package:localsend_isolates/model/file_type.dart';
import 'package:localsend_isolates/util/file_size_helper.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';
import 'package:refena_flutter/refena_flutter.dart';

class ApkPickerPage extends StatefulWidget {
  const ApkPickerPage({super.key});

  @override
  State<ApkPickerPage> createState() => _ApkPickerPageState();
}

class _ApkPickerPageState extends State<ApkPickerPage> with Refena {
  final _search = TextEditingController();
  final _selected = <String, Application>{};
  bool _includeSystem = false;
  bool _launchableOnly = true;
  bool _adding = false;

  @override
  void dispose() {
    _search.dispose();
    // Release the installed application icons when the picker closes.
    ref.dispose(apkProvider);
    ref.dispose(apkSizeProvider);
    super.dispose();
  }

  void _toggle(Application app) {
    setState(() {
      if (_selected.remove(app.packageName) == null) _selected[app.packageName] = app;
    });
  }

  Future<void> _add(Iterable<Application> apps) async {
    if (_adding) return;
    setState(() => _adding = true);
    try {
      await ref
          .redux(selectedSendingFilesProvider)
          .dispatchAsync(
            AddFilesAction(files: apps.toList(), converter: CrossFileConverters.convertApplication),
          );
    } catch (_) {
      if (mounted) {
        setState(() => _adding = false);
        context.showSnackBar(t.sendTab.unreadableSelection);
      }
      return;
    }
    if (mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final labels = t.apkPickerPage;
    final apps = ref.watch(apkProvider((includeSystemApps: _includeSystem, onlyAppsWithLaunchIntent: _launchableOnly)));
    return Scaffold(
      appBar: AppBar(
        title: Text(labels.title),
        actions: [
          MenuAnchor(
            consumeOutsideTap: true,
            animated: !KazeMotion.reduced(context),
            menuChildren: [
              CheckboxMenuButton(
                value: !_includeSystem,
                closeOnActivate: false,
                onChanged: (_) => setState(() => _includeSystem = !_includeSystem),
                child: Text(labels.excludeSystemApps),
              ),
              CheckboxMenuButton(
                value: _launchableOnly,
                closeOnActivate: false,
                onChanged: (_) => setState(() => _launchableOnly = !_launchableOnly),
                child: Text(labels.excludeAppsWithoutLaunchIntent),
              ),
            ],
            builder: (context, controller, _) => IconButton(
              tooltip: labels.filters,
              icon: const Icon(Symbols.filter_list_rounded),
              onPressed: () => controller.isOpen ? controller.close() : controller.open(),
            ),
          ),
        ],
      ),
      body: SafeArea(
        top: false,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: SearchBar(
                    controller: _search,
                    hintText: MaterialLocalizations.of(context).searchFieldLabel,
                    leading: const Icon(Symbols.search_rounded),
                    onChanged: (_) => setState(() {}),
                    trailing: [
                      if (_search.text.isNotEmpty)
                        IconButton(
                          tooltip: MaterialLocalizations.of(context).deleteButtonTooltip,
                          onPressed: () => setState(_search.clear),
                          icon: const Icon(Symbols.clear_rounded),
                        ),
                    ],
                  ),
                ),
                Expanded(
                  child: apps.when(
                    data: _list,
                    loading: () => const LoadingContent(),
                    error: (_, _) => Center(
                      child: ListView(
                        shrinkWrap: true,
                        children: [
                          Text(labels.loadFailed, textAlign: TextAlign.center),
                          Center(
                            child: TextButton(onPressed: () => ref.rebuild(apkProvider), child: Text(t.progressPage.retry)),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                if (_selected.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
                    child: Row(
                      children: [
                        Expanded(child: Text(t.sendTab.mobile.selected(n: _selected.length))),
                        TextButton(onPressed: _adding ? null : () => setState(_selected.clear), child: Text(t.sendTab.mobile.clear)),
                        const SizedBox(width: 8),
                        FilledButton.icon(
                          onPressed: _adding ? null : () => _add(_selected.values),
                          icon: const Icon(Symbols.add_rounded),
                          label: Text(t.general.add),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _list(List<Application> apps) {
    final query = _search.text.trim().toLowerCase();
    final results = query.isEmpty
        ? apps
        : apps.where((app) => app.appName.toLowerCase().contains(query) || app.packageName.toLowerCase().contains(query)).toList();
    if (results.isEmpty) return Center(child: Text(t.apkPickerPage.noResults));
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      itemCount: results.length,
      itemBuilder: (context, index) {
        final app = results[index];
        return ListTile(
          key: ValueKey(app.packageName),
          shape: transferTileShape,
          enabled: !_adding,
          leading: app is ApplicationWithIcon
              ? MemoryThumbnail(bytes: app.icon, size: 40, fileType: FileType.apk)
              : const Icon(Symbols.android_rounded, size: 40),
          title: Text(app.appName, maxLines: 1, overflow: TextOverflow.ellipsis),
          subtitle: Consumer(
            builder: (context, ref) {
              final size = ref.watch(apkSizeProvider(app.apkFilePath)).data;
              return Text(
                [
                  if (app.versionName != null) 'v${app.versionName}',
                  if (size != null) size.asReadableFileSize,
                  app.packageName,
                ].join(' · '),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              );
            },
          ),
          trailing: Checkbox(
            shape: const CircleBorder(),
            markInsets: const EdgeInsets.all(2),
            semanticLabel: app.appName,
            value: _selected.containsKey(app.packageName),
            onChanged: _adding ? null : (_) => _toggle(app),
          ),
          onLongPress: () => _toggle(app),
          onTap: () => _selected.isEmpty ? _add([app]) : _toggle(app),
        );
      },
    );
  }
}
