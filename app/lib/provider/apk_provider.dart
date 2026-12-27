// Modified by Cedarflake for Kaze: cache installed apps by Android query only.
import 'package:localsend_app/model/apk_source.dart';
import 'package:localsend_app/util/native/apk_source.dart';
import 'package:refena_flutter/refena_flutter.dart';

export 'package:localsend_app/model/apk_source.dart' show ApkFilters;

final apkProvider = FutureFamilyProvider<List<ApkSource>, ApkFilters>((_, filters) => loadInstalledApks(filters));
final apkSizeProvider = FutureFamilyProvider<int, String>((_, path) => readApkSize(path));
