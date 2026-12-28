// Modified by Cedarflake for Kaze: allow direct IP entry before choosing files.
import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/model/persistence/favorite_device.dart';
import 'package:localsend_app/provider/favorites_provider.dart';
import 'package:localsend_app/provider/last_devices.provider.dart';
import 'package:localsend_app/provider/local_ip_provider.dart';
import 'package:localsend_app/provider/network/nearby_devices_provider.dart';
import 'package:localsend_app/provider/peer_registration_provider.dart';
import 'package:localsend_app/provider/settings_provider.dart';
import 'package:localsend_app/util/device_type_ext.dart';
import 'package:localsend_app/util/favorites.dart';
import 'package:localsend_app/util/ui/transfer_feedback.dart';
import 'package:localsend_app/widget/dialogs/device_address_fields.dart';
import 'package:localsend_app/widget/dialogs/error_dialog.dart';
import 'package:localsend_app/widget/dialogs/transfer_sheet.dart';
import 'package:localsend_app/widget/dialogs/transfer_steps.dart';
import 'package:localsend_app/widget/list_tile/device_list_tile.dart';
import 'package:localsend_app/widget/loading_content.dart';
import 'package:localsend_app/widget/transfer_notice.dart';
import 'package:localsend_isolates/model/device.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';
import 'package:refena_flutter/refena_flutter.dart';

enum _InputMode { hashtag, ip }

/// Keep the network check alive until the last enclosing sheet has dismissed.
class AddressMatch {
  const AddressMatch._(this._device, this._sameNetwork);
  final Device _device;
  final bool Function() _sameNetwork;

  Device? get device => _sameNetwork() ? _device : null;
}

/// Resolve an address or an IP suffix before connecting to a device.
class AddressInputDialog extends StatefulWidget {
  const AddressInputDialog({this.preferIp = false});

  final bool preferIp;

  static Future<AddressMatch?> open(BuildContext context) => openTransferPanel<AddressMatch>(context, const AddressInputDialog(preferIp: true));

  @override
  State<AddressInputDialog> createState() => _AddressInputDialogState();
}

class _AddressInputDialogState extends State<AddressInputDialog> with Refena {
  late _InputMode _mode = widget.preferIp ? _InputMode.ip : _InputMode.hashtag;
  final _address = TextEditingController();
  final _port = TextEditingController();
  bool _alsoSave = false;
  bool _fetching = false;
  String? _portError;
  TransferIssue? _error;

  @override
  void initState() {
    super.initState();
    if (widget.preferIp) ensureRef((ref) => _port.text = ref.read(settingsProvider).port.toString());
  }

  @override
  void dispose() {
    _address.dispose();
    _port.dispose();
    super.dispose();
  }

  void _changed() {
    _error = null;
    _portError = null;
  }

  void _finish(Device device, bool Function() sameNetwork) {
    if (!sameNetwork()) {
      _error = TransferIssue.address;
      return;
    }
    ref.redux(lastDevicesProvider).dispatch(AddLastDeviceAction(device));
    if (widget.preferIp) {
      TransferSteps.finish(context, AddressMatch._(device, sameNetwork));
    } else {
      TransferSteps.finish(context, device);
    }
  }

  Future<void> _lookup(List<String> localIps) async {
    final input = _address.text.trim();
    if (_fetching || input.isEmpty || !TransferSteps.isCurrent(context)) return;
    final port = widget.preferIp ? parseDevicePort(_port.text) : ref.read(settingsProvider).port;
    if (port == null) {
      setState(() {
        _portError = t.dialogs.favoriteEditDialog.invalidPort;
      });
      return;
    }
    FocusScope.of(context).unfocus();
    final candidates = _mode == _InputMode.ip ? [input] : [for (final ip in localIps) '${ip.ipPrefix}.$input'];
    setState(() {
      _changed();
      _fetching = true;
    });
    final sameNetwork = ref.notifier(nearbyDevicesProvider).captureNetwork();
    try {
      final result = await ref.read(peerRegistrationProvider).findCandidates(candidates, port);
      if (!mounted || !TransferSteps.isCurrent(context)) return;
      if (!sameNetwork()) {
        _error = TransferIssue.address;
        return;
      }
      final device = result.device;
      if (device == null) {
        _error = result.error ?? TransferIssue.address;
      } else if (!_alsoSave) {
        _finish(device, sameNetwork);
      } else if (device.ip == null || device.fingerprint.trim().isEmpty) {
        _error = TransferIssue.identity;
      } else {
        final saved = ref.read(favoritesProvider).findDevice(device);
        if (saved != null && saved.ip == device.ip && saved.port == device.port) {
          _finish(device, sameNetwork);
          return;
        }
        final confirmed = await TransferSteps.open<Device>(context, _ReviewAddress(device: device, sameNetwork: sameNetwork));
        if (!mounted || !TransferSteps.isCurrent(context)) return;
        if (confirmed != null) _finish(confirmed, sameNetwork);
      }
    } catch (error) {
      if (mounted) _error = TransferIssue.identify(error, fallback: TransferIssue.address);
    } finally {
      if (mounted) setState(() => _fetching = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final ips = ref.watch(localIpProvider.select((info) => info.localIps)).uniqueIpPrefix;
    final port = widget.preferIp ? ref.watch(settingsProvider.select((s) => s.port)) : null;
    final recent = {
      for (final device in ref.watch(lastDevicesProvider))
        if (device.ip != null) (device.ip!, device.port),
    };
    final suffix = _mode == _InputMode.hashtag;
    final theme = Theme.of(context);
    final example = suffix ? '123' : "${ips.firstOrNull?.ipPrefix ?? '192.168.2'}.123";
    final submit = _fetching || _address.text.trim().isEmpty ? null : () => _lookup(ips);
    final actions = <Widget>[
      TextButton(onPressed: () => TransferSteps.finish(context), child: Text(t.general.cancel)),
      FilledButton(
        onPressed: submit,
        child: LoadingContent.action(
          busy: _fetching,
          semanticsLabel: t.sendTab.connecting,
          content: Text(
            !widget.preferIp
                ? t.general.confirm
                : _alsoSave
                ? t.favoriteDevices.check
                : t.favoriteDevices.connect,
          ),
        ),
      ),
    ];
    return TransferForm(
      constraints: TransferForm.deviceConstraints(context),
      title: Text(t.dialogs.addressInput.title),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: 4),
          DeviceAddressFields(
            address: _address,
            port: widget.preferIp ? _port : null,
            portError: _portError,
            suffix: suffix,
            autofocus: true,
            busy: _fetching,
            example: example,
            onChanged: (_) => setState(_changed),
            onSubmit: submit,
          ),
          if (suffix && _address.text.trim().isNotEmpty)
            for (final ip in ips)
              Padding(
                padding: const EdgeInsetsDirectional.only(start: 12, top: 8),
                child: Text('${ip.ipPrefix}.${_address.text.trim()}', textDirection: TextDirection.ltr),
              ),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: TextButton.icon(
              key: const ValueKey('change-address-mode'),
              style: TextButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: 8)),
              icon: Icon(suffix ? Symbols.lan_rounded : Symbols.pin_rounded, size: 20),
              onPressed: _fetching
                  ? null
                  : () => setState(() {
                      _address.clear();
                      _changed();
                      _mode = suffix ? _InputMode.ip : _InputMode.hashtag;
                    }),
              label: Text(suffix ? t.favoriteDevices.fullAddress : t.favoriteDevices.shortAddress),
            ),
          ),
          if (_error case final issue?)
            ConnectionFailureHint(issue: issue)
          else if (!suffix && recent.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(t.dialogs.addressInput.recentlyUsed, style: theme.textTheme.labelLarge),
            Wrap(
              spacing: 8,
              children: [
                for (final (ip, value) in recent)
                  ActionChip(
                    avatar: const Icon(Symbols.history_rounded, size: 18),
                    onPressed: _fetching
                        ? null
                        : () async {
                            _address.text = ip;
                            if (port != null) _port.text = (value > 0 ? value : port).toString();
                            await _lookup(ips);
                          },
                    label: Text(port == null ? ip : deviceAddress(ip, value, port), textDirection: TextDirection.ltr),
                  ),
              ],
            ),
          ],
        ],
      ),
      actions: [
        if (widget.preferIp)
          _ConnectionActions(
            favorite: _alsoSave,
            onToggle: _fetching ? null : () => setState(() => _alsoSave = !_alsoSave),
            actions: actions,
          )
        else
          ...actions,
      ],
    );
  }
}

class _ConnectionActions extends StatelessWidget {
  const _ConnectionActions({required this.favorite, required this.onToggle, required this.actions});

  final bool favorite;
  final VoidCallback? onToggle;
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final icon = Icon(Symbols.star_rounded, fill: favorite ? 1 : 0, size: 22);
    final color = favorite ? colors.primary : colors.onSurfaceVariant;
    return LayoutBuilder(
      builder: (context, space) {
        final scaler = MediaQuery.textScalerOf(context);
        final labelWidth = TextPainter.computeWidth(
          text: TextSpan(text: t.favoriteDevices.save, style: Theme.of(context).textTheme.labelLarge),
          textDirection: Directionality.of(context),
          textScaler: scaler,
          locale: Localizations.maybeLocaleOf(context),
        );
        final compact = space.maxWidth < 260 * scaler.scale(14) / 14 || labelWidth + 46 > space.maxWidth * .4;
        final toggle = Semantics(
          key: const ValueKey('save-connected-device'),
          toggled: favorite,
          child: compact
              ? IconButton(tooltip: t.favoriteDevices.save, color: color, onPressed: onToggle, icon: icon)
              : TextButton.icon(
                  style: TextButton.styleFrom(foregroundColor: color, padding: const EdgeInsets.symmetric(horizontal: 8)),
                  onPressed: onToggle,
                  icon: icon,
                  label: Text(t.favoriteDevices.save),
                ),
        );
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            if (compact) toggle else Flexible(flex: 2, child: toggle),
            Expanded(
              flex: 3,
              child: OverflowBar(
                alignment: MainAxisAlignment.end,
                overflowAlignment: OverflowBarAlignment.end,
                spacing: 8,
                children: actions,
              ),
            ),
          ],
        );
      },
    );
  }
}

class _ReviewAddress extends StatefulWidget {
  const _ReviewAddress({required this.device, required this.sameNetwork});
  final Device device;
  final bool Function() sameNetwork;

  @override
  State<_ReviewAddress> createState() => _ReviewAddressState();
}

class _ReviewAddressState extends State<_ReviewAddress> with Refena {
  bool _fetching = false;
  bool _saveFailed = false;
  TransferIssue? _error;

  Future<void> _select(Device shown, FavoriteDevice? existing) async {
    if (_fetching || !TransferSteps.isCurrent(context)) return;
    if (!widget.sameNetwork()) {
      setState(() => _error = TransferIssue.address);
      return;
    }
    final address = shown.ip;
    if (address == null || shown.fingerprint.trim().isEmpty) return;
    setState(() {
      _fetching = true;
      _saveFailed = false;
      _error = null;
    });
    try {
      final verified = await ref
          .read(peerRegistrationProvider)
          .identifyForFavorite(
            ip: address,
            port: shown.port,
            expectedFingerprint: shown.fingerprint,
          );
      if (!mounted || !TransferSteps.isCurrent(context)) return;
      if (!widget.sameNetwork()) {
        _error = TransferIssue.address;
        return;
      }
      if (verified.fingerprint != shown.fingerprint || (shown.https && !verified.https)) {
        _error = TransferIssue.identity;
        return;
      }
      // The reviewed address may refresh a favorite, never a replacement
      // identity or a nickname written while the request was running.
      if (ref.read(favoritesProvider).findDevice(verified)?.id != existing?.id) {
        _saveFailed = true;
        return;
      }
      final favorites = ref.redux(favoritesProvider);
      final entry = existing ?? FavoriteDevice.fromValues(ip: address, port: shown.port, fingerprint: verified.fingerprint, alias: verified.alias);
      try {
        if (existing != null) {
          await favorites.dispatchAsync(UpdateFavoriteAction.address(existing, ip: address, port: shown.port));
        } else {
          await favorites.dispatchAsync(AddFavoriteAction(entry));
        }
      } catch (_) {
        if (mounted) _saveFailed = true;
        return;
      }
      if (!mounted || !TransferSteps.isCurrent(context)) return;
      final current = ref.read(favoritesProvider).findDevice(verified);
      if (current == null || current.id != entry.id || current.ip != address || current.port != shown.port) {
        _saveFailed = true;
        return;
      }
      TransferSteps.finish(context, verified);
    } catch (error) {
      if (!mounted) return;
      _error = TransferIssue.identify(error, fallback: TransferIssue.address);
    } finally {
      if (mounted) setState(() => _fetching = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final peer = widget.device;
    final existing = ref.watch(favoritesProvider).findDevice(peer);
    final nickname = ref.watch(deviceNicknamesProvider)[peer.fingerprint];
    final labels = t.favoriteDevices;
    final autoReceive = ref.watch(settingsProvider.select((s) => s.quickSaveFromFavorites));
    final hint = existing != null
        ? labels.updateHint
        : autoReceive
        ? t.dialogs.quickSaveFromFavoritesNotice.content.join('\n')
        : labels.checkHint;
    return TransferForm(
      constraints: TransferForm.deviceConstraints(context),
      title: DeviceFormHeading(
        title: deviceLabel(peer, nickname),
        icon: peer.deviceType.icon,
        subtitle: deviceAddress(peer.ip ?? '', peer.port, ref.watch(settingsProvider.select((s) => s.port))),
      ),
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (_error case final issue?)
            ConnectionFailureHint(issue: issue)
          else
            Text(hint, style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant)),
          if (_saveFailed) TransferNotice(message: t.failures.favorite),
        ],
      ),
      actions: [
        TextButton(onPressed: _fetching ? null : () => TransferSteps.finish(context), child: Text(labels.editAddress)),
        FilledButton(
          onPressed: _fetching || _error != null ? null : () => _select(peer, existing),
          child: LoadingContent.action(
            busy: _fetching,
            semanticsLabel: t.general.save,
            content: Text(existing == null ? labels.saveAndSelect : labels.update),
          ),
        ),
      ],
    );
  }
}

extension on String {
  String get ipPrefix {
    return split('.').take(3).join('.');
  }
}

extension on List<String> {
  List<String> get uniqueIpPrefix {
    final seen = <String>{};
    return where((s) => seen.add(s.ipPrefix)).toList();
  }
}
