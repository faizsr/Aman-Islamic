import 'package:aman_mobile/src/features/home/data/data_sources/local/duas/duas_local_data_source.dart';
import 'package:aman_mobile/src/features/home/data/models/dua_model.dart';
import 'package:aman_mobile/src/features/home/domain/repositories/duas_repository.dart';

class DuasRepositoryImpl implements DuasRepository {
  final DuasLocalDataSource duasLocalDataSource;

  DuasRepositoryImpl({
    required this.duasLocalDataSource,
  });

  @override
  List<DuaModel> fetchAllDuas(DuaType type) {
    return duasLocalDataSource.fetchAllDuas(type);
  }
}
