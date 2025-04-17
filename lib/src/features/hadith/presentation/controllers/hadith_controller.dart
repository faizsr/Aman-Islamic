import 'dart:developer';

import 'package:aman_mobile/src/core/utils/constants/app_assets.dart';
import 'package:aman_mobile/src/features/hadith/data/models/hadith_book_model.dart';
import 'package:aman_mobile/src/features/hadith/data/models/hadith_chapter_model.dart';
import 'package:aman_mobile/src/features/hadith/data/models/hadith_model.dart';
import 'package:aman_mobile/src/features/hadith/domain/usecases/fetch_all_hadith_books_usecase.dart';
import 'package:aman_mobile/src/features/hadith/domain/usecases/fetch_all_hadith_chapters_usecase.dart';
import 'package:aman_mobile/src/features/hadith/domain/usecases/fetch_all_hadiths_usecase.dart';
import 'package:aman_mobile/src/features/home/domain/usecases/add_to_calendar_usecase.dart';
import 'package:get/get.dart';

class HadithController extends GetxController {
  final FetchAllHadithBooksUsecase fetchAllHadithBooksUsecase;
  final FetchAllHadithChaptersUsecase fetchAllHadithChaptersUsecase;
  final FetchAllHadithsUsecase fetchAllHadithsUsecase;
  final AddToCalendarUsecase addToCalendarUsecase;

  HadithController({
    required this.fetchAllHadithBooksUsecase,
    required this.fetchAllHadithChaptersUsecase,
    required this.fetchAllHadithsUsecase,
    required this.addToCalendarUsecase,
  });

  RxList<HadithBookModel> books = <HadithBookModel>[].obs;
  RxList<HadithChapterModel> chapters = <HadithChapterModel>[].obs;
  RxList<HadithModel> hadiths = <HadithModel>[].obs;

  RxBool isLoading = RxBool(false);
  RxBool isLoading2 = RxBool(false);
  RxBool isLoading3 = RxBool(false);

  List<String> booksCoverImgs = [
    AppAssets.sahihAlBukhari,
    AppAssets.sahihMuslim,
    AppAssets.jamiAtTirmidh,
    AppAssets.sunanAbuDawood,
    AppAssets.sunanIbnEMajah,
    AppAssets.sunanAnNasai,
    AppAssets.mishkatAlMasabih,
    AppAssets.musnadAhmad,
    AppAssets.alSilsilaSahiha
  ];

  @override
  void onInit() {
    fetchAllBooks();
    super.onInit();
  }

  void fetchAllBooks() async {
    if (books.isEmpty) {
      isLoading(true);
      final result = await fetchAllHadithBooksUsecase.call();
      log('Books Length: ${result.length}');
      if (result.isNotEmpty) books.value = result;
    }

    isLoading(false);
  }

  void fetchAllChapters(String book) async {
    isLoading2(true);
    final result = await fetchAllHadithChaptersUsecase.call(book);
    log('Chapters: ${result.length}');
    if (result.isNotEmpty) chapters.value = result;
    isLoading2(false);
  }

  void fetchAllHadiths(String book, String chapter) async {
    isLoading3(true);
    final result = await fetchAllHadithsUsecase.call(book, chapter);
    log('Hadiths: ${result.length}');
    if (result.isNotEmpty) {
      hadiths.value = result;
    }
    isLoading3(false);
  }

  void addToCalendar() async {
    final now = DateTime.now();
    final utc = DateTime.utc(now.year, now.month, now.day);
    final requestData = {
      'hadith': true,
      'createdAt': '$utc',
    };
    await addToCalendarUsecase.call(requestData);
  }
}
