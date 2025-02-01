import 'package:aman_mobile/src/features/quran/data/models/juz_model.dart';
import 'package:aman_mobile/src/features/quran/data/models/surah_model.dart';
import 'package:aman_mobile/src/features/quran/domain/usecases/fetch_all_juz_usecase.dart';
import 'package:aman_mobile/src/features/quran/domain/usecases/fetch_all_surah_usecase.dart';
import 'package:get/get.dart';

class QuranController extends GetxController {
  final FetchAllJuzUsecase fetchAllJuzUsecase;
  final FetchAllSurahUsecase fetchAllSurahUsecase;

  QuranController({
    required this.fetchAllJuzUsecase,
    required this.fetchAllSurahUsecase,
  });

  @override
  void onInit() {
    fetchAllSurahAndJuz();
    super.onInit();
  }

  RxList<SurahModel> surahs = <SurahModel>[].obs;
  RxList<JuzModel> juzs = <JuzModel>[].obs;

  void fetchAllSurahAndJuz() {
    juzs.value = fetchAllJuzUsecase.call();
    surahs.value = fetchAllSurahUsecase.call();
  }
}
