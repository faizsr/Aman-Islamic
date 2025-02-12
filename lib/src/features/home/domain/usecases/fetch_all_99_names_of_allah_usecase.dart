import 'package:aman_mobile/src/features/home/data/models/names_model.dart';
import 'package:aman_mobile/src/features/home/domain/repositories/names_repository.dart';

class FetchAll99NamesOfAllahUsecase {
  final NamesRepository namesRepository;

  FetchAll99NamesOfAllahUsecase({
    required this.namesRepository,
  });

  List<NamesModel> call() {
    return namesRepository.fetchAll99NamesOfAllah();
  }
}
