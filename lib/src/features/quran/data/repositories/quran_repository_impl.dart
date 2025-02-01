import 'package:aman_mobile/src/features/quran/data/data_sources/local/quran_local_data_source.dart';
import 'package:aman_mobile/src/features/quran/domain/repositories/quran_repository.dart';

class QuranRepositoryImpl implements QuranRepository {
  final QuranLocalDataSource quranLocalDataSource;

  QuranRepositoryImpl({
    required this.quranLocalDataSource,
  });

  @override
  List<dynamic> fetchAllSurahAndJuz() {
    return quranLocalDataSource.fetchAllSurahAndJuz();
  }
}
