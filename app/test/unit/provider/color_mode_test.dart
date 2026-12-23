import 'dart:ui' show Color;

import 'package:flutter_test/flutter_test.dart';
import 'package:localsend_app/model/persistence/color_mode.dart';
import 'package:localsend_app/provider/persistence_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  Future<PersistenceService> load({String? mode, bool dynamicColors = true}) {
    SharedPreferences.setMockInitialValues({
      'ls_security_context': '{}',
      'ls_locale': 'en',
      'ls_color': ?mode,
      if (mode == 'custom') 'ls_custom_color': '286ACA',
    });
    return PersistenceService.initialize(supportsDynamicColors: dynamicColors);
  }

  test('missing or unsupported color modes default to the Kaze palette', () async {
    final defaults = await load();
    expect(defaults.getColorMode(), ColorMode.localsend);
    expect(defaults.getCustomColor(), kazeSeedColor);
    expect((await load(mode: 'unknown')).getColorMode(), ColorMode.localsend);
    expect((await load(mode: 'system', dynamicColors: false)).getColorMode(), ColorMode.localsend);
  });

  test('an upgrade keeps system colors and custom seeds', () async {
    expect((await load(mode: 'system')).getColorMode(), ColorMode.system);
    final custom = await load(mode: 'custom');
    expect(custom.getColorMode(), ColorMode.custom);
    expect(custom.getCustomColor(), const Color(0xff286aca));
  });
}
