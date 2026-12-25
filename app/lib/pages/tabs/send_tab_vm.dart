// Modified by Cedarflake for Kaze: keep link sharing within the transfer workspace.

import 'package:collection/collection.dart';
import 'package:localsend_app/feature/transfer/session_commands.dart';
import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/model/cross_file.dart';
import 'package:localsend_app/model/persistence/favorite_device.dart';
import 'package:localsend_app/model/send_mode.dart';
import 'package:localsend_app/pages/progress_page.dart';
import 'package:localsend_app/pages/send_page.dart';
import 'package:localsend_app/pages/tabs/send_tab.dart';
import 'package:localsend_app/pages/web_share_page.dart';
import 'package:localsend_app/provider/favorites_provider.dart';
import 'package:localsend_app/provider/local_ip_provider.dart';
import 'package:localsend_app/provider/network/nearby_devices_provider.dart';
import 'package:localsend_app/provider/network/scan_facade.dart';
import 'package:localsend_app/provider/network/send_batch_provider.dart';
import 'package:localsend_app/provider/network/send_provider.dart';
import 'package:localsend_app/provider/selection/desktop_recipient_provider.dart';
import 'package:localsend_app/provider/selection/selected_sending_files_provider.dart';
import 'package:localsend_app/provider/settings_provider.dart';
import 'package:localsend_app/provider/transfer_session_commands_provider.dart';
import 'package:localsend_app/provider/workspace_provider.dart';
import 'package:localsend_app/util/native/platform_check.dart';
import 'package:localsend_app/util/ui/snackbar.dart';
import 'package:localsend_app/util/ui/transfer_prompt_routes.dart';
import 'package:localsend_app/util/ui/workspace_presentation.dart';
import 'package:localsend_app/widget/animations/kaze_motion.dart';
import 'package:localsend_app/widget/dialogs/add_file_dialog.dart';
import 'package:localsend_app/widget/dialogs/address_input_dialog.dart';
import 'package:localsend_app/widget/dialogs/favorite_dialog.dart';
import 'package:localsend_isolates/model/device.dart';
import 'package:localsend_isolates/model/session_status.dart';
import 'package:material_ui/material_ui.dart';
import 'package:refena_flutter/refena_flutter.dart';
import 'package:routerino/routerino.dart';

String sendLabel(SendTabVm vm, List<Device> devices) => switch (devices.length) {
  0 => t.sendTab.chooseDevice,
  1 => t.sendTab.sendTo(device: vm.displayName(devices.first)),
  _ => t.sendTab.mobile.several(n: devices.length),
};

Future<void> sendBatch(
  BuildContext context,
  List<CrossFile> files,
  List<Device> targets, {
  ValueChanged<String>? onCreated,
  ValueChanged<String>? onDelivered,
  bool background = true,
}) async {
  final sent = await context
      .read(sendBatchWorkflowProvider)
      .send(
        files,
        targets,
        onCreated: onCreated,
        onDelivered: onDelivered,
        background: background,
        presentationActive: () => context.mounted,
      );
  if (!sent && context.mounted) context.showSnackBar(t.general.error);
}

class SendTabVm {
  final SendMode sendMode;
  final List<CrossFile> selectedFiles;
  final List<String> localIps;
  final Iterable<Device> nearbyDevices;
  final List<FavoriteDevice> favoriteDevices;
  final Map<String, String> nicknames;

  String displayName(Device device) => nicknames[device.fingerprint] ?? device.alias;
  final Future<void> Function(BuildContext context) onTapAddress;
  final Future<void> Function(BuildContext context) onTapFavorite;
  final Future<void> Function(BuildContext context, SendMode mode) onTapSendMode;
  final Future<void> Function(BuildContext context, Device device) onTapDevice;
  final Future<void> Function(BuildContext context, Device device) onTapDeviceMultiSend;

  const SendTabVm({
    required this.sendMode,
    required this.selectedFiles,
    required this.localIps,
    required this.nearbyDevices,
    required this.favoriteDevices,
    this.nicknames = const {},
    required this.onTapAddress,
    required this.onTapFavorite,
    required this.onTapSendMode,
    required this.onTapDevice,
    required this.onTapDeviceMultiSend,
  });
}

final sendTabVmProvider = ViewProvider((ref) {
  final sendMode = ref.watch(settingsProvider.select((s) => s.sendMode));
  final selectedFiles = ref.watch(selectedSendingFilesProvider);
  final localIps = ref.watch(localIpProvider).localIps;
  final nearbyDevices = ref.watch(nearbyDevicesProvider).allDevices.values;
  final favoriteDevices = ref.watch(favoritesProvider);

  bool desktop(BuildContext context) => useTransferWorkspace(context) && Theme.of(context).platform.isKazeDesktop;
  Future<void> selectRecipient(Device device) async {
    await ref.redux(nearbyDevicesProvider).dispatchAsync(RegisterDeviceAction(device));
    await ref.notifier(desktopRecipientProvider).select(device);
  }

  return SendTabVm(
    sendMode: sendMode,
    selectedFiles: selectedFiles,
    localIps: localIps,
    nearbyDevices: nearbyDevices,
    favoriteDevices: favoriteDevices,
    nicknames: ref.watch(deviceNicknamesProvider),
    onTapAddress: (context) async {
      var files = ref.read(selectedSendingFilesProvider);
      final selecting = desktop(context);
      if (!selecting && files.isEmpty) {
        await AddFileDialog.open(
          context: context,
          options: pickerOptions,
        );
      }

      files = ref.read(selectedSendingFilesProvider);

      if ((!selecting && files.isEmpty) || !context.mounted) {
        return;
      }
      final device = await showDialog<Device?>(
        context: context,
        animationStyle: KazeMotion.modal(context),
        builder: (_) => AddressInputDialog(preferIp: selecting),
      );
      if (device != null && context.mounted) {
        if (selecting) return selectRecipient(device);
        await ref
            .notifier(sendProvider)
            .startSession(
              target: device,
              files: files,
              background: false,
            );
      }
    },
    onTapFavorite: (context) async {
      final device = await showDialog<Device?>(
        context: context,
        animationStyle: KazeMotion.modal(context),
        builder: (_) => const FavoritesDialog(),
      );
      if (device != null && context.mounted) {
        if (desktop(context)) return selectRecipient(device);
        var files = ref.read(selectedSendingFilesProvider);
        if (files.isEmpty) {
          await AddFileDialog.open(
            context: context,
            options: pickerOptions,
          );
        }

        files = ref.read(selectedSendingFilesProvider);

        if (files.isEmpty) {
          return;
        }

        await ref
            .notifier(sendProvider)
            .startSession(
              target: device,
              files: files,
              background: false,
            );
      }
    },
    onTapSendMode: (context, mode) async {
      if (mode == SendMode.link) {
        var files = ref.read(selectedSendingFilesProvider);
        if (files.isEmpty) {
          await AddFileDialog.open(
            context: context,
            options: pickerOptions,
          );
        }

        files = ref.read(selectedSendingFilesProvider);

        if (files.isEmpty || !context.mounted) {
          return;
        }
        await WebSharePage.open(context, files);
        return;
      }

      await ref.read(transferSessionCommandsProvider).selectSendMode(mode);
    },
    onTapDevice: (context, device) async {
      var files = selectedFiles;
      if (files.isEmpty) {
        await AddFileDialog.open(
          context: context,
          options: pickerOptions,
        );
      }

      files = ref.read(selectedSendingFilesProvider);

      if (files.isEmpty) {
        return;
      }

      await ref
          .notifier(sendProvider)
          .startSession(
            target: device,
            files: files,
            background: false,
          );
    },
    onTapDeviceMultiSend: (context, device) async {
      final session = ref.read(sendProvider).values.firstWhereOrNull((s) => s.target.ip == device.ip);
      if (session != null) {
        if (useTransferWorkspace(context) &&
            (session.status == SessionStatus.waiting ||
                session.status == SessionStatus.sending ||
                session.status == SessionStatus.finishedWithErrors)) {
          ref.read(transferSessionCommandsProvider).setProgressRouteBackground(session.sessionId, false);
          return;
        }
        if (session.status == SessionStatus.waiting) {
          ref.read(transferSessionCommandsProvider).setProgressRouteBackground(session.sessionId, false);
          await ref
              .read(transferPromptRoutesProvider)
              .push(
                context,
                (direction: ProgressDirection.outgoing, sessionId: session.sessionId),
                TransferPromptRole.waiting,
                () => SendPage(showAppBar: true, closeSessionOnClose: false, sessionId: session.sessionId),
                transition: RouterinoTransition.fade(),
              );
          // Only restore background mode if the user actually backed out.
          // When the receiver accepts, the provider replaces this page with the ProgressPage,
          // which also resolves this future; the ProgressPage then owns the background flag.
          if (ref.read(sendProvider)[session.sessionId]?.status == SessionStatus.waiting) {
            ref.read(transferSessionCommandsProvider).setProgressRouteBackground(session.sessionId, true);
          }
          return;
        } else if (session.status == SessionStatus.sending || session.status == SessionStatus.finishedWithErrors) {
          ref.read(transferSessionCommandsProvider).setProgressRouteBackground(session.sessionId, false);
          await context.push(
            () => ProgressPage(showAppBar: true, closeSessionOnClose: false, sessionId: session.sessionId, direction: ProgressDirection.outgoing),
          );
          ref.read(transferSessionCommandsProvider).setProgressRouteBackground(session.sessionId, true);
          return;
        }
      }

      var files = ref.read(selectedSendingFilesProvider);

      if (files.isEmpty) {
        await AddFileDialog.open(
          context: context,
          options: pickerOptions,
        );
      }

      files = ref.read(selectedSendingFilesProvider);

      if (files.isEmpty) {
        return;
      }

      if (session != null) {
        // close old session
        if (!ref.read(transferSessionCommandsProvider).retireOutgoing(session.sessionId)) return;
      }

      await ref
          .notifier(sendProvider)
          .startSession(
            target: device,
            files: files,
            background: true,
          );
    },
  );
});

class SendTabInitAction extends AsyncGlobalAction {
  final BuildContext context;

  SendTabInitAction(this.context);

  @override
  Future<void> reduce() async {
    if (ref.read(transferStartupProvider) != TransferStartup.ready) return;
    final devices = ref.read(nearbyDevicesProvider).devices;
    if (devices.isEmpty) {
      await dispatchAsync(StartSmartScan());
    }
  }
}
