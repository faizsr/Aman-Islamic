import 'package:aman_mobile/src/features/quran/data/models/surah_model.dart';

abstract class QuranLocalDataSource {
  List<dynamic> fetchAllSurahAndJuz();
  Future<void> saveWholeQuran(String type, String lang, List<SurahModel> quran);
  Future<List<SurahModel>> fetchWholeQuran(String type, String lang);
  Future<List<String>> getSavedLangs();
  Future<void> saveSettings({
    required String lang,
    required bool translation,
    required String textRecitor,
    required String audioRecitor,
    required double fontSize,
    required String textDir,
  });
  Future<dynamic> getSavedSettings();
}
