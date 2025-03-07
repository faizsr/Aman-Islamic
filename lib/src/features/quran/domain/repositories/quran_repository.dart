import 'package:aman_mobile/src/features/quran/data/models/surah_model.dart';

abstract class QuranRepository {
  Future<List<SurahModel>> fetchWholeQuran({
    required String type,
    required String lang,
    String recitor = '',
  });
  List<dynamic> fetchAllSurahAndJuz();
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
