import 'package:localsend_app/feature/selection/domain/recipient_selection.dart';
import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/model/cross_file.dart';
import 'package:localsend_app/pages/tabs/send_tab_vm.dart';
import 'package:localsend_app/provider/network/nearby_devices_provider.dart';
import 'package:localsend_app/provider/network/send_provider.dart';
import 'package:localsend_app/provider/workspace_provider.dart';
import 'package:localsend_app/util/favorites.dart';
import 'package:localsend_app/util/native/platform_check.dart';
import 'package:localsend_app/widget/dialogs/address_input_dialog.dart';
import 'package:localsend_app/widget/dialogs/transfer_sheet.dart';
import 'package:localsend_app/widget/dialogs/transfer_steps.dart';
import 'package:localsend_app/widget/favorite_devices.dart';
import 'package:localsend_app/widget/nearby_devices_empty.dart';
import 'package:localsend_app/widget/recipient_strip.dart';
import 'package:localsend_app/widget/reconnect_feedback.dart';
import 'package:localsend_app/widget/transfer_actions.dart';
import 'package:localsend_app/widget/transfer_activity.dart';
import 'package:localsend_app/widget/transfer_controls.dart';
import 'package:localsend_isolates/model/device.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';
import 'package:refena_flutter/refena_flutter.dart';

/// Keep the remembered selection separate from the recipients shown on Send.
typedef RecipientChoice = ({RecipientDraft draft, List<Device> targets});

Future<RecipientChoice?> chooseRecipients(
  BuildContext context, {
  required List<CrossFile> files,
  required Widget scanButton,
}) async {
  final picker = RecipientPicker(files: files, scanButton: scanButton);
  final picked = await openTransferPanel<RecipientChoice>(context, picker);
  if (!context.mounted || picked == null || picked.targets.isEmpty) return null;
  final vm = context.read(sendTabVmProvider);
  if (!identical(vm.selectedFiles, files) ||
      context.read(homePageControllerProvider).sharedFiles != null ||
      context.read(sendProvider).isNotEmpty ||
      workspaceReceiveSession(context, listen: false) != null) {
    return null;
  }
  final targets = picked.draft.selection.recheck(picked.targets, vm.nearbyDevices);
  final draft = picked.draft.refresh(
    const RecipientSelection({}),
    vm.nearbyDevices,
    vm.favoriteDevices.map((entry) => entry.fingerprint).toSet(),
  );
  if (draft.devices.isEmpty) return null;
  return (draft: draft, targets: targets);
}

class RecipientPicker extends StatefulWidget {
  const RecipientPicker({required this.files, required this.scanButton, super.key});

  final List<CrossFile> files;
  final Widget scanButton;

  @override
  State<RecipientPicker> createState() => _RecipientPickerState();
}

class _RecipientPickerState extends State<RecipientPicker> {
  var _draft = const RecipientDraft();

  void _close([RecipientChoice? choice]) {
    if (mounted) TransferSteps.finish(context, choice);
  }

  Future<void> _connect() async {
    final device = (await AddressInputDialog.open(context))?.device;
    if (!mounted || device == null) return;
    context.redux(nearbyDevicesProvider).dispatch(RegisterDeviceAction(device));
    if (mounted) setState(() => _draft = _draft.select(device));
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch(sendTabVmProvider);
    final share = context.watch(homePageControllerProvider.select((home) => home.sharedFiles));
    final desktop = Theme.of(context).platform.isKazeDesktop;
    final current = ModalRoute.isCurrentOf(context) == true;
    final interrupted =
        share != null ||
        !identical(vm.selectedFiles, widget.files) ||
        context.watch(sendProvider.select((s) => s.isNotEmpty)) ||
        workspaceReceiveSession(context) != null;
    // A replacement draft or share must never inherit an open confirmation.
    if (interrupted && current) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted || ModalRoute.isCurrentOf(context) != true) return;
        TransferSteps.discardSteps(context);
        _close();
      });
    }

    final groups = FavoriteGroups(vm.favoriteDevices, vm.nearbyDevices);
    final devices = groups.available;
    final unavailable = groups.unavailable;
    final draft = _draft;
    final selection = draft.selection;
    final targets = selection.resolve(devices);
    final actions = [
      widget.scanButton,
      if (devices.isNotEmpty || unavailable.isNotEmpty)
        IconButton(tooltip: t.sendTab.connectByIp, onPressed: _connect, icon: const Icon(Symbols.lan_rounded)),
    ];
    final choices = Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (devices.isEmpty && unavailable.isEmpty)
          NearbyDevicesEmpty(onConnect: _connect)
        else if (devices.isNotEmpty)
          RecipientStrip(
            desktop: desktop,
            devices: devices,
            displayName: vm.displayName,
            isSelected: selection.contains,
            onToggle: (device) => setState(() => _draft = _draft.toggle(device)),
          ),
        if (unavailable.isNotEmpty)
          UnavailableFavorites(
            favorites: unavailable,
            enabled: !interrupted,
            initiallyExpanded: devices.isEmpty,
            wasSelected: selection.fingerprints.contains,
          ),
      ],
    );
    final content = ReconnectFeedback(enabled: !interrupted, inline: true, child: choices);
    final cancel = TextButton(onPressed: _close, child: Text(t.general.cancel));
    final confirm = FilledButton(
      key: SendActionKey(widget.files, targets),
      onPressed: interrupted || targets.isEmpty ? null : () => _close((draft: draft, targets: targets)),
      style: desktop ? null : FilledButton.styleFrom(minimumSize: const Size(96, 48)),
      child: TransferActionLabel(label: targets.isEmpty ? t.sendTab.title : sendLabel(vm, targets)),
    );
    if (desktop) {
      return AlertDialog(
        constraints: TransferForm.deviceConstraints(context),
        title: Row(
          children: [
            Expanded(child: Text(t.sendTab.chooseDevice)),
            ...actions,
          ],
        ),
        content: SizedBox(
          width: double.maxFinite,
          child: SingleChildScrollView(child: content),
        ),
        actions: [cancel, confirm],
      );
    }
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Flexible(
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TransferSectionHeader(title: t.sendTab.chooseDevice, actions: actions),
                  content,
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              cancel,
              const SizedBox(width: 12),
              Flexible(
                child: ConstrainedBox(constraints: const BoxConstraints(maxWidth: 280), child: confirm),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
