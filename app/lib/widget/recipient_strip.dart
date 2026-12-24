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

  static const _scrollbarSpace = 18.0;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final scale = MediaQuery.textScalerOf(context);
    final list = ListView.builder(
      primary: false,
      padding: desktop ? const EdgeInsets.only(bottom: _scrollbarSpace) : null,
      scrollDirection: Axis.horizontal,
      itemCount: devices.length,
      itemExtent: scale.scale(86).clamp(desktop ? 96 : 88, 144),
      itemBuilder: (context, index) {
        final device = devices[index];
        final active = isSelected(device);
        final alias = displayName(device);
        final button = Semantics(
          key: ValueKey(device.fingerprint),
          selected: active,
          child: TextButton(
            onPressed: () => onToggle(device),
            onLongPress: onDetails == null ? null : () => onDetails!(device),
            style: TextButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              shape: transferTileShape,
              foregroundColor: active ? colors.primary : colors.onSurface,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Badge(
                  isLabelVisible: active,
                  alignment: AlignmentDirectional.bottomEnd,
                  offset: const Offset(0, -16),
                  largeSize: 18,
                  padding: EdgeInsets.zero,
                  backgroundColor: colors.primary,
                  label: Icon(Symbols.check_rounded, size: 14, weight: 500, color: colors.onPrimary),
                  child: Material(
                    color: Colors.transparent,
                    shape: CircleBorder(side: BorderSide(width: 2, color: active ? colors.primary : Colors.transparent)),
                    child: Padding(
                      padding: const EdgeInsets.all(4),
                      child: DeviceAvatar(device: device),
                    ),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  alias,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: active ? colors.primary : colors.onSurface,
                    fontWeight: active ? FontWeight.w600 : FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        );
        if (!desktop) return button;
        return Tooltip(message: [alias, ?device.ip].join('\n'), child: button);
      },
    );
    return SizedBox(
      key: const ValueKey('recipient-strip'),
      height: height(context) + (desktop ? _scrollbarSpace : 0),
      child: desktop ? ScrollConfiguration(behavior: const KazeScrollBehavior(horizontalWheel: true), child: list) : list,
    );
  }
}
