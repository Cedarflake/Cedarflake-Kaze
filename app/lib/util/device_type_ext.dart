import 'package:localsend_isolates/model/device.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

extension DeviceTypeExt on DeviceType {
  IconData get icon {
    return switch (this) {
      DeviceType.mobile => Symbols.smartphone_rounded,
      DeviceType.desktop => Symbols.laptop_windows_rounded,
      DeviceType.web => Symbols.language_rounded,
      DeviceType.headless => Symbols.terminal_rounded,
      DeviceType.server => Symbols.dns_rounded,
    };
  }
}
