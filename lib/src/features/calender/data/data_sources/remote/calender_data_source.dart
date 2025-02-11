import 'package:aman_mobile/src/features/calender/data/models/calender_day_model.dart';

abstract class CalenderDataSource {
  Future<CalenderModel?> fetchByYear();
}
