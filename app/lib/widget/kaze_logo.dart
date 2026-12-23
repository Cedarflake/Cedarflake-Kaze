// Modified by Cedarflake for the Kaze app icon.
import 'package:localsend_app/gen/assets.gen.dart';
import 'package:material_ui/material_ui.dart';

class KazeLogo extends StatelessWidget {
  final double size;

  const KazeLogo({super.key, required this.size});

  @override
  Widget build(BuildContext context) {
    final asset = size * MediaQuery.devicePixelRatioOf(context) > 128 ? Assets.img.logo512 : Assets.img.logo128;
    return asset.image(width: size, height: size, excludeFromSemantics: true);
  }
}
