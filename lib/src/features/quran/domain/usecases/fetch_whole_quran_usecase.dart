import 'package:aman_mobile/src/features/quran/data/models/surah_model.dart';
import 'package:aman_mobile/src/features/quran/domain/repositories/quran_repository.dart';

class FetchWholeQuranUsecase {
  final QuranRepository quranRepository;

  FetchWholeQuranUsecase({required this.quranRepository});

  Future<List<SurahModel>> call({
    required String type,
    required String recitor,
    bool cancel = false,
  }) async {
    return quranRepository.fetchWholeQuran(
      type: type,
      recitor: recitor,
      cancel: cancel,
    );
  }
}
