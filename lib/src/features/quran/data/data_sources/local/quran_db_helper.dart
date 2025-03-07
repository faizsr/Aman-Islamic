import 'dart:developer';

import 'package:aman_mobile/src/features/quran/data/models/ayah_model.dart';
import 'package:aman_mobile/src/features/quran/data/models/surah_model.dart';
import 'package:hive_ce/hive.dart';

class QuranDbHelper {
  late final Box<List<String>> _quranLangs;
  late final Box _quranSettings;

  final String _quranLangKey = 'quran-langs';
  final String _quranSettingsKey = 'quran-settings';

  Future<void> initDatabase() async {
    try {
      Hive.registerAdapter(SurahModelAdapter());
      Hive.registerAdapter(AyahModelAdapter());
      _quranLangs = await Hive.openBox(_quranLangKey);
      _quranSettings = await Hive.openBox(_quranSettingsKey);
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
      // Saving downloaded lang keys to db
      if (_quranLangs.isOpen) {
        final data = _quranLangs.get(_quranLangKey) ?? [];
        if (data.isNotEmpty) {
          log('Here not empty');
          data.add(lang);
          await _quranLangs.put(_quranLangKey, data);
        } else {
          log('Here empty');
          await _quranLangs.put(_quranLangKey, [lang]);
        }
      }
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

  Future<List<String>> getSavedLangs() async {
    try {
      if (_quranLangs.isOpen && _quranLangs.isNotEmpty) {
        return _quranLangs.get(_quranLangKey) ?? [];
      }
    } catch (e) {
      log('Error in retrieving downloaded lang keys');
    }
    return [];
  }

  Future<void> saveSettings({
    required bool translation,
    required String lang,
    required String textRecitor,
    required String audioRecitor,
    required double fontSize,
    required String textDir,
  }) async {
    try {
      final setting = {
        'lang': lang,
        'translation': translation,
        'textRecitor': textRecitor,
        'audioRecitor': audioRecitor,
        'fontSize': fontSize,
        'textDirection': textDir,
      };
      await _quranSettings.put(_quranSettingsKey, setting);
    } catch (e) {
      log('Error in saving quran settings: $e');
    }
  }

  Future<dynamic> getSavedSettings() async {
    try {
      if (_quranSettings.isOpen && _quranSettings.isNotEmpty) {
        return _quranSettings.get(_quranSettingsKey);
      }
    } catch (e) {
      log('Error in retrieving downloaded lang keys');
    }
    return null;
  }
}
