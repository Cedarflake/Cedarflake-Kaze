import 'dart:typed_data';

typedef ApkFilters = ({bool includeSystemApps, bool onlyAppsWithLaunchIntent});

class ApkSource {
  const ApkSource({required this.appName, required this.packageName, required this.versionName, required this.apkFilePath, required this.icon});
  final String appName;
  final String packageName;
  final String? versionName;
  final String apkFilePath;
  final Uint8List? icon;
}
