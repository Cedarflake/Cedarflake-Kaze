import 'dart:async';
import 'dart:typed_data';

import 'package:flutter/services.dart' show CachingAssetBundle;
import 'package:flutter_test/flutter_test.dart';
import 'package:localsend_app/gen/assets.gen.dart';
import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/pages/changelog_page.dart';
import 'package:localsend_app/pages/tabs/transfer_workspace.dart';
import 'package:localsend_app/provider/whats_new_provider.dart';
import 'package:localsend_app/util/changelog.dart';
import 'package:localsend_app/widget/dialogs/whats_new_dialog.dart';
import 'package:localsend_app/widget/loading_content.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';
import 'package:refena_flutter/refena_flutter.dart';

import 'native_transfer_test.dart' show workspaceFixture;

const _notes = '''
# Cedarflake Kaze 3.0.0-alpha.2
- feat(desktop, ios)!: Use `name` for **this item**.
- security: Require confirmation.
- perf: Load fewer previews.
- fix(mobile): Keep selection.

## 2.0.1
- Previous update.
''';

class _NotesBundle extends CachingAssetBundle {
  final calls = <Completer<String>>[];
  bool failImmediately = false;

  @override
  Future<ByteData> load(String key) => throw StateError('Unexpected asset request');

  @override
  Future<String> loadString(String key, {bool cache = true}) {
    expect(key, Assets.changelog);
    final read = Completer<String>();
    calls.add(read);
    if (failImmediately) read.completeError(StateError('private fixture path'));
    return read.future;
  }
}

void main() {
  final releases = parseChangelog(_notes);

  testWidgets('a retry that fails before the next frame stays in the same notice and can recover', (tester) async {
    final bundle = _NotesBundle()..failImmediately = true;
    await tester.pumpWidget(
      MaterialApp(
        home: DefaultAssetBundle(bundle: bundle, child: const ChangelogPage()),
      ),
    );
    await tester.pumpAndSettle();
    final retry = find.text(t.progressPage.retry);
    await tester.tap(retry);
    await tester.tap(retry);
    await tester.pumpAndSettle();
    expect(bundle.calls, hasLength(2));
    expect(tester.takeException(), isNull);
    expect(find.textContaining('private fixture path'), findsNothing);
    expect(find.text(t.changelogPage.loadFailed), findsOneWidget);
    expect(retry, findsOneWidget);
    bundle.failImmediately = false;
    await tester.tap(retry);
    bundle.calls.last.complete(_notes);
    await tester.pumpAndSettle();
    expect(find.text(t.changelogPage.loadFailed), findsNothing);
    expect(find.text(releases.first.version), findsOneWidget);
  });

  testWidgets('changelog retries an asset failure once and keeps expansion on resize', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(320, 620);
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    final bundle = _NotesBundle();
    await tester.pumpWidget(
      MaterialApp(
        home: DefaultAssetBundle(bundle: bundle, child: const ChangelogPage()),
      ),
    );
    await tester.pump(loadingDelay - const Duration(milliseconds: 1));
    expect(find.byType(CircularProgressIndicator), findsNothing);
    bundle.calls.single.completeError(StateError('private file path'));
    await tester.pumpAndSettle();
    expect(find.text(t.changelogPage.loadFailed), findsOneWidget);
    expect(find.textContaining('private file path'), findsNothing);
    expect(find.text(t.changelogPage.preview), findsNothing);
    for (final size in [const Size(320, 620), const Size(1200, 780)]) {
      tester.view.physicalSize = size;
      await tester.pumpAndSettle();
      final icon = tester.getRect(find.byIcon(Symbols.error_rounded));
      final message = tester.getRect(find.text(t.changelogPage.loadFailed));
      final retry = tester.getRect(find.ancestor(of: find.text(t.progressPage.retry), matching: find.byWidgetPredicate((w) => w is TextButton)));
      expect(message.left - icon.right, inInclusiveRange(8, 16));
      expect(icon.center.dy, closeTo(message.center.dy, 1));
      expect(icon.expandToInclude(message).center.dx, closeTo(size.width / 2, 1));
      expect(retry.center.dx, closeTo(size.width / 2, 1));
      expect(retry.top, greaterThanOrEqualTo(message.bottom));
    }
    tester.view.physicalSize = const Size(320, 620);
    await tester.pumpAndSettle();
    final errorRect = tester.getRect(find.text(t.changelogPage.loadFailed));
    await tester.tap(find.text(t.progressPage.retry));
    await tester.pump();
    expect(bundle.calls, hasLength(2));
    expect(tester.getRect(find.text(t.changelogPage.loadFailed)), errorRect);
    expect(find.byType(LoadingIndicator), findsNothing);
    await tester.tap(find.text(t.progressPage.retry));
    expect(bundle.calls, hasLength(2));
    await tester.pump(loadingDelay);
    await tester.pump();
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    expect(tester.getRect(find.text(t.changelogPage.loadFailed)), errorRect);
    bundle.calls.last.complete(_notes);
    await tester.pumpAndSettle();
    expect(find.text(t.changelogPage.features), findsOneWidget);
    expect(find.text(t.changelogPage.desktop), findsOneWidget);
    expect(find.text(t.changelogPage.breaking), findsOneWidget);
    expect(find.text('Use name for this item.', findRichText: true), findsOneWidget);
    await tester.tap(find.text(releases.first.version));
    await tester.pumpAndSettle();
    await tester.tap(find.text(releases.last.version));
    await tester.pumpAndSettle();
    tester.view.physicalSize = const Size(1100, 720);
    await tester.pumpAndSettle();
    expect(bundle.calls, hasLength(2));
    expect(find.text('Previous update.', findRichText: true), findsOneWidget);
    expect(find.text(t.changelogPage.features), findsNothing);
    expect(tester.takeException(), isNull);
  });

  for (final desktop in [false, true]) {
    Future<Ref> openRelease(WidgetTester tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = desktop ? const Size(1000, 680) : const Size(360, 720);
      addTearDown(tester.view.reset);
      final platform = desktop ? TargetPlatform.windows : TargetPlatform.android;
      await tester.pumpWidget(workspaceFixture(platform, []));
      await tester.pumpAndSettle();
      final ref = tester.element(find.byType(TransferWorkspace)).ref;
      ref.notifier(whatsNewBannerProvider).setState((_) => releases.first);
      await tester.tap(desktop ? find.text(t.sendTab.ready) : find.byTooltip(t.sendTab.thisDevice));
      await tester.pumpAndSettle();
      final label = find.text(t.whatsNewPage.title(version: releases.first.version));
      await tester.ensureVisible(label);
      await tester.tap(label);
      await tester.pumpAndSettle();
      expect(find.byType(WhatsNewDialog), findsOneWidget);
      expect(find.byType(BottomSheet), desktop ? findsNothing : findsOneWidget);
      expect(find.byType(AlertDialog), desktop ? findsOneWidget : findsNothing);
      return ref;
    }

    testWidgets('open the changelog from device details without leaving a second layer, desktop=$desktop', (tester) async {
      final ref = await openRelease(tester);
      await tester.tap(find.text(t.changelogPage.title));
      await tester.pumpAndSettle();
      expect(find.byType(ChangelogPage), findsOneWidget);
      expect(find.byType(BottomSheet, skipOffstage: false), findsNothing);
      expect(find.byType(WhatsNewDialog, skipOffstage: false), findsNothing);
      expect(ref.read(whatsNewBannerProvider), isNull);
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(find.byType(TransferWorkspace), findsOneWidget);
      expect(find.text(t.sendTab.thisDevice), findsNothing);
      expect(tester.takeException(), isNull);
    });

    testWidgets('closing an older release never dismisses a replacement, desktop=$desktop', (tester) async {
      final ref = await openRelease(tester);
      ref.notifier(whatsNewBannerProvider).setState((_) => releases.last);
      await tester.tap(find.text(t.general.close));
      await tester.pumpAndSettle();
      expect(ref.read(whatsNewBannerProvider), same(releases.last));
      if (desktop) {
        await tester.tap(find.text(t.sendTab.ready));
        await tester.pumpAndSettle();
      }
      expect(find.text(t.whatsNewPage.title(version: releases.last.version)), findsOneWidget);
      final dismiss = find.byTooltip(t.general.close);
      await tester.ensureVisible(dismiss);
      await tester.tap(dismiss);
      await tester.pumpAndSettle();
      expect(ref.read(whatsNewBannerProvider), isNull);
      expect(find.byType(ChangelogPage), findsNothing);
      expect(tester.takeException(), isNull);
    });
  }
}
