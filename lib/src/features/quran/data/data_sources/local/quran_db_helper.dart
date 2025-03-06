import 'dart:developer';

import 'package:aman_mobile/src/features/quran/data/models/ayah_model.dart';
import 'package:aman_mobile/src/features/quran/data/models/surah_model.dart';
import 'package:hive_ce/hive.dart';

class QuranDbHelper {
  Future<void> initDatabase() async {
    try {
      Hive.registerAdapter(SurahModelAdapter());
      Hive.registerAdapter(AyahModelAdapter());
    } catch (e) {
      log('Error in registering adaptors');
    }
  }

  Future<void> saveWholeQuran({
    required String type,
    required String lang,
    required List<SurahModel> quran,
  }) async {
    final key = 'type_$type-lang_$lang';
    try {
      Box quranBox = await Hive.openBox(key);
      await quranBox.put(key, quran);
    } catch (e) {
      log('Error in saving quran type $type of lang $lang to db: $e');
    }
  }

  Future<List<SurahModel>> getWholeQuran({
    required String type,
    required String lang,
  }) async {
    try {
      final key = 'type_$type-lang_$lang';
      Box quranBox = await Hive.openBox(key);
      if (quranBox.isOpen && quranBox.isNotEmpty) {
        final data = quranBox.get(key);
        if (data is List) return data.cast<SurahModel>();
      }
    } catch (e) {
      log('Error in retrieving quran type $type of lang $lang from db: $e');
    }
    return [];
  }
}
