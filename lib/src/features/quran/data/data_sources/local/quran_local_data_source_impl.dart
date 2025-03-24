import 'dart:developer';

import 'package:aman_mobile/src/features/quran/data/data_sources/local/quran_db_helper.dart';
import 'package:aman_mobile/src/features/quran/data/data_sources/local/quran_local_data_source.dart';
import 'package:aman_mobile/src/features/quran/data/models/juz_model.dart';
import 'package:aman_mobile/src/features/quran/data/data_sources/utils/quran_meta_data.dart';
import 'package:aman_mobile/src/features/quran/data/models/surah_model.dart';

class QuranLocalDataSourceImpl implements QuranLocalDataSource {
  final QuranDbHelper quranDbHelper;

  QuranLocalDataSourceImpl({required this.quranDbHelper});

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
  Future<List<SurahModel>> fetchWholeQuran(String type, String recitor) async {
    final result =
        await quranDbHelper.getWholeQuran(type: type, recitor: recitor);
    // log('Result $type $recitor: ${result[0].toMap()}');
    return result;
  }

  @override
  Future<void> saveWholeQuran(
      String type, String recitor, List<SurahModel> quran) async {
    await quranDbHelper.saveWholeQuran(
        type: type, recitor: recitor, quran: quran);
  }

  @override
  Future<List<String>> getSavedRecitors() async {
    return await quranDbHelper.getSavedRecitors();
  }

  @override
  Future<dynamic> getSavedSettings() async {
    return await quranDbHelper.getSavedSettings();
  }

  @override
  Future<void> saveSettings({
    required bool translation,
    required String textRecitor,
    required String audioRecitor,
    required double fontSize,
    required String textDir,
  }) async {
    await quranDbHelper.saveSettings(
      translation: translation,
      textRecitor: textRecitor,
      audioRecitor: audioRecitor,
      fontSize: fontSize,
      textDir: textDir,
    );
  }
}
