import 'dart:developer';

import 'package:aman_mobile/src/core/network/api_constants.dart';
import 'package:aman_mobile/src/features/home/domain/usecases/add_to_calender_usecase.dart';
import 'package:aman_mobile/src/features/quran/data/models/juz_model.dart';
import 'package:aman_mobile/src/features/quran/data/models/surah_model.dart';
import 'package:aman_mobile/src/features/quran/domain/usecases/fetch_all_juz_usecase.dart';
import 'package:aman_mobile/src/features/quran/domain/usecases/fetch_all_surah_usecase.dart';
import 'package:aman_mobile/src/features/quran/domain/usecases/fetch_audio_quran.dart';
import 'package:aman_mobile/src/features/quran/domain/usecases/fetch_translated_quran_usecase.dart';
import 'package:aman_mobile/src/features/quran/domain/usecases/fetch_whole_quran_usecase.dart';
import 'package:get/get.dart';

class QuranController extends GetxController {
  final FetchAllJuzUsecase fetchAllJuzUsecase;
  final FetchAllSurahUsecase fetchAllSurahUsecase;
  final FetchWholeQuranUsecase fetchWholeQuranUsecase;
  final FetchTranslatedQuranUsecase fetchTranslatedQuranUsecase;
  final FetchAudioQuran fetchAudioQuran;
  final AddToCalenderUsecase addToCalenderUsecase;

  QuranController({
    required this.fetchAllJuzUsecase,
    required this.fetchAllSurahUsecase,
    required this.fetchWholeQuranUsecase,
    required this.fetchTranslatedQuranUsecase,
    required this.fetchAudioQuran,
    required this.addToCalenderUsecase,
  });

  @override
  void onInit() async {
    fetchAllSurahAndJuz();
    await fetchWholeQuran();
    super.onInit();
  }

  RxBool isJuz = RxBool(false);

  RxList<SurahModel> surahs = <SurahModel>[].obs;
  RxList<JuzModel> juzs = <JuzModel>[].obs;
  RxList<SurahModel> quran = <SurahModel>[].obs;
  RxList<SurahModel> translatedQuran = <SurahModel>[].obs;
  RxList<SurahModel> audioQuran = <SurahModel>[].obs;
  Rx<SurahModel> surah = SurahModel().obs;
  Rx<SurahModel> translatedSurah = SurahModel().obs;
  Rx<SurahModel> audioSurah = SurahModel().obs;

  RxList<SurahModel> juzSurahs = RxList<SurahModel>([]);
  RxList<SurahModel> translatedJuzSurahs = RxList<SurahModel>([]);
  RxList<SurahModel> audioJuzSurahs = RxList<SurahModel>([]);

  void fetchAllSurahAndJuz() {
    juzs.value = fetchAllJuzUsecase.call();
    surahs.value = fetchAllSurahUsecase.call();
  }

  RxBool isLoading = RxBool(false);

  Future<void> fetchWholeQuran() async {
    isLoading(true);
    quran.value = await fetchWholeQuranUsecase.call(
      type: 'text',
      lang: 'ar',
      recitor: ApiConstants.quranAr,
    );
    translatedQuran.value = await fetchTranslatedQuranUsecase.call(
      type: 'text',
      lang: 'en',
      recitor: ApiConstants.quranEn,
    );
    audioQuran.value = await fetchAudioQuran.call(
      type: 'audio',
      lang: 'ar',
      recitor: ApiConstants.quranArAbdurRahmaanSudais,
    );
    isLoading(false);
  }

  void fetchSurahByNumber(int number) async {
    isJuz(false);
    surah.value = quran.firstWhere((surah) => surah.number == number);
    translatedSurah.value = translatedQuran.firstWhere(
      (surah) => surah.number == number,
    );
    audioSurah.value = audioQuran.firstWhere(
      (surah) => surah.number == number,
    );
  }

  void fetchJuzByNumber(int number) async {
    // Clearing previous data on each Juz
    juzSurahs.clear();
    translatedJuzSurahs.clear();
    audioJuzSurahs.clear();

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
    final startUtc = DateTime.utc(startTime.year, startTime.month,
        startTime.day, startTime.hour, startTime.minute, startTime.second);
    final endUtc = DateTime.utc(endTime.year, endTime.month, endTime.day,
        endTime.hour, endTime.minute, endTime.second);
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
      await addToCalenderUsecase.call(requestData);
    }
  }
}
