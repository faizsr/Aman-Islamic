import 'package:aman_mobile/src/features/calender/data/models/calender_day_model.dart';
import 'package:get/get.dart';

class FastingController extends GetxController {
  RxList<DailyPrayer> checkInDays = <DailyPrayer>[].obs;

  void checkIn(DailyPrayer day) {
    checkInDays.add(day);
  }
}
