// Modified by Cedarflake for Kaze: device details, favorites and recipient selection.
import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/util/device_type_ext.dart';
import 'package:localsend_app/util/favorites.dart';
import 'package:localsend_app/util/native/platform_check.dart';
import 'package:localsend_app/widget/device_bage.dart';
import 'package:localsend_app/widget/list_tile/custom_list_tile.dart';
import 'package:localsend_app/widget/transfer_controls.dart';
import 'package:localsend_isolates/constants.dart';
import 'package:localsend_isolates/model/device.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

String deviceLabel(Device device, String? nickname) =>
    nickname == null || nickname == device.alias ? device.alias : t.deviceDetailsPage.nameWithNickname(nickname: nickname, name: device.alias);

class DeviceFavoriteButton extends StatelessWidget {
  const DeviceFavoriteButton({required this._device, required this.isFavorite, required this.onTap, this.style, super.key});

  const DeviceFavoriteButton.saved({required this.onTap, this.style, super.key}) : _device = null, isFavorite = true;

  final Device? _device;
  final bool isFavorite;
  final VoidCallback? onTap;
  final ButtonStyle? style;

  @override
  Widget build(BuildContext context) => IconButton(
    tooltip: t.deviceDetailsPage.favorite,
    style: style,
    isSelected: isFavorite,
    iconSize: 28,
    icon: const Icon(Symbols.star_rounded),
    selectedIcon: const Icon(Symbols.star_rounded, fill: 1),
    onPressed: _device != null && (_device.fingerprint.trim().isEmpty || (!isFavorite && _device.ip == null)) ? null : onTap,
  );
}

class DeviceAvatar extends StatelessWidget {
  const DeviceAvatar({required this.device, this.selected = false, super.key});
  final Device device;
  final bool selected;

  @override
  Widget build(BuildContext context) => TransferEmblem(icon: device.deviceType.icon, active: selected);
}

class DeviceListTile extends StatelessWidget {
  final Device device;
  final bool isFavorite;
  final bool flat;
  final bool compact;
  final bool showAddress;
  final bool selectOnTap;
  final VoidCallback? onFavoriteTap;
  final bool? checked;

  /// If not null, this name is used instead of [Device.alias].
  final String? nameOverride;

  final String? info;
  final double? progress;
  final VoidCallback? onTap;
  final VoidCallback? onDetailsTap;

  const DeviceListTile({
    required this.device,
    super.key,
    this.isFavorite = false,
    this.showAddress = false,
    this.flat = false,
    this.compact = false,
    this.selectOnTap = false,
    this.onFavoriteTap,
    this.checked,
    this.nameOverride,
    this.info,
    this.progress,
    this.onTap,
    this.onDetailsTap,
  });

  @override
  Widget build(BuildContext context) {
    if (flat) {
      final colors = Theme.of(context).colorScheme;
      final address = device.ip == null ? null : deviceAddress(device.ip!, device.port, defaultPort);
      final details = selectOnTap ? address : info ?? address ?? device.deviceModel ?? 'WebRTC';
      final avatar = DeviceAvatar(device: device, selected: checked == true);
      final label = nameOverride ?? device.alias;
      final desktop = selectOnTap && Theme.of(context).platform.isKazeDesktop;
      final title = Text(
        label,
        style: checked == true ? Theme.of(context).textTheme.bodyLargeEmphasized : Theme.of(context).textTheme.bodyLarge,
        maxLines: compact || selectOnTap ? 1 : 2,
        overflow: TextOverflow.ellipsis,
      );
      final actionStyle = desktop
          ? IconButton.styleFrom(
              fixedSize: const Size.square(40),
              padding: EdgeInsets.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            )
          : null;
      final detailsButton = IconButton(
        tooltip: t.deviceDetailsPage.title,
        style: actionStyle,
        onPressed: onDetailsTap,
        icon: Icon(Symbols.info_rounded, size: selectOnTap ? 24 : 20),
      );
      final stacked = selectOnTap && MediaQuery.textScalerOf(context).scale(14) > 20;
      final actions = compact && !selectOnTap && onFavoriteTap == null && checked == null
          ? const TransferRowArrow()
          : Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (onFavoriteTap != null)
                  DeviceFavoriteButton(
                    device: device,
                    style: actionStyle,
                    isFavorite: isFavorite,
                    onTap: onFavoriteTap!,
                  ),
                detailsButton,
                if (checked != null)
                  Checkbox(
                    materialTapTargetSize: selectOnTap ? (desktop ? MaterialTapTargetSize.shrinkWrap : MaterialTapTargetSize.padded) : null,
                    visualDensity: selectOnTap ? VisualDensity.standard : null,
                    shape: const CircleBorder(),
                    markInsets: const EdgeInsets.all(2),
                    value: checked,
                    semanticLabel: nameOverride ?? device.alias,
                    onChanged: onTap == null ? null : (_) => onTap!(),
                  ),
              ],
            );
      final subtitle = (compact && !showAddress) || details == null || details.isEmpty
          ? null
          : progress == null
          ? Text(
              details,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
              overflow: TextOverflow.ellipsis,
              maxLines: selectOnTap ? 1 : 2,
            )
          : LinearProgressIndicator(value: progress);
      return Material(
        color: Colors.transparent,
        child: ListTile(
          selected: checked ?? false,
          selectedTileColor: colors.primaryContainer,
          selectedColor: colors.onPrimaryContainer,
          onTap: selectOnTap ? onTap : onDetailsTap,
          shape: transferTileShape,
          minTileHeight: selectOnTap
              ? 72
              : showAddress
              ? 64
              : null,
          titleAlignment: stacked
              ? ListTileTitleAlignment.top
              : selectOnTap
              ? ListTileTitleAlignment.center
              : null,
          contentPadding: EdgeInsetsDirectional.only(
            start: 12,
            end: compact
                ? 0
                : selectOnTap
                ? 8
                : 12,
          ),
          horizontalTitleGap: selectOnTap ? 8 : 12,
          leading: avatar,
          title: selectOnTap ? Tooltip(message: [label, ?details].join('\n'), excludeFromSemantics: true, child: title) : title,
          subtitle: stacked
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ?subtitle,
                    Align(alignment: AlignmentDirectional.centerEnd, child: actions),
                  ],
                )
              : subtitle,
          trailing: stacked ? null : actions,
        ),
      );
    }
    final badgeColor = Color.lerp(Theme.of(context).colorScheme.secondaryContainer, Colors.white, 0.3)!;
    return CustomListTile(
      icon: Icon(device.deviceType.icon, size: 46),
      title: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(nameOverride ?? device.alias, style: const TextStyle(fontSize: 20)),
          if (isFavorite) ...[
            const SizedBox(width: 5),
            Icon(Symbols.check_circle_rounded, size: 16),
          ],
        ],
      ),
      trailing: onDetailsTap != null
          ? IconButton(
              tooltip: t.deviceDetailsPage.title,
              icon: const Icon(Symbols.info_rounded),
              onPressed: onDetailsTap,
            )
          : null,
      subTitle: Wrap(
        runSpacing: 10,
        spacing: 10,
        children: [
          if (info != null)
            Text(info!, style: const TextStyle(color: Colors.grey))
          else if (progress != null)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 5),
              child: LinearProgressIndicator(value: progress!),
            )
          else ...[
            if (device.ip != null)
              DeviceBadge(
                backgroundColor: badgeColor,
                foregroundColor: Theme.of(context).colorScheme.onSecondaryContainer,
                label: device.https ? 'HTTPS' : 'HTTP',
              )
            else
              DeviceBadge(
                backgroundColor: badgeColor,
                foregroundColor: Theme.of(context).colorScheme.onSecondaryContainer,
                label: 'WebRTC',
              ),
            if (device.deviceModel != null)
              DeviceBadge(
                backgroundColor: badgeColor,
                foregroundColor: Theme.of(context).colorScheme.onSecondaryContainer,
                label: device.deviceModel!,
              ),
          ],
        ],
      ),
      onTap: onTap,
    );
  }
}
