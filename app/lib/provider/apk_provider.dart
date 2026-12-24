// Modified by Cedarflake for Kaze: cache the installed apps by Android query only.
import 'dart:io';

import 'package:device_apps/device_apps.dart';
import 'package:refena_flutter/refena_flutter.dart';

typedef ApkFilters = ({bool includeSystemApps, bool onlyAppsWithLaunchIntent});

final apkProvider = FutureFamilyProvider<List<Application>, ApkFilters>((_, filters) async {
  final apps = await DeviceApps.getInstalledApplications(
    includeSystemApps: filters.includeSystemApps,
    onlyAppsWithLaunchIntent: filters.onlyAppsWithLaunchIntent,
    includeAppIcons: true,
  );
  return apps.toList()..sort((a, b) => a.appName.compareTo(b.appName));
});

final apkSizeProvider = FutureFamilyProvider<int, String>((_, path) => File(path).length());
