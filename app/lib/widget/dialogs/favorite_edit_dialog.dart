import 'package:localsend_app/config/theme.dart';
import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/model/persistence/favorite_device.dart';
import 'package:localsend_app/provider/favorites_provider.dart';
import 'package:localsend_app/provider/peer_registration_provider.dart';
import 'package:localsend_app/provider/settings_provider.dart';
import 'package:localsend_app/util/favorites.dart';
import 'package:localsend_app/util/ui/transfer_feedback.dart';
import 'package:localsend_app/widget/dialogs/error_dialog.dart';
import 'package:localsend_app/widget/dialogs/favorite_delete_dialog.dart';
import 'package:localsend_app/widget/dialogs/transfer_steps.dart';
import 'package:localsend_app/widget/loading_content.dart';
import 'package:localsend_app/widget/transfer_notice.dart';
import 'package:localsend_isolates/model/device.dart';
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
  bool _nicknameEdited = false;
  _FavoriteOperation? _operation;
  bool get _busy => _operation != null;
  TransferIssue? _error;
  bool _saveFailed = false;
  String? _portError;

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

  Future<void> _write(_FavoriteOperation operation, Future<void> Function() persist) async {
    setState(() {
      _operation = operation;
      _saveFailed = false;
      _error = null;
      _portError = null;
    });
    try {
      await persist();
    } catch (_) {
      if (!mounted || ModalRoute.of(context)?.isActive != true) return;
      setState(() {
        _operation = null;
        _saveFailed = true;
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
    if (_matched == null) return;
    // A nickname filled in for this address must not follow the draft to another device.
    if (!_nicknameEdited && widget.prefilledDevice == null) _aliasController.clear();
    setState(() {
      _matched = null;
      _saveFailed = false;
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
    if (ip.isEmpty) return;
    final port = int.tryParse(_portController.text);
    if (port == null || port < 1 || port > 65535) {
      setState(() => _portError = t.dialogs.favoriteEditDialog.invalidPort);
      return;
    }

    final name = _aliasController.text.trim();
    final favorites = ref.redux(favoritesProvider);
    final names = ref.notifier(deviceNicknamesProvider);
    final editing = widget.favorite ?? reviewed;
    if (editing != null) {
      final existing = _currentFavorite(editing);
      if (existing == null) {
        TransferSteps.finish(context);
        return;
      }
      await _write(_FavoriteOperation.saving, () async {
        if (_nicknameEdited) await names.rename(existing.fingerprint, name);
        if (existing.ip != ip || existing.port != port) {
          await favorites.dispatchAsync(UpdateFavoriteAction(existing.copyWith(ip: ip, port: port)));
        }
      });
      return;
    }

    setState(() {
      _operation = _FavoriteOperation.identifying;
      _portError = null;
      _error = null;
      _saveFailed = false;
    });
    final Device device;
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
    if (device.fingerprint.trim().isEmpty) {
      setState(() {
        _operation = null;
        _error = TransferIssue.identity;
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
    await _write(_FavoriteOperation.saving, () async {
      if (name.isNotEmpty || widget.prefilledDevice != null) await names.rename(device.fingerprint, name);
      await favorites.dispatchAsync(
        AddFavoriteAction(FavoriteDevice.fromValues(fingerprint: device.fingerprint, ip: ip, port: port, alias: device.alias)),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final matched = _matched;
    final editing = widget.favorite ?? matched;
    return TransferForm(
      closeWhenCurrent: _operation == _FavoriteOperation.committed,
      constraints: TransferForm.deviceConstraints(context),
      title: Text(editing != null ? t.dialogs.favoriteEditDialog.titleEdit : t.dialogs.favoriteEditDialog.titleAdd),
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
          Text(t.deviceDetailsPage.nickname),
          const SizedBox(height: 5),
          TextFormField(
            controller: _aliasController,
            decoration: InputDecoration(
              hintText: widget.prefilledDevice?.alias ?? editing?.alias ?? t.dialogs.favoriteEditDialog.auto,
            ),
            onChanged: (_) => _nicknameEdited = true,
            readOnly: _busy,
          ),
          const SizedBox(height: 16),
          Text(t.dialogs.favoriteEditDialog.ip),
          const SizedBox(height: 5),
          TextFormField(
            controller: _ipController,
            autofocus: widget.favorite == null && widget.prefilledDevice == null,
            onChanged: _addressChanged,
            readOnly: _busy,
          ),
          const SizedBox(height: 16),
          Text(t.dialogs.favoriteEditDialog.port),
          const SizedBox(height: 5),
          TextFormField(
            controller: _portController,
            decoration: InputDecoration(errorText: _portError),
            onChanged: _addressChanged,
            readOnly: _busy,
            keyboardType: TextInputType.number,
          ),
          if (widget.favorite case final favorite?) ...[
            const SizedBox(height: 16),
            TextButton.icon(
              style: TextButton.styleFrom(
                foregroundColor: Theme.of(context).colorScheme.warning,
              ),
              onPressed: _busy ? null : () => _delete(favorite),
              icon: LoadingContent.action(
                busy: _operation == _FavoriteOperation.deleting,
                semanticsLabel: t.general.delete,
                content: const Icon(Icons.delete),
              ),
              label: Text(t.general.delete),
            ),
          ],
          if (_error case final issue?) ConnectionFailureHint(issue: issue),
          if (_saveFailed) TransferNotice(message: t.failures.favorite),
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
            content: Text(matched == null ? t.general.confirm : t.general.save),
          ),
        ),
      ],
    );
  }
}
