import 'package:aman_mobile/src/features/calender/data/models/calender_day_model.dart';
import 'package:aman_mobile/src/features/calender/domain/repositories/calender_repository.dart';

class FetchCalenderByYearUsecase {
  final CalenderRepository calenderRepository;

  FetchCalenderByYearUsecase({
    required this.calenderRepository,
  });

  Future<CalenderModel?> call() async {
    return await calenderRepository.fetchByYear();
  }
}
