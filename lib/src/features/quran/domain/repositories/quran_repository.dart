import 'package:aman_mobile/src/features/quran/data/models/surah_model.dart';

abstract class QuranRepository {
  List<dynamic> fetchAllSurahAndJuz();
  Future<List<SurahModel>> fetchWholeQuran({
    required String type,
    required String lang,
    String recitor = '',
  });
  Future<List<SurahModel>> fetchTranslatedQuran({
    required String type,
    required String lang,
    String recitor = '',
  });
  Future<List<SurahModel>> fetchAudioQuran({
    required String type,
    required String lang,
    String recitor = '',
  });
}
