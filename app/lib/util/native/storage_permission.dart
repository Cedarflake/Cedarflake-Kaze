import 'package:permission_handler/permission_handler.dart';

/// The caller decides whether legacy path access is required; the host
/// adapter performs the permission prompt without transfer or UI state.
Future<PermissionStatus> requestLegacyStoragePermission() => Permission.storage.request();
