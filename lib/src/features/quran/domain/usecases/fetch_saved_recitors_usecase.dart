import 'package:aman_mobile/src/features/quran/domain/repositories/quran_repository.dart';

class FetchSavedLangsUsecase {
  final QuranRepository quranRepository;

  FetchSavedLangsUsecase({required this.quranRepository});

  Future<List<String>> call() async {
    return await quranRepository.getSavedRecitors();
  }
}
