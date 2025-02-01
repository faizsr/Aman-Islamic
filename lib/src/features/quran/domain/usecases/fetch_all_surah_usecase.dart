import 'package:aman_mobile/src/features/quran/data/models/surah_model.dart';
import 'package:aman_mobile/src/features/quran/domain/repositories/quran_repository.dart';

class FetchAllSurahUsecase {
  final QuranRepository quranRepository;

  FetchAllSurahUsecase({required this.quranRepository});

  List<SurahModel> call() {
    return quranRepository.fetchAllSurahAndJuz()[0];
  }
}
