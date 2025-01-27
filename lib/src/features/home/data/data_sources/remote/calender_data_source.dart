import 'package:aman_mobile/src/features/home/data/models/calender_model.dart';

abstract class CalenderDataSource {
  Future<List<CalenderModel>> fetchByYear();
}
