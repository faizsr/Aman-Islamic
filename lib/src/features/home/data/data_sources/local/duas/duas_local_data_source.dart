import 'package:aman_mobile/src/features/home/data/models/dua_model.dart';

abstract class DuasLocalDataSource {
  List<DuaModel> fetchAllDuas(DuaType type);
}
