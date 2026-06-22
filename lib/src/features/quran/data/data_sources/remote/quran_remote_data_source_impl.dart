import 'dart:developer';

import 'package:aman_mobile/src/core/network/api_constants.dart';
import 'package:aman_mobile/src/features/quran/data/data_sources/remote/quran_remote_data_source.dart';
import 'package:aman_mobile/src/features/quran/data/models/surah_model.dart';
import 'package:dio/dio.dart';

class QuranRemoteDataSourceImpl implements QuranRemoteDataSource {
  final dio = Dio();
  CancelToken? cancelToken;

  @override
  Future<List<SurahModel>> fetchWholeQuran(
    String type,
    String name, {
    bool cancel = false,
  }) async {
    // To cancel API call
    if (cancel && cancelToken != null && !cancelToken!.isCancelled) {
      cancelToken!.cancel('Manually canceled $name');
      log('Download cancelled: $type $name');
      return [];
    }

    var url = '';
    if (type == 'transliteration') {
      url = ApiConstants.quranTransliterationUrl;
    } else {
      url = '${ApiConstants.quranBaseUrl}/quran/$name';
    }
    log('Url: $url');

    cancelToken = CancelToken();
    try {
      final response = await dio.get(url, cancelToken: cancelToken);

      if (response.statusCode == 200) {
        final data = response.data;
        List<dynamic> surahsJson = [];
        if (type == 'transliteration') {
          surahsJson = data;
        } else {
          surahsJson = data['data']['surahs'];
        }
        final surahs = surahsJson.map((s) {
          return SurahModel.fromJson(s);
        }).toList();
        log('Surahs List API: ${surahs.length}');
        return surahs;
      }
    } on DioException catch (e) {
      log('Dio exception on fetching all surahs: ${e.message}');
    } catch (e) {
      log('Error fetching all surahs: $e');
    }
    return [];
  }

  @override
  Future<List<SurahModel>> fetchEnTransliteration() async {
    final url =
        'https://cdn.jsdelivr.net/npm/quran-json@3.1.2/dist/quran_transliteration.json';

    try {
      final response = await dio.get(url);

      if (response.statusCode == 200) {
        final data = response.data;
        final List<dynamic> surahsJson = data['data']['surahs'];
        final surahs = surahsJson.map((s) {
          return SurahModel.fromJson(s);
        }).toList();
        log('Surahs List API: ${surahs.length}');
        return surahs;
      }
    } catch (e) {
      log('Error fetching all surahs: $e');
    }
    return [];
  }
}
