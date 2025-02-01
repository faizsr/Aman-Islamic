import 'dart:developer';

import 'package:aman_mobile/src/features/quran/data/data_sources/local/quran_local_data_source.dart';
import 'package:aman_mobile/src/features/quran/data/models/juz_model.dart';
import 'package:aman_mobile/src/features/quran/data/data_sources/utils/quran_meta_data.dart';
import 'package:aman_mobile/src/features/quran/data/models/surah_model.dart';

class QuranLocalDataSourceImpl implements QuranLocalDataSource {
  @override
  List<dynamic> fetchAllSurahAndJuz() {
    List<SurahModel> surahs = [];
    List<JuzModel> juzs = [];

    try {
      final surahList = QuranData.surahList['references'] as List;
      final juzList = QuranData.juzList['references'] as List;

      // Converting surah map to model
      surahs = surahList.map((surah) => SurahModel.fromJson(surah)).toList();
      // Converting juz map to model
      juzs = juzList.map((juz) {
        final juzModel = JuzModel.fromJson(juz);
        juzModel.surahArName = surahs.firstWhere((surah) {
          return surah.number == juzModel.surah;
        }).arName;
        juzModel.surahEnName = surahs.firstWhere((surah) {
          return surah.number == juzModel.surah;
        }).enName;
        return juzModel;
      }).toList();

      return [surahs, juzs];
    } catch (e) {
      log('Error in fetching quran data: $e');
    }

    return [];
  }
}
