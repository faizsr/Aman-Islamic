import 'package:aman_mobile/src/features/calender/data/data_sources/remote/calender_data_source.dart';
import 'package:aman_mobile/src/features/calender/data/models/calender_day_model.dart';
import 'package:aman_mobile/src/features/calender/domain/repositories/calender_repository.dart';

class CalenderRepositoryImp implements CalenderRepository {
  final CalenderDataSource calenderDataSource;

  CalenderRepositoryImp({required this.calenderDataSource});

  @override
  Future<CalenderModel?> fetchByYear() async {
    return await calenderDataSource.fetchByYear();
  }
}
