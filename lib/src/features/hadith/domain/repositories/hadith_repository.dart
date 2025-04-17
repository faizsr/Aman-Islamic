import 'package:aman_mobile/src/features/hadith/data/models/hadith_book_model.dart';
import 'package:aman_mobile/src/features/hadith/data/models/hadith_chapter_model.dart';
import 'package:aman_mobile/src/features/hadith/data/models/hadith_model.dart';

abstract class HadithRepository {
  Future<List<HadithBookModel>> fetchAllBooks();
  Future<List<HadithChapterModel>> fetchAllChapters(String book);
  Future<List<HadithModel>> fetchAllHadiths(String book, String chapter);
  Future<HadithModel?> fetchHadithByNumber(int number);
}
