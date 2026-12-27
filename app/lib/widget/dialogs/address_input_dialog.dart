// Modified by Cedarflake for Kaze: allow direct IP entry before choosing files.
import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/provider/last_devices.provider.dart';
import 'package:localsend_app/provider/local_ip_provider.dart';
import 'package:localsend_app/provider/peer_registration_provider.dart';
import 'package:localsend_app/provider/settings_provider.dart';
import 'package:localsend_app/util/ui/transfer_feedback.dart';
import 'package:localsend_app/widget/dialogs/error_dialog.dart';
import 'package:localsend_app/widget/dialogs/transfer_steps.dart';
import 'package:localsend_app/widget/loading_content.dart';
import 'package:localsend_app/widget/workspace_surface.dart';
import 'package:material_ui/material_ui.dart';
import 'package:refena_flutter/refena_flutter.dart';

enum _InputMode {
  hashtag,
  ip;

  String get label {
    return switch (this) {
      _InputMode.hashtag => t.dialogs.addressInput.hashtag,
      _InputMode.ip => t.dialogs.addressInput.ip,
    };
  }
}

/// Resolve an address or an IP suffix before connecting to a device.
class AddressInputDialog extends StatefulWidget {
  const AddressInputDialog({this.preferIp = false});

  final bool preferIp;

  @override
  State<AddressInputDialog> createState() => _AddressInputDialogState();
}

class _AddressInputDialogState extends State<AddressInputDialog> with Refena {
  late _InputMode _mode = widget.preferIp ? _InputMode.ip : _InputMode.hashtag;
  String _input = '';
  bool _fetching = false;
  TransferIssue? _error;

  Future<void> _submit(List<String> localIps, int port, [String? candidate]) async {
    final List<String> candidates;
    final String input = _input.trim();
    if (_fetching || (candidate == null && input.isEmpty) || !mounted || !TransferSteps.isCurrent(context)) return;
    if (candidate != null) {
      candidates = [candidate];
    } else if (_mode == _InputMode.ip) {
      candidates = [input];
    } else {
      candidates = localIps.map((ip) => '${ip.ipPrefix}.$input').toList();
    }

    setState(() {
      _error = null;
      _fetching = true;
    });

    final result = await ref.read(peerRegistrationProvider).findCandidates(candidates, port);
    final foundDevice = result.device;

    if (!mounted || ModalRoute.of(context)?.isActive != true) return;
    if (foundDevice != null && TransferSteps.isCurrent(context)) {
      ref.redux(lastDevicesProvider).dispatch(AddLastDeviceAction(foundDevice));
      TransferSteps.finish(context, foundDevice);
    } else {
      setState(() {
        _fetching = false;
        _error = result.error;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final localIps = (ref.watch(localIpProvider.select((info) => info.localIps))).uniqueIpPrefix;
    final settings = ref.watch(settingsProvider);
    final recentIps = ref.watch(lastDevicesProvider).map((device) => device.ip).nonNulls.toSet();
    final theme = Theme.of(context);
    final supporting = theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant);

    final short = TransferSteps.inSheetOf(context) && WorkspaceSurface.hasCompactHeight(context);
    final example = _mode == _InputMode.hashtag ? '123' : "${localIps.firstOrNull?.ipPrefix ?? '192.168.2'}.123";
    final title = Text(t.dialogs.addressInput.title);
    final modeButton = SegmentedButton<_InputMode>(
      segments: [
        for (final mode in widget.preferIp ? _InputMode.values.reversed : _InputMode.values)
          ButtonSegment(value: mode, label: Text(widget.preferIp && mode == _InputMode.hashtag ? t.sendTab.ipSuffix : mode.label)),
      ],
      selected: {_mode},
      showSelectedIcon: false,
      onSelectionChanged: _fetching
          ? null
          : (selection) {
              if (selection.single == _mode) return;
              setState(() {
                _input = '';
                _error = null;
                _mode = selection.single;
              });
            },
    );

    return TransferForm(
      constraints: TransferForm.deviceConstraints(context),
      title: short ? Wrap(spacing: 16, crossAxisAlignment: WrapCrossAlignment.center, children: [title, modeButton]) : title,
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!short) ...[modeButton, const SizedBox(height: 16)],
          TextFormField(
            key: ValueKey('input-$_mode'),
            autofocus: true,
            readOnly: _fetching,
            keyboardType: _mode == _InputMode.hashtag ? TextInputType.number : TextInputType.text,
            decoration: InputDecoration(
              prefixText: _mode == _InputMode.hashtag ? '# ' : 'IP: ',
              hintText: short ? example : null,
            ),
            onChanged: (s) {
              setState(() {
                _input = s;
                _error = null;
              });
            },
            onFieldSubmitted: (s) async => _submit(localIps, settings.port),
          ),
          if (!short || _mode == _InputMode.hashtag || recentIps.isNotEmpty) const SizedBox(height: 12),
          if (_mode == _InputMode.hashtag) ...[
            if (!short) Text('${t.general.example}: $example', style: supporting),
            if (localIps.length <= 1)
              Text("${t.dialogs.addressInput.ip}: ${localIps.firstOrNull?.ipPrefix ?? '192.168.2'}.$_input", style: supporting)
            else ...[
              Text('${t.dialogs.addressInput.ip}:', style: supporting),
              for (final ip in localIps) Text('${ip.ipPrefix}.$_input', style: supporting, textDirection: TextDirection.ltr),
            ],
          ] else if (recentIps.isEmpty) ...[
            if (!short) Text('${t.general.example}: $example', style: supporting),
          ] else ...[
            Text(t.dialogs.addressInput.recentlyUsed, style: supporting),
            Wrap(
              spacing: 8,
              children: [
                for (final ip in recentIps)
                  TextButton(
                    onPressed: _fetching ? null : () => _submit(localIps, settings.port, ip),
                    child: Text(ip, textDirection: TextDirection.ltr),
                  ),
              ],
            ),
          ],
          if (_error case final issue?) ConnectionFailureHint(issue: issue),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => TransferSteps.finish(context),
          child: Text(t.general.cancel),
        ),
        FilledButton(
          onPressed: _fetching || _input.trim().isEmpty ? null : () async => _submit(localIps, settings.port),
          child: LoadingContent.action(busy: _fetching, semanticsLabel: t.sendTab.connecting, content: Text(t.general.confirm)),
        ),
      ],
    );
  }
}

extension on String {
  String get ipPrefix {
    return split('.').take(3).join('.');
  }
}

extension on List<String> {
  List<String> get uniqueIpPrefix {
    final seen = <String>{};
    return where((s) => seen.add(s.ipPrefix)).toList();
  }
}
