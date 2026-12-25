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

/// The tile supplies a local session ID, not a discovery lookup. A disappearing
/// peer remains inspectable and tapping an existing transfer never starts one.
Future<bool> openExistingSendSession(BuildContext context, String sessionId) async {
  if (!context.mounted) return false;
  final ref = context.ref;
  final session = ref.read(sendProvider)[sessionId];
  if (session == null || !canInspectSend(session)) return false;
  final commands = ref.read(transferSessionCommandsProvider);
  commands.setProgressRouteBackground(sessionId, false);
  if (useTransferWorkspace(context)) return true;
  if (session.status == SessionStatus.waiting) {
    await ref
        .read(transferPromptRoutesProvider)
        .push(
          context,
          (direction: ProgressDirection.outgoing, sessionId: sessionId),
          TransferPromptRole.waiting,
          () => SendPage(showAppBar: true, closeSessionOnClose: false, sessionId: sessionId),
          transition: RouterinoTransition.fade(),
        );
    // Acceptance replaces only this waiting route and owns the next page.
    if (ref.read(sendProvider)[sessionId]?.status == SessionStatus.waiting) {
      commands.setProgressRouteBackground(sessionId, session.background);
    }
  } else {
    await context.push(() => ProgressPage(showAppBar: true, closeSessionOnClose: false, sessionId: sessionId, direction: ProgressDirection.outgoing));
    if (ref.read(sendProvider)[sessionId] != null) {
      commands.setProgressRouteBackground(sessionId, session.background);
    }
  }
  return true;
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
  Future<bool> openExistingForPeer(BuildContext context, Device peer) async {
    if (!context.mounted) return false;
    final session = ref.read(transferSessionCommandsProvider).inspectableSendForPeer(peer);
    return session != null && await openExistingSendSession(context, session.sessionId);
  }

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
        if (!useTransferWorkspace(context) && await openExistingForPeer(context, device)) return;
        if (!context.mounted) return;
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
        if (!useTransferWorkspace(context) && await openExistingForPeer(context, device)) return;
        if (!context.mounted) return;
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
      if (!useTransferWorkspace(context) && await openExistingForPeer(context, device)) return;
      if (!context.mounted) return;
      var files = selectedFiles;
      if (files.isEmpty) {
        await AddFileDialog.open(
          context: context,
          options: pickerOptions,
        );
      }

      files = ref.read(selectedSendingFilesProvider);

      if (files.isEmpty || !context.mounted) return;
      if (!useTransferWorkspace(context) && await openExistingForPeer(context, device)) return;
      if (!context.mounted) return;

      await ref
          .notifier(sendProvider)
          .startSession(
            target: device,
            files: files,
            background: false,
          );
    },
    onTapDeviceMultiSend: (context, device) async {
      if (await openExistingForPeer(context, device)) return;
      if (!context.mounted) return;
      final session = ref.read(sendProvider).values.firstWhereOrNull((s) => matchesSendPeer(s.target, device));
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

      if (!context.mounted || await openExistingForPeer(context, device)) return;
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
