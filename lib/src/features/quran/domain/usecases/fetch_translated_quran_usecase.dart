import 'package:aman_mobile/src/features/quran/data/models/surah_model.dart';
import 'package:aman_mobile/src/features/quran/domain/repositories/quran_repository.dart';

class FetchTranslatedQuranUsecase {
  final QuranRepository quranRepository;

  FetchTranslatedQuranUsecase({required this.quranRepository});

  Future<List<SurahModel>> call({
    required String type,
    required String lang,
    String recitor = '',
  }) async {
    return await quranRepository.fetchTranslatedQuran(
      type: type,
      lang: lang,
      recitor: recitor,
    );
  }
}
