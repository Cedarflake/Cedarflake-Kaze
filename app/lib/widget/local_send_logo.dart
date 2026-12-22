// Modified by Cedarflake for the Kaze wordmark.
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

class LocalSendLogo extends StatelessWidget {
  final bool withText;

  const LocalSendLogo({required this.withText});

  @override
  Widget build(BuildContext context) {
    final logo = Icon(Symbols.air_rounded, size: withText ? 78 : 128, color: Theme.of(context).colorScheme.primary);

    if (withText) {
      return Column(
        children: [
          logo,
          const Text(
            'Kaze',
            style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
        ],
      );
    } else {
      return logo;
    }
  }
}
