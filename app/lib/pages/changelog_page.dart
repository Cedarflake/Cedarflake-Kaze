// Modified by Cedarflake for the Kaze preview and bundled release notes.
import 'package:localsend_app/gen/assets.gen.dart';
import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/model/changelog.dart';
import 'package:localsend_app/util/changelog.dart';
import 'package:localsend_app/widget/animations/kaze_motion.dart';
import 'package:localsend_app/widget/changelog_release.dart';
import 'package:localsend_app/widget/kaze_list_item.dart';
import 'package:localsend_app/widget/loading_content.dart';
import 'package:localsend_app/widget/responsive_list_view.dart';
import 'package:localsend_app/widget/transfer_controls.dart';
import 'package:localsend_app/widget/transfer_notice.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

class ChangelogPage extends StatefulWidget {
  const ChangelogPage({super.key});

  @override
  State<ChangelogPage> createState() => _ChangelogPageState();
}

class _ChangelogPageState extends State<ChangelogPage> {
  AssetBundle? _bundle;
  late Future<List<ChangelogRelease>> _releases;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final bundle = DefaultAssetBundle.of(context);
    if (identical(_bundle, bundle)) return;
    _bundle = bundle;
    _releases = _load(bundle);
  }

  Future<List<ChangelogRelease>> _load(AssetBundle bundle) async {
    final source = await bundle.loadString(Assets.changelog, cache: false);
    final releases = parseChangelog(source);
    if (source.trim().isNotEmpty && releases.isEmpty) throw const FormatException('Missing release headings');
    return releases;
  }

  @override
  Widget build(BuildContext context) {
    final labels = t.changelogPage;
    final request = _releases;
    return Scaffold(
      appBar: AppBar(title: Text(labels.title)),
      body: FutureBuilder(
        future: request,
        builder: (context, data) {
          final loading = data.connectionState != ConnectionState.done;
          if (data.hasError) {
            return Center(
              child: ResponsiveListView(
                padding: transferDetailPadding,
                tabletPadding: transferWideDetailPadding,
                children: [
                  TransferNotice(
                    centered: true,
                    message: labels.loadFailed,
                    action: TextButton.icon(
                      icon: LoadingContent.action(busy: loading, semanticsLabel: t.progressPage.retry, content: const Icon(Symbols.refresh_rounded)),
                      label: Text(t.progressPage.retry),
                      onPressed: loading
                          ? null
                          : () {
                              if (!identical(request, _releases)) return;
                              // A missing asset can fail before the next frame attaches
                              // FutureBuilder. It still receives the same error for display.
                              final retry = _load(_bundle!)..ignore();
                              setState(() {
                                _releases = retry;
                              });
                            },
                    ),
                  ),
                ],
              ),
            );
          }
          if (loading) return const LoadingContent();
          final releases = data.requireData;
          if (releases.isEmpty) {
            return ResponsiveListView(
              padding: transferDetailPadding,
              tabletPadding: transferWideDetailPadding,
              children: [
                Text(labels.preview, style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 12),
                for (final change in labels.notes['preview'] ?? const <String>[])
                  Padding(padding: const EdgeInsets.symmetric(vertical: 8), child: Text(change)),
              ],
            );
          }
          return ResponsiveListView.builder(
            maxWidth: 720,
            padding: transferDetailPadding,
            tabletPadding: transferWideDetailPadding,
            itemCount: releases.length,
            itemBuilder: (context, index) {
              final release = releases[index];
              return KazeListItem(
                index: index,
                count: releases.length,
                child: ExpansionTile(
                  key: PageStorageKey(release.version),
                  initiallyExpanded: index == 0,
                  expansionAnimationStyle: KazeMotion.reveal(context),
                  shape: const Border(),
                  collapsedShape: const Border(),
                  title: ChangelogReleaseTitle(release: release),
                  expandedCrossAxisAlignment: CrossAxisAlignment.stretch,
                  childrenPadding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
                  children: [ChangelogReleaseBody(release: release)],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
