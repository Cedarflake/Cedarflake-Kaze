// Modified by Cedarflake for Kaze: give new devices a recognizable, non-identifying name.
import 'dart:math';

import 'package:flutter/foundation.dart';

String generateRandomAlias() {
  final platform = switch (defaultTargetPlatform) {
    TargetPlatform.windows => 'Windows',
    TargetPlatform.android => 'Android',
    TargetPlatform.iOS => 'iOS',
    TargetPlatform.macOS => 'macOS',
    TargetPlatform.linux => 'Linux',
    TargetPlatform.fuchsia => 'Fuchsia',
  };
  final suffix = Random().nextInt(0x10000).toRadixString(16).padLeft(4, '0').toUpperCase();
  return 'Kaze $platform · $suffix';
}
