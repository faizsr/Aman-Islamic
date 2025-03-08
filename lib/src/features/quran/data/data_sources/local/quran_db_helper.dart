import 'dart:developer';

import 'package:aman_mobile/src/features/quran/data/models/ayah_model.dart';
import 'package:aman_mobile/src/features/quran/data/models/surah_model.dart';
import 'package:hive_ce/hive.dart';

class QuranDbHelper {
  late final Box<List<String>> _quranRecitors;
  late final Box _quranSettings;

  final String _quranRecitorsKey = 'quran-recitors';
  final String _quranSettingsKey = 'quran-settings';

  Future<void> initDatabase() async {
    try {
      Hive.registerAdapter(SurahModelAdapter());
      Hive.registerAdapter(AyahModelAdapter());
      _quranRecitors = await Hive.openBox(_quranRecitorsKey);
      _quranSettings = await Hive.openBox(_quranSettingsKey);
    } catch (e) {
      log('Error in registering adaptors');
    }
  }

  Future<void> saveWholeQuran({
    required String type,
    required String recitor,
    required List<SurahModel> quran,
  }) async {
    final key = 'type_$type-recitor_$recitor';
    log('Key: $key');

    try {
      Box quranBox = await Hive.openBox(key);
      await quranBox.put(key, quran);
      // Saving downloaded lang keys to db
      if (_quranRecitors.isOpen) {
        final data = _quranRecitors.get(_quranRecitorsKey) ?? [];
        if (data.isNotEmpty) {
          data.add(recitor);
          await _quranRecitors.put(_quranRecitorsKey, data);
        } else {
          await _quranRecitors.put(_quranRecitorsKey, [recitor]);
        }
      }
    } catch (e) {
      log('Error in saving quran type $type of recitor $recitor to db: $e');
    }
  }

  Future<List<SurahModel>> getWholeQuran({
    required String type,
    required String recitor,
  }) async {
    try {
      final key = 'type_$type-recitor_$recitor';
      log('Key: $key');

      Box quranBox = await Hive.openBox(key);
      if (quranBox.isOpen && quranBox.isNotEmpty) {
        final data = quranBox.get(key);
        if (data is List) return data.cast<SurahModel>();
      }
    } catch (e) {
      log('Error in retrieving quran type $type of recitor $recitor from db: $e');
    }
    return [];
  }

  Future<List<String>> getSavedRecitors() async {
    try {
      if (_quranRecitors.isOpen && _quranRecitors.isNotEmpty) {
        return _quranRecitors.get(_quranRecitorsKey) ?? [];
      }
    } catch (e) {
      log('Error in retrieving downloaded lang keys');
    }
    return [];
  }

  Future<void> saveSettings({
    required bool translation,
    required String textRecitor,
    required String audioRecitor,
    required double fontSize,
    required String textDir,
  }) async {
    try {
      final setting = {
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
