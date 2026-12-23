import 'dart:async';
import 'dart:math' as math;

import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/model/cross_file.dart';
import 'package:localsend_app/model/state/send/send_session_state.dart';
import 'package:localsend_app/pages/device_details_page.dart';
import 'package:localsend_app/pages/home_page.dart';
import 'package:localsend_app/pages/home_page_controller.dart';
import 'package:localsend_app/pages/tabs/receive_tab.dart';
import 'package:localsend_app/pages/tabs/send_tab_vm.dart';
import 'package:localsend_app/pages/troubleshoot_page.dart';
import 'package:localsend_app/pages/web_share_page.dart';
import 'package:localsend_app/provider/network/nearby_devices_provider.dart';
import 'package:localsend_app/provider/network/scan_facade.dart';
import 'package:localsend_app/provider/network/send_provider.dart';
import 'package:localsend_app/provider/selection/selected_sending_files_provider.dart';
import 'package:localsend_app/util/favorites.dart';
import 'package:localsend_app/util/message_preview.dart';
import 'package:localsend_app/util/native/channel/android_channel.dart' show AndroidShare;
import 'package:localsend_app/util/native/file_picker.dart';
import 'package:localsend_app/widget/animations/kaze_motion.dart';
import 'package:localsend_app/widget/dialogs/address_input_dialog.dart';
import 'package:localsend_app/widget/dialogs/favorite_dialog.dart';
import 'package:localsend_app/widget/file_thumbnail.dart';
import 'package:localsend_app/widget/list_tile/device_list_tile.dart';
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

String _summary(List<CrossFile> files) {
  final size = files.fold<int>(0, (total, f) => total + f.size);
  return '${t.sendTab.mobile.selected(n: files.length)} · ${size.asReadableFileSize}';
}

String _fileLabel(CrossFile file) => file.fileType == FileType.text && file.bytes != null ? createMessageLabel(file.bytes!) : file.name;

Future<T?> _sheet<T>(BuildContext context, Widget child) async {
  // A pop resolves before the exit animation. Keep the sheet's inputs until its overlay is gone.
  Future<T?>? dismissed;
  final result = await showModalBottomSheet<T>(
    context: context,
    useSafeArea: true,
    isScrollControlled: true,
    showDragHandle: true,
    sheetAnimationStyle: KazeMotion.reduced(context) ? AnimationStyle.noAnimation : null,
    builder: (context) {
      dismissed ??= ModalRoute.of<T>(context)?.completed;
      return SafeArea(top: false, child: child);
    },
  );
  await dismissed;
  return result;
}

Future<void> _pick(BuildContext context, FilePickerOption option) => context.global.dispatchAsync(PickFileAction(option: option, context: context));

class MobileDevicesPage extends StatefulWidget {
  const MobileDevicesPage({required this.vm, super.key});

  final SendTabVm vm;

  @override
  State<MobileDevicesPage> createState() => _MobileDevicesPageState();
}

class _MobileDevicesPageState extends State<MobileDevicesPage> {
  final _targets = _Recipients();
  List<CrossFile>? _presented;
  bool _busy = false;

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
        if (mounted && widget.vm.selectedFiles.isEmpty) _targets.value = [];
      });
    }
  }

  bool _ownsShare(List<CrossFile> files) => identical(context.read(homePageControllerProvider).sharedFiles, files);

  Future<void> _showShare(List<CrossFile> files) async {
    if (!mounted || !_ownsShare(files)) return;
    final navigator = Navigator.of(context);
    // Only dismiss pickers owned by the nested phone navigator.
    navigator.popUntil((route) => route.isFirst);
    await _sheet<void>(context, _SharePanel(files: files));
    if (!mounted || !_ownsShare(files)) return;
    if (Theme.of(context).platform == TargetPlatform.android && !Navigator.of(context, rootNavigator: true).canPop()) {
      await AndroidShare.returnToSource();
      if (!mounted || !_ownsShare(files)) return;
    }
    _presented = null;
    context.read(homePageControllerProvider).changeTab(HomeTab.send);
  }

  Future<void> _openPicker() async {
    final confirmed = await _sheet<bool>(context, _ContentSheet(targets: _targets));
    if (!mounted) return;
    if (confirmed == true) {
      await _send();
    } else if (widget.vm.selectedFiles.isEmpty) {
      _targets.value = [];
    }
  }

  Future<void> _send() async {
    final files = context.read(sendTabVmProvider).selectedFiles;
    final targets = _targets.value;
    if (_busy || files.isEmpty || targets.isEmpty) return;
    setState(() => _busy = true);
    try {
      if (targets.length == 1) {
        await widget.vm.onTapDevice(context, targets.single);
      } else {
        await _sendBatch(context, files, targets);
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final home = context.watch(homePageControllerProvider);
    final incoming = home.sharedFiles;
    if (incoming != null && !identical(incoming, _presented)) {
      _presented = incoming;
      WidgetsBinding.instance.addPostFrameCallback((_) => _showShare(incoming));
    }
    final receiving = workspaceReceiveSession(context);
    final sending = context.watch(sendProvider).values.where((s) => !s.background);
    final files = incoming == null && sending.isEmpty ? widget.vm.selectedFiles : const <CrossFile>[];
    if (incoming != null && Theme.of(context).platform == TargetPlatform.android) return const SizedBox.expand();
    return Column(
      children: [
        TransferAppBar(home, compact: true),
        Expanded(
          child: SafeArea(
            top: false,
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 600),
                child: WorkspaceSurface(
                  name: 'transfer',
                  child: Column(
                    children: [
                      if (files.isNotEmpty)
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: _DraftHeader(files: files, onAdd: _openPicker),
                        ),
                      Expanded(
                        child: RefreshIndicator(
                          onRefresh: () => _scan(context),
                          child: CustomScrollView(
                            key: receiving == null && sending.isEmpty
                                ? const PageStorageKey('transfer-content')
                                : ValueKey((receiving?.sessionId, sending.firstOrNull?.sessionId)),
                            physics: const AlwaysScrollableScrollPhysics(),
                            slivers: [
                              SliverPadding(
                                padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                                sliver: SliverMainAxisGroup(
                                  slivers: [
                                    if (receiving != null) TransferSection(key: ValueKey(receiving.sessionId), receive: receiving),
                                    for (final session in sending) TransferSection(key: ValueKey(session.sessionId), send: session),
                                    if (files.isEmpty && sending.isEmpty)
                                      SliverList.list(
                                        children: [
                                          if (receiving == null) ...[
                                            ReceiverStatusButton(onSettings: () => home.changeTab(HomeTab.settings)),
                                            const SizedBox(height: 16),
                                          ],
                                          _DeviceChoices(targets: _targets, vm: widget.vm, onPick: _openPicker),
                                        ],
                                      ),
                                    const SliverToBoxAdapter(child: _ActiveTransfers()),
                                    if (files.isNotEmpty)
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
                        ),
                      ),
                      if (files.isNotEmpty)
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: _DeviceChoices(targets: _targets, vm: widget.vm),
                        ),
                      if (sending.isEmpty)
                        Padding(
                          padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
                          child: files.isEmpty
                              ? FilledButton.icon(
                                  icon: const Icon(Symbols.attach_file_rounded),
                                  style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(56)),
                                  label: Text(t.sendTab.mobile.chooseContent),
                                  onPressed: _openPicker,
                                )
                              : _SendActions(vm: widget.vm, targets: _targets, files: files, onSend: _busy ? null : _send),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
