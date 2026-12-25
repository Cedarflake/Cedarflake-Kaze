import 'dart:async';
import 'dart:math' as math;

import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/model/cross_file.dart';
import 'package:localsend_app/model/recipient_selection.dart';
import 'package:localsend_app/model/state/send/send_session_state.dart';
import 'package:localsend_app/pages/device_details_page.dart';
import 'package:localsend_app/pages/home_page.dart';
import 'package:localsend_app/pages/home_page_controller.dart';
import 'package:localsend_app/pages/tabs/receive_tab.dart';
import 'package:localsend_app/pages/tabs/send_tab_vm.dart';
import 'package:localsend_app/pages/tabs/transfer_device_pane.dart';
import 'package:localsend_app/pages/troubleshoot_page.dart';
import 'package:localsend_app/pages/web_share_page.dart';
import 'package:localsend_app/provider/network/nearby_devices_provider.dart';
import 'package:localsend_app/provider/network/scan_facade.dart';
import 'package:localsend_app/provider/network/send_provider.dart';
import 'package:localsend_app/provider/selection/desktop_recipient_provider.dart';
import 'package:localsend_app/provider/selection/selected_sending_files_provider.dart';
import 'package:localsend_app/util/favorites.dart';
import 'package:localsend_app/util/message_preview.dart';
import 'package:localsend_app/util/native/channel/android_channel.dart' show AndroidShare;
import 'package:localsend_app/util/native/file_picker.dart';
import 'package:localsend_app/util/ui/snackbar.dart';
import 'package:localsend_app/widget/animations/kaze_motion.dart';
import 'package:localsend_app/widget/dialogs/address_input_dialog.dart';
import 'package:localsend_app/widget/dialogs/favorite_dialog.dart';
import 'package:localsend_app/widget/dialogs/recipient_picker.dart';
import 'package:localsend_app/widget/dialogs/transfer_sheet.dart';
import 'package:localsend_app/widget/file_thumbnail.dart';
import 'package:localsend_app/widget/list_tile/device_list_tile.dart';
import 'package:localsend_app/widget/loading_content.dart';
import 'package:localsend_app/widget/recipient_strip.dart';
import 'package:localsend_app/widget/transfer_activity.dart';
import 'package:localsend_app/widget/transfer_controls.dart';
import 'package:localsend_app/widget/workspace_surface.dart';
import 'package:localsend_isolates/model/device.dart';
import 'package:localsend_isolates/model/file_type.dart';
import 'package:localsend_isolates/model/session_status.dart';
import 'package:localsend_isolates/util/file_size_helper.dart';
import 'package:localsend_isolates/util/foreground_service.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';
import 'package:refena_flutter/refena_flutter.dart';

part 'mobile_content.dart';
part 'mobile_devices.dart';
part 'mobile_share.dart';

const _fileRowHeight = 72.0;

String _summary(List<CrossFile> files) {
  final size = files.fold<int>(0, (total, f) => total + f.size);
  return '${t.sendTab.mobile.selected(n: files.length)} · ${size.asReadableFileSize}';
}

String _fileLabel(CrossFile file) => file.fileType == FileType.text && file.bytes != null ? createMessageLabel(file.bytes!) : file.name;

Future<void> _pick(BuildContext context, FilePickerOption option) => context.global.dispatchAsync(PickFileAction(option: option, context: context));

class MobileDevicesPage extends StatefulWidget {
  const MobileDevicesPage({required this.vm, required this.scanButton, super.key});

  final SendTabVm vm;
  final Widget scanButton;

  @override
  State<MobileDevicesPage> createState() => _MobileDevicesPageState();
}

class _MobileDevicesPageState extends State<MobileDevicesPage> {
  final _targets = _Recipients();
  List<CrossFile>? _presented;
  bool _busy = false;
  bool _pickerOpen = false;

  @override
  void dispose() {
    _targets.dispose();
    super.dispose();
  }

  @override
  void didUpdateWidget(MobileDevicesPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.vm.selectedFiles.isNotEmpty && widget.vm.selectedFiles.isEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && widget.vm.selectedFiles.isEmpty) _targets.reset();
      });
    }
  }

  bool _ownsShare(List<CrossFile> files) => identical(context.read(homePageControllerProvider).sharedFiles, files);

  Future<void> _showShare(List<CrossFile> files) async {
    if (!mounted || !_ownsShare(files)) return;
    final navigator = Navigator.of(context);
    // Only dismiss pickers owned by the nested phone navigator.
    navigator.popUntil((route) => route.isFirst);
    ModalRoute<bool>? sheet;
    bool? startedTransfer;
    void dismissSupersededShare() {
      final route = sheet;
      if (route == null || !route.isActive || !navigator.mounted) return;
      navigator.popUntil((candidate) => candidate == route || candidate.isFirst);
      if (route.isActive) navigator.removeRoute(route);
    }

    // A launcher request can arrive while Android has stopped producing frames.
    // Drop the external sheet before resuming, without popping the user's draft.
    final subscription = context.ref.stream(homePageControllerProvider).listen((event) {
      if (identical(event.prev.sharedFiles, files) && event.next.sharedFiles == null) dismissSupersededShare();
    });
    try {
      startedTransfer = await showTransferSheet<bool>(
        context,
        Builder(
          builder: (sheetContext) {
            sheet = ModalRoute.of<bool>(sheetContext);
            if (!mounted || !_ownsShare(files)) {
              WidgetsBinding.instance.addPostFrameCallback((_) => dismissSupersededShare());
              return const SizedBox.shrink();
            }
            return _SharePanel(files: files);
          },
        ),
        minimumBottom: 12,
      );
    } finally {
      unawaited(subscription.cancel());
    }
    if (!mounted || !_ownsShare(files)) return;
    if (Theme.of(context).platform == TargetPlatform.android) {
      // A committed Android send has already completed the native handoff.
      if (startedTransfer != true && !Navigator.of(context, rootNavigator: true).canPop()) {
        await AndroidShare.returnToSource();
      }
      if (!mounted || !_ownsShare(files)) return;
    }
    _presented = null;
    context.read(homePageControllerProvider).changeTab(HomeTab.send);
  }

  // A dialog can outlive the tablet pane when the window switches to one column.
  Future<void> _connect(_DeviceAction action) async {
    final device = await _deviceAction(context, action);
    if (!mounted || device == null || _busy || context.read(homePageControllerProvider).sharedFiles != null) return;
    await context.redux(nearbyDevicesProvider).dispatchAsync(RegisterDeviceAction(device));
    if (mounted && !_busy && context.read(homePageControllerProvider).sharedFiles == null) _targets.select(device);
  }

  Future<void> _openPicker() async {
    _pickerOpen = true;
    bool? confirmed;
    try {
      confirmed = await showTransferSheet<bool>(context, _ContentSheet(targets: _targets));
    } finally {
      _pickerOpen = false;
    }
    if (!mounted) return;
    if (confirmed == true) {
      await _send();
    } else if (context.read(sendTabVmProvider).selectedFiles.isEmpty) {
      _targets.reset();
    } else {
      _targets.syncRemembered(context.read(desktopRecipientProvider), context.read(sendTabVmProvider).nearbyDevices);
    }
  }

  void _clearDraft() {
    final files = context.read(selectedSendingFilesProvider);
    if (files.isEmpty || _busy || context.read(homePageControllerProvider).sharedFiles != null) return;
    final targets = _targets.value;
    final selection = context.redux(selectedSendingFilesProvider);
    selection.dispatch(ClearSelectionAction(allowUndo: true));
    final cleared = context.read(selectedSendingFilesProvider);
    final labels = t.sendTab.mobile;
    context.showSnackBar(
      labels.cleared,
      margin: EdgeInsets.fromLTRB(16, 0, 16, WorkspaceSurface.isCompact(context) ? 80 : 16),
      action: SnackBarAction(
        label: labels.undo,
        onPressed: () {
          if (!mounted || !identical(context.read(selectedSendingFilesProvider), cleared)) return;
          selection.dispatch(RestoreSelectionAction(files));
          _targets.value = targets;
        },
      ),
    );
  }

  Future<void> _send() async {
    final files = context.read(sendTabVmProvider).selectedFiles;
    if (_busy || files.isEmpty) return;
    _targets.syncRemembered(context.read(desktopRecipientProvider), context.read(sendTabVmProvider).nearbyDevices);
    if (_targets.value.isEmpty) {
      if (!WorkspaceSurface.usesTwoPanes(context)) return;
      final picked = await chooseRecipients(context, files: files, scanButton: widget.scanButton);
      if (!mounted || picked == null || _busy || !identical(context.read(sendTabVmProvider).selectedFiles, files)) return;
      _targets.value = picked;
    }
    final targets = _targets.value;
    setState(() => _busy = true);
    try {
      if (targets.length == 1) {
        await widget.vm.onTapDevice(context, targets.single);
      } else {
        await sendBatch(context, files, targets);
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final home = context.watch(homePageControllerProvider);
    final incoming = home.sharedFiles;
    if (incoming == null) _presented = null;
    if (incoming != null && !identical(incoming, _presented)) {
      _presented = incoming;
      WidgetsBinding.instance.addPostFrameCallback((_) => _showShare(incoming));
    }
    final receiving = workspaceReceiveSession(context);
    final sending = context.watch(sendProvider).values;
    final idle = receiving == null && sending.isEmpty;
    final files = incoming == null && idle ? widget.vm.selectedFiles : const <CrossFile>[];
    context.watch(desktopRecipientProvider);
    if (files.isNotEmpty && !_pickerOpen && !_busy) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted ||
            _pickerOpen ||
            _busy ||
            context.read(homePageControllerProvider).sharedFiles != null ||
            context.read(sendTabVmProvider).selectedFiles.isEmpty) {
          return;
        }
        _targets.syncRemembered(context.read(desktopRecipientProvider), context.read(sendTabVmProvider).nearbyDevices);
      });
    }
    if (incoming != null && Theme.of(context).platform == TargetPlatform.android) return const SizedBox.expand();
    final compact = WorkspaceSurface.isCompact(context);
    final split = WorkspaceSurface.usesTwoPanes(context);
    final usableWidth = MediaQuery.sizeOf(context).width - MediaQuery.paddingOf(context).horizontal - 32;
    // Keep each summary attached to its file list if several sessions are visible.
    final paired = CompactTransferColumns.fits(context, usableWidth) && sending.length + (receiving == null ? 0 : 1) <= 1;
    final terminalSend = receiving == null && sending.length == 1 && canDismissSend(sending.single) ? sending.single : null;
    final completion = terminalSend == null ? null : TransferCompletionButton(send: terminalSend);
    // A single completed send has a fixed footer; parallel sessions retain
    // individually dismissible actions after their own file lists.
    final completionPlacement = completion == null ? TransferCompletionPlacement.sectionEnd : TransferCompletionPlacement.external;
    final sideProgress = paired && !idle
        ? TransferSummary(receive: receiving, send: sending.firstOrNull, showCompletionAction: completion == null)
        : null;
    final devices = _DeviceChoices(
      targets: _targets,
      vm: widget.vm,
      onPick: files.isEmpty ? _openPicker : null,
      enabled: idle && !_busy,
    );
    final header = _DraftHeader(files: files, onAdd: _openPicker, onClear: _clearDraft);
    final draft = files.isNotEmpty;
    final showSources = !compact && idle && !draft;
    final listTop = compact ? 8.0 : 12.0;
    final scroll = RefreshIndicator(
      onRefresh: () => _scan(context),
      child: CustomScrollView(
        key: idle ? PageStorageKey(('transfer-content', draft)) : ValueKey((receiving?.sessionId, sending.firstOrNull?.sessionId)),
        physics: const AlwaysScrollableScrollPhysics(),
        slivers: [
          SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: paired ? 0 : 16).copyWith(top: draft || paired ? 0 : listTop, bottom: 8),
            sliver: SliverMainAxisGroup(
              slivers: [
                if (receiving != null) TransferSection(key: ValueKey(receiving.sessionId), receive: receiving, showSummary: sideProgress == null),
                for (final session in sending)
                  TransferSection(
                    key: ValueKey(session.sessionId),
                    send: session,
                    showSummary: sideProgress == null,
                    completionPlacement: completionPlacement,
                  ),
                if (paired && draft) SliverToBoxAdapter(child: header),
                if (idle && paired && !draft)
                  SliverFillRemaining(
                    hasScrollBody: false,
                    child: ReceiverStatusButton(compactBanner: true, onSettings: () => home.changeTab(HomeTab.settings)),
                  ),
                if (!paired && !draft && idle)
                  SliverList.list(
                    children: [
                      if (compact) ...[
                        ReceiverStatusButton(onSettings: () => home.changeTab(HomeTab.settings)),
                        const SizedBox(height: 16),
                      ],
                      if (showSources) ...[
                        TransferSectionHeader(title: t.sendTab.chooseContent, actions: const []),
                        const SizedBox(height: 12),
                        const _ContentSources(),
                        if (!split) const SizedBox(height: 24),
                      ],
                      if (!split) devices,
                    ],
                  ),
                if (draft)
                  SliverList.builder(
                    itemCount: files.length,
                    itemBuilder: (context, index) => _SelectionRow(
                      key: ObjectKey(files[index]),
                      file: files[index],
                      checked: true,
                      onChanged: (_) => context.redux(selectedSendingFilesProvider).dispatch(RemoveSelectedFileAction(index)),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
    final actions = draft
        ? _SendActions(vm: widget.vm, targets: _targets, files: files, pickOnSend: split, onSend: _busy ? null : _send)
        : FilledButton.icon(
            icon: const Icon(Symbols.attach_file_rounded),
            style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(56)),
            label: Text(t.sendTab.mobile.chooseContent),
            onPressed: _openPicker,
          );
    final content = paired
        ? Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
            child: CompactTransferColumns(
              start: draft || !idle
                  ? scroll
                  : Column(
                      children: [
                        Expanded(child: scroll),
                        const SizedBox(height: 12),
                        actions,
                      ],
                    ),
              end: _RecipientColumn(
                devices: sideProgress ?? devices,
                actions: draft ? actions : completion,
                onRefresh: () => _scan(context),
              ),
            ),
          )
        : Column(
            children: [
              Expanded(
                child: draft
                    ? LayoutBuilder(
                        builder: (context, bounds) {
                          final remaining = bounds.maxHeight - (split ? 0 : _recipientHeight(context));
                          // Reserve room for a file and a wrapping header or empty-device hint.
                          final scale = MediaQuery.textScalerOf(context).scale(16) / 16;
                          final constrained = remaining < kMinInteractiveDimension + 2 * _fileRowHeight * scale;
                          final draftBody = Column(
                            children: [
                              Padding(padding: const EdgeInsets.symmetric(horizontal: 16), child: header),
                              if (constrained)
                                SizedBox(height: math.max(remaining - kMinInteractiveDimension, _fileRowHeight), child: scroll)
                              else
                                Expanded(child: scroll),
                              if (!split) Padding(padding: const EdgeInsets.symmetric(horizontal: 16), child: devices),
                            ],
                          );
                          if (!constrained) return draftBody;
                          return SingleChildScrollView(reverse: true, primary: false, child: draftBody);
                        },
                      )
                    : scroll,
              ),
              if (completion != null || (idle && (draft || compact)))
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
                  child: completion ?? actions,
                ),
            ],
          );
    final dismissDraft = idle && draft && !_busy && incoming == null && home.currentTab == HomeTab.send;
    final dismissTerminalSend =
        receiving == null && sending.isNotEmpty && sending.every(canDismissSend) && incoming == null && home.currentTab == HomeTab.send;
    final backgroundActiveTransfer =
        Theme.of(context).platform == TargetPlatform.android &&
        home.currentTab == HomeTab.send &&
        incoming == null &&
        (sending.any((session) => session.status == SessionStatus.waiting || session.status == SessionStatus.sending) ||
            receiving?.status == SessionStatus.sending);
    return PopScope<Object?>(
      canPop: !dismissDraft && !dismissTerminalSend && !backgroundActiveTransfer,
      onPopInvokedWithResult: (didPop, _) {
        if (didPop || !mounted) return;
        if (dismissDraft) {
          _clearDraft();
        } else if (dismissTerminalSend) {
          context.notifier(sendProvider).archiveCompletedSessions();
        } else if (backgroundActiveTransfer) {
          unawaited(AndroidShare.backgroundTransfer());
        }
      },
      child: Column(
        children: [
          TransferAppBar(home, compact: compact),
          Expanded(
            child: SafeArea(
              top: false,
              child: split
                  ? TransferPanes(
                      devices: _TabletDevices(
                        vm: widget.vm,
                        targets: _targets,
                        busy: !idle || _busy,
                        scanButton: widget.scanButton,
                        onConnect: _connect,
                      ),
                      content: Padding(
                        padding: EdgeInsets.only(top: draft ? 12 : 0),
                        child: content,
                      ),
                    )
                  : Padding(
                      padding: compact ? EdgeInsets.zero : const EdgeInsetsDirectional.only(end: 16, bottom: 16),
                      child: WorkspaceSurface(
                        name: 'transfer',
                        child: Center(
                          child: ConstrainedBox(
                            constraints: BoxConstraints(maxWidth: paired ? 840 : 600),
                            child: content,
                          ),
                        ),
                      ),
                    ),
            ),
          ),
        ],
      ),
    );
  }
}
