import 'package:aman_mobile/src/core/router/app_router_constants.dart';
import 'package:aman_mobile/src/features/quran/views/quran_surah_page.dart';
import 'package:get/get.dart';

class AppRouterConfig {
  static final routes = [
    GetPage(
      name: AppRouterConstants.quranSurah,
      page: () => const QuranSurahPage(),
      transition: Transition.fade,
    ),
  ];
}
