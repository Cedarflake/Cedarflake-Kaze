import 'package:localsend_app/config/theme.dart';
import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/model/persistence/favorite_device.dart';
import 'package:localsend_app/provider/favorites_provider.dart';
import 'package:localsend_app/provider/network/nearby_devices_provider.dart';
import 'package:localsend_app/provider/peer_registration_provider.dart';
import 'package:localsend_app/provider/settings_provider.dart';
import 'package:localsend_app/util/favorites.dart';
import 'package:localsend_app/util/ui/transfer_feedback.dart';
import 'package:localsend_app/widget/dialogs/device_address_fields.dart';
import 'package:localsend_app/widget/dialogs/error_dialog.dart';
import 'package:localsend_app/widget/dialogs/favorite_delete_dialog.dart';
import 'package:localsend_app/widget/dialogs/transfer_steps.dart';
import 'package:localsend_app/widget/loading_content.dart';
import 'package:localsend_app/widget/transfer_notice.dart';
import 'package:localsend_isolates/model/device.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';
import 'package:refena_flutter/refena_flutter.dart';

/// A dialog to add or edit a favorite device.
class FavoriteEditDialog extends StatefulWidget {
  final FavoriteDevice? favorite;
  final Device? prefilledDevice;

  const FavoriteEditDialog({
    this.favorite,
    this.prefilledDevice,
  });

  @override
  State<FavoriteEditDialog> createState() => _FavoriteEditDialogState();
}

enum _FavoriteOperation { identifying, saving, deleting, committed }

class _FavoriteEditDialogState extends State<FavoriteEditDialog> with Refena {
  final _ipController = TextEditingController();
  final _portController = TextEditingController();
  final _aliasController = TextEditingController();
  FavoriteDevice? _matched;
  FavoriteDevice? _savedAddress;
  bool _nicknameEdited = false;
  _FavoriteOperation? _operation;
  bool get _busy => _operation != null;
  TransferIssue? _error;
  String? _saveFailure;
  String? _portError;
  String? _ipError;

  @override
  void initState() {
    super.initState();

    _ipController.text = widget.prefilledDevice?.ip ?? widget.favorite?.ip ?? '';
    ensureRef((ref) {
      final fingerprint = widget.prefilledDevice?.fingerprint ?? widget.favorite?.fingerprint;
      _aliasController.text = ref.read(deviceNicknamesProvider)[fingerprint] ?? '';
      _portController.text =
          widget.prefilledDevice?.port.toString() ?? widget.favorite?.port.toString() ?? ref.read(settingsProvider).port.toString();
    });
  }

  @override
  void dispose() {
    _ipController.dispose();
    _portController.dispose();
    _aliasController.dispose();
    super.dispose();
  }

  Future<void> _write(_FavoriteOperation operation, Future<void> Function() persist, {Future<void> Function()? rename}) async {
    setState(() {
      _operation = operation;
      _saveFailure = null;
      _error = null;
      _portError = null;
    });
    var updatingNickname = false;
    try {
      await persist();
      if (rename != null) {
        updatingNickname = true;
        await rename();
      }
    } catch (_) {
      if (!mounted || ModalRoute.of(context)?.isActive != true) return;
      setState(() {
        _operation = null;
        _saveFailure = updatingNickname ? t.failures.nickname : t.failures.favorite;
      });
      return;
    }

    if (!mounted || ModalRoute.of(context)?.isActive != true) return;
    if (TransferSteps.isCurrent(context)) {
      TransferSteps.finish(context);
    } else {
      // A receive request can cover this editor while the write commits.
      setState(() => _operation = _FavoriteOperation.committed);
    }
  }

  FavoriteDevice? _currentFavorite(FavoriteDevice favorite) =>
      ref.read(favoritesProvider).where((entry) => entry.id == favorite.id && entry.fingerprint == favorite.fingerprint).firstOrNull;

  void _addressChanged(String _) {
    if (_error != null || _portError != null || _ipError != null || _saveFailure != null) {
      setState(() {
        _error = null;
        _portError = null;
        _ipError = null;
        _saveFailure = null;
      });
    }
    if (_matched == null) return;
    // A nickname filled in for this address must not follow the draft to another device.
    if (!_nicknameEdited && widget.prefilledDevice == null) _aliasController.clear();
    setState(() {
      _matched = null;
      _saveFailure = null;
    });
  }

  Future<void> _delete(FavoriteDevice favorite) async {
    if (_busy || !mounted || !TransferSteps.isCurrent(context)) return;
    final confirmed = await TransferSteps.open<bool>(context, FavoriteDeleteDialog(favorite));
    if (confirmed != true || _busy || !mounted || !TransferSteps.isCurrent(context)) return;
    if (_currentFavorite(favorite) == null) {
      TransferSteps.finish(context);
      return;
    }
    await _write(_FavoriteOperation.deleting, () async {
      await ref.redux(favoritesProvider).dispatchAsync(RemoveFavoriteAction(deviceFingerprint: favorite.fingerprint, deviceId: favorite.id));
    });
  }

  Future<void> _save(FavoriteDevice? reviewed) async {
    if (_busy || !mounted || !TransferSteps.isCurrent(context) || reviewed != _matched) return;
    final ip = _ipController.text.trim();
    if (ip.isEmpty) {
      setState(() => _ipError = t.favoriteDevices.ipRequired);
      return;
    }
    final port = parseDevicePort(_portController.text);
    if (port == null) {
      setState(() => _portError = t.dialogs.favoriteEditDialog.invalidPort);
      return;
    }

    final name = _aliasController.text.trim();
    final favorites = ref.notifier(favoritesProvider);
    final names = ref.notifier(deviceNicknamesProvider);
    final editing = _savedAddress ?? widget.favorite ?? reviewed;
    if (editing != null) {
      final existing = _currentFavorite(editing);
      if (existing == null) {
        TransferSteps.finish(context);
        return;
      }
      await _write(_FavoriteOperation.saving, () async {
        if ((editing.ip != ip || editing.port != port) && (existing.ip != ip || existing.port != port)) {
          await favorites.redux.dispatchAsync(UpdateFavoriteAction.address(editing, ip: ip, port: port));
          if (widget.favorite != null) _savedAddress = editing.copyWith(ip: ip, port: port);
        }
      }, rename: _nicknameEdited ? () => names.rename(existing.fingerprint, name) : null);
      return;
    }

    setState(() {
      _operation = _FavoriteOperation.identifying;
      _portError = null;
      _error = null;
      _saveFailure = null;
    });
    final Device device;
    final sameNetwork = ref.notifier(nearbyDevicesProvider).captureNetwork();
    try {
      device = await ref
          .read(peerRegistrationProvider)
          .identifyForFavorite(
            ip: ip,
            port: port,
            expectedFingerprint: widget.prefilledDevice?.fingerprint,
          );
    } catch (error) {
      if (!mounted || ModalRoute.of(context)?.isActive != true) return;
      setState(() {
        _operation = null;
        _error = TransferIssue.identify(error, fallback: TransferIssue.address);
      });
      return;
    }
    if (!mounted || ModalRoute.of(context)?.isActive != true) return;
    if (!TransferSteps.isCurrent(context)) {
      setState(() => _operation = null);
      return;
    }
    if (!sameNetwork() || device.fingerprint.trim().isEmpty) {
      setState(() {
        _operation = null;
        _error = sameNetwork() ? TransferIssue.identity : TransferIssue.address;
      });
      return;
    }
    final saved = ref.read(favoritesProvider).findDevice(device);
    if (saved != null) {
      FocusScope.of(context).unfocus();
      if (!_nicknameEdited || name.isEmpty) {
        _aliasController.text = ref.read(deviceNicknamesProvider)[saved.fingerprint] ?? '';
        _nicknameEdited = false;
      }
      setState(() {
        _matched = saved;
        _operation = null;
      });
      return;
    }
    final entry = FavoriteDevice.fromValues(fingerprint: device.fingerprint, ip: ip, port: port, alias: device.alias);
    await _write(_FavoriteOperation.saving, () async {
      await favorites.redux.dispatchAsync(AddFavoriteAction(entry));
      if (favorites.state.findDevice(device)?.id != entry.id) throw StateError('Favorite changed while saving');
      _matched = entry;
    }, rename: _nicknameEdited ? () => names.rename(device.fingerprint, name) : null);
  }

  @override
  Widget build(BuildContext context) {
    final matched = _matched;
    final editing = widget.favorite ?? matched;
    return TransferForm(
      closeWhenCurrent: _operation == _FavoriteOperation.committed,
      constraints: TransferForm.deviceConstraints(context),
      title: editing == null
          ? Text(t.dialogs.favoriteEditDialog.titleAdd)
          : DeviceFormHeading(title: editing.alias, subtitle: t.dialogs.favoriteEditDialog.titleEdit, icon: Symbols.star_rounded),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (matched != null)
            TransferNotice(
              title: ref.watch(deviceNicknamesProvider)[matched.fingerprint] ?? matched.alias,
              message: t.dialogs.favoriteEditDialog.alreadySaved,
              error: false,
            ),
          const SizedBox(height: 4),
          TextFormField(
            controller: _aliasController,
            decoration: DeviceAddressFields.decoration(
              context,
              t.deviceDetailsPage.nickname,
              hint: widget.prefilledDevice?.alias ?? editing?.alias ?? t.dialogs.favoriteEditDialog.auto,
            ),
            onChanged: (_) => _nicknameEdited = true,
            readOnly: _busy,
          ),
          const SizedBox(height: 12),
          DeviceAddressFields(
            address: _ipController,
            port: _portController,
            busy: _busy,
            addressError: _ipError,
            portError: _portError,
            autofocus: widget.favorite == null && widget.prefilledDevice == null,
            onChanged: _addressChanged,
          ),
          if (widget.favorite case final favorite?) ...[
            const SizedBox(height: 16),
            Text(
              t.favoriteDevices.sticky,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant),
            ),
            const SizedBox(height: 4),
            TextButton.icon(
              style: TextButton.styleFrom(
                foregroundColor: Theme.of(context).colorScheme.warning,
              ),
              onPressed: _busy ? null : () => _delete(favorite),
              icon: LoadingContent.action(
                busy: _operation == _FavoriteOperation.deleting,
                semanticsLabel: t.favoriteDevices.removeFavorite,
                content: const Icon(Symbols.star_rounded),
              ),
              label: Text(t.favoriteDevices.removeFavorite),
            ),
          ],
          if (_error case final issue?) ConnectionFailureHint(issue: issue),
          if (_saveFailure case final message?) TransferNotice(message: message),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => TransferSteps.finish(context),
          child: Text(t.general.cancel),
        ),
        FilledButton(
          onPressed: _busy ? null : () => _save(matched),
          child: LoadingContent.action(
            busy: _operation == _FavoriteOperation.identifying || _operation == _FavoriteOperation.saving,
            semanticsLabel: _operation == _FavoriteOperation.identifying ? t.sendTab.connecting : t.general.save,
            content: Text(editing == null ? t.general.confirm : t.general.save),
          ),
        ),
      ],
    );
  }
}
