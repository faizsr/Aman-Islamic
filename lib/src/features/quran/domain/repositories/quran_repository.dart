import 'package:aman_mobile/src/features/quran/data/models/surah_model.dart';

abstract class QuranRepository {
  Future<List<SurahModel>> fetchWholeQuran({
    required String type,
    required String recitor,
  });

  List<dynamic> fetchAllSurahAndJuz();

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
