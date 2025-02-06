import 'package:aman_mobile/src/features/quran/data/models/surah_model.dart';
import 'package:aman_mobile/src/features/quran/domain/repositories/quran_repository.dart';

class FetchAudioQuran {
  final QuranRepository quranRepository;

  FetchAudioQuran({required this.quranRepository});

  Future<List<SurahModel>> call() async {
    return await quranRepository.fetchAudioQuran();
  }
}
