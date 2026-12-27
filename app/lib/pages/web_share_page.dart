// Modified by Cedarflake for Kaze: offer downloads from a scoped sharing surface.
import 'dart:async';

import 'package:flutter/services.dart';
import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/model/cross_file.dart';
import 'package:localsend_app/model/state/send/web/web_download_session.dart';
import 'package:localsend_app/provider/local_ip_provider.dart';
import 'package:localsend_app/provider/network/server/server_provider.dart';
import 'package:localsend_app/provider/settings_provider.dart';
import 'package:localsend_app/util/native/platform_check.dart';
import 'package:localsend_app/widget/animations/kaze_motion.dart';
import 'package:localsend_app/widget/dialogs/pin_dialog.dart';
import 'package:localsend_app/widget/dialogs/qr_dialog.dart';
import 'package:localsend_app/widget/dialogs/transfer_sheet.dart';
import 'package:localsend_app/widget/dialogs/transfer_steps.dart';
import 'package:localsend_app/widget/dialogs/zoom_dialog.dart';
import 'package:localsend_app/widget/inline_copy.dart';
import 'package:localsend_app/widget/loading_content.dart';
import 'package:localsend_app/widget/settings_section.dart';
import 'package:localsend_app/widget/transfer_menu_button.dart';
import 'package:localsend_app/widget/web_download_requests.dart';
import 'package:localsend_app/widget/workspace_surface.dart';
import 'package:logging/logging.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';
import 'package:refena_flutter/refena_flutter.dart';

final _logger = Logger('WebSharePage');

enum _ServerState { initializing, running, error, stopping }

// A replacement can mount before Flutter disposes the old route. Both pages
// use the same ServerService, so its identity alone cannot identify the owner.
final _activeDownloadPage = StateProvider<Object?>((_) => null);

class WebSharePage extends StatefulWidget {
  final List<CrossFile> files;

  const WebSharePage({required this.files, this.inDialog = false, super.key});

  final bool inDialog;

  static Future<void> open(BuildContext context, List<CrossFile> files) {
    final embedded = TransferSteps.push<void>(context, WebSharePage(files: files));
    if (embedded != null) return embedded;
    final inDialog = !WorkspaceSurface.isCompact(context);
    final page = WebSharePage(files: files, inDialog: inDialog);
    if (!inDialog) {
      // Drag dismissal would pop the route before the listener has been restored.
      return showModalBottomSheet<void>(
        context: context,
        useSafeArea: true,
        enableDrag: false,
        showDragHandle: false,
        scrollControlDisabledMaxHeightRatio: transferSheetMaxHeightRatio,
        sheetAnimationStyle: KazeMotion.modal(context),
        clipBehavior: Clip.antiAlias,
        backgroundColor: Theme.of(context).colorScheme.surface,
        builder: (context) => SafeArea(top: false, child: TransferSteps(inSheet: true, child: page)),
      );
    }
    return showDialog<void>(
      context: context,
      barrierDismissible: false,
      animationStyle: KazeMotion.modal(context),
      builder: (context) => TransferSteps(
        child: Dialog(
          clipBehavior: Clip.antiAlias,
          backgroundColor: WorkspaceSurface.panel(Theme.of(context).colorScheme),
          constraints: const BoxConstraints(maxWidth: 560, maxHeight: 640),
          child: KazeAnimatedSize(child: page),
        ),
      ),
    );
  }

  @override
  State<WebSharePage> createState() => _WebSharePageState();
}

class _WebSharePageState extends State<WebSharePage> with Refena {
  _ServerState _phase = _ServerState.initializing;
  bool _encrypted = false;
  bool _closeRequested = false;
  bool _readyToDismiss = false;
  final _settingsMenu = MenuController();
  bool? _pendingPin;
  String? _pin;
  ServerService? _sharingServer;
  final _page = Object();
  late final RefenaContainer _container;

  bool get _ownsLink => !_container.disposed && identical(_container.read(_activeDownloadPage), _page);

  @override
  void initState() {
    super.initState();
    ensureRef((ref) async {
      _container = ref.container;
      _container.notifier(_activeDownloadPage).setState((_) => _page);
      _pin = ref.read(serverProvider)?.web?.pin;
      await _start();
    });
  }

  Future<void> _start({bool updatePin = false}) async {
    if (!mounted || !_ownsLink || _phase == _ServerState.stopping) return;
    setState(() {
      _phase = _ServerState.initializing;
    });
    final settings = ref.read(settingsProvider);
    final server = _sharingServer ??= ref.notifier(serverProvider);
    try {
      if (updatePin) {
        await server.setWebPin(_pin);
      } else {
        await server.restartServerWithWebDownload(
          alias: settings.alias,
          port: settings.port,
          https: _encrypted,
          files: widget.files,
          pin: _pin,
        );
      }
      if (!mounted || !_ownsLink) return;
      if (ref.read(serverProvider)?.webDownloadState == null) throw StateError(t.general.offline);
      setState(() => _phase = _ServerState.running);
    } catch (error, stack) {
      _logger.warning('Could not prepare a download link', error, stack);
      if (!mounted || !_ownsLink) return;
      setState(() => _phase = _ServerState.error);
    }
    if (_closeRequested) await _close();
  }

  Future<void> _close() async {
    if (TransferSteps.backIfCovered(context)) return;
    if (_phase == _ServerState.stopping) return;
    if (_phase == _ServerState.initializing) {
      setState(() => _closeRequested = true);
      return;
    }
    setState(() => _phase = _ServerState.stopping);
    await _restoreReceiver();
    if (!mounted) return;
    if (TransferSteps.isCurrent(context)) {
      TransferSteps.finish(context);
    } else {
      setState(() => _readyToDismiss = true);
    }
  }

  Future<void> _restoreReceiver() async {
    final server = _sharingServer;
    if (server == null || server.disposed || !_ownsLink) return;
    _sharingServer = null;
    _container.notifier(_activeDownloadPage).setState((_) => null);
    try {
      await server.restartServerFromSettings();
    } catch (error, stack) {
      _logger.warning('Failed to restore the server', error, stack);
    }
  }

  @override
  void dispose() {
    // Replacing an external share removes the route without a Back callback.
    // The server queues this restore after any start already in flight.
    unawaited(_restoreReceiver());
    super.dispose();
  }

  void _settingsClosed() {
    final enabled = _pendingPin;
    _pendingPin = null;
    if (enabled != null && mounted) unawaited(_changePin(enabled));
  }

  Future<void> _changePin(bool enabled) async {
    if (!mounted || !_ownsLink || _phase != _ServerState.running || !TransferSteps.isCurrent(context)) return;
    String? newPin;
    if (enabled) {
      newPin = await TransferSteps.open<String>(context, const PinDialog(obscureText: false, generateRandom: true));
      if (!mounted || !_ownsLink || newPin == null || newPin.isEmpty) return;
    }
    _pin = newPin;
    await _start(updatePin: true);
  }

  @override
  Widget build(BuildContext context) {
    final superseded = _sharingServer != null && !identical(context.watch(_activeDownloadPage), _page);
    if ((_readyToDismiss || superseded) && TransferSteps.isCurrent(context)) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) TransferSteps.finish(context);
      });
    }
    final theme = Theme.of(context);
    final canvas = widget.inDialog ? WorkspaceSurface.panel(theme.colorScheme) : theme.colorScheme.surface;
    final closing = _closeRequested || _phase == _ServerState.stopping;
    final busy = closing || _phase == _ServerState.initializing;
    final server = context.watch(serverProvider);
    final downloads = server?.webDownloadState;
    final ips = context.watch(localIpProvider.select((state) => state.localIps));
    final pin = server?.web?.pin;
    final ready = !superseded && _phase == _ServerState.running && !closing && downloads != null && server != null;
    final requests = ready ? downloads.sessions.values.where((s) => s.pending).toList() : const <WebDownloadSession>[];
    final inset = widget.inDialog ? 20.0 : 16.0;
    final appBar = AppBar(
      automaticallyImplyLeading: false,
      primary: false,
      centerTitle: false,
      leading: widget.inDialog ? null : BackButton(onPressed: _close),
      titleSpacing: widget.inDialog ? inset : null,
      title: Text(t.webSharePage.title),
      backgroundColor: canvas,
      scrolledUnderElevation: 0,
      actions: [
        if (ready)
          TransferMenuButton(
            label: t.general.settings,
            controller: _settingsMenu,
            onClose: _settingsClosed,
            consumeOutsideTap: true,
            menuChildren: [
              CheckboxMenuButton(
                value: server.https,
                onChanged: (value) {
                  _encrypted = value ?? false;
                  unawaited(_start());
                },
                child: Text(t.webSharePage.encryption),
              ),
              CheckboxMenuButton(
                value: downloads.autoAccept,
                onChanged: (value) {
                  if (mounted && _ownsLink) ref.notifier(serverProvider).setWebDownloadAutoAccept(value ?? false);
                },
                child: Text(t.webSharePage.autoAccept),
              ),
              CheckboxMenuButton(
                value: pin != null,
                // A hidden transfer step pauses tickers. Finish the menu's
                // exit before hiding this step to open the PIN editor.
                closeOnActivate: false,
                onChanged: (value) {
                  if (!mounted || !_settingsMenu.isOpen || _pendingPin != null) return;
                  _pendingPin = value ?? false;
                  _settingsMenu.close();
                },
                child: Text(t.webSharePage.requirePin),
              ),
            ],
            button: (focus, toggle, _) => IconButton(
              focusNode: focus,
              tooltip: t.general.settings,
              icon: const Icon(Symbols.settings_rounded),
              onPressed: toggle,
            ),
          ),
        if (widget.inDialog) IconButton(tooltip: t.general.close, icon: const Icon(Symbols.close_rounded), onPressed: closing ? null : _close),
        const SizedBox(width: 12),
      ],
    );
    final links = LoadingContent(
      shrinkWrap: true,
      label: closing ? t.webSharePage.stopping : t.webSharePage.loading,
      child: busy
          ? null
          : SingleChildScrollView(
              key: const PageStorageKey('web-sharing'),
              padding: EdgeInsets.fromLTRB(inset, 8, inset, requests.isEmpty ? inset : 8),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (!ready)
                    SettingsRow(
                      icon: Symbols.link_off_rounded,
                      label: t.webSharePage.error,
                      description: t.failures.shareLink,
                      onTap: _start,
                      trailing: const Icon(Symbols.refresh_rounded),
                    )
                  else ...[
                    if (ips.isEmpty)
                      SettingsRow(icon: Symbols.wifi_off_rounded, label: t.general.offline, description: t.sendTab.help)
                    else
                      Semantics(
                        container: true,
                        label: t.webSharePage.openLink(n: ips.length),
                        child: Card.filled(
                          margin: EdgeInsets.zero,
                          color: theme.colorScheme.surfaceContainerLow,
                          clipBehavior: Clip.antiAlias,
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              for (final ip in ips)
                                _ShareLink(
                                  url: Uri(scheme: server.https ? 'https' : 'http', host: ip, port: server.port).toString(),
                                  pin: pin,
                                ),
                            ],
                          ),
                        ),
                      ),
                    if (pin != null || downloads.autoAccept || server.https)
                      Padding(
                        padding: const EdgeInsetsDirectional.fromSTEB(4, 12, 4, 0),
                        child: Wrap(
                          runSpacing: 8,
                          spacing: 16,
                          children: [
                            if (pin != null) SelectableText(t.webSharePage.pinHint(pin: pin), style: theme.textTheme.titleSmall),
                            if (downloads.autoAccept)
                              Text(t.webSharePage.autoAccept, style: theme.textTheme.labelLarge?.copyWith(color: theme.colorScheme.primary)),
                            if (server.https) Text(t.webSharePage.encryptionHint, style: theme.textTheme.bodySmall),
                          ],
                        ),
                      ),
                    for (final session in downloads.sessions.values.where((s) => !s.pending))
                      Padding(
                        padding: const EdgeInsetsDirectional.fromSTEB(4, 12, 4, 0),
                        child: Row(
                          children: [
                            Icon(Symbols.check_circle_rounded, size: 18, color: theme.colorScheme.primary),
                            const SizedBox(width: 8),
                            Expanded(child: Text('${session.deviceInfo} · ${session.ip} · ${t.general.accepted}', style: theme.textTheme.bodyMedium)),
                          ],
                        ),
                      ),
                  ],
                ],
              ),
            ),
    );
    final approvals = requests.isEmpty ? null : PendingWebRequests(requests: requests, inset: inset);
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) async {
        if (!didPop) await _close();
      },
      child: CallbackShortcuts(
        bindings: {const SingleActivator(LogicalKeyboardKey.escape): _close},
        child: Focus(
          autofocus: true,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(height: appBar.preferredSize.height, child: appBar),
              Flexible(
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: busy ? 128 : 0),
                  child: links,
                ),
              ),
              ?approvals,
            ],
          ),
        ),
      ),
    );
  }
}

class _ShareLink extends StatelessWidget {
  const _ShareLink({required this.url, required this.pin});

  final String url;
  final String? pin;

  @override
  Widget build(BuildContext context) {
    final urlWithPin = pin == null ? url : '$url/?pin=${Uri.encodeQueryComponent(pin!)}';
    final theme = Theme.of(context);
    final compact = theme.platform.isKazeMobile || MediaQuery.sizeOf(context).width < 600;
    void zoom() => TransferSteps.open<void>(context, ZoomDialog(label: url, listenIncomingWebDownloadRequests: true, pin: pin));
    void qr() => TransferSteps.open<void>(context, QrDialog(data: urlWithPin, label: url, listenIncomingWebDownloadRequests: true, pin: pin));
    final qrButton = IconButton.filledTonal(tooltip: t.dialogs.qr.title, icon: const Icon(Symbols.qr_code_rounded), onPressed: qr);
    return InlineCopy(
      value: url,
      builder: (copy) => compact
          ? ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              titleAlignment: ListTileTitleAlignment.center,
              horizontalTitleGap: 8,
              leading: qrButton,
              title: Text(url, textDirection: TextDirection.ltr, style: theme.textTheme.titleSmall),
              onTap: qr,
              trailing: copy,
            )
          : Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(12, 8, 8, 8),
              child: Row(
                children: [
                  qrButton,
                  const SizedBox(width: 12),
                  Expanded(
                    child: SelectableText(url, textDirection: TextDirection.ltr, style: theme.textTheme.titleMedium),
                  ),
                  copy,
                  IconButton(tooltip: t.dialogs.zoom.title, icon: const Icon(Symbols.zoom_out_map_rounded, size: 20), onPressed: zoom),
                ],
              ),
            ),
    );
  }
}
