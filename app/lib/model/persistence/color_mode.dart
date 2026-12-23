// Modified by Cedarflake for Kaze. Keep the stored 'localsend' value across upgrades.
import 'dart:ui' show Color;

const kazeSeedColor = Color(0xffb56d42);

enum ColorMode {
  system, // dynamic colors
  localsend,
  oled,
  yaru,
  custom, // user-defined seed color
}
