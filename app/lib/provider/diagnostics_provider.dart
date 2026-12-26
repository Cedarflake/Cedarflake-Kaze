import 'package:localsend_app/feature/diagnostics/settings_reset.dart';
import 'package:localsend_app/provider/persistence_provider.dart';
import 'package:refena_flutter/refena_flutter.dart';

final settingsResetProvider = Provider((ref) => SettingsReset(clearSettings: () => ref.read(persistenceProvider).clear()));
