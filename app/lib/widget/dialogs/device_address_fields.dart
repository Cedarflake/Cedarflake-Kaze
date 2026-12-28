import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/widget/transfer_controls.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

/// Keep the address and the port together, including when the text scale
/// makes the fields too wide for a single line.
class DeviceAddressFields extends StatelessWidget {
  const DeviceAddressFields({
    required this.address,
    required this.port,
    required this.onChanged,
    required this.busy,
    this.onSubmit,
    this.example,
    this.addressError,
    this.portError,
    this.suffix = false,
    this.autofocus = false,
    super.key,
  });

  final TextEditingController address;
  final TextEditingController? port;
  final bool suffix;
  final bool autofocus;
  final bool busy;
  final VoidCallback? onSubmit;
  final ValueChanged<String> onChanged;
  final String? example;
  final String? addressError;
  final String? portError;

  static InputDecoration decoration(BuildContext context, String label, {String? hint, String? error}) {
    final colors = Theme.of(context).colorScheme;
    final rounded = OutlineInputBorder(
      borderRadius: const BorderRadius.all(Radius.circular(16)),
      borderSide: BorderSide(color: colors.outline),
    );
    return InputDecoration(
      labelText: label,
      hintText: hint,
      floatingLabelBehavior: FloatingLabelBehavior.always,
      filled: false,
      border: rounded,
      enabledBorder: rounded,
      focusedBorder: rounded.copyWith(borderSide: BorderSide(color: colors.primary, width: 2)),
      errorBorder: rounded.copyWith(borderSide: BorderSide(color: colors.error)),
      focusedErrorBorder: rounded.copyWith(borderSide: BorderSide(color: colors.error, width: 2)),
      errorText: error,
      errorMaxLines: 3,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
    );
  }

  @override
  Widget build(BuildContext context) => LayoutBuilder(builder: _fields);

  Widget _fields(BuildContext context, BoxConstraints constraints) {
    final scale = MediaQuery.textScalerOf(context).scale(16) / 16;
    final portWidth = 108 * scale.clamp(1.0, 1.6);
    final split = constraints.maxWidth >= 32 + 156 * scale + 12 + portWidth;
    final ip = TextFormField(
      key: ValueKey(suffix ? 'ip-suffix' : 'ip-address'),
      controller: address,
      autofocus: autofocus,
      readOnly: busy,
      autocorrect: false,
      textDirection: TextDirection.ltr,
      enableSuggestions: false,
      keyboardType: suffix ? TextInputType.number : TextInputType.text,
      decoration: decoration(context, suffix ? t.sendTab.ipSuffix : t.dialogs.addressInput.ip, hint: example, error: addressError),
      onChanged: onChanged,
      onFieldSubmitted: onSubmit == null ? null : (_) => onSubmit!(),
    );
    if (port == null) return ip;
    final field = decoration(context, t.dialogs.favoriteEditDialog.port, error: split ? null : portError);
    final number = TextFormField(
      key: const ValueKey('connection-port'),
      controller: port,
      readOnly: busy,
      keyboardType: TextInputType.number,
      textDirection: TextDirection.ltr,
      // A five-digit port fits here, but the explanation needs the width of both fields.
      decoration: split && portError != null ? field.copyWith(error: const SizedBox.shrink()) : field,
      onChanged: onChanged,
      onFieldSubmitted: onSubmit == null ? null : (_) => onSubmit!(),
    );
    final theme = Theme.of(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Flex(
          direction: split ? Axis.horizontal : Axis.vertical,
          crossAxisAlignment: split ? CrossAxisAlignment.start : CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          spacing: 12,
          children: [
            Expanded(flex: split ? 1 : 0, child: ip),
            SizedBox(width: split ? portWidth : null, child: number),
          ],
        ),
        if (split && portError != null)
          Padding(
            padding: const EdgeInsetsDirectional.only(top: 12, end: 12),
            child: Semantics(
              liveRegion: true,
              child: Text(
                portError!,
                textAlign: TextAlign.end,
                style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.error),
              ),
            ),
          ),
      ],
    );
  }
}

class DeviceFormHeading extends StatelessWidget {
  const DeviceFormHeading({required this.title, required this.subtitle, this.icon = Symbols.devices_rounded, super.key});

  final String title;
  final String subtitle;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      children: [
        TransferEmblem(icon: icon, size: 56, active: true),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            spacing: 4,
            children: [
              Text(title, style: theme.textTheme.titleLargeEmphasized),
              Text(subtitle, style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
            ],
          ),
        ),
      ],
    );
  }
}
