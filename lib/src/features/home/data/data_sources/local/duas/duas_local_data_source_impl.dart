import 'package:aman_mobile/src/features/home/data/data_sources/local/duas/duas_local_data_source.dart';
import 'package:aman_mobile/src/features/home/data/data_sources/local/duas/utils/daily_dua.dart';
import 'package:aman_mobile/src/features/home/data/data_sources/local/duas/utils/dhikr_after_salah.dart';
import 'package:aman_mobile/src/features/home/data/data_sources/local/duas/utils/evening_dhikr.dart';
import 'package:aman_mobile/src/features/home/data/data_sources/local/duas/utils/morning_dhikr.dart';
import 'package:aman_mobile/src/features/home/data/data_sources/local/duas/utils/selected_dua.dart';
import 'package:aman_mobile/src/features/home/data/models/dua_model.dart';

class DuasLocalDataSourceImpl implements DuasLocalDataSource {
  @override
  List<DuaModel> fetchAllDuas(DuaType type) {
    List<Map<String, dynamic>> duasMap = [];
    switch (type) {
      case DuaType.dailyDua:
        duasMap = dailyDuas;
      case DuaType.essentialDua:
        duasMap = essentialDuas;
      case DuaType.dikrAfterSalah:
        duasMap = dikrAfterSalah;
      case DuaType.eveningDikr:
        duasMap = eveningDikr;
      case DuaType.morningDikr:
        duasMap = morningDikr;
    }

    if (duasMap.isNotEmpty) {
      final duas = duasMap.map((e) => DuaModel.fromJson(e)).toList();
      return duas;
    }
    return [];
  }
}
