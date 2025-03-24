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
    required String recitor,
  }) async {
    // Getting data from local
    log('On Fetch $type $recitor');
    final surahs = await quranLocalDataSource.fetchWholeQuran(type, recitor);
    // Checking if its empty and calling api and saving
    if (surahs.isEmpty) {
      final quran = await quranRemoteDataSource.fetchWholeQuran(type, recitor);
      quranLocalDataSource.saveWholeQuran(type, recitor, quran);
      log('Fetched $type $recitor Quran From API: ${quran.length}');
      return quran;
    } else {
      log('Fetched $type $recitor Quran From Local: ${surahs.length}');
    }
    return surahs;
  }

  @override
  Future<List<String>> getSavedRecitors() async {
    return await quranLocalDataSource.getSavedRecitors();
  }

  @override
  Future<dynamic> getSavedSettings() async {
    return await quranLocalDataSource.getSavedSettings();
  }

  @override
  Future<void> saveSettings({
    required bool translation,
    required String textRecitor,
    required String audioRecitor,
    required double fontSize,
    required String textDir,
  }) async {
    await quranLocalDataSource.saveSettings(
      translation: translation,
      textRecitor: textRecitor,
      audioRecitor: audioRecitor,
      fontSize: fontSize,
      textDir: textDir,
    );
  }
}
