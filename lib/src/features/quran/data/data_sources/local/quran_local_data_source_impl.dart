import 'dart:developer';

import 'package:aman_mobile/src/features/quran/data/data_sources/local/database_helper.dart';
import 'package:aman_mobile/src/features/quran/data/data_sources/local/quran_local_data_source.dart';
import 'package:aman_mobile/src/features/quran/data/data_sources/utils/quran_ar_audio_data.dart';
import 'package:aman_mobile/src/features/quran/data/data_sources/utils/quran_ar_text_data.dart';
import 'package:aman_mobile/src/features/quran/data/data_sources/utils/quran_en_text_data.dart';
import 'package:aman_mobile/src/features/quran/data/models/juz_model.dart';
import 'package:aman_mobile/src/features/quran/data/data_sources/utils/quran_meta_data.dart';
import 'package:aman_mobile/src/features/quran/data/models/surah_model.dart';

class QuranLocalDataSourceImpl implements QuranLocalDataSource {
  final databaseHelper = DatabaseHelper();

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

  @override
  Future<List<SurahModel>> fetchWholeQuran() async {
    final quranAr = quranArTextData['surahs'] as List;
    return quranAr.map((e) => SurahModel.fromJson(e)).toList();
  }

  @override
  Future<List<SurahModel>> fetchTranslatedQuran(String lang) async {
    final quranEn = quranEnTextData['surahs'] as List;
    return quranEn.map((e) => SurahModel.fromJson(e)).toList();
  }

  @override
  Future<List<SurahModel>> fetchAudioQuran() async {
    final quranAudioAr = quranArAudioData['surahs'] as List;
    return quranAudioAr.map((e) => SurahModel.fromJson(e)).toList();
  }
}
