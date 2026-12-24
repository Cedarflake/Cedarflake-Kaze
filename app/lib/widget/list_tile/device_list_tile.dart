// Modified by Cedarflake for Kaze: device details, favorites and recipient selection.
import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/util/device_type_ext.dart';
import 'package:localsend_app/widget/custom_progress_bar.dart';
import 'package:localsend_app/widget/device_bage.dart';
import 'package:localsend_app/widget/list_tile/custom_list_tile.dart';
import 'package:localsend_app/widget/transfer_controls.dart';
import 'package:localsend_isolates/model/device.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

class DeviceAvatar extends StatelessWidget {
  const DeviceAvatar({required this.device, super.key});
  final Device device;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return CircleAvatar(
      backgroundColor: colors.primaryContainer,
      foregroundColor: colors.onPrimaryContainer,
      child: Icon(device.deviceType.icon, size: 22),
    );
  }
}

class DeviceListTile extends StatelessWidget {
  final Device device;
  final bool isFavorite;
  final bool flat;
  final bool compact;
  final VoidCallback? onFavoriteTap;
  final bool? checked;

  /// If not null, this name is used instead of [Device.alias].
  /// This is the case when the device is marked as favorite.
  final String? nameOverride;

  final String? info;
  final double? progress;
  final VoidCallback? onTap;
  final VoidCallback? onDetailsTap;

  const DeviceListTile({
    required this.device,
    this.isFavorite = false,
    this.flat = false,
    this.compact = false,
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
      final details = device.ip ?? device.deviceModel ?? 'WebRTC';
      final avatar = DeviceAvatar(device: device);
      final title = Text(
        nameOverride ?? device.alias,
        style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w500),
        maxLines: compact ? 1 : 2,
        overflow: TextOverflow.ellipsis,
      );
      final detailsButton = IconButton(
        tooltip: t.deviceDetailsPage.title,
        onPressed: onDetailsTap,
        icon: const Icon(Symbols.info_rounded, size: 20),
      );
      return Material(
        color: Colors.transparent,
        child: ListTile(
          selected: checked ?? false,
          onTap: onDetailsTap,
          shape: transferTileShape,
          contentPadding: compact ? const EdgeInsetsDirectional.only(start: 12) : const EdgeInsets.symmetric(horizontal: 12),
          horizontalTitleGap: 12,
          leading: avatar,
          title: title,
          subtitle: compact
              ? null
              : progress == null
              ? Text(
                  info ?? details,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
                  overflow: TextOverflow.ellipsis,
                  maxLines: 2,
                )
              : LinearProgressIndicator(value: progress),
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (onFavoriteTap != null) ...[
                IconButton(
                  tooltip: t.deviceDetailsPage.favorite,
                  isSelected: isFavorite,
                  iconSize: 28,
                  icon: const Icon(Symbols.star_rounded),
                  selectedIcon: const Icon(Symbols.star_rounded, fill: 1),
                  onPressed: device.fingerprint.isEmpty || device.ip == null ? null : onFavoriteTap,
                ),
              ] else
                detailsButton,
              if (checked != null)
                Checkbox(
                  shape: const CircleBorder(),
                  markInsets: const EdgeInsets.all(2),
                  value: checked,
                  semanticLabel: nameOverride ?? device.alias,
                  onChanged: onTap == null ? null : (_) => onTap!(),
                ),
            ],
          ),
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
              child: CustomProgressBar(progress: progress!),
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
