import 'package:aman_mobile/src/features/hadith/data/models/hadith_model.dart';
import 'package:aman_mobile/src/features/hadith/domain/repositories/hadith_repository.dart';

class FetchAllHadithsUsecase {
  final HadithRepository hadithRepository;

  FetchAllHadithsUsecase({required this.hadithRepository});

  Future<List<HadithModel>> call(String book, String chapter) async {
    return await hadithRepository.fetchAllHadiths(book, chapter);
  }
}
