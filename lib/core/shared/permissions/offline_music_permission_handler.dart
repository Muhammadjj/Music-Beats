import 'package:permission_handler/permission_handler.dart';

/// Handles all permission-related operations for offline music downloads
class OfflineMusicPermissionHandler {
  /// Request permissions for offline music download functionality
  /// Returns true if all required permissions are granted
  static Future<bool> requestOfflineMusicPermissions() async {
    try {
      // App-specific offline storage does not need runtime storage permission.
      // We keep this method for future import-from-device flows.
      return true;
    } catch (e) {
      print('❌ Permission Request Error: $e');
      return false;
    }
  }

  /// Check if audio read permission is granted
  static Future<bool> hasAudioPermission() async {
    // App-specific offline storage does not need audio/media-library permission.
    return true;
  }

  /// Check if storage permission is granted
  static Future<bool> hasStoragePermission() async {
    // App-specific offline storage does not need external storage permission.
    return true;
  }

  /// Check all required permissions
  static Future<bool> hasAllPermissions() async {
    final audio = await hasAudioPermission();
    final storage = await hasStoragePermission();
    return audio && storage;
  }

  /// Open app settings if permissions are denied
  static Future<void> openAppSettingsDialog() async {
    await openAppSettings();
  }

  /// Get permission status message
  static String getPermissionStatusMessage(PermissionStatus status) {
    switch (status) {
      case PermissionStatus.granted:
        return 'Permission granted';
      case PermissionStatus.limited:
        return 'Permission limited';
      case PermissionStatus.denied:
        return 'Permission denied';
      case PermissionStatus.restricted:
        return 'Permission restricted';
      case PermissionStatus.permanentlyDenied:
        return 'Permission permanently denied. Please enable in settings.';
      case PermissionStatus.provisional:
        return 'Permission provisional';
    }
  }
}
