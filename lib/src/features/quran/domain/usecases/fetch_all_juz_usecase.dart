import 'package:aman_mobile/src/features/quran/data/models/juz_model.dart';
import 'package:aman_mobile/src/features/quran/domain/repositories/quran_repository.dart';

class FetchAllJuzUsecase {
  final QuranRepository quranRepository;

  FetchAllJuzUsecase({required this.quranRepository});

  List<JuzModel> call() {
    return quranRepository.fetchAllSurahAndJuz()[1];
  }
}
