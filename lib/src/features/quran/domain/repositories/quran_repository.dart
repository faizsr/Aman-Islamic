import 'package:aman_mobile/src/features/quran/data/models/quran_settings_model.dart';
import 'package:aman_mobile/src/features/quran/data/models/surah_model.dart';

abstract class QuranRepository {
  Future<List<SurahModel>> fetchWholeQuran({
    required String type,
    required String recitor,
    bool cancel = false,
  });

  List<dynamic> fetchAllSurahAndJuz();

  Future<List<String>> getSavedRecitors();

  Future<void> saveSettings({required QuranSettings quranSettings});

  Future<QuranSettings?> getSavedSettings();
}
