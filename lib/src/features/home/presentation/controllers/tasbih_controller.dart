import 'dart:developer';

import 'package:aman_mobile/src/core/utils/constants/app_assets.dart';
import 'package:aman_mobile/src/features/home/domain/usecases/add_to_calendar_usecase.dart';
import 'package:get/get.dart';
import 'package:haptic_feedback/haptic_feedback.dart';
import 'package:just_audio/just_audio.dart';

class TasbihController extends GetxController {
  final AddToCalendarUsecase addToCalendarUsecase;

  TasbihController({required this.addToCalendarUsecase});

  AudioPlayer player = AudioPlayer();

  RxString tempLimit = '33'.obs;
  RxString limit = '33'.obs;
  RxInt count = 0.obs;
  RxInt round = 1.obs;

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
    log('Count: $count, Limit: ${limit.value}');
    if (count.value == int.tryParse(limit.value)) {
      round++;
      count.value = 0;
      if (round.value == 2) {
        final now = DateTime.now();
        final date = DateTime.utc(now.year, now.month, now.day);
        final requestData = {'tasbih': true, 'createdAt': '$date'};
        await addToCalendarUsecase.call(requestData);
      }
      // Round reached haptic
      Haptics.vibrate(HapticsType.light);
    } else {
      // Tap sound
      try {
        AudioSource source = AudioSource.asset(AppAssets.tasbihSound);
        await player.setAudioSource(source);
        await player.play();
        log('Finished');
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
