// Modified by Cedarflake for Kaze: share receive prompts across desktop and phone workspaces.
import 'dart:async';

import 'package:flutter/services.dart';
import 'package:localsend_app/config/theme.dart';
import 'package:localsend_app/feature/transfer/application/receive_prompt.dart';
import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/model/persistence/color_mode.dart';
import 'package:localsend_app/model/received_content.dart';
import 'package:localsend_app/pages/receive_options_page.dart';
import 'package:localsend_app/pages/verify_page.dart';
import 'package:localsend_app/provider/favorites_provider.dart';
import 'package:localsend_app/provider/selection/selected_receiving_files_provider.dart';
import 'package:localsend_app/provider/settings_provider.dart';
import 'package:localsend_app/util/device_type_ext.dart';
import 'package:localsend_app/util/file_type_ext.dart';
import 'package:localsend_app/util/native/directories.dart';
import 'package:localsend_app/util/native/platform_check.dart';
import 'package:localsend_app/util/native/taskbar_helper.dart';
import 'package:localsend_app/util/ui/clipboard.dart';
import 'package:localsend_app/util/ui/snackbar.dart';
import 'package:localsend_app/util/ui/transfer_feedback.dart';
import 'package:localsend_app/util/ui/transfer_prompt_routes.dart';
import 'package:localsend_app/widget/animations/kaze_motion.dart';
import 'package:localsend_app/widget/device_bage.dart';
import 'package:localsend_app/widget/dialogs/transfer_sheet.dart';
import 'package:localsend_app/widget/list_tile/device_list_tile.dart';
import 'package:localsend_app/widget/loading_content.dart';
import 'package:localsend_app/widget/responsive_list_view.dart';
import 'package:localsend_app/widget/transfer_controls.dart';
import 'package:localsend_app/widget/transfer_menu_button.dart';
import 'package:localsend_app/widget/transfer_notice.dart';
import 'package:localsend_app/widget/workspace_surface.dart';
import 'package:localsend_isolates/model/session_status.dart';
import 'package:localsend_isolates/util/file_size_helper.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path/path.dart' as p;
import 'package:refena_flutter/refena_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

export 'package:localsend_app/feature/transfer/application/receive_prompt.dart';

part 'receive_request.dart';

/// A captured presentation callback may act only on its own still-current
/// route and exact live request state. In particular, being mounted alone
/// does not authorize an old callback through a covering route.
bool _ownsReceiveRoute(
  BuildContext context,
  ModalRoute<dynamic> route,
  ReceivePageVm vm,
  ReceivePageVm Function() readCurrent, {
  required bool resolved,
}) {
  if (!context.mounted || resolved || !route.isCurrent || !identical(ModalRoute.of(context), route) || !vm.isCurrentRequest) return false;
  final current = readCurrent();
  return current.isCurrentRequest &&
      current.sessionId == vm.sessionId &&
      vm.status != null &&
      vm.currentStatus == vm.status &&
      current.currentStatus == vm.status &&
      current.status == vm.status &&
      current.message == vm.message;
}

/// Call only after capturing this exact route while it was authorized.
/// A synchronous decision callback can cover it; never pop the new top route.
void _dismissReceiveRoute(ModalRoute<dynamic> route, NavigatorState? navigator) {
  if (navigator == null || !identical(route.navigator, navigator) || !route.isActive || route.isFirst) return;
  if (route.isCurrent) {
    navigator.pop();
  } else {
    navigator.removeRoute(route);
  }
}

class ReceivePage extends StatefulWidget {
  final ViewProvider<ReceivePageVm> vm;

  const ReceivePage(this.vm);

  @override
  State<ReceivePage> createState() => _ReceivePageState();
}

class _ReceivePageState extends State<ReceivePage> with Refena {
  final _declineFocus = FocusNode();

  @override
  void dispose() {
    _declineFocus.dispose();
    super.dispose();
  }

  bool _resolved = false;
  bool _messageActionPending = false;

  bool _ownsRoute(ReceivePageVm vm, ModalRoute<dynamic> route) =>
      mounted && _ownsReceiveRoute(context, route, vm, () => ref.read(widget.vm), resolved: _resolved);

  ModalRoute<dynamic>? _currentRoute(ReceivePageVm vm) {
    if (!mounted) return null;
    final route = ModalRoute.of(context);
    return route != null && _ownsRoute(vm, route) ? route : null;
  }

  void _dismissOwnedRoute(ModalRoute<dynamic> route, NavigatorState? navigator) {
    if (mounted) _dismissReceiveRoute(route, navigator);
  }

  Future<void> _showVerification(ReceivePageVm vm) async {
    if (_currentRoute(vm) == null) return;
    final fingerprint = CombinedFingerprint.load(context, vm.sender.fingerprint);
    await pushReceiveDetail(context, vm.sessionId, () => VerifyPage(fingerprint: fingerprint));
  }

  Future<void> _showReceiveOptions(ReceivePageVm vm) async {
    if (_currentRoute(vm) == null || vm.status != SessionStatus.waiting) return;
    await pushReceiveDetail(context, vm.sessionId, () => ReceiveOptionsPage(vm));
  }

  void _accept(ReceivePageVm vm) {
    final route = _currentRoute(vm);
    if (route == null) return;
    final navigator = route.navigator;
    final accepted = vm.tryAccept(
      vm.message != null ? const {} : ref.read(selectedReceivingFilesProvider),
      beforeAccept: () {
        _resolved = true;
        // Inline reception is finished here; an ordinary file request
        // lets the exact transfer presentation replace its waiting route.
        if (vm.message != null) _dismissOwnedRoute(route, navigator);
      },
    );
    if (!accepted && _ownsRoute(vm, route) && vm.status == SessionStatus.waiting) {
      context.showSnackBar(t.sendTab.selectFiles);
    }
  }

  void _decline(ReceivePageVm vm) {
    final route = _currentRoute(vm);
    if (route == null || vm.status != SessionStatus.waiting) return;
    final navigator = route.navigator;
    _resolved = true;
    try {
      vm.onDecline();
    } finally {
      _dismissOwnedRoute(route, navigator);
    }
  }

  void _closeTerminal(ReceivePageVm vm) {
    final route = _currentRoute(vm);
    if (route == null || (vm.status != SessionStatus.canceledBySender && vm.status != SessionStatus.finishedWithErrors)) return;
    final navigator = route.navigator;
    _resolved = true;
    try {
      vm.onClose();
    } finally {
      _dismissOwnedRoute(route, navigator);
    }
  }

  void _onPopped(ReceivePageVm vm, bool didPop) {
    // System Back can leave this precise route. Programmatic replacement or
    // dismissal after an explicit decision must not submit a second decline.
    if (!didPop || !mounted || _resolved || !vm.isCurrentRequest) return;
    final current = ref.read(widget.vm);
    if (current.sessionId != vm.sessionId || !current.isCurrentRequest) return;
    final status = current.currentStatus;
    if (status == null) return;
    _resolved = true;
    if (status == SessionStatus.canceledBySender || status == SessionStatus.finishedWithErrors) {
      current.onClose();
    } else if (status == SessionStatus.waiting) {
      current.onDecline();
    }
  }

  Future<void> _performMessageAction(ReceivePageVm vm, {required bool openLink}) async {
    final route = _currentRoute(vm);
    final message = vm.message;
    if (route == null || message == null || vm.status != SessionStatus.waiting || _messageActionPending) return;
    _messageActionPending = true;
    var succeeded = false;
    try {
      if (openLink) {
        succeeded = vm.link != null && await launchUrl(vm.link!, mode: LaunchMode.externalApplication);
      } else {
        succeeded = await tryCopyText(message);
      }
    } on PlatformException {
      succeeded = false;
    } finally {
      _messageActionPending = false;
    }

    // The clipboard/launch result is not permission to accept a new
    // generation or dismiss another route that appeared while awaiting it.
    if (!mounted || !_ownsRoute(vm, route)) return;
    if (!succeeded) {
      context.showSnackBar(openLink ? t.failures.openLink : t.failures.copy);
      return;
    }
    if (!openLink && checkPlatformIsDesktop()) context.showSnackBar(t.general.copiedToClipboard);
    _accept(vm);
  }

  @override
  Widget build(BuildContext context) {
    context.watch(
      widget.vm.select((vm) => vm.status),
      listener: (prev, next) {
        if (prev.status != next.status) unawaited(TaskbarHelper.visualizeStatus(next.status));
      },
    );
    return ViewModelBuilder(
      provider: (_) => widget.vm,
      dispose: (_) => unawaited(TaskbarHelper.clearProgressBar()),
      builder: (context, vm) {
        // Mount the provider owner even if a newer request arrived before this frame.
        if (!_resolved && vm.sessionId != null && (!vm.isCurrentRequest || vm.status == null)) {
          _resolved = true;
          retireReceivePrompt(context, vm.sessionId!);
        }
        if (vm.status == null && vm.message == null) return const Scaffold(body: SizedBox());
        final nickname = context.watch(deviceNicknamesProvider.select((names) => names[vm.sender.fingerprint]));
        final smallUi = vm.message != null && MediaQuery.heightOf(context) < 600;
        final vertical = smallUi ? 20.0 : 30.0;
        return PopScope(
          onPopInvokedWithResult: (didPop, result) => _onPopped(vm, didPop),
          canPop: true,
          child: FocusScope(
            // Enter may accept until the user explicitly focuses a control.
            autofocus: true,
            onKeyEvent: (node, event) => _onKeyEvent(vm, node, event),
            child: Scaffold(
              bottomNavigationBar: SafeArea(
                top: false,
                child: Padding(
                  padding: EdgeInsets.fromLTRB(20, 0, 20, vertical),
                  child: _Actions(
                    vm,
                    declineFocus: _declineFocus,
                    onAccept: () => _accept(vm),
                    onDecline: () => _decline(vm),
                    onClose: () => _closeTerminal(vm),
                  ),
                ),
              ),
              body: SafeArea(
                bottom: false,
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: ResponsiveListView.defaultMaxWidth),
                    child: LayoutBuilder(
                      builder: (context, bounds) => SingleChildScrollView(
                        child: ConstrainedBox(
                          constraints: BoxConstraints(minHeight: bounds.maxHeight),
                          child: Padding(
                            padding: EdgeInsets.fromLTRB(20, vertical, 20, 0),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                Column(
                                  children: [
                                    if (vm.showSenderInfo && !smallUi)
                                      Padding(
                                        padding: const EdgeInsets.only(bottom: 10),
                                        child: TransferEmblem(icon: vm.sender.deviceType.icon, size: 64),
                                      ),
                                    Builder(
                                      builder: (context) {
                                        final alias = ReceivedContent.displayName(nickname ?? vm.sender.alias);
                                        if (alias.isEmpty) {
                                          return Text('', style: TextStyle(fontSize: smallUi ? 32 : 48));
                                        }
                                        return FittedBox(
                                          child: Text(
                                            alias,
                                            style: TextStyle(fontSize: smallUi ? 32 : 48),
                                            textAlign: TextAlign.center,
                                          ),
                                        );
                                      },
                                    ),
                                    if (vm.showSenderInfo && vm.sender.deviceModel != null) ...[
                                      const SizedBox(height: 10),
                                      Center(
                                        child: DeviceBadge(
                                          backgroundColor: Theme.of(context).colorScheme.onSecondaryContainer,
                                          foregroundColor: Theme.of(context).colorScheme.onInverseSurface,
                                          label: vm.sender.deviceModel!,
                                        ),
                                      ),
                                    ],
                                  ],
                                ),

                                Column(
                                  children: [
                                    Text(
                                      vm.message != null
                                          ? (vm.isLink ? t.receivePage.subTitleLink : t.receivePage.subTitleMessage)
                                          : t.receivePage.subTitle(n: vm.files.length),
                                      style: smallUi ? null : Theme.of(context).textTheme.titleLarge,
                                      textAlign: TextAlign.center,
                                    ),
                                    if (vm.showSenderInfo && vm.message == null)
                                      Padding(
                                        padding: const EdgeInsets.only(top: 8),
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            TextButton.icon(
                                              onPressed: !vm.sender.https ? null : () => _showVerification(vm),
                                              style: TextButton.styleFrom(
                                                foregroundColor: Theme.of(context).colorScheme.onSurface,
                                              ),
                                              icon: Icon(Symbols.verified_user_rounded),
                                              label: Text(t.verifyPage.title),
                                            ),
                                            TextButton.icon(
                                              style: TextButton.styleFrom(
                                                foregroundColor: Theme.of(context).colorScheme.onSurface,
                                              ),
                                              onPressed: vm.status == SessionStatus.waiting ? () => _showReceiveOptions(vm) : null,
                                              icon: const Icon(Symbols.settings_rounded),
                                              label: Text(t.receiveOptionsPage.title),
                                            ),
                                          ],
                                        ),
                                      ),
                                    if (vm.message != null)
                                      Column(
                                        crossAxisAlignment: CrossAxisAlignment.stretch,
                                        children: [
                                          Padding(
                                            padding: const EdgeInsets.only(top: 20),
                                            child: SizedBox(
                                              height: 100,
                                              child: Card(
                                                child: SingleChildScrollView(
                                                  child: Padding(
                                                    padding: const EdgeInsets.all(10),
                                                    child: SelectableText(
                                                      vm.message!,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                          const SizedBox(height: 10),
                                          Wrap(
                                            alignment: WrapAlignment.center,
                                            spacing: 20,
                                            runSpacing: 10,
                                            children: [
                                              if (vm.showSenderInfo)
                                                ElevatedButton.icon(
                                                  onPressed: () => _showVerification(vm),
                                                  icon: Icon(Symbols.verified_user_rounded),
                                                  label: Text(t.verifyPage.title),
                                                ),
                                              ElevatedButton.icon(
                                                onPressed: vm.status == SessionStatus.waiting
                                                    ? () => _performMessageAction(vm, openLink: false)
                                                    : null,
                                                icon: Icon(Symbols.content_copy_rounded),
                                                label: Text(t.general.copy),
                                              ),
                                              if (vm.isLink)
                                                ElevatedButton.icon(
                                                  style: ElevatedButton.styleFrom(
                                                    backgroundColor: Theme.of(context).colorScheme.primary,
                                                    foregroundColor: Theme.of(context).colorScheme.onPrimary,
                                                  ),
                                                  onPressed: vm.status == SessionStatus.waiting
                                                      ? () => _performMessageAction(vm, openLink: true)
                                                      : null,
                                                  icon: Icon(Symbols.open_in_new_rounded),
                                                  label: Text(t.general.open),
                                                ),
                                            ],
                                          ),
                                        ],
                                      ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  KeyEventResult _onKeyEvent(ReceivePageVm vm, FocusNode node, KeyEvent event) {
    final keyboard = HardwareKeyboard.instance;
    if (_currentRoute(vm) == null ||
        vm.message != null ||
        vm.status == SessionStatus.canceledBySender ||
        vm.status == SessionStatus.finishedWithErrors ||
        event is! KeyDownEvent ||
        keyboard.isControlPressed ||
        keyboard.isShiftPressed ||
        keyboard.isAltPressed ||
        keyboard.isMetaPressed) {
      return KeyEventResult.ignored;
    }
    switch (event.logicalKey) {
      // The first horizontal D-pad step starts on Decline regardless of
      // the width of the translated controls above the action row.
      case LogicalKeyboardKey.arrowRight when node.hasPrimaryFocus && Directionality.of(context) == TextDirection.ltr:
      case LogicalKeyboardKey.arrowLeft when node.hasPrimaryFocus && Directionality.of(context) == TextDirection.rtl:
        _declineFocus.requestFocus();
        return KeyEventResult.handled;
      case LogicalKeyboardKey.escape:
        _decline(vm);
        return KeyEventResult.handled;
      // Only while no button is focused, so that Enter still activates the focused button.
      // Select is the OK key of a TV remote (D-pad center).
      case LogicalKeyboardKey.enter || LogicalKeyboardKey.numpadEnter || LogicalKeyboardKey.select when node.hasPrimaryFocus:
        _accept(vm);
        return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }
}

class _Actions extends StatelessWidget {
  final ReceivePageVm vm;
  final FocusNode declineFocus;
  final VoidCallback onAccept;
  final VoidCallback onDecline;
  final VoidCallback onClose;

  const _Actions(this.vm, {required this.declineFocus, required this.onAccept, required this.onDecline, required this.onClose});

  @override
  Widget build(BuildContext context) {
    final selectedFiles = context.watch(selectedReceivingFilesProvider);
    final colorMode = context.watch(settingsProvider.select((state) => state.colorMode));

    if (vm.status == SessionStatus.finishedWithErrors) {
      final problem = TransferIssue.identify(vm.terminalError, fallback: TransferIssue.receive).feedback;
      return Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 20),
            child: Text(
              [problem.title, problem.hint].join('\n'),
              style: TextStyle(color: Theme.of(context).colorScheme.error),
              textAlign: TextAlign.center,
            ),
          ),
          Center(
            child: ElevatedButton.icon(
              onPressed: onClose,
              icon: const Icon(Symbols.check_circle_rounded),
              label: Text(t.general.close),
            ),
          ),
        ],
      );
    }

    if (vm.status == SessionStatus.canceledBySender) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 20),
            child: Text(
              t.receivePage.canceled,
              style: TextStyle(color: Theme.of(context).colorScheme.warning),
              textAlign: TextAlign.center,
            ),
          ),
          Center(
            child: ElevatedButton.icon(
              onPressed: onClose,
              icon: const Icon(Symbols.check_circle_rounded),
              label: Text(t.general.close),
            ),
          ),
        ],
      );
    }

    if (vm.message != null) {
      return Center(
        heightFactor: 1,
        child: TextButton.icon(
          style: TextButton.styleFrom(
            foregroundColor: Theme.of(context).colorScheme.onSurface,
          ),
          onPressed: onAccept,
          icon: const Icon(Symbols.close_rounded),
          label: Text(t.general.close),
        ),
      );
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                elevation: colorMode == ColorMode.yaru ? 0 : null,
                backgroundColor: colorMode == ColorMode.yaru ? Theme.of(context).colorScheme.surface : Theme.of(context).colorScheme.error,
                foregroundColor: colorMode == ColorMode.yaru ? Theme.of(context).colorScheme.onSurface : Theme.of(context).colorScheme.onError,
              ),
              focusNode: declineFocus,
              onPressed: onDecline,
              icon: const Icon(Symbols.close_rounded),
              label: Text(t.general.decline),
            ),
            const SizedBox(width: 20),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Theme.of(context).colorScheme.primary,
                foregroundColor: Theme.of(context).colorScheme.onPrimary,
              ),
              onPressed: selectedFiles.isEmpty ? null : onAccept,
              icon: const Icon(Symbols.check_circle_rounded),
              label: Text(t.general.accept),
            ),
          ],
        ),
      ],
    );
  }
}
