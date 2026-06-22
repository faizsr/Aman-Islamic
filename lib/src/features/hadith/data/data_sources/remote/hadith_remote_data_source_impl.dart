import 'dart:developer';

import 'package:aman_mobile/src/core/network/api_constants.dart';
import 'package:aman_mobile/src/features/hadith/data/data_sources/remote/hadith_remote_data_source.dart';
import 'package:aman_mobile/src/features/hadith/data/models/hadith_book_model.dart';
import 'package:aman_mobile/src/features/hadith/data/models/hadith_chapter_model.dart';
import 'package:aman_mobile/src/features/hadith/data/models/hadith_model.dart';
import 'package:dio/dio.dart';

class HadithRemoteDataSourceImpl implements HadithRemoteDataSource {
  final dio = Dio();

  @override
  Future<List<HadithBookModel>> fetchAllBooks() async {
    final url = '${ApiConstants.hadithBaseUrl}/books';

    try {
      final response = await dio.get(
        url,
        queryParameters: {'apiKey': ApiConstants.hadithApiKey},
      );

      if (response.statusCode == 200) {
        final data = response.data['books'] as List;
        final books = data.map((e) => HadithBookModel.fromJson(e)).toList();
        return books;
      }
    } catch (e) {
      log('Error in fetch all hadith books $e');
    }
    return [];
  }

  @override
  Future<List<HadithChapterModel>> fetchAllChapters(String book) async {
    final url = '${ApiConstants.hadithBaseUrl}/$book/chapters';

    try {
      final response = await dio.get(
        url,
        queryParameters: {'apiKey': ApiConstants.hadithApiKey},
      );

      if (response.statusCode == 200) {
        final data = response.data['chapters'] as List;
        final chapters = data
            .map((e) => HadithChapterModel.fromJson(e))
            .toList();
        return chapters;
      }
    } catch (e) {
      log('Error in fetch all hadith book chapters $e');
    }
    return [];
  }

  @override
  Future<List<HadithModel>> fetchAllHadiths(String book, String chapter) async {
    final url = '${ApiConstants.hadithBaseUrl}/hadiths';

    try {
      final response = await dio.get(
        url,
        queryParameters: {
          'book': book,
          'chapter': chapter,
          'apiKey': ApiConstants.hadithApiKey,
        },
      );

      if (response.statusCode == 200) {
        final data = response.data['hadiths']['data'] as List;
        final hadiths = data.map((e) => HadithModel.fromJson(e)).toList();
        return hadiths;
      }
    } catch (e) {
      log('Error in fetch all hadith books $e');
    }
    return [];
  }

  @override
  Future<HadithModel?> fetchHadithByNumber(int number) async {
    final url = '${ApiConstants.hadithBaseUrl}/hadiths';

    try {
      final response = await dio.get(
        url,
        queryParameters: {
          'hadithNumber': number,
          'apiKey': ApiConstants.hadithApiKey,
        },
      );

      if (response.statusCode == 200) {
        final data = response.data['hadiths']['data'] as List;
        final hadiths = data.map((e) => HadithModel.fromJson(e)).toList();
        final filtered = hadiths
            .where((h) => h.hadithEn.trim().isNotEmpty)
            .toList();

        if (filtered.isNotEmpty) {
          filtered.sort(
            (a, b) => a.hadithEn.length.compareTo(b.hadithEn.length),
          );
          return filtered.first;
        }
      }
    } catch (e) {
      log('Error in fetch all hadith books $e');
    }
    return null;
  }
}
