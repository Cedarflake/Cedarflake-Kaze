part of 'mobile_transfer.dart';

Future<void> _scan(BuildContext context) async {
  await context.redux(nearbyDevicesProvider).dispatchAsync(RefreshDevicesAction(StartSmartScan()));
}

class _Recipients extends ValueNotifier<RecipientDraft> {
  _Recipients() : super(const RecipientDraft());

  void reset() => value = const RecipientDraft();

  void syncLive(RecipientSelection memory, SendTabVm vm) {
    value = value.refresh(memory, vm.nearbyDevices, vm.favoriteDevices.map((entry) => entry.fingerprint).toSet());
  }
}

enum _DeviceAction { address, refresh, help }

Future<AddressMatch?> _newDevice(BuildContext context) {
  const actions = _DeviceActions();
  return openTransferPanel<AddressMatch>(context, actions);
}

class _DeviceActions extends StatelessWidget {
  const _DeviceActions();

  Future<void> _choose(BuildContext context, _DeviceAction action) async {
    if (action == _DeviceAction.refresh) {
      final scan = _scan(context);
      TransferSteps.finish(context);
      await scan;
      return;
    }
    if (action == _DeviceAction.help) {
      await Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const TroubleshootPage()));
      return;
    }
    final match = await AddressInputDialog.open(context);
    if (context.mounted && match != null) TransferSteps.finish(context, match);
  }

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (final (action, icon, text) in [
          (_DeviceAction.address, Symbols.lan_rounded, t.sendTab.connectByIp),
          (_DeviceAction.refresh, Symbols.refresh_rounded, t.sendTab.scan),
          (_DeviceAction.help, Symbols.help_rounded, t.troubleshootPage.title),
        ])
          ListTile(shape: transferTileShape, leading: Icon(icon), title: Text(text), onTap: () => _choose(context, action)),
      ],
    ),
  );
}

void _deviceDetails(BuildContext context, Device device) {
  unawaited(Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => DeviceDetailsPage(device: device))));
}

class _TabletDevices extends StatelessWidget {
  const _TabletDevices({required this.vm, required this.targets, required this.busy, required this.scanButton, required this.onConnect});

  final SendTabVm vm;
  final _Recipients targets;
  final bool busy;
  final Widget scanButton;
  final VoidCallback onConnect;

  @override
  Widget build(BuildContext context) => ValueListenableBuilder(
    valueListenable: targets,
    builder: (context, _, _) => TransferDevicePane(
      vm: vm,
      busy: busy,
      scanButton: scanButton,
      onRefresh: () => _scan(context),
      wasSelected: (id) => targets.value.devices.any((device) => device.https && device.fingerprint == id),
      onAddress: onConnect,
      deviceTile: (device) => DeviceListTile(
        device: device,
        nameOverride: deviceLabel(device, vm.nicknames[device.fingerprint]),
        flat: true,
        selectOnTap: true,
        isFavorite: vm.favoriteDevices.containsDevice(device),
        onFavoriteTap: () => toggleDeviceFavorite(context, device),
        checked: targets.value.contains(device),
        onTap: busy ? null : () => targets.value = targets.value.toggle(device),
        onDetailsTap: () => _deviceDetails(context, device),
      ),
    ),
  );
}

class _ChooseRecipients extends StatefulWidget {
  const _ChooseRecipients({required this.initial});
  final List<Device> initial;

  @override
  State<_ChooseRecipients> createState() => _ChooseRecipientsState();
}

class _ChooseRecipientsState extends State<_ChooseRecipients> {
  late final _pending = _Recipients()..value = RecipientDraft.selected(widget.initial);

  @override
  void dispose() {
    _pending.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch(sendTabVmProvider);
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 12,
        children: [
          Flexible(
            child: SingleChildScrollView(
              primary: false,
              child: _DeviceChoices(vm: vm, targets: _pending),
            ),
          ),
          FilledButton(
            onPressed: () => TransferSteps.finish(context, _pending.value),
            child: Text(t.general.done),
          ),
        ],
      ),
    );
  }
}

class _DeviceChoices extends StatelessWidget {
  const _DeviceChoices({required this.vm, required this.targets, this.onPick, this.scanButton, this.enabled = true});
  final bool enabled;
  final SendTabVm vm;
  final _Recipients targets;
  final VoidCallback? onPick;
  final Widget? scanButton;

  @override
  Widget build(BuildContext context) {
    final labels = t.sendTab.mobile;
    final composing = onPick != null;
    void select(Device device) {
      if (composing) {
        targets.value = RecipientDraft.selected([device]);
        onPick!();
      } else {
        targets.value = targets.value.select(device);
      }
    }

    return ValueListenableBuilder(
      valueListenable: targets,
      builder: (context, selected, _) {
        final groups = FavoriteGroups(vm.favoriteDevices, vm.nearbyDevices);
        final devices = groups.available;
        final unavailable = groups.unavailable;
        Widget liveRow(Device device) => DeviceListTile(
          key: ValueKey(device.fingerprint),
          device: device,
          nameOverride: vm.displayName(device),
          flat: true,
          compact: true,
          showAddress: groups.favorites.isNotEmpty,
          isFavorite: vm.favoriteDevices.containsDevice(device),
          onDetailsTap: () => _deviceDetails(context, device),
        );
        Future<void> connect({_DeviceAction? action}) async {
          final match = action == null ? await _newDevice(context) : await AddressInputDialog.open(context);
          final result = match?.device;
          if (!context.mounted || result == null) return;
          context.redux(nearbyDevicesProvider).dispatch(RegisterDeviceAction(result));
          if (context.mounted) select(result);
        }

        final add = IconButton(
          tooltip: labels.newDevice,
          onPressed: enabled ? connect : null,
          icon: const Icon(Symbols.add_rounded),
        );
        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TransferSectionHeader(
              title: composing ? t.sendTab.nearbyDevices : labels.to,
              titleMaxLines: !composing && WorkspaceSurface.hasCompactHeight(context) ? 1 : null,
              actions: [?scanButton, add],
            ),
            if (devices.isEmpty && unavailable.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
                child: NearbyDevicesEmpty(
                  onConnect: composing && enabled ? () => connect(action: _DeviceAction.address) : null,
                  showHint: composing,
                ),
              )
            else if (composing) ...[
              if (groups.favorites.isNotEmpty) ...[
                DeviceGroupLabel(t.favoriteDevices.section),
                for (final row in groups.favorites)
                  FavoritePresence(
                    online: row.live != null,
                    key: ValueKey('saved-${row.saved.id}'),
                    child: row.live != null ? liveRow(row.live!) : SavedDeviceRow(favorite: row.saved, compact: true, enabled: enabled),
                  ),
                if (groups.others.isNotEmpty) DeviceGroupLabel(t.favoriteDevices.other),
              ],
              for (final device in groups.others) liveRow(device),
            ] else ...[
              if (devices.isNotEmpty)
                RecipientStrip(
                  devices: devices,
                  displayName: vm.displayName,
                  isSelected: targets.value.contains,
                  onToggle: (device) => targets.value = targets.value.toggle(device),
                  onDetails: (device) => _deviceDetails(context, device),
                ),
              if (unavailable.isNotEmpty)
                UnavailableFavorites(
                  favorites: unavailable,
                  enabled: enabled,
                  initiallyExpanded: devices.isEmpty,
                  wasSelected: selected.selection.fingerprints.contains,
                ),
            ],
          ],
        );
      },
    );
  }
}

class _RecipientColumn extends StatelessWidget {
  const _RecipientColumn({required this.devices, this.actions, this.onRefresh});

  final Widget devices;
  final Widget? actions;
  final RefreshCallback? onRefresh;

  @override
  Widget build(BuildContext context) {
    final scroll = SingleChildScrollView(
      primary: false,
      physics: onRefresh == null ? null : const AlwaysScrollableScrollPhysics(),
      child: devices,
    );
    return Column(
      children: [
        Expanded(
          child: onRefresh == null ? scroll : RefreshIndicator(onRefresh: onRefresh!, child: scroll),
        ),
        if (actions != null) ...[const SizedBox(height: 8), actions!],
      ],
    );
  }
}

double _recipientHeight(BuildContext context) => kMinInteractiveDimension + RecipientStrip.height(context);

class _SendActions extends StatelessWidget {
  const _SendActions({required this.vm, required this.targets, required this.files, required this.onSend, this.pickOnSend = false});
  final SendTabVm vm;
  final _Recipients targets;
  final List<CrossFile> files;
  final ValueChanged<List<Device>>? onSend;
  final bool pickOnSend;

  @override
  Widget build(BuildContext context) => ValueListenableBuilder(
    valueListenable: targets,
    builder: (context, selected, _) {
      final enabled = files.isNotEmpty && onSend != null;
      final active = selected.selection.resolve(vm.nearbyDevices);
      return TransferActions(
        submitKey: SendActionKey(files, active),
        recipientLabel: active.isEmpty ? null : sendLabel(vm, active),
        allowPicker: pickOnSend && selected.devices.isEmpty,
        onSubmit: enabled ? () => onSend!(active) : null,
        onLink: enabled ? () => WebSharePage.open(context, files) : null,
      );
    },
  );
}
