import 'dart:developer';

import 'package:aman_mobile/src/features/quran/data/data_sources/local/quran_local_data_source.dart';
import 'package:aman_mobile/src/features/quran/data/data_sources/remote/quran_remote_data_source.dart';
import 'package:aman_mobile/src/features/quran/data/models/surah_model.dart';
import 'package:aman_mobile/src/features/quran/domain/repositories/quran_repository.dart';

class QuranRepositoryImpl implements QuranRepository {
  final QuranLocalDataSource quranLocalDataSource;
  final QuranRemoteDataSource quranRemoteDataSource;

  QuranRepositoryImpl({
    required this.quranLocalDataSource,
    required this.quranRemoteDataSource,
  });

  @override
  List<dynamic> fetchAllSurahAndJuz() {
    return quranLocalDataSource.fetchAllSurahAndJuz();
  }

  @override
  Future<List<SurahModel>> fetchWholeQuran() async {
    final surahs = await quranLocalDataSource.fetchWholeQuran();
    if (surahs.isEmpty) {
      return quranRemoteDataSource.fetchWholeQuran();
    }
    log('Surah List From Repository: ${surahs.length}');
    return surahs;
  }

  @override
  Future<List<SurahModel>> fetchTranslatedQuran(String lang) async {
    final surahs = await quranLocalDataSource.fetchTranslatedQuran(lang);
    return surahs;
  }

  @override
  Future<List<SurahModel>> fetchAudioQuran() async {
    final surahs = await quranLocalDataSource.fetchAudioQuran();
    return surahs;
  }
}
