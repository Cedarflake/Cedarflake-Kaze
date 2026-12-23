// Modified by Cedarflake for Kaze: recognize earlier generated names and offer a private alternative.
import 'dart:math';

import 'package:flutter/foundation.dart';

String get _platform => switch (defaultTargetPlatform) {
  TargetPlatform.windows => 'Windows',
  TargetPlatform.android => 'Android',
  TargetPlatform.iOS => 'iOS',
  TargetPlatform.macOS => 'macOS',
  TargetPlatform.linux => 'Linux',
  TargetPlatform.fuchsia => 'Fuchsia',
};

bool isGeneratedAlias(String alias) => RegExp('^Kaze $_platform · [0-9A-F]{4}\$').hasMatch(alias);

String generateRandomAlias() {
  final suffix = Random().nextInt(0x10000).toRadixString(16).padLeft(4, '0').toUpperCase();
  return 'Kaze $_platform · $suffix';
}
