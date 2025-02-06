import 'dart:developer';

import 'package:aman_mobile/src/core/network/network_constants.dart';
import 'package:aman_mobile/src/features/quran/data/data_sources/local/database_helper.dart';
import 'package:aman_mobile/src/features/quran/data/data_sources/remote/quran_remote_data_source.dart';
import 'package:aman_mobile/src/features/quran/data/models/surah_model.dart';
import 'package:dio/dio.dart';

class QuranRemoteDataSourceImpl implements QuranRemoteDataSource {
  final dio = Dio();

  @override
  Future<List<SurahModel>> fetchWholeQuran() async {
    final url = '${NetworkConstants.quranBaseUrl}/quran/quran-uthmani';

    try {
      final response = await dio.get(url);

      if (response.statusCode == 200) {
        final data = response.data;
        final List<dynamic> surahsJson = data['data']['surahs'];
        final surahs = surahsJson.map((s) {
          return SurahModel.fromJson(s);
        }).toList();

        for (var surah in surahs) {
          await DatabaseHelper().insertSurah(surah);
        }
        log('Surahs List API: ${surahs.length}');
        return surahs;
      }
    } catch (e) {
      log('Error fetching all surahs: $e');
    }
    return [];
  }
}
