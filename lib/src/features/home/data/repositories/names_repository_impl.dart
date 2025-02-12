import 'package:aman_mobile/src/features/home/data/data_sources/local/99_names/names_local_data_source.dart';
import 'package:aman_mobile/src/features/home/data/models/names_model.dart';
import 'package:aman_mobile/src/features/home/domain/repositories/names_repository.dart';

class NamesRepositoryImpl implements NamesRepository {
  final NamesLocalDataSource namesLocalDataSource;

  NamesRepositoryImpl({
    required this.namesLocalDataSource,
  });

  @override
  List<NamesModel> fetchAll99NamesOfAllah() {
    return namesLocalDataSource.fetchAll99NamesOfAllah();
  }
}
