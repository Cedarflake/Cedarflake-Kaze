import 'package:localsend_app/widget/kaze_scroll_behavior.dart';
import 'package:localsend_app/widget/list_tile/device_list_tile.dart';
import 'package:localsend_app/widget/transfer_controls.dart';
import 'package:localsend_app/widget/workspace_surface.dart';
import 'package:localsend_isolates/model/device.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

class RecipientStrip extends StatelessWidget {
  const RecipientStrip({
    required this.devices,
    required this.displayName,
    required this.isSelected,
    required this.onToggle,
    this.onDetails,
    this.desktop = false,
    super.key,
  });

  static double height(BuildContext context) {
    final scale = MediaQuery.textScalerOf(context);
    // The avatar and gap use 52 pixels. The label scales independently.
    return WorkspaceSurface.hasCompactHeight(context) ? 56 + scale.scale(16) : 58 + scale.scale(21);
  }

  final List<Device> devices;
  final String Function(Device) displayName;
  final bool Function(Device) isSelected;
  final ValueChanged<Device> onToggle;
  final ValueChanged<Device>? onDetails;
  final bool desktop;

  @override
  Widget build(BuildContext context) => RecipientAvatarList(
    key: const ValueKey('recipient-strip'),
    count: devices.length,
    desktop: desktop,
    itemBuilder: (context, index) {
      final device = devices[index];
      final active = isSelected(device);
      final alias = displayName(device);
      final button = RecipientAvatarButton(
        semanticsKey: ValueKey(device.fingerprint),
        alias: alias,
        active: active,
        avatar: DeviceAvatar(device: device, selected: active),
        onPressed: () => onToggle(device),
        onLongPress: onDetails == null ? null : () => onDetails!(device),
      );
      if (!desktop) return button;
      return Tooltip(message: [alias, ?device.ip].join('\n'), child: button);
    },
  );
}

/// Saved addresses and live devices share the same horizontal grid, without
/// turning an unconfirmed address into a selectable Device.
class RecipientAvatarList extends StatelessWidget {
  const RecipientAvatarList({required this.count, required this.itemBuilder, this.desktop = false, this.compact = false, super.key});

  final int count;
  final IndexedWidgetBuilder itemBuilder;
  final bool desktop;
  final bool compact;

  static const _scrollbarSpace = 18.0;

  @override
  Widget build(BuildContext context) {
    final scale = MediaQuery.textScalerOf(context);
    final list = ListView.builder(
      primary: false,
      padding: desktop ? const EdgeInsets.only(bottom: _scrollbarSpace) : EdgeInsets.zero,
      scrollDirection: Axis.horizontal,
      itemCount: count,
      itemExtent: scale.scale(86).clamp(desktop ? 96 : 88, 144),
      itemBuilder: itemBuilder,
    );
    final extent = compact ? 44 + scale.scale(20) : RecipientStrip.height(context);
    return SizedBox(
      height: extent + (desktop ? _scrollbarSpace : 0),
      child: desktop ? ScrollConfiguration(behavior: const KazeScrollBehavior(horizontalWheel: true), child: list) : list,
    );
  }
}

class RecipientAvatarButton extends StatelessWidget {
  const RecipientAvatarButton({
    required this.alias,
    required this.active,
    required this.avatar,
    required this.onPressed,
    this.onLongPress,
    this.reconnectHint,
    this.semanticsKey,
    super.key,
  });

  final String alias;
  final bool active;
  final Widget avatar;
  final VoidCallback? onPressed;
  final VoidCallback? onLongPress;
  final String? reconnectHint;
  final Key? semanticsKey;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final missing = reconnectHint != null;
    final color = missing
        ? colors.onSurfaceVariant
        : active
        ? colors.primary
        : colors.onSurface;
    return Semantics(
      key: semanticsKey,
      selected: missing ? null : active,
      hint: reconnectHint,
      child: TextButton(
        onPressed: onPressed,
        onLongPress: onLongPress,
        style: TextButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          shape: transferTileShape,
          foregroundColor: color,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Badge(
              isLabelVisible: active,
              alignment: AlignmentDirectional.bottomEnd,
              offset: Offset(0, missing ? -12 : -16),
              largeSize: 18,
              padding: EdgeInsets.zero,
              backgroundColor: missing ? colors.onSurface.withValues(alpha: .38) : colors.primary,
              label: Icon(Symbols.check_rounded, size: 14, weight: 500, color: missing ? colors.surface : colors.onPrimary),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 4, vertical: missing ? 0 : 4),
                child: avatar,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              alias,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.labelMedium?.copyWith(
                color: color,
                fontWeight: active && !missing ? FontWeight.w600 : FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
