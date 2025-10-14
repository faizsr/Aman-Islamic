import 'package:aman_mobile/src/features/quran/data/models/surah_model.dart';

abstract class QuranRemoteDataSource {
  Future<List<SurahModel>> fetchWholeQuran(
    String type,
    String name, {
    bool cancel = false,
  });
  Future<List<SurahModel>> fetchEnTransliteration();
}
