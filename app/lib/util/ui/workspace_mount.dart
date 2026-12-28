import 'package:flutter/widgets.dart';
import 'package:localsend_app/config/theme.dart';
import 'package:localsend_app/feature/workspace/application/workspace_startup.dart';
import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/provider/workspace_lifecycle_provider.dart';
import 'package:localsend_app/util/native/channel/android_channel.dart' show openAppPermissionSettingsAndroid;
import 'package:localsend_app/util/ui/snackbar.dart';
import 'package:localsend_app/widget/dialogs/local_network_dialog.dart';
import 'package:localsend_app/widget/dialogs/transfer_sheet.dart';
import 'package:refena_flutter/refena_flutter.dart';

/// Called from the HomePage mount, not from pre-init composition.
Future<void> postInit(BuildContext context, Ref ref, bool appStart) =>
    initializeWorkspace(ref, appStart: appStart, effects: _MountedWorkspaceEffects(context));

class _MountedWorkspaceEffects implements WorkspaceLifecycleEffects {
  _MountedWorkspaceEffects(this.context);

  final BuildContext context;

  @override
  Future<void> updateSystemOverlay() => updateSystemOverlayStyle(context);

  @override
  Future<void> showLocalNetworkPermissionDenied() async {
    if (!context.mounted) return;
    if (ModalRoute.isCurrentOf(context) != true) {
      // Startup can finish its permission check after another task has taken focus.
      context.showSnackBar(t.dialogs.localNetworkUnauthorized.description);
      return;
    }
    await openTransferPanel<void>(context, const LocalNetworkDialog(openSettings: openAppPermissionSettingsAndroid));
  }

  @override
  void showServerStartError(Object error) {
    if (context.mounted) context.showSnackBar(t.failures.receiver);
  }

  @override
  void showShareFailed() {
    if (context.mounted) context.showSnackBar(t.sendTab.shareFailed);
  }
}
