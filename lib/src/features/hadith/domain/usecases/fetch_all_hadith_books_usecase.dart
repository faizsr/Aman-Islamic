import 'package:aman_mobile/src/features/hadith/data/models/hadith_book_model.dart';
import 'package:aman_mobile/src/features/hadith/domain/repositories/hadith_repository.dart';

class FetchAllHadithBooksUsecase {
  final HadithRepository hadithRepository;

  FetchAllHadithBooksUsecase({required this.hadithRepository});

  Future<List<HadithBookModel>> call() async {
    return await hadithRepository.fetchAllBooks();
  }
}
