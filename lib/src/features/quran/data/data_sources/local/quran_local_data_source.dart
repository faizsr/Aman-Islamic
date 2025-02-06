import 'package:aman_mobile/src/features/quran/data/models/surah_model.dart';

abstract class QuranLocalDataSource {
  List<dynamic> fetchAllSurahAndJuz();
  Future<List<SurahModel>> fetchWholeQuran();
  Future<List<SurahModel>> fetchTranslatedQuran(String lang);
  Future<List<SurahModel>> fetchAudioQuran();
}
