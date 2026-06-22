import 'dart:developer';

import 'package:aman_mobile/src/features/home/domain/usecases/add_to_calendar_usecase.dart';
import 'package:aman_mobile/src/features/quran/data/data_sources/utils/quran_meta_data.dart';
import 'package:aman_mobile/src/features/quran/data/models/juz_model.dart';
import 'package:aman_mobile/src/features/quran/data/models/quran_settings_model.dart';
import 'package:aman_mobile/src/features/quran/data/models/surah_model.dart';
import 'package:aman_mobile/src/features/quran/domain/usecases/fetch_all_juz_usecase.dart';
import 'package:aman_mobile/src/features/quran/domain/usecases/fetch_all_surah_usecase.dart';
import 'package:aman_mobile/src/features/quran/domain/usecases/fetch_quran_settings_usecase.dart';
import 'package:aman_mobile/src/features/quran/domain/usecases/fetch_saved_recitors_usecase.dart';
import 'package:aman_mobile/src/features/quran/domain/usecases/fetch_whole_quran_usecase.dart';
import 'package:aman_mobile/src/features/quran/domain/usecases/save_quran_settings_usecase.dart';
import 'package:get/get.dart';

class QuranController extends GetxController {
  final FetchAllJuzUsecase fetchAllJuzUsecase;
  final FetchAllSurahUsecase fetchAllSurahUsecase;
  final FetchWholeQuranUsecase fetchWholeQuranUsecase;
  final AddToCalendarUsecase addToCalendarUsecase;
  final FetchSavedLangsUsecase fetchSavedLangsUsecase;
  final FetchQuranSettingsUsecase fetchQuranSettingsUsecase;
  final SaveQuranSettingsUsecase saveQuranSettingsUsecase;

  QuranController({
    required this.fetchAllJuzUsecase,
    required this.fetchAllSurahUsecase,
    required this.fetchWholeQuranUsecase,
    required this.addToCalendarUsecase,
    required this.fetchSavedLangsUsecase,
    required this.fetchQuranSettingsUsecase,
    required this.saveQuranSettingsUsecase,
  });

  @override
  void onInit() async {
    fetchSettings();
    fetchAllSurahAndJuz();
    fetchWholeQuran();
    fetchSavedRecitors();
    super.onInit();
  }

  RxBool isJuz = RxBool(false);

  RxList<SurahModel> surahs = <SurahModel>[].obs;
  RxList<SurahModel> surahSearchResults = <SurahModel>[].obs;
  RxList<JuzModel> juzs = <JuzModel>[].obs;
  RxList<SurahModel> quran = <SurahModel>[].obs;
  RxList<SurahModel> translatedQuran = <SurahModel>[].obs;
  RxList<SurahModel> transliteratedQuran = <SurahModel>[].obs;
  RxList<SurahModel> audioQuran = <SurahModel>[].obs;
  Rx<SurahModel> surah = SurahModel().obs;
  Rx<SurahModel> translatedSurah = SurahModel().obs;
  Rx<SurahModel> transliteratedSurah = SurahModel().obs;
  Rx<SurahModel> audioSurah = SurahModel().obs;

  RxList<SurahModel> juzSurahs = RxList<SurahModel>([]);
  RxList<SurahModel> translatedJuzSurahs = RxList<SurahModel>([]);
  RxList<SurahModel> transliteratedJuzSurahs = RxList<SurahModel>([]);
  RxList<SurahModel> audioJuzSurahs = RxList<SurahModel>([]);

  RxList<String> quranRecitorList = RxList<String>([]);

  Rx<QuranSettings> quranSettings = QuranSettings().obs;

  RxString selectedTransliteratedRecitor = RxString('en.uthmani');
  RxString selectedAudioRecitorName = RxString('Adbul Rahman Al Sudais');

  RxInt currentSurahNo = RxInt(1);
  RxInt currentJuzNo = RxInt(1);

  RxString searchQuery = RxString('');

  void fetchAllSurahAndJuz() {
    juzs.value = fetchAllJuzUsecase.call();
    surahs.value = fetchAllSurahUsecase.call();
  }

  void searchSurah(String query) {
    searchQuery.value = query;

    if (query.isEmpty) {
      surahSearchResults.clear();
    } else {
      final lowerQuery = query.toLowerCase();
      surahSearchResults.value = surahs.where((surah) {
        return surah.enName.toLowerCase().contains(lowerQuery) ||
            surah.enNameTranslation.toLowerCase().contains(lowerQuery) ||
            surah.arName.toLowerCase().contains(lowerQuery) ||
            surah.number.toString().contains(lowerQuery);
      }).toList();
    }
  }

  RxBool isLoading = RxBool(false);
  RxList<String> downloadingRecitor = <String>[].obs;

  Future<void> fetchWholeQuran() async {
    isLoading(true);
    quran.value = await fetchWholeQuranUsecase.call(
      type: 'text',
      recitor: 'quran-simple',
    );
    translatedQuran.value = await fetchWholeQuranUsecase.call(
      type: 'text',
      recitor: quranSettings.value.textRecitor,
    );
    transliteratedQuran.value = await fetchWholeQuranUsecase.call(
      type: 'transliteration',
      recitor: selectedTransliteratedRecitor.value,
    );
    audioQuran.value = await fetchWholeQuranUsecase.call(
      type: 'audio',
      recitor: quranSettings.value.audioRecitor,
    );
    isLoading(false);
  }

  Future<void> downloadTranslation(String recitor) async {
    downloadingRecitor.add(recitor);
    final result = await fetchWholeQuranUsecase.call(
      type: 'text',
      recitor: recitor,
    );
    if (result.isNotEmpty) quranRecitorList.add(recitor);
    downloadingRecitor.remove(recitor);
  }

  Future<void> downloadAudio(String recitor) async {
    downloadingRecitor.add(recitor);
    final result = await fetchWholeQuranUsecase.call(
      type: 'audio',
      recitor: recitor,
    );
    if (result.isNotEmpty) quranRecitorList.add(recitor);
    downloadingRecitor.remove(recitor);
  }

  Future<void> cancelDownload(String recitor) async {
    downloadingRecitor.remove(recitor);
    await fetchWholeQuranUsecase.call(
      type: 'audio',
      recitor: recitor,
      cancel: true,
    );
    if (quranRecitorList.contains(recitor)) {
      quranRecitorList.remove(recitor);
    }
  }

  Future<void> selectTranslation(
    String recitor,
    double fontsize,
    String textDir,
  ) async {
    translatedQuran.value = await fetchWholeQuranUsecase.call(
      type: 'text',
      recitor: recitor,
    );

    quranSettings.value.translatedTextFontSize = fontsize;
    quranSettings.value.translatedTextDir = textDir;
    if (!isJuz.value) fetchSurahByNumber(currentSurahNo.value);
    if (isJuz.value) fetchJuzByNumber(currentJuzNo.value);
    saveSettings(textRecitor: recitor, fontSize: fontsize, textDir: textDir);
  }

  Future<void> selectAudio(String recitor, String name) async {
    audioQuran.value = await fetchWholeQuranUsecase.call(
      type: 'audio',
      recitor: recitor,
    );
    quranSettings.value.audioRecitor = recitor;
    int index = (QuranData.settingsData['audioRecitorIdentifiers'] as List)
        .indexWhere((e) => e == quranSettings.value.audioRecitor);
    quranSettings.value.audioRecitorName =
        QuranData.settingsData['audioRecitorNames'][index];
    if (!isJuz.value) fetchSurahByNumber(currentSurahNo.value);
    if (isJuz.value) fetchJuzByNumber(currentJuzNo.value);
    saveSettings(audioRecitor: recitor);
  }

  void fetchSurahByNumber(int number) async {
    isJuz(false);
    surah.value = quran.firstWhere((surah) => surah.number == number);
    currentSurahNo.value = surah.value.number;
    translatedSurah.value = translatedQuran.firstWhere(
      (surah) => surah.number == number,
    );
    transliteratedSurah.value = transliteratedQuran.firstWhere(
      (surah) => surah.number == number,
    );
    audioSurah.value = audioQuran.firstWhere((surah) => surah.number == number);
  }

  void fetchJuzByNumber(int number) async {
    // Clearing previous data on each Juz
    juzSurahs.clear();
    translatedJuzSurahs.clear();
    transliteratedJuzSurahs.clear();
    audioJuzSurahs.clear();
    currentJuzNo(number);
    isJuz(true);
    // Get current and next juz to determine the range
    final currentJuz = juzs[number];
    final nextJuz = number + 1 < juzs.length ? juzs[number + 1] : null;

    // Starting point
    final startSurah = currentJuz.surah;
    final startAyah = currentJuz.ayah;

    // Ending point
    final endSurah = nextJuz?.surah ?? quran.last.number;
    final endAyah = nextJuz?.ayah ?? quran.last.ayahs.last.numberInSurah;

    // Extracting all Surahs of Juz
    for (var surah in quran) {
      if (surah.number >= startSurah && surah.number <= endSurah) {
        var surahCopy = SurahModel.fromJson(surah.toMap());
        surahCopy = _getAyahs(
          surah: surah,
          surahCopy: surahCopy,
          startSurah: startSurah,
          endSurah: endSurah,
          startAyah: startAyah,
          endAyah: endAyah,
        );
        if (surahCopy.ayahs.isNotEmpty) juzSurahs.add(surahCopy);
      }
    }
    // Extracting all Translated Surahs of Juz
    for (var surah in translatedQuran) {
      if (surah.number >= startSurah && surah.number <= endSurah) {
        var surahCopy = SurahModel.fromJson(surah.toMap());
        surahCopy = _getAyahs(
          surah: surah,
          surahCopy: surahCopy,
          startSurah: startSurah,
          endSurah: endSurah,
          startAyah: startAyah,
          endAyah: endAyah,
        );
        if (surahCopy.ayahs.isNotEmpty) translatedJuzSurahs.add(surahCopy);
      }
    }
    // Extracting all Transliterated Surahs of Juz
    for (var surah in transliteratedQuran) {
      if (surah.number >= startSurah && surah.number <= endSurah) {
        var surahCopy = SurahModel.fromJson(surah.toMap());
        surahCopy = _getAyahs(
          surah: surah,
          surahCopy: surahCopy,
          startSurah: startSurah,
          endSurah: endSurah,
          startAyah: startAyah,
          endAyah: endAyah,
        );
        if (surahCopy.ayahs.isNotEmpty) transliteratedJuzSurahs.add(surahCopy);
      }
    }
    // Extracting all Audio Surahs of Juz
    for (var surah in audioQuran) {
      if (surah.number >= startSurah && surah.number <= endSurah) {
        var surahCopy = SurahModel.fromJson(surah.toMap());
        surahCopy = _getAyahs(
          surah: surah,
          surahCopy: surahCopy,
          startSurah: startSurah,
          endSurah: endSurah,
          startAyah: startAyah,
          endAyah: endAyah,
        );
        if (surahCopy.ayahs.isNotEmpty) audioJuzSurahs.add(surahCopy);
      }
    }
  }

  SurahModel _getAyahs({
    required SurahModel surah,
    required SurahModel surahCopy,
    required int startSurah,
    required int endSurah,
    required int startAyah,
    required int endAyah,
  }) {
    for (var ayah in surah.ayahs) {
      bool shouldInclude = false;

      if (surah.number == startSurah && surah.number == endSurah) {
        shouldInclude =
            ayah.numberInSurah >= startAyah && ayah.numberInSurah < endAyah;
      } else if (surah.number == startSurah) {
        shouldInclude = ayah.numberInSurah >= startAyah;
      } else if (surah.number == endSurah) {
        shouldInclude = ayah.numberInSurah < endAyah;
      } else {
        shouldInclude = true;
      }

      if (shouldInclude) surahCopy.ayahs.add(ayah);
    }
    return surahCopy;
  }

  void saveDuration(DateTime startTime, DateTime endTime) async {
    final now = DateTime.now();
    final createdAt = DateTime.utc(now.year, now.month, now.day, 0, 0, 0, 0, 0);
    final startUtc = DateTime.utc(
      startTime.year,
      startTime.month,
      startTime.day,
      startTime.hour,
      startTime.minute,
      startTime.second,
    );
    final endUtc = DateTime.utc(
      endTime.year,
      endTime.month,
      endTime.day,
      endTime.hour,
      endTime.minute,
      endTime.second,
    );
    final difference = endTime.difference(startTime);
    final seconds = difference.inSeconds;

    if (seconds >= 5) {
      final requestData = {
        'quran': true,
        'startDate': '$startUtc',
        'endDate': '$endUtc',
        'createdAt': '$createdAt',
      };
      log('Request Data: $requestData');
      await addToCalendarUsecase.call(requestData);
    }
  }

  void fetchSavedRecitors() async {
    final result = await fetchSavedLangsUsecase.call();
    if (result.isNotEmpty) quranRecitorList.value = result.toSet().toList();
    log('Quran Lang List: $quranRecitorList');
  }

  void saveSettings({
    String? layout,
    String? lang,
    String? textRecitor,
    double? fontSize,
    double? arFontSize,
    double? enFontSize,
    String? textDir,
    String? audioRecitor,
  }) async {
    final updatedSettings = quranSettings.value.copyWith(
      layout: layout,
      textRecitor: textRecitor,
      audioRecitor: audioRecitor,
      translatedTextFontSize: fontSize,
      translatedTextDir: textDir,
      arTextFontSize: arFontSize,
      enTextFontSize: enFontSize,
    );
    quranSettings.value = updatedSettings;
    await saveQuranSettingsUsecase.call(quranSettings.value);
    fetchSettings();
  }

  void fetchSettings() async {
    final result = await fetchQuranSettingsUsecase.call();
    if (result != null) {
      quranSettings.value = result;
      // finding audio recitor name from DB
      int index = (QuranData.settingsData['audioRecitorIdentifiers'] as List)
          .indexWhere((e) => e == result.audioRecitor);
      selectedAudioRecitorName.value =
          QuranData.settingsData['audioRecitorNames'][index];
    }
    log('Settings: ${quranSettings.value.toMap()}');
  }
}
