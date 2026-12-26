import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/provider/network/nearby_devices_provider.dart';
import 'package:localsend_app/provider/workspace_provider.dart';
import 'package:localsend_app/widget/loading_content.dart';
import 'package:localsend_app/widget/transfer_controls.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';
import 'package:refena_flutter/refena_flutter.dart';

class NearbyDevicesEmpty extends StatelessWidget {
  const NearbyDevicesEmpty({this.onConnect, this.showIcon = false, this.showHint = true, super.key});

  final VoidCallback? onConnect;
  final bool showIcon;
  final bool showHint;

  @override
  Widget build(BuildContext context) {
    final scanning =
        context.watch(transferStartupProvider) != TransferStartup.ready ||
        context.watch(nearbyDevicesProvider.select((s) => s.runningFavoriteScan || s.runningIps.isNotEmpty));
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 80),
          child: LoadingContent(
            semanticsLabel: t.sendTab.scanning,
            shrinkWrap: true,
            child: scanning
                ? null
                : showHint
                ? TransferPlaceholder(
                    icon: showIcon ? Symbols.devices_rounded : null,
                    title: t.sendTab.noDevices,
                    hint: t.sendTab.discoveryHint,
                  )
                : Text(t.sendTab.noDevices, textAlign: TextAlign.center, style: Theme.of(context).textTheme.bodyMedium),
          ),
        ),
        if (onConnect != null) TextButton.icon(onPressed: onConnect, icon: const Icon(Symbols.lan_rounded), label: Text(t.sendTab.connectByIp)),
      ],
    );
  }
}
