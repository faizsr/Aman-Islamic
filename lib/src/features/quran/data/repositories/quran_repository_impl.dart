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
  Future<List<SurahModel>> fetchWholeQuran({
    required String type,
    required String lang,
    String recitor = '',
  }) async {
    // Getting data from local
    final surahs = await quranLocalDataSource.fetchWholeQuran(type, lang);
    // Checking if its empty and calling api and saving
    if (surahs.isEmpty) {
      final quran = await quranRemoteDataSource.fetchWholeQuran(recitor);
      quranLocalDataSource.saveWholeQuran(type, lang, quran);
      log('Fetched Arabic Quran From API: ${quran.length}');
      return quran;
    } else {
      log('Fetched Arabic Quran From Local: ${surahs.length}');
    }
    return surahs;
  }

  @override
  Future<List<SurahModel>> fetchTranslatedQuran({
    required String type,
    required String lang,
    String recitor = '',
  }) async {
    // Getting data from local
    final surahs = await quranLocalDataSource.fetchWholeQuran(type, lang);
    // Checking if its empty and calling api and saving
    if (surahs.isEmpty) {
      final quran = await quranRemoteDataSource.fetchWholeQuran(recitor);
      quranLocalDataSource.saveWholeQuran(type, lang, quran);
      log('Fetched Translated Quran From API: ${quran.length}');
      return quran;
    } else {
      log('Fetched Translated Quran From Local: ${surahs.length}');
    }
    return surahs;
  }

  @override
  Future<List<SurahModel>> fetchAudioQuran({
    required String type,
    required String lang,
    String recitor = '',
  }) async {
    // Getting data from local
    final surahs = await quranLocalDataSource.fetchWholeQuran(type, lang);
    // Checking if its empty and calling api and saving
    if (surahs.isEmpty) {
      final quran = await quranRemoteDataSource.fetchWholeQuran(recitor);
      quranLocalDataSource.saveWholeQuran(type, lang, quran);
      log('Fetched Audio Quran From API: ${quran.length}');
      return quran;
    } else {
      log('Fetched Audio Quran From Local: ${surahs.length}');
    }
    return surahs;
  }
}
