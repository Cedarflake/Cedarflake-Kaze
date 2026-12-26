part of 'mobile_transfer.dart';

Future<void> _scan(BuildContext context) async {
  await context.redux(nearbyDevicesProvider).dispatchAsync(RefreshDevicesAction(StartSmartScan()));
}

class _Recipients extends ValueNotifier<List<Device>> {
  _Recipients() : super(const []);
  bool _automatic = true;

  @override
  set value(List<Device> next) {
    // A deliberate selection or deselection must not be overridden by discovery.
    _automatic = false;
    super.value = next;
  }

  void reset() {
    _automatic = true;
    super.value = const [];
  }

  // A send tap only confirms the recipients visible before the refresh.
  bool syncLive(RecipientSelection memory, Iterable<Device> live) {
    final selected = RecipientSelection.fromDevices(value);
    final requested = _automatic
        ? (memory.fingerprints.length == 1 ? RecipientSelection(memory.fingerprints) : const RecipientSelection({}))
        : selected;
    final next = requested.resolve(live);
    final unchanged = next.length == value.length && next.every(selected.contains);
    if (!unchanged || next.indexed.any((entry) => !identical(entry.$2, value[entry.$1]))) {
      super.value = next;
    }
    return unchanged;
  }

  bool _same(Device a, Device b) => RecipientSelection.fromDevices([a]).contains(b);

  bool contains(Device device) => value.any((other) => _same(other, device));

  void toggle(Device device) {
    value = contains(device) ? value.where((d) => !_same(d, device)).toList() : [...value, device];
  }

  void select(Device device) {
    value = [
      for (final current in value) _same(current, device) ? device : current,
      if (!contains(device)) device,
    ];
  }

  List<Device> available(SendTabVm vm) {
    final nearby = vm.nearbyDevices;
    return {
      for (final device in nearby.where(vm.favoriteDevices.containsDevice)) device.fingerprint: device,
      for (final device in nearby) device.fingerprint: device,
    }.values.toList();
  }
}

enum _DeviceAction { favorite, address, refresh, help }

Future<Device?> _newDevice(BuildContext context) async {
  final choice = await showTransferSheet<_DeviceAction>(
    context,
    SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final (action, icon, text) in [
            (_DeviceAction.favorite, Symbols.star_rounded, t.dialogs.favoriteDialog.title),
            (_DeviceAction.address, Symbols.lan_rounded, t.sendTab.connectByIp),
            (_DeviceAction.refresh, Symbols.refresh_rounded, t.sendTab.scan),
            (_DeviceAction.help, Symbols.help_rounded, t.troubleshootPage.title),
          ])
            ListTile(shape: transferTileShape, leading: Icon(icon), title: Text(text), onTap: () => Navigator.pop(context, action)),
          const SizedBox(height: 12),
        ],
      ),
    ),
  );
  if (!context.mounted) return null;
  return _deviceAction(context, choice);
}

Future<Device?> _deviceAction(BuildContext context, _DeviceAction? choice) async {
  switch (choice) {
    case _DeviceAction.favorite:
      return showDialog<Device?>(context: context, animationStyle: KazeMotion.modal(context), builder: (_) => const FavoritesDialog());
    case _DeviceAction.address:
      return showDialog<Device?>(
        context: context,
        animationStyle: KazeMotion.modal(context),
        builder: (_) => const AddressInputDialog(preferIp: true),
      );
    case _DeviceAction.refresh:
      await _scan(context);
    case _DeviceAction.help:
      await Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const TroubleshootPage()));
    case null:
      break;
  }
  return null;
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
  final ValueChanged<_DeviceAction> onConnect;

  @override
  Widget build(BuildContext context) => ValueListenableBuilder(
    valueListenable: targets,
    builder: (context, _, _) => TransferDevicePane(
      vm: vm,
      devices: targets.available(vm),
      busy: busy,
      scanButton: scanButton,
      onRefresh: () => _scan(context),
      onFavorites: () => onConnect(_DeviceAction.favorite),
      onAddress: () => onConnect(_DeviceAction.address),
      deviceTile: (device) => DeviceListTile(
        device: device,
        nameOverride: deviceLabel(device, vm.nicknames[device.fingerprint]),
        flat: true,
        selectOnTap: true,
        isFavorite: vm.favoriteDevices.containsDevice(device),
        onFavoriteTap: () => toggleDeviceFavorite(context, device),
        checked: targets.contains(device),
        onTap: busy ? null : () => targets.toggle(device),
        onDetailsTap: () => _deviceDetails(context, device),
      ),
    ),
  );
}

class _ChooseRecipients extends StatelessWidget {
  const _ChooseRecipients({required this.targets});
  final _Recipients targets;

  @override
  Widget build(BuildContext context) {
    final vm = context.watch(sendTabVmProvider);
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          _DeviceChoices(vm: vm, targets: targets),
          const SizedBox(height: 8),
          FilledButton(onPressed: () => Navigator.pop(context), child: Text(t.general.done)),
        ],
      ),
    );
  }
}

class _DeviceChoices extends StatelessWidget {
  const _DeviceChoices({required this.vm, required this.targets, this.onPick, this.enabled = true});
  final bool enabled;
  final SendTabVm vm;
  final _Recipients targets;
  final VoidCallback? onPick;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final labels = t.sendTab.mobile;
    final composing = onPick != null;
    final initialScan = context.watch(transferStartupProvider) != TransferStartup.ready;
    void select(Device device) {
      if (composing) {
        targets.value = [device];
        onPick!();
      } else {
        targets.select(device);
      }
    }

    return ValueListenableBuilder(
      valueListenable: targets,
      builder: (context, selected, _) {
        final devices = targets.available(vm);
        final add = IconButton(
          tooltip: labels.newDevice,
          onPressed: !enabled
              ? null
              : () async {
                  final result = await _newDevice(context);
                  if (!context.mounted || result == null) return;
                  await context.redux(nearbyDevicesProvider).dispatchAsync(RegisterDeviceAction(result));
                  if (context.mounted) select(result);
                },
          icon: const Icon(Symbols.add_rounded),
        );
        Widget empty() => Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(t.sendTab.noDevices, style: theme.textTheme.titleMedium, textAlign: TextAlign.center),
            const SizedBox(height: 6),
            Text(
              t.sendTab.help,
              style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant),
              textAlign: TextAlign.center,
            ),
          ],
        );
        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TransferSectionHeader(
              title: composing ? t.sendTab.nearbyDevices : labels.to,
              titleMaxLines: !composing && WorkspaceSurface.hasCompactHeight(context) ? 1 : null,
              actions: [add],
            ),
            if (devices.isEmpty && initialScan)
              SizedBox(height: 80, child: LoadingContent(semanticsLabel: t.sendTab.scanning))
            else if (devices.isEmpty)
              Padding(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 16), child: empty())
            else if (composing)
              for (final device in devices)
                DeviceListTile(
                  device: device,
                  nameOverride: vm.displayName(device),
                  flat: true,
                  compact: true,
                  isFavorite: vm.favoriteDevices.containsDevice(device),
                  onDetailsTap: () => _deviceDetails(context, device),
                )
            else
              RecipientStrip(
                devices: devices,
                displayName: vm.displayName,
                isSelected: targets.contains,
                onToggle: targets.toggle,
                onDetails: (device) => _deviceDetails(context, device),
              ),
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
  final VoidCallback? onSend;
  final bool pickOnSend;

  @override
  Widget build(BuildContext context) => ValueListenableBuilder(
    valueListenable: targets,
    builder: (context, selected, _) {
      final compact = WorkspaceSurface.isCompact(context);
      final label = pickOnSend && selected.isEmpty ? t.sendTab.title : sendLabel(vm, selected);
      final send = FilledButton.icon(
        style: FilledButton.styleFrom(minimumSize: Size(compact ? 0 : 112, 52)),
        icon: const Icon(Symbols.send_rounded, size: 20, fill: 1),
        label: WorkspaceSurface.hasCompactHeight(context) && MediaQuery.textScalerOf(context).scale(14) > 21
            ? Text(t.sendTab.title, semanticsLabel: label)
            : Text(label, maxLines: compact ? 2 : 1, overflow: TextOverflow.ellipsis),
        onPressed: files.isEmpty || (!pickOnSend && selected.isEmpty) ? null : onSend,
      );
      return Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          IconButton.filledTonal(
            tooltip: t.sendTab.sendModes.link,
            style: IconButton.styleFrom(fixedSize: const Size.square(52)),
            icon: const Icon(Symbols.link_rounded),
            onPressed: files.isEmpty || onSend == null ? null : () => WebSharePage.open(context, files),
          ),
          const SizedBox(width: 10),
          if (compact)
            Expanded(child: send)
          else
            Flexible(
              child: ConstrainedBox(constraints: const BoxConstraints(maxWidth: 280), child: send),
            ),
        ],
      );
    },
  );
}
