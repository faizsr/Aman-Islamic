import 'package:aman_mobile/src/features/hadith/data/models/hadith_chapter_model.dart';
import 'package:aman_mobile/src/features/hadith/domain/repositories/hadith_repository.dart';

class FetchAllHadithChaptersUsecase {
  final HadithRepository hadithRepository;

  FetchAllHadithChaptersUsecase({required this.hadithRepository});

  Future<List<HadithChapterModel>> call(String book) async {
    return await hadithRepository.fetchAllChapters(book);
  }
}
