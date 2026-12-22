// dynamic_color and yaru still return the framework's ColorScheme.
// ignore: deprecated_member_use
import 'package:flutter/material.dart' as legacy show ColorScheme, Material, MaterialType;
import 'package:material_ui/material_ui.dart';

/// Keep the platform palette when crossing the standalone Material boundary.
ColorScheme pluginColorScheme(legacy.ColorScheme source) {
  final tonal = ColorScheme.fromSeed(seedColor: source.primary, brightness: source.brightness);
  final hasSurfaces = source.surfaceBright != source.surfaceDim;
  return tonal.copyWith(
    primary: source.primary,
    onPrimary: source.onPrimary,
    primaryContainer: source.primaryContainer,
    onPrimaryContainer: source.onPrimaryContainer,
    secondary: source.secondary,
    onSecondary: source.onSecondary,
    secondaryContainer: source.secondaryContainer,
    onSecondaryContainer: source.onSecondaryContainer,
    tertiary: source.tertiary,
    onTertiary: source.onTertiary,
    tertiaryContainer: source.tertiaryContainer,
    onTertiaryContainer: source.onTertiaryContainer,
    surface: source.surface,
    onSurface: source.onSurface,
    onSurfaceVariant: source.onSurfaceVariant,
    surfaceBright: hasSurfaces ? source.surfaceBright : null,
    surfaceDim: hasSurfaces ? source.surfaceDim : null,
    surfaceContainer: hasSurfaces ? source.surfaceContainer : null,
    surfaceContainerLowest: hasSurfaces ? source.surfaceContainerLowest : null,
    surfaceContainerLow: hasSurfaces ? source.surfaceContainerLow : null,
    surfaceContainerHigh: hasSurfaces ? source.surfaceContainerHigh : null,
    surfaceContainerHighest: hasSurfaces ? source.surfaceContainerHighest : null,
    outline: source.outline,
    outlineVariant: source.outlineVariant,
    inversePrimary: source.inversePrimary,
    inverseSurface: source.inverseSurface,
    onInverseSurface: source.onInverseSurface,
    error: source.error,
    onError: source.onError,
    errorContainer: source.errorContainer,
    onErrorContainer: source.onErrorContainer,
    shadow: source.shadow,
    scrim: source.scrim,
    surfaceTint: source.surfaceTint,
  );
}

/// Remove when flex_color_picker and wechat_assets_picker use material_ui.
Widget withPluginMaterial(Widget child) {
  // ignore: deprecated_member_use
  return MaterialUiCompatibilityBridge(
    child: legacy.Material(type: legacy.MaterialType.transparency, child: child),
  );
}
