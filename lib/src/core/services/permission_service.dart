import 'dart:developer';

import 'package:permission_handler/permission_handler.dart';

class PermissionService {
  final _locationPermission = Permission.location;
  final _notificationPermission = Permission.notification;

  Future<PermissionStatus> requestLocationPermission() async {
    log('Second');
    return await _requestPermission(_locationPermission);
  }

  Future<PermissionStatus> requestNotificationPermission() async {
    log('First');
    return await _requestPermission(_notificationPermission);
  }

  Future<Map<Permission, PermissionStatus>> requestAllPermissions() async {
    Map<Permission, PermissionStatus> status = await [
      Permission.location,
      Permission.notification,
    ].request();

    return status;
  }

  Future<PermissionStatus> _requestPermission(Permission permission) async {
    await permission.request();
    return await permission.status;
  }

  Future<PermissionStatus> checkPermissionStatus(Permission permission) async {
    return await permission.status;
  }
}
