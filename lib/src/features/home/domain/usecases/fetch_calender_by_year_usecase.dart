import 'package:aman_mobile/src/features/home/data/models/calender_model.dart';
import 'package:aman_mobile/src/features/home/domain/repositories/calender_repository.dart';

class FetchCalenderByYearUsecase {
  final CalenderRepository calenderRepository;

  FetchCalenderByYearUsecase({
    required this.calenderRepository,
  });

  Future<List<CalenderModel>> call() async {
    return await calenderRepository.fetchByYear();
  }
}
