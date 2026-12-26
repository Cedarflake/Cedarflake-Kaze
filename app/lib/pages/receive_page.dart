// Modified by Cedarflake for Kaze: share receive prompts across desktop and phone workspaces.
import 'dart:async';

import 'package:flutter/services.dart';
import 'package:localsend_app/config/theme.dart';
import 'package:localsend_app/feature/transfer/receive_prompt.dart';
import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/model/persistence/color_mode.dart';
import 'package:localsend_app/pages/receive_options_page.dart';
import 'package:localsend_app/pages/verify_page.dart';
import 'package:localsend_app/provider/favorites_provider.dart';
import 'package:localsend_app/provider/selection/selected_receiving_files_provider.dart';
import 'package:localsend_app/provider/settings_provider.dart';
import 'package:localsend_app/util/device_type_ext.dart';
import 'package:localsend_app/util/file_type_ext.dart';
import 'package:localsend_app/util/native/platform_check.dart';
import 'package:localsend_app/util/native/taskbar_helper.dart';
import 'package:localsend_app/util/ui/snackbar.dart';
import 'package:localsend_app/util/ui/transfer_prompt_routes.dart';
import 'package:localsend_app/widget/animations/kaze_motion.dart';
import 'package:localsend_app/widget/device_bage.dart';
import 'package:localsend_app/widget/dialogs/transfer_sheet.dart';
import 'package:localsend_app/widget/list_tile/device_list_tile.dart';
import 'package:localsend_app/widget/responsive_list_view.dart';
import 'package:localsend_app/widget/transfer_controls.dart';
import 'package:localsend_app/widget/workspace_surface.dart';
import 'package:localsend_isolates/model/session_status.dart';
import 'package:localsend_isolates/util/file_size_helper.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';
import 'package:refena_flutter/refena_flutter.dart';
import 'package:routerino/routerino.dart';
import 'package:url_launcher/url_launcher.dart';

export 'package:localsend_app/feature/transfer/receive_prompt.dart';

part 'receive_request.dart';

class ReceivePage extends StatefulWidget {
  final ViewProvider<ReceivePageVm> vm;

  const ReceivePage(this.vm);

  @override
  State<ReceivePage> createState() => _ReceivePageState();
}

class _ReceivePageState extends State<ReceivePage> with Refena {
  bool _resolved = false;
  bool _messageActionPending = false;

  bool _ownsRoute(ReceivePageVm vm, ModalRoute<dynamic> route) {
    if (!mounted || _resolved || !route.isCurrent || !identical(ModalRoute.of(context), route) || !vm.isCurrentRequest) return false;
    final current = ref.read(widget.vm);
    // A canceled request can still be the same generation on this route.
    // Do not execute a previously captured waiting-state action or preview.
    return current.isCurrentRequest &&
        current.sessionId == vm.sessionId &&
        vm.currentStatus == vm.status &&
        current.currentStatus == vm.status &&
        current.status == vm.status &&
        current.message == vm.message;
  }

  ModalRoute<dynamic>? _currentRoute(ReceivePageVm vm) {
    if (!mounted) return null;
    final route = ModalRoute.of(context);
    return route != null && _ownsRoute(vm, route) ? route : null;
  }

  void _dismissOwnedRoute(ModalRoute<dynamic> route, NavigatorState? navigator) {
    // This route was verified current before the decision. A synchronous
    // decision callback may replace or cover it; retire only this exact
    // route, never whichever route is now at the top.
    if (!mounted || navigator == null || !identical(route.navigator, navigator) || !route.isActive || route.isFirst) return;
    if (route.isCurrent) {
      navigator.pop();
    } else {
      navigator.removeRoute(route);
    }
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
    vm.onDecline();
    _dismissOwnedRoute(route, navigator);
  }

  void _closeTerminal(ReceivePageVm vm) {
    final route = _currentRoute(vm);
    if (route == null || (vm.status != SessionStatus.canceledBySender && vm.status != SessionStatus.finishedWithErrors)) return;
    final navigator = route.navigator;
    _resolved = true;
    vm.onClose();
    _dismissOwnedRoute(route, navigator);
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
        succeeded = await launchUrl(Uri.parse(message), mode: LaunchMode.externalApplication);
      } else {
        await Clipboard.setData(ClipboardData(text: message));
        succeeded = true;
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
      context.showSnackBar(t.general.error);
      return;
    }
    if (!openLink && checkPlatformIsDesktop()) context.showSnackBar(t.general.copiedToClipboard);
    _accept(vm);
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch(
      widget.vm,
      listener: (prev, next) {
        if (prev.status != next.status) {
          // ignore: discarded_futures
          TaskbarHelper.visualizeStatus(next.status);
        }
      },
    );

    if (vm.status == null && vm.message == null) {
      return const Scaffold(
        body: SizedBox(),
      );
    }

    final nickname = ref.watch(deviceNicknamesProvider.select((names) => names[vm.sender.fingerprint]));

    return ViewModelBuilder(
      provider: (ref) => widget.vm,
      dispose: (ref) {
        ref.dispose(widget.vm);
        unawaited(TaskbarHelper.clearProgressBar());
      },
      builder: (context, vm) {
        return PopScope(
          onPopInvokedWithResult: (didPop, result) => _onPopped(vm, didPop),
          canPop: true,
          child: FocusScope(
            // Nothing inside is focused at first, so Enter can accept and the arrow keys enter the page the default way.
            autofocus: true,
            onKeyEvent: (node, event) => _onKeyEvent(vm, node, event),
            child: Scaffold(
              body: SafeArea(
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: ResponsiveListView.defaultMaxWidth),
                    child: Builder(
                      builder: (context) {
                        final height = MediaQuery.of(context).size.height;
                        final smallUi = vm.message != null && height < 600;
                        return Padding(
                          padding: EdgeInsets.symmetric(horizontal: 20, vertical: smallUi ? 20 : 30),
                          child: Column(
                            children: [
                              Expanded(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                  children: [
                                    Column(
                                      children: [
                                        if (vm.showSenderInfo && !smallUi)
                                          Padding(
                                            padding: const EdgeInsets.only(bottom: 10),
                                            child: Icon(vm.sender.deviceType.icon, size: 64),
                                          ),
                                        Builder(
                                          builder: (context) {
                                            final alias = nickname ?? vm.sender.alias;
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
                                                  onPressed: !vm.sender.https
                                                      ? null
                                                      : () async => await context.push(
                                                          () => VerifyPage(
                                                            fingerprint: CombinedFingerprint.load(context, vm.sender.fingerprint),
                                                          ),
                                                        ),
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
                                                  onPressed: () async {
                                                    await pushReceiveOptions(context, vm.sessionId, () => ReceiveOptionsPage(vm));
                                                  },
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
                                                      onPressed: () async => await context.push(
                                                        () => VerifyPage(
                                                          fingerprint: CombinedFingerprint.load(context, vm.sender.fingerprint),
                                                        ),
                                                      ),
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
                              _Actions(
                                vm,
                                onAccept: () => _accept(vm),
                                onDecline: () => _decline(vm),
                                onClose: () => _closeTerminal(vm),
                              ),
                            ],
                          ),
                        );
                      },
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
  final VoidCallback onAccept;
  final VoidCallback onDecline;
  final VoidCallback onClose;

  const _Actions(this.vm, {required this.onAccept, required this.onDecline, required this.onClose});

  @override
  Widget build(BuildContext context) {
    final selectedFiles = context.watch(selectedReceivingFilesProvider);
    final colorMode = context.watch(settingsProvider.select((state) => state.colorMode));

    if (vm.status == SessionStatus.finishedWithErrors) {
      return Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 20),
            child: Text(
              [t.progressPage.total.title.finishedError, if (vm.terminalError != null) vm.terminalError!].join('\n'),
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
