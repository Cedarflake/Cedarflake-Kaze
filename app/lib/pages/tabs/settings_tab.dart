// Modified by Cedarflake for Kaze: group related settings and separate value controls from navigation rows.
import 'package:flutter/foundation.dart';
import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/model/persistence/color_mode.dart';
import 'package:localsend_app/model/persistence/quick_save_mode.dart';
import 'package:localsend_app/pages/about/about_page.dart';
import 'package:localsend_app/pages/changelog_page.dart';
import 'package:localsend_app/pages/donation/donation_page.dart';
import 'package:localsend_app/pages/language_page.dart';
import 'package:localsend_app/pages/settings/network_interfaces_page.dart';
import 'package:localsend_app/pages/tabs/settings_tab_controller.dart';
import 'package:localsend_app/provider/network/server/server_provider.dart';
import 'package:localsend_app/provider/settings_provider.dart';
import 'package:localsend_app/provider/version_provider.dart';
import 'package:localsend_app/util/alias_generator.dart';
import 'package:localsend_app/util/native/device_info_helper.dart';
import 'package:localsend_app/util/native/macos_channel.dart';
import 'package:localsend_app/util/native/pick_directory_path.dart';
import 'package:localsend_app/util/native/platform_check.dart';
import 'package:localsend_app/widget/dialogs/encryption_disabled_notice.dart';
import 'package:localsend_app/widget/dialogs/pin_dialog.dart';
import 'package:localsend_app/widget/dialogs/quick_save_from_favorites_notice.dart';
import 'package:localsend_app/widget/dialogs/quick_save_notice.dart';
import 'package:localsend_app/widget/dialogs/text_field_with_actions.dart';
import 'package:localsend_app/widget/settings_section.dart';
import 'package:localsend_app/widget/workspace_surface.dart';
import 'package:localsend_isolates/constants.dart';
import 'package:localsend_isolates/model/device.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';
import 'package:refena_flutter/refena_flutter.dart';
import 'package:routerino/routerino.dart';
import 'package:url_launcher/url_launcher.dart';

class SettingsTab extends StatefulWidget {
  const SettingsTab({this.onExit, this.mobile = false});

  final VoidCallback? onExit;
  final bool mobile;

  @override
  State<SettingsTab> createState() => _SettingsTabState();
}

class _SettingsTabState extends State<SettingsTab> {
  final _navigator = GlobalKey<NavigatorState>();

  @override
  Widget build(BuildContext context) {
    if (widget.mobile) {
      return const WorkspaceSurface(name: 'settings', child: _SettingsList());
    }
    return PopScope(
      canPop: widget.onExit == null,
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop) return;
        final handled = await _navigator.currentState?.maybePop() ?? false;
        if (!handled && mounted) widget.onExit?.call();
      },
      child: WorkspaceSurface(
        name: 'settings',
        child: Navigator(
          key: _navigator,
          onGenerateRoute: (settings) => MaterialPageRoute<void>(
            settings: settings,
            builder: (_) => const _SettingsList(),
          ),
        ),
      ),
    );
  }
}

class _SettingsList extends StatelessWidget {
  const _SettingsList();

  @override
  Widget build(BuildContext context) {
    Translations.of(context);
    return WorkspaceBody(
      key: const PageStorageKey('settings'),
      icon: Symbols.settings_rounded,
      title: t.settingsTab.title,
      child: const _SettingsSections(),
    );
  }
}

class _SettingsSections extends StatelessWidget {
  const _SettingsSections();

  @override
  Widget build(BuildContext context) {
    Translations.of(context);
    return ViewModelBuilder(
      provider: (ref) => settingsTabControllerProvider,
      builder: (context, vm) {
        final ref = context.ref;
        final settings = ref.notifier(settingsProvider);
        final server = vm.serverState;
        final hasDesktopOptions = checkPlatformIsDesktop() && (checkPlatformIsNotWaylandDesktop() || checkPlatform([TargetPlatform.linux]));
        final quickSave = vm.settings.quickSave
            ? QuickSaveMode.on
            : vm.settings.quickSaveFromFavorites
            ? QuickSaveMode.paired
            : QuickSaveMode.off;
        final needsRestart =
            server != null && (server.alias != vm.settings.alias || server.port != vm.settings.port || server.https != vm.settings.https);
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SettingsSection(
              title: t.settingsTab.general.title,
              children: [
                SettingsChoice<ThemeMode>(
                  icon: Symbols.contrast_rounded,
                  label: t.settingsTab.general.brightness,
                  value: vm.settings.theme,
                  options: {for (final mode in vm.themeModes) mode: mode.humanName},
                  onChanged: (mode) => vm.onChangeTheme(context, mode),
                ),
                SettingsChoice<ColorMode>(
                  icon: Symbols.palette_rounded,
                  label: t.settingsTab.general.color,
                  value: vm.settings.colorMode,
                  options: {for (final mode in vm.colorModes) mode: mode.humanName},
                  onChanged: (mode) => vm.onChangeColorMode(context, mode),
                ),
                LanguageSetting(onOpenPage: () => vm.onTapLanguage(context)),
                SettingsSwitch(
                  icon: Symbols.animation_rounded,
                  label: t.settingsTab.general.animations,
                  value: vm.settings.enableAnimations,
                  onChanged: settings.setEnableAnimations,
                ),
              ],
            ),
            SettingsSection(
              title: t.sendTab.thisDevice,
              children: [
                TextFieldWithActions(
                  icon: Symbols.devices_rounded,
                  name: t.settingsTab.network.alias,
                  controller: vm.aliasController,
                  allowEmpty: false,
                  onSubmitted: (confirmedAlias) async {
                    final alias = confirmedAlias.trim();
                    vm.aliasController.text = alias;
                    await settings.setAlias(alias);
                  },
                  actions: [
                    Tooltip(
                      message: t.settingsTab.network.generateRandomAlias,
                      child: IconButton(
                        onPressed: () {
                          final randomAlias = generateRandomAlias();
                          vm.aliasController.text = randomAlias;
                        },
                        icon: const Icon(Symbols.casino_rounded),
                      ),
                    ),
                    Builder(
                      builder: (dialogContext) => Tooltip(
                        message: t.settingsTab.network.useSystemName,
                        child: IconButton(
                          onPressed: () async {
                            final systemName = await getDeviceName();
                            if (systemName == null || !dialogContext.mounted) {
                              return;
                            }

                            final isDialogOpen = ModalRoute.of(dialogContext)?.isCurrent ?? false;
                            if (!isDialogOpen) {
                              return;
                            }

                            vm.aliasController.text = systemName;
                          },
                          icon: const Icon(Symbols.desktop_windows_rounded),
                        ),
                      ),
                    ),
                  ],
                ),
                if (checkPlatformIsDesktop()) ...[
                  SettingsSwitch(
                    icon: Symbols.push_pin_rounded,
                    label: t.settingsTab.general.alwaysOnTop,
                    value: checkPlatformIsNotWaylandDesktop() && vm.settings.alwaysOnTop,
                    description: checkPlatformIsNotWaylandDesktop() ? null : t.settingsTab.general.alwaysOnTopUnavailable,
                    onChanged: checkPlatformIsNotWaylandDesktop()
                        ? (b) async {
                            await settings.setAlwaysOnTop(b);
                          }
                        : null,
                  ),
                  if (checkPlatformHasTray()) ...[
                    SettingsSwitch(
                      icon: Symbols.dock_rounded,
                      label: t.settingsTab.general.minimizeToTray,
                      value: vm.settings.minimizeToTray,
                      onChanged: (b) async {
                        await settings.setMinimizeToTray(b);
                      },
                    ),
                  ],
                  SettingsSwitch(
                    icon: Symbols.power_settings_new_rounded,
                    label: t.settingsTab.general.launchAtStartup,
                    value: vm.autoStart,
                    onChanged: (_) => vm.onToggleAutoStart(context),
                  ),
                  SettingsSwitch(
                    icon: Symbols.visibility_off_rounded,
                    label: t.settingsTab.general.launchMinimized,
                    value: vm.autoStart && vm.autoStartLaunchHidden,
                    onChanged: vm.autoStart ? (_) => vm.onToggleAutoStartLaunchHidden(context) : null,
                  ),
                  // Modified by Cedarflake for Kaze: make Explorer integration an opt-in general setting.
                  if (checkPlatform([TargetPlatform.windows])) ...[
                    SettingsSwitch(
                      icon: Symbols.folder_copy_rounded,
                      label: t.settingsTab.general.showInContextMenu,
                      value: vm.showInContextMenu,
                      onChanged: (_) => vm.onToggleShowInContextMenu(context),
                    ),
                  ],
                ],
              ],
            ),
            SettingsSection(
              title: t.settingsTab.receive.title,
              children: [
                if (checkPlatformWithFileSystem())
                  SettingsRow(
                    icon: Symbols.folder_rounded,
                    label: t.settingsTab.receive.destination,
                    description: vm.settings.destination ?? t.settingsTab.receive.downloads,
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (vm.settings.destination != null)
                          IconButton(
                            tooltip: t.general.reset,
                            icon: const Icon(Symbols.restore_rounded),
                            onPressed: () async {
                              await settings.setDestination(null);
                              if (defaultTargetPlatform == TargetPlatform.macOS) await removeExistingDestinationAccess();
                            },
                          ),
                        const Icon(Symbols.chevron_right_rounded),
                      ],
                    ),
                    onTap: () async {
                      final directory = await pickDirectoryPath();
                      if (directory == null) return;
                      if (defaultTargetPlatform == TargetPlatform.macOS) await persistDestinationFolderAccess(directory);
                      await settings.setDestination(directory);
                    },
                  ),
                SettingsChoice<QuickSaveMode>(
                  icon: Symbols.download_for_offline_rounded,
                  label: t.settingsTab.receive.quickSave,
                  value: quickSave,
                  options: {
                    QuickSaveMode.off: t.receiveTab.quickSave.off,
                    QuickSaveMode.paired: t.receiveTab.quickSave.favorites,
                    QuickSaveMode.on: t.receiveTab.quickSave.on,
                  },
                  onChanged: (mode) async {
                    if (mode == quickSave) return;
                    await settings.setQuickSaveMode(mode);
                    if (!context.mounted) return;
                    if (mode == QuickSaveMode.on) {
                      await QuickSaveNotice.open(context);
                    } else if (mode == QuickSaveMode.paired) {
                      await QuickSaveFromFavoritesNotice.open(context);
                    }
                  },
                ),
                SettingsSwitch(
                  icon: Symbols.password_rounded,
                  label: t.settingsTab.receive.requirePin,
                  value: vm.settings.receivePin != null,
                  onChanged: (b) async {
                    final currentPIN = vm.settings.receivePin;
                    if (currentPIN != null) {
                      await settings.setReceivePin(null);
                    } else {
                      final String? newPin = await showDialog<String>(
                        context: context,
                        builder: (_) => const PinDialog(
                          obscureText: false,
                          generateRandom: false,
                        ),
                      );

                      if (newPin == null || newPin.isEmpty) return;
                      await settings.setReceivePin(newPin);
                    }

                    // The pin is enforced by the Rust server, so it needs a restart.
                    if (ref.read(serverProvider) != null) {
                      await ref.notifier(serverProvider).restartServerFromSettings();
                    }
                  },
                ),
                if (checkPlatformWithGallery())
                  SettingsSwitch(
                    icon: Symbols.photo_library_rounded,
                    label: t.settingsTab.receive.saveToGallery,
                    value: vm.settings.saveToGallery,
                    onChanged: (b) async {
                      await settings.setSaveToGallery(b);
                    },
                  ),
                SettingsSwitch(
                  icon: Symbols.task_alt_rounded,
                  label: t.settingsTab.receive.autoFinish,
                  value: vm.settings.autoFinish,
                  onChanged: (b) async {
                    await settings.setAutoFinish(b);
                  },
                ),
                SettingsSwitch(
                  icon: Symbols.history_rounded,
                  label: t.settingsTab.receive.saveToHistory,
                  value: vm.settings.saveToHistory,
                  onChanged: (b) async {
                    await settings.setSaveToHistory(b);
                  },
                ),
              ],
            ),
            SettingsSection(
              title: t.settingsTab.network.title,
              children: [
                SettingsRow(
                  icon: server == null ? Symbols.wifi_off_rounded : Symbols.wifi_rounded,
                  label: t.settingsTab.network.server,
                  description: needsRestart
                      ? t.settingsTab.network.needRestart
                      : server == null
                      ? t.general.offline
                      : t.sendTab.ready,
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (server == null)
                        IconButton(
                          tooltip: t.general.start,
                          onPressed: () => vm.onTapStartServer(context),
                          icon: const Icon(Symbols.play_arrow_rounded),
                        )
                      else ...[
                        IconButton(
                          tooltip: t.general.restart,
                          onPressed: () => vm.onTapRestartServer(context),
                          icon: const Icon(Symbols.restart_alt_rounded),
                        ),
                        IconButton(tooltip: t.general.stop, onPressed: vm.onTapStopServer, icon: const Icon(Symbols.stop_circle_rounded)),
                      ],
                    ],
                  ),
                ),
                SettingsDisclosure(
                  title: t.settingsTab.advancedSettings,
                  summary: [t.settingsTab.network.port, t.networkInterfacesPage.title, t.settingsTab.network.encryption].join(' · '),
                  expanded: vm.advanced,
                  onChanged: (expanded) async {
                    vm.onTapAdvanced(expanded);
                    await settings.setAdvancedSettingsEnabled(expanded);
                  },
                  children: [
                    SettingsChoice<DeviceType>(
                      icon: Symbols.category_rounded,
                      label: t.settingsTab.network.deviceType,
                      value: vm.deviceInfo.deviceType,
                      options: {
                        DeviceType.mobile: t.settingsTab.network.deviceTypes.mobile,
                        DeviceType.desktop: t.settingsTab.network.deviceTypes.desktop,
                        DeviceType.web: t.settingsTab.network.deviceTypes.web,
                        DeviceType.headless: t.settingsTab.network.deviceTypes.headless,
                        DeviceType.server: t.settingsTab.network.deviceTypes.server,
                      },
                      onChanged: settings.setDeviceType,
                    ),
                    TextFieldWithActions(
                      icon: Symbols.devices_other_rounded,
                      name: t.settingsTab.network.deviceModel,
                      controller: vm.deviceModelController,
                      onSubmitted: settings.setDeviceModel,
                    ),
                    TextFieldWithActions(
                      icon: Symbols.lan_rounded,
                      name: t.settingsTab.network.port,
                      controller: vm.portController,
                      validationMessage: t.dialogs.favoriteEditDialog.invalidPort,
                      validate: (text) {
                        final value = int.tryParse(text);
                        return value != null && value > 0 && value <= 65535;
                      },
                      hint: vm.settings.port != defaultPort ? t.settingsTab.network.portWarning(defaultPort: defaultPort) : null,
                      onSubmitted: (s) => settings.setPort(int.parse(s)),
                    ),
                    SettingsRow(
                      icon: Symbols.settings_ethernet_rounded,
                      label: t.networkInterfacesPage.title,
                      trailing: const Icon(Symbols.chevron_right_rounded),
                      description: switch (vm.settings.networkWhitelist != null || vm.settings.networkBlacklist != null) {
                        true => t.settingsTab.network.networkOptions.filtered,
                        false => t.settingsTab.network.networkOptions.all,
                      },
                      onTap: () async {
                        await context.push(() => const NetworkInterfacesPage());
                      },
                    ),
                    TextFieldWithActions(
                      icon: Symbols.timer_rounded,
                      name: t.settingsTab.network.discoveryTimeout,
                      controller: vm.timeoutController,
                      validationMessage: t.settingsTab.network.invalidTimeout,
                      validate: (text) {
                        final value = int.tryParse(text);
                        return value != null && value > 0;
                      },
                      onSubmitted: (s) => settings.setDiscoveryTimeout(int.parse(s)),
                    ),
                    SettingsSwitch(
                      icon: Symbols.lock_rounded,
                      label: t.settingsTab.network.encryption,
                      value: vm.settings.https,
                      onChanged: (b) async {
                        final old = vm.settings.https;
                        await settings.setHttps(b);
                        if (old && !b && context.mounted) {
                          await EncryptionDisabledNotice.open(context);
                        }
                      },
                    ),
                    TextFieldWithActions(
                      icon: Symbols.hub_rounded,
                      name: t.settingsTab.network.multicastGroup,
                      controller: vm.multicastController,
                      hint: vm.settings.multicastGroup != defaultMulticastGroup
                          ? t.settingsTab.network.multicastGroupWarning(defaultMulticast: defaultMulticastGroup)
                          : null,
                      onSubmitted: settings.setMulticastGroup,
                    ),
                    SettingsSubsection(
                      title: t.settingsTab.receive.title,
                      children: [
                        SettingsSwitch(
                          icon: Symbols.verified_user_rounded,
                          label: t.settingsTab.receive.verifyChecksums,
                          value: vm.settings.verifyChecksums,
                          onChanged: (b) async {
                            await settings.setVerifyChecksums(b);

                            // The checksums are verified by the Rust server, so it needs a restart.
                            if (ref.read(serverProvider) != null) {
                              await ref.notifier(serverProvider).restartServerFromSettings();
                            }
                          },
                        ),
                      ],
                    ),
                    SettingsSubsection(
                      title: t.settingsTab.send.title,
                      children: [
                        SettingsSwitch(
                          icon: Symbols.link_rounded,
                          label: t.settingsTab.send.shareViaLinkAutoAccept,
                          value: vm.settings.shareViaLinkAutoAccept,
                          onChanged: (b) async {
                            await settings.setShareViaLinkAutoAccept(b);
                          },
                        ),
                        SettingsSwitch(
                          icon: Symbols.verified_rounded,
                          label: t.settingsTab.send.createChecksums,
                          value: vm.settings.createChecksums,
                          onChanged: (b) async {
                            await settings.setCreateChecksums(b);
                          },
                        ),
                      ],
                    ),
                    if (hasDesktopOptions)
                      SettingsSubsection(
                        title: t.sendTab.thisDevice,
                        children: [
                          /// Wayland does window position handling, so there's no need for it. See [https://github.com/localsend/localsend/issues/544]
                          if (checkPlatformIsNotWaylandDesktop())
                            SettingsSwitch(
                              icon: Symbols.desktop_windows_rounded,
                              label: defaultTargetPlatform == TargetPlatform.windows
                                  ? t.settingsTab.general.saveWindowPlacementWindows
                                  : t.settingsTab.general.saveWindowPlacement,
                              value: vm.settings.saveWindowPlacement,
                              onChanged: (b) async {
                                await settings.setSaveWindowPlacement(b);
                              },
                            ),
                          if (checkPlatform([TargetPlatform.linux])) ...[
                            SettingsSwitch(
                              icon: Symbols.memory_rounded,
                              label: t.settingsTab.general.softwareRendering,
                              description: t.settingsTab.general.softwareRenderingDescription,
                              value: vm.softwareRendering,
                              onChanged: (_) => vm.onToggleSoftwareRendering(context),
                            ),
                          ],
                        ],
                      ),
                  ],
                ),
              ],
            ),
            SettingsSection(
              title: t.settingsTab.other.title,
              children: [
                SettingsRow(
                  icon: Symbols.info_rounded,
                  label: t.aboutPage.title,
                  description: ref.watch(versionProvider).maybeWhen(data: (version) => 'Kaze ${version.combinedString}', orElse: () => 'Kaze'),
                  trailing: const Icon(Symbols.chevron_right_rounded),
                  onTap: () => context.push(() => const AboutPage()),
                ),
                SettingsRow(
                  icon: Symbols.history_rounded,
                  label: t.changelogPage.title,
                  trailing: const Icon(Symbols.chevron_right_rounded),
                  onTap: () => context.push(() => const ChangelogPage()),
                ),
                SettingsRow(
                  icon: Symbols.favorite_rounded,
                  label: t.settingsTab.other.support,
                  trailing: const Icon(Symbols.chevron_right_rounded),
                  onTap: () => context.push(() => const DonationPage()),
                ),
                SettingsRow(
                  icon: Symbols.privacy_tip_rounded,
                  label: t.settingsTab.other.privacyPolicy,
                  trailing: const Icon(Symbols.open_in_new_rounded),
                  onTap: () => launchUrl(Uri.parse('https://localsend.org/privacy'), mode: LaunchMode.externalApplication),
                ),
                if (checkPlatform([TargetPlatform.iOS, TargetPlatform.macOS]))
                  SettingsRow(
                    icon: Symbols.description_rounded,
                    label: t.settingsTab.other.termsOfUse,
                    trailing: const Icon(Symbols.open_in_new_rounded),
                    onTap: () async {
                      await launchUrl(
                        Uri.parse('https://www.apple.com/legal/internet-services/itunes/dev/stdeula/'),
                        mode: LaunchMode.externalApplication,
                      );
                    },
                  ),
              ],
            ),
            Text(
              'LocalSend © 2022–2026 Tien Nam Do',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant),
              textAlign: TextAlign.center,
            ),
          ],
        );
      },
    );
  }
}

extension on ThemeMode {
  String get humanName {
    switch (this) {
      case ThemeMode.system:
        return t.settingsTab.general.brightnessOptions.system;
      case ThemeMode.light:
        return t.settingsTab.general.brightnessOptions.light;
      case ThemeMode.dark:
        return t.settingsTab.general.brightnessOptions.dark;
    }
  }
}

extension on ColorMode {
  String get humanName {
    return switch (this) {
      ColorMode.system => t.settingsTab.general.colorOptions.system,
      ColorMode.localsend => t.appName,
      ColorMode.oled => t.settingsTab.general.colorOptions.oled,
      ColorMode.yaru => 'Yaru',
      ColorMode.custom => t.settingsTab.general.colorOptions.custom,
    };
  }
}
