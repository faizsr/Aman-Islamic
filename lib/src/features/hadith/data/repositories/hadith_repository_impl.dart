import 'package:aman_mobile/src/features/hadith/data/data_sources/remote/hadith_remote_data_source.dart';
import 'package:aman_mobile/src/features/hadith/data/models/hadith_book_model.dart';
import 'package:aman_mobile/src/features/hadith/data/models/hadith_chapter_model.dart';
import 'package:aman_mobile/src/features/hadith/data/models/hadith_model.dart';
import 'package:aman_mobile/src/features/hadith/domain/repositories/hadith_repository.dart';

class HadithRepositoryImpl implements HadithRepository {
  final HadithRemoteDataSource hadithRemoteDataSource;

  HadithRepositoryImpl({
    required this.hadithRemoteDataSource,
  });

  @override
  Future<List<HadithBookModel>> fetchAllBooks() async {
    return await hadithRemoteDataSource.fetchAllBooks();
  }

  @override
  Future<List<HadithChapterModel>> fetchAllChapters(String book) async {
    return await hadithRemoteDataSource.fetchAllChapters(book);
  }

  @override
  Future<List<HadithModel>> fetchAllHadiths(String book, String chapter) async {
    return await hadithRemoteDataSource.fetchAllHadiths(book, chapter);
  }

  @override
  Future<HadithModel?> fetchHadithByNumber(int number) async {
    return await hadithRemoteDataSource.fetchHadithByNumber(number);
  }
}
