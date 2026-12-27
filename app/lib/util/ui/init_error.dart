// Modified by Cedarflake to identify Kaze in startup diagnostics.
import 'package:localsend_app/config/theme.dart';
import 'package:localsend_app/feature/window/tray_window_controller.dart';
import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/model/persistence/color_mode.dart';
import 'package:localsend_app/util/native/platform_check.dart';
import 'package:localsend_app/widget/transfer_controls.dart';
import 'package:logging/logging.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';
import 'package:refena_flutter/refena_flutter.dart';
import 'package:window_manager/window_manager.dart';

final _logger = Logger('Init');

/// Shows an alternative app if the initialization failed.
void showInitErrorApp({
  required Object error,
  required StackTrace stackTrace,
}) async {
  _logger.severe('Error during init', error, stackTrace);

  if (checkPlatformIsDesktop()) {
    await WindowManager.instance.ensureInitialized();
    await WindowManager.instance.show();
  }

  final container = RefenaContainer(platformHint: RefenaScope.getPlatformHint());
  runApp(
    RefenaScope.withContainer(
      container: container,
      child: MaterialApp(
        title: 'Cedarflake Kaze',
        locale: LocaleSettings.currentLocale.flutterLocale,
        localizationsDelegates: GlobalMaterialLocalizations.delegates,
        supportedLocales: AppLocaleUtils.supportedLocales,
        debugShowCheckedModeBanner: false,
        theme: getTheme(ColorMode.localsend, kazeSeedColor, Brightness.light, null, isTv: false),
        darkTheme: getTheme(ColorMode.localsend, kazeSeedColor, Brightness.dark, null, isTv: false),
        home: Scaffold(
          body: SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: TransferPlaceholder(
                  icon: Symbols.error_rounded,
                  title: t.failures.startup,
                  hint: t.failures.startupHint,
                ),
              ),
            ),
          ),
        ),
      ),
    ),
  );

  await showDesktopWindow(container);
}
