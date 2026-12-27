import 'dart:io';

import 'package:device_apps/device_apps.dart';
import 'package:localsend_app/model/apk_source.dart';

Future<List<ApkSource>> loadInstalledApks(ApkFilters filters) async {
  final apps = await DeviceApps.getInstalledApplications(
    includeSystemApps: filters.includeSystemApps,
    onlyAppsWithLaunchIntent: filters.onlyAppsWithLaunchIntent,
    includeAppIcons: true,
  );
  return [
    for (final app in apps)
      ApkSource(
        appName: app.appName,
        packageName: app.packageName,
        versionName: app.versionName,
        apkFilePath: app.apkFilePath,
        icon: app is ApplicationWithIcon ? app.icon : null,
      ),
  ]..sort((a, b) => a.appName.compareTo(b.appName));
}

Future<int> readApkSize(String path) => File(path).length();
