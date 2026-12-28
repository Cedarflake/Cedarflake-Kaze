import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:localsend_app/config/theme.dart';
import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/model/persistence/color_mode.dart';
import 'package:localsend_app/model/state/settings_state.dart';
import 'package:localsend_app/model/transport/worker_configuration.dart';
import 'package:localsend_app/pages/troubleshoot_page.dart';
import 'package:localsend_app/provider/diagnostics_provider.dart';
import 'package:localsend_app/provider/settings_provider.dart';
import 'package:localsend_app/provider/transport_provider.dart';
import 'package:localsend_app/widget/loading_content.dart';
import 'package:localsend_app/widget/transfer_notice.dart';
import 'package:material_ui/material_ui.dart';
import 'package:refena_flutter/refena_flutter.dart';

import '../mocks.mocks.dart';

class _Settings extends Fake implements SettingsState {
  _Settings(this.port);

  @override
  final int port;
  @override
  String get multicastGroup => '239.255.255.254';
  @override
  bool get https => true;
  @override
  List<String>? get networkWhitelist => null;
  @override
  List<String>? get networkBlacklist => null;
  @override
  int get discoveryTimeout => 5;
}

class _SettingsService extends SettingsService {
  _SettingsService() : super(MockPersistenceService());

  @override
  SettingsState init() => _Settings(58632);

  @override
  Future<void> setPort(int port) async => state = _Settings(port);
}

class _NoWorker extends Fake implements WorkerConfiguration {
  @override
  void updateDiscoverySettings({
    required List<String>? networkWhitelist,
    required List<String>? networkBlacklist,
    required String multicastGroup,
    required int discoveryTimeout,
  }) {}
}

void main() {
  late _SettingsService settings;
  final executions = <({bool admin, List<String> commands})>[];
  final firewall = t.troubleshootPage.firewall;
  final allow = find.text(t.troubleshootPage.fixButton);
  final preview = find.text(firewall.preview);
  final openSettings = find.text(firewall.openFirewall);

  Future<void> pumpPage(
    WidgetTester tester,
    TargetPlatform platform, {
    Size size = const Size(980, 720),
    double scale = 1,
    bool reducedMotion = false,
    Future<void> Function()? onExecute,
    Future<void> Function()? openMac,
  }) async {
    settings = _SettingsService();
    executions.clear();
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = size;
    addTearDown(tester.view.reset);
    final actions = TroubleshootActions(
      execute: (commands, {required adminPrivileges}) async {
        executions.add((admin: adminPrivileges, commands: commands));
        await onExecute?.call();
      },
      openMacFirewall: openMac ?? () async => fail('Unexpected request to open macOS settings'),
    );
    await tester.pumpWidget(
      RefenaScope(
        overrides: [
          settingsProvider.overrideWithNotifier((_) => settings),
          workerConfigurationProvider.overrideWithValue(_NoWorker()),
        ],
        child: MaterialApp(
          theme: getTheme(ColorMode.localsend, Colors.blue, Brightness.dark, null, isTv: false).copyWith(platform: platform),
          home: Builder(
            builder: (context) => MediaQuery(
              data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(scale), disableAnimations: reducedMotion),
              child: TroubleshootPage(actions: actions),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  Future<void> tapVisible(WidgetTester tester, Finder target) async {
    await tester.ensureVisible(target);
    await tester.pumpAndSettle();
    await tester.tap(target);
    await tester.pumpAndSettle();
  }

  for (final platform in [TargetPlatform.android, TargetPlatform.iOS, TargetPlatform.linux]) {
    testWidgets('$platform shows the configured network values without unsupported system actions', (tester) async {
      await pumpPage(tester, platform, size: const Size(320, 480), scale: 2);
      expect(find.text('58632'), findsOneWidget);
      expect(find.text('239.255.255.254'), findsOneWidget);
      expect(find.text(t.general.on), findsOneWidget);
      expect(find.text(firewall.symptom), platform == TargetPlatform.linux ? findsOneWidget : findsNothing);
      expect(openSettings, findsNothing);
      expect(preview, findsNothing);
      expect(allow, findsNothing);
      tester.view.physicalSize = const Size(680, 320);
      await tester.pumpAndSettle();
      final advice = find.text(t.troubleshootPage.noConnection.solution);
      await tester.ensureVisible(advice);
      await tester.pumpAndSettle();
      expect(tester.getTopLeft(advice).dy, lessThan(320));
      expect(tester.takeException(), isNull);
      expect(executions, isEmpty);
    });
  }

  testWidgets('macOS settings failure stays beside the action and retry clears it', (tester) async {
    var calls = 0;
    await pumpPage(
      tester,
      TargetPlatform.macOS,
      openMac: () async {
        if (++calls == 1) throw StateError('native failure 12345');
      },
    );
    expect(preview, findsNothing);
    expect(allow, findsNothing);
    await tapVisible(tester, openSettings);
    expect(find.text(firewall.failed), findsOneWidget);
    expect(find.textContaining('12345'), findsNothing);
    expect(find.byType(AlertDialog), findsNothing);
    expect(openSettings, findsOneWidget);
    await tapVisible(tester, openSettings);
    expect(calls, 2);
    expect(find.byType(TransferNotice), findsNothing);
    expect(executions, isEmpty);
  });

  testWidgets('Windows preview and cancellation do not run commands, and changing ports invalidates the preview', (tester) async {
    await pumpPage(tester, TargetPlatform.windows, size: const Size(360, 540), scale: 1.8, reducedMotion: true);
    expect(allow, findsNothing);
    await tapVisible(tester, preview);
    expect(find.text(firewall.confirm(port: 58632)), findsOneWidget);
    expect(find.textContaining('localport=58632'), findsOneWidget);
    await tapVisible(tester, preview);
    expect(allow, findsNothing);
    await tapVisible(tester, preview);
    await settings.setPort(56789);
    await tester.pumpAndSettle();
    expect(allow, findsNothing);
    expect(find.textContaining('58632'), findsNothing);
    expect(executions, isEmpty);

    await tapVisible(tester, openSettings);
    expect(executions.single.admin, isFalse);
    await tapVisible(tester, preview);
    expect(find.text(firewall.confirm(port: 56789)), findsOneWidget);
    await tapVisible(tester, allow);
    expect(executions, hasLength(2));
    expect(executions.last.admin, isTrue);
    expect(find.text(executions.last.commands.join('\n\n')), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('only one Windows request can run, with a delayed indicator and one inline error', (tester) async {
    final gate = Completer<void>();
    await pumpPage(tester, TargetPlatform.windows, onExecute: () => gate.future);
    await tapVisible(tester, preview);
    await tester.ensureVisible(allow);
    await tester.pumpAndSettle();
    await tester.tap(allow);
    await tester.tap(allow);
    await tester.pump();
    expect(executions, hasLength(1));
    expect(tester.widget<FilledButton>(find.widgetWithText(FilledButton, firewall.openFirewall)).onPressed, isNull);
    expect(find.byType(CircularProgressIndicator), findsNothing);
    await tester.pump(loadingDelay);
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    gate.completeError(StateError('native failure 12345'));
    await tester.pumpAndSettle();
    expect(find.text(firewall.failed), findsOneWidget);
    expect(find.textContaining('12345'), findsNothing);
    expect(find.byType(CircularProgressIndicator), findsNothing);
    expect(find.byType(AlertDialog), findsNothing);
    expect(allow, findsOneWidget);
  });

  testWidgets('leaving during a system request absorbs a late failure', (tester) async {
    final gate = Completer<void>();
    await pumpPage(tester, TargetPlatform.windows, onExecute: () => gate.future);
    await tester.ensureVisible(openSettings);
    await tester.pumpAndSettle();
    await tester.tap(openSettings);
    await tester.pumpWidget(const SizedBox.shrink());
    gate.completeError(StateError('request ended after leaving'));
    await tester.pumpAndSettle();
    expect(executions, hasLength(1));
    expect(tester.takeException(), isNull);
  });
}
