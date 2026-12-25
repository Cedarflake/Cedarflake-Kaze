import 'package:localsend_app/config/theme.dart';
import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/model/persistence/favorite_device.dart';
import 'package:localsend_app/provider/favorites_provider.dart';
import 'package:localsend_app/provider/peer_registration_provider.dart';
import 'package:localsend_app/widget/dialogs/error_dialog.dart';
import 'package:localsend_app/widget/dialogs/favorite_edit_dialog.dart';
import 'package:localsend_app/widget/loading_content.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';
import 'package:refena_flutter/refena_flutter.dart';
import 'package:routerino/routerino.dart';

/// A dialog showing a list of favorites
class FavoritesDialog extends StatefulWidget {
  const FavoritesDialog();

  @override
  State<FavoritesDialog> createState() => _FavoritesDialogState();
}

class _FavoritesDialogState extends State<FavoritesDialog> with Refena {
  final _scrollController = ScrollController();
  String? _connectingId;
  bool get _fetching => _connectingId != null;
  String? _error;

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  /// Checks if the device is reachable and pops the dialog with the result if it is.
  Future<void> _checkConnectionToDevice(FavoriteDevice favorite) async {
    setState(() {
      _connectingId = favorite.id;
      _error = null;
    });

    try {
      final device = await ref.read(peerRegistrationProvider).connectFavorite(favorite);

      if (mounted && ModalRoute.isCurrentOf(context) == true) {
        context.pop(device);
      }
    } catch (e) {
      if (!mounted || ModalRoute.isCurrentOf(context) != true) {
        // The dialog was closed while the request was running.
        return;
      }
      setState(() {
        _connectingId = null;
        _error = e.toString();
      });
    }
  }

  Future<void> _showDeviceDialog([FavoriteDevice? favorite]) async {
    await showDialog(
      context: context,
      builder: (_) => FavoriteEditDialog(favorite: favorite),
    );
  }

  @override
  Widget build(BuildContext context) {
    final favorites = ref.watch(favoritesProvider);
    final names = ref.watch(deviceNicknamesProvider);

    return AlertDialog(
      title: Text(t.dialogs.favoriteDialog.title),
      content: ConstrainedBox(
        constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(context).height * 0.6),
        child: Scrollbar(
          controller: _scrollController,
          child: SingleChildScrollView(
            controller: _scrollController,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (favorites.isEmpty)
                  Text(
                    t.dialogs.favoriteDialog.noFavorites,
                    style: const TextStyle(color: Colors.grey),
                  )
                else
                  for (final favorite in favorites)
                    Row(
                      children: [
                        Expanded(
                          child: TextButton(
                            style: TextButton.styleFrom(foregroundColor: Theme.of(context).colorScheme.onSurface),
                            onPressed: _fetching ? null : () async => await _checkConnectionToDevice(favorite),
                            child: Align(
                              alignment: AlignmentDirectional.centerStart,
                              child: Text('${names[favorite.fingerprint] ?? favorite.alias}\n(${favorite.ip})'),
                            ),
                          ),
                        ),
                        IconButton(
                          tooltip: _connectingId == favorite.id ? t.sendTab.connecting : t.general.edit,
                          onPressed: _fetching ? null : () async => await _showDeviceDialog(favorite),
                          icon: LoadingContent.action(
                            busy: _connectingId == favorite.id,
                            semanticsLabel: t.sendTab.connecting,
                            content: const Icon(Symbols.edit_rounded),
                          ),
                        ),
                      ],
                    ),
                if (_error != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: Row(
                      children: [
                        Text(t.general.error, style: TextStyle(color: Theme.of(context).colorScheme.warning)),
                        ErrorInfoButton(error: _error!),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => context.pop(),
          child: Text(t.general.cancel),
        ),
        FilledButton(
          onPressed: _fetching ? null : _showDeviceDialog,
          child: Text(t.dialogs.favoriteDialog.addFavorite),
        ),
      ],
    );
  }
}
