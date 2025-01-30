import 'dart:developer';

import 'package:aman_mobile/src/core/utils/constants/app_assets.dart';
import 'package:get/get.dart';
import 'package:haptic_feedback/haptic_feedback.dart';
import 'package:just_audio/just_audio.dart';

class TasbihController extends GetxController {
  late AudioPlayer player;

  RxString tempLimit = '33'.obs;
  RxString limit = '33'.obs;
  RxInt count = 0.obs;
  RxInt round = 1.obs;

  @override
  void onInit() {
    player = AudioPlayer();
    super.onInit();
  }

  void changeLimit({String customLimit = ''}) {
    if (customLimit.isNotEmpty) {
      limit.value = customLimit;
    } else {
      if (tempLimit.value != 'custom') limit.value = tempLimit.value;
    }
    if (int.parse(limit.value) < count.value) reset();
  }

  void changeTempLimit(String value) {
    tempLimit.value = value;
  }

  void increment() async {
    if (count.value == int.tryParse(limit.value)) {
      round++;
      count.value = 0;
      // Round reached haptic
      Haptics.vibrate(HapticsType.light);
    } else {
      // Tap sound
      try {
        await player.setAsset(AppAssets.tasbihSound);
        player.play();
      } catch (e) {
        log('Exception on sound: $e');
      }
      count++;
    }
  }

  void reset() {
    if (count.value != 0 || round.value != 1) {
      count.value = 0;
      round.value = 1;
      // Reset success haptics
      Haptics.vibrate(HapticsType.success);
      player.stop();
    }
  }
}
