import 'package:get/get.dart';
import 'package:haptic_feedback/haptic_feedback.dart';
import 'package:permission_handler/permission_handler.dart';

class QiblaController extends GetxController {
  RxBool hasPermission = false.obs;
  RxString text = ''.obs;

  @override
  void onInit() async {
    await checkPermission();
    super.onInit();
  }

  double getQiblaAngle(double currentDirection) {
    // Test qibla direction
    const double qiblaDirection = 291.34688198764576;

    // Normalize both angles to 0-360 range
    currentDirection = currentDirection % 360;
    if (currentDirection < 0) currentDirection += 360;

    // Calculate the difference
    double angle = qiblaDirection - currentDirection;

    // Normalize the result to -180 to +180 range
    if (angle > 180) angle -= 360;
    if (angle < -180) angle += 360;

    return angle;
  }

  Future<void> checkPermission() async {
    if (await Permission.locationWhenInUse.serviceStatus.isEnabled) {
      var status = await Permission.locationWhenInUse.status;
      if (status.isGranted) {
        hasPermission.value = true;
      } else {
        var result = await Permission.locationWhenInUse.request();
        hasPermission.value = result.isGranted;
      }
    }
  }

  String getDirectionText(double angle) {
    final absAngle = angle.abs();
    if (absAngle <= 5) {
      if (absAngle > 4 && absAngle < 6) Haptics.vibrate(HapticsType.light);
      return "You're now facing Mecca";
    } else if (angle > 0) {
      return "Turn right ${absAngle.toInt()}° to face Mecca";
    } else {
      return "Turn left ${absAngle.toInt()}° to face Mecca";
    }
  }
}
