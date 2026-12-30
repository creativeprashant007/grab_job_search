import 'package:flutter/foundation.dart';
import 'package:permission_handler/permission_handler.dart';
abstract interface class PermissionService {
  Future<String> notifications();
  Future<String> location();
}
class AppPermissionService implements PermissionService {
  const AppPermissionService({required this.demo});
  final bool demo;
  Future<String> _request(Permission permission) async {
    if (demo) return 'demo_granted';
    if (kIsWeb) return 'unsupported';
    try {
      final status = await permission.request();
      if (status.isGranted || status.isLimited) return 'granted';
      if (status.isPermanentlyDenied) return 'permanently_denied';
      if (status.isRestricted) return 'restricted';
      return 'denied';
    } catch (_) { return 'unavailable'; }
  }
  @override
  Future<String> notifications() => _request(Permission.notification);
  @override
  Future<String> location() => _request(Permission.locationWhenInUse);
}
