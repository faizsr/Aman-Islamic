import 'package:aman_mobile/src/features/home/data/models/dua_model.dart';
import 'package:aman_mobile/src/features/home/domain/repositories/duas_repository.dart';

class FetchAllDuasUsecase {
  final DuasRepository duasRepository;

  FetchAllDuasUsecase({required this.duasRepository});

  List<DuaModel> call(DuaType type) {
    return duasRepository.fetchAllDuas(type);
  }
}
