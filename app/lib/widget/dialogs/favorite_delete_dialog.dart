import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/model/persistence/favorite_device.dart';
import 'package:localsend_app/provider/favorites_provider.dart';
import 'package:localsend_app/util/ui/snackbar.dart';
import 'package:localsend_app/widget/dialogs/transfer_sheet.dart';
import 'package:localsend_app/widget/dialogs/transfer_steps.dart';
import 'package:logging/logging.dart';
import 'package:material_ui/material_ui.dart';
import 'package:refena_flutter/refena_flutter.dart';

Future<void> removeDeviceFavorite(BuildContext context, FavoriteDevice favorite) async {
  final ref = context.ref;
  final remove = await openTransferPanel<bool>(context, FavoriteDeleteDialog(favorite));
  if (remove != true || !context.mounted) return;
  final current = ref.read(favoritesProvider);
  if (!current.any((entry) => entry.id == favorite.id && entry.fingerprint == favorite.fingerprint)) return;
  try {
    await ref.redux(favoritesProvider).dispatchAsync(RemoveFavoriteAction(deviceFingerprint: favorite.fingerprint, deviceId: favorite.id));
  } catch (e, st) {
    Logger('DeviceDetails').warning('Could not remove favorite', e, st);
    if (context.mounted) context.showSnackBar(t.failures.favorite);
  }
}

class FavoriteDeleteDialog extends StatelessWidget {
  final FavoriteDevice favorite;

  const FavoriteDeleteDialog(this.favorite);

  @override
  Widget build(BuildContext context) {
    return TransferForm(
      constraints: TransferForm.deviceConstraints(context),
      title: Text(t.dialogs.favoriteDeleteDialog.title),
      content: Text(t.dialogs.favoriteDeleteDialog.content(name: context.watch(deviceNicknamesProvider)[favorite.fingerprint] ?? favorite.alias)),
      actions: [
        TextButton(
          onPressed: () => TransferSteps.finish(context),
          child: Text(t.general.cancel),
        ),
        FilledButton(
          onPressed: () => TransferSteps.finish(context, true),
          child: Text(t.favoriteDevices.removeFavorite),
        ),
      ],
    );
  }
}
