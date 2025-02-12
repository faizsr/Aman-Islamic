import 'package:aman_mobile/src/features/home/data/data_sources/local/99_names/data/nintynine_names_of_allah.dart';
import 'package:aman_mobile/src/features/home/data/data_sources/local/99_names/names_local_data_source.dart';
import 'package:aman_mobile/src/features/home/data/models/names_model.dart';

class NamesLocalDataSourceImpl implements NamesLocalDataSource {
  @override
  List<NamesModel> fetchAll99NamesOfAllah() {
    final names = nintyNineNamesOfAllah.map((e) {
      return NamesModel.fromJson(e);
    }).toList();
    return names;
  }
}
