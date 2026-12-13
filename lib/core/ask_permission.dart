import 'package:flutter/services.dart';
import 'package:permission_handler/permission_handler.dart';

/// [Permission.request], except that asking again while Android's dialog is still up (a double
/// tap, or two screens asking at once) gives the current status instead of throwing.
extension AskPermission on Permission {
  Future<PermissionStatus> ask() async {
    try {
      return await request();
    } on PlatformException {
      return status;
    }
  }
}
