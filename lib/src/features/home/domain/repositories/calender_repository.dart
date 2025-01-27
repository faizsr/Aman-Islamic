import 'package:aman_mobile/src/features/home/data/models/calender_model.dart';

abstract class CalenderRepository {
  Future<List<CalenderModel>> fetchByYear();
}
