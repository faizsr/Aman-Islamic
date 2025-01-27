import 'package:aman_mobile/src/features/home/data/data_sources/remote/calender_data_source.dart';
import 'package:aman_mobile/src/features/home/data/models/calender_model.dart';
import 'package:aman_mobile/src/features/home/domain/repositories/calender_repository.dart';

class CalenderRepositoryImp implements CalenderRepository {
  final CalenderDataSource calenderDataSource;

  CalenderRepositoryImp({required this.calenderDataSource});

  @override
  Future<List<CalenderModel>> fetchByYear() async {
    return await calenderDataSource.fetchByYear();
  }
}
