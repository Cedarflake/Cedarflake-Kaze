// Modified by Cedarflake for Kaze: use the app's Material page transitions.
import 'package:localsend_app/provider/settings_provider.dart';
import 'package:refena_flutter/refena_flutter.dart';

/// If true, then animations are disabled.
/// Used when the app is in the background.
final sleepProvider = StateProvider<bool>((ref) {
  return false;
}, debugLabel: 'sleepProvider');

/// If false, then animations are disabled.
final animationProvider = ViewProvider<bool>((ref) {
  final sleeping = ref.watch(sleepProvider);
  final enableAnimations = ref.watch(settingsProvider.select((s) => s.enableAnimations));
  return enableAnimations && !sleeping;
}, debugLabel: 'animationProvider');
