// Modified by Cedarflake for Kaze: offer downloads from a scoped sharing surface.
import 'package:flutter/services.dart';
import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/model/cross_file.dart';
import 'package:localsend_app/provider/local_ip_provider.dart';
import 'package:localsend_app/provider/network/server/server_provider.dart';
import 'package:localsend_app/provider/settings_provider.dart';
import 'package:localsend_app/util/native/platform_check.dart';
import 'package:localsend_app/util/ui/snackbar.dart';
import 'package:localsend_app/widget/animations/kaze_motion.dart';
import 'package:localsend_app/widget/dialogs/pin_dialog.dart';
import 'package:localsend_app/widget/dialogs/qr_dialog.dart';
import 'package:localsend_app/widget/dialogs/zoom_dialog.dart';
import 'package:localsend_app/widget/loading_content.dart';
import 'package:localsend_app/widget/settings_section.dart';
import 'package:logging/logging.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';
import 'package:refena_flutter/refena_flutter.dart';

final _logger = Logger('WebSharePage');

enum _ServerState { initializing, running, error, stopping }

class WebSharePage extends StatefulWidget {
  final List<CrossFile> files;

  const WebSharePage({required this.files, this.inDialog = false, super.key});

  final bool inDialog;

  static Future<void> open(BuildContext context, List<CrossFile> files) {
    final inDialog = MediaQuery.sizeOf(context).width >= 600;
    final page = WebSharePage(files: files, inDialog: inDialog);
    if (!inDialog) {
      return Navigator.of(context).push<void>(MaterialPageRoute(builder: (_) => page));
    }
    return showDialog<void>(
      context: context,
      barrierDismissible: false,
      animationStyle: KazeMotion.modal(context),
      builder: (context) => Dialog(
        clipBehavior: Clip.antiAlias,
        child: ConstrainedBox(constraints: const BoxConstraints(maxWidth: 680, maxHeight: 720), child: page),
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
  String? _pin;
  String? _error;

  @override
  void initState() {
    super.initState();
    ensureRef((ref) async {
      _pin = ref.read(serverProvider)?.web?.pin;
      await _start();
    });
  }

  Future<void> _start({bool updatePin = false}) async {
    setState(() {
      _phase = _ServerState.initializing;
      _error = null;
    });
    final settings = ref.read(settingsProvider);
    try {
      if (updatePin) {
        await ref.notifier(serverProvider).setWebPin(_pin);
      } else {
        await ref
            .notifier(serverProvider)
            .restartServerWithWebDownload(
              alias: settings.alias,
              port: settings.port,
              https: _encrypted,
              files: widget.files,
              pin: _pin,
            );
      }
      if (!mounted) return;
      if (ref.read(serverProvider)?.webDownloadState == null) throw StateError(t.general.offline);
      setState(() => _phase = _ServerState.running);
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _error = error.toString();
        _phase = _ServerState.error;
      });
    }
    if (_closeRequested) await _close();
  }

  Future<void> _close() async {
    if (_phase == _ServerState.stopping) return;
    if (_phase == _ServerState.initializing) {
      setState(() => _closeRequested = true);
      return;
    }
    setState(() => _phase = _ServerState.stopping);
    try {
      await ref.notifier(serverProvider).restartServerFromSettings();
    } catch (error) {
      _logger.warning('Failed to restore the server', error);
    }
    if (mounted) Navigator.of(context).pop();
  }

  Future<void> _changePin(bool enabled) async {
    String? newPin;
    if (enabled) {
      newPin = await showDialog<String>(context: context, builder: (_) => const PinDialog(obscureText: false, generateRandom: true));
      if (!mounted || newPin == null || newPin.isEmpty) return;
    }
    _pin = newPin;
    await _start(updatePin: true);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final canvas = widget.inDialog ? theme.colorScheme.surfaceBright : theme.colorScheme.surface;
    final closing = _closeRequested || _phase == _ServerState.stopping;
    final pending = closing || _phase == _ServerState.initializing;
    final server = context.watch(serverProvider);
    final downloads = server?.webDownloadState;
    final ips = context.watch(localIpProvider.select((state) => state.localIps));
    final error = _error;
    final pin = server?.web?.pin;
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) async {
        if (!didPop) await _close();
      },
      child: ScaffoldMessenger(
        child: Scaffold(
          backgroundColor: canvas,
          appBar: AppBar(
            automaticallyImplyLeading: false,
            centerTitle: false,
            leading: widget.inDialog ? null : BackButton(onPressed: _close),
            titleSpacing: widget.inDialog ? 24 : null,
            title: Text(t.webSharePage.title),
            backgroundColor: canvas,
            scrolledUnderElevation: 0,
            actions: [
              if (widget.inDialog) ...[
                IconButton(tooltip: t.general.close, icon: const Icon(Symbols.close_rounded), onPressed: closing ? null : _close),
                const SizedBox(width: 12),
              ],
            ],
          ),
          body: SafeArea(
            top: false,
            child: LoadingContent(
              label: closing ? t.webSharePage.stopping : t.webSharePage.loading,
              child: pending
                  ? null
                  : ListView(
                      key: const PageStorageKey('web-sharing'),
                      padding: widget.inDialog ? const EdgeInsets.fromLTRB(20, 12, 20, 24) : const EdgeInsets.fromLTRB(16, 12, 16, 24),
                      children: [
                        if (downloads == null || server == null || error != null)
                          SettingsSection(
                            title: t.webSharePage.error,
                            children: [
                              SettingsRow(
                                icon: Symbols.link_off_rounded,
                                label: t.general.restart,
                                description: error ?? t.general.offline,
                                onTap: _start,
                                trailing: const Icon(Symbols.refresh_rounded),
                              ),
                            ],
                          )
                        else ...[
                          SettingsSection(
                            title: t.webSharePage.openLink(n: ips.length),
                            children: [
                              if (ips.isEmpty) SettingsRow(icon: Symbols.wifi_off_rounded, label: t.general.offline, description: t.sendTab.help),
                              for (final ip in ips)
                                _ShareLink(
                                  url: Uri(scheme: server.https ? 'https' : 'http', host: ip, port: server.port).toString(),
                                  pin: pin,
                                ),
                            ],
                          ),
                          SettingsSection(
                            title: t.general.settings,
                            children: [
                              SettingsSwitch(
                                icon: Symbols.lock_rounded,
                                label: t.webSharePage.encryption,
                                value: server.https,
                                description: server.https ? t.webSharePage.encryptionHint : null,
                                onChanged: (value) async {
                                  _encrypted = value;
                                  await _start();
                                },
                              ),
                              SettingsSwitch(
                                icon: Symbols.task_alt_rounded,
                                label: t.webSharePage.autoAccept,
                                value: downloads.autoAccept,
                                onChanged: ref.notifier(serverProvider).setWebDownloadAutoAccept,
                              ),
                              SettingsSwitch(
                                icon: Symbols.password_rounded,
                                label: t.webSharePage.requirePin,
                                description: pin != null ? t.webSharePage.pinHint(pin: pin) : null,
                                value: pin != null,
                                onChanged: _changePin,
                              ),
                            ],
                          ),
                          SettingsSection(
                            title: t.webSharePage.requests,
                            children: [
                              if (downloads.sessions.isEmpty) SettingsRow(icon: Symbols.inbox_rounded, label: t.webSharePage.noRequests),
                              for (final session in downloads.sessions.values)
                                SettingsRow(
                                  icon: Symbols.devices_rounded,
                                  label: session.deviceInfo,
                                  description: session.pending ? session.ip : '${session.ip} · ${t.general.accepted}',
                                  trailing: session.pending
                                      ? Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            IconButton(
                                              tooltip: t.general.decline,
                                              icon: const Icon(Symbols.close_rounded),
                                              onPressed: () => ref.notifier(serverProvider).declineWebDownloadRequest(session.sessionId),
                                            ),
                                            IconButton.filledTonal(
                                              tooltip: t.general.accept,
                                              icon: const Icon(Symbols.check_rounded),
                                              onPressed: () => ref.notifier(serverProvider).acceptWebDownloadRequest(session.sessionId),
                                            ),
                                          ],
                                        )
                                      : null,
                                ),
                            ],
                          ),
                        ],
                      ],
                    ),
            ),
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
    final compact = MediaQuery.sizeOf(context).width < 600;
    void zoom() => showDialog<void>(
      context: context,
      animationStyle: KazeMotion.modal(context),
      builder: (_) => ZoomDialog(label: url, listenIncomingWebDownloadRequests: true, pin: pin),
    );
    void qr() => showDialog<void>(
      context: context,
      animationStyle: KazeMotion.modal(context),
      builder: (_) => QrDialog(data: urlWithPin, label: url, listenIncomingWebDownloadRequests: true, pin: pin),
    );
    final copy = IconButton(
      tooltip: t.general.copy,
      icon: const Icon(Symbols.content_copy_rounded, size: 20),
      onPressed: () async {
        await Clipboard.setData(ClipboardData(text: url));
        if (context.mounted && checkPlatformIsDesktop()) context.showSnackBar(t.general.copiedToClipboard);
      },
    );
    if (compact) {
      return ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        titleAlignment: ListTileTitleAlignment.center,
        horizontalTitleGap: 8,
        leading: IconButton.filledTonal(
          tooltip: t.dialogs.qr.title,
          icon: const Icon(Symbols.qr_code_rounded),
          onPressed: qr,
        ),
        title: Tooltip(
          message: t.dialogs.zoom.title,
          child: SelectableText(url, textDirection: TextDirection.ltr, style: theme.textTheme.bodyMedium, onTap: zoom),
        ),
        onTap: zoom,
        trailing: copy,
      );
    }
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(20, 12, 12, 12),
      child: Row(
        children: [
          Expanded(
            child: SelectableText(url, textDirection: TextDirection.ltr, style: theme.textTheme.bodyLarge),
          ),
          copy,
          IconButton(tooltip: t.dialogs.qr.title, icon: const Icon(Symbols.qr_code_rounded), onPressed: qr),
          IconButton(tooltip: t.dialogs.zoom.title, icon: const Icon(Symbols.zoom_out_map_rounded, size: 20), onPressed: zoom),
        ],
      ),
    );
  }
}
