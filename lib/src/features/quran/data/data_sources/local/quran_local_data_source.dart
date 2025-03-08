import 'package:aman_mobile/src/features/quran/data/models/surah_model.dart';

abstract class QuranLocalDataSource {
  List<dynamic> fetchAllSurahAndJuz();

  Future<void> saveWholeQuran(
      String type, String recitor, List<SurahModel> quran);

  Future<List<SurahModel>> fetchWholeQuran(String type, String recitor);

  Future<List<String>> getSavedRecitors();

  Future<void> saveSettings({
    required bool translation,
    required String textRecitor,
    required String audioRecitor,
    required double fontSize,
    required String textDir,
  });

  Future<dynamic> getSavedSettings();
}
