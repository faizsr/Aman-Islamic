import 'package:aman_mobile/src/core/common/k_circular_loading.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/features/quran/presentation/controllers/quran_controller.dart';
import 'package:aman_mobile/src/features/quran/presentation/widgets/quran_page_appbar.dart';
import 'package:aman_mobile/src/features/quran/presentation/widgets/quran_surah_juz_tile.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class QuranPage extends StatelessWidget {
  const QuranPage({super.key});

  @override
  Widget build(BuildContext context) {
    final quranCtlr = Get.find<QuranController>();

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: const QuranPageAppbar(),
        body: TabBarView(
          children: [
            buildSurahList(quranCtlr),
            buildJuzList(quranCtlr),
          ],
        ),
      ),
    );
  }

  Widget buildSurahList(QuranController quranCtlr) {
    return Obx(() {
      if (quranCtlr.isLoading.value) {
        return const KCircularLoading();
      }
      return ListView.separated(
        padding: const EdgeInsets.fromLTRB(12, 2, 12, 2),
        itemCount: quranCtlr.surahs.length,
        separatorBuilder: (context, index) => Column(
          children: [Get.isDarkMode ? dHSeperator : lHSeperator],
        ),
        itemBuilder: (context, index) => SurahJuzTile(
          count: index + 1,
          surah: quranCtlr.surahs[index],
        ),
      );
    });
  }

  Widget buildJuzList(QuranController quranCtlr) {
    return Obx(() {
      if (quranCtlr.isLoading.value) {
        return const KCircularLoading();
      }
      return ListView.separated(
        padding: const EdgeInsets.fromLTRB(12, 2, 12, 2),
        itemCount: quranCtlr.juzs.length,
        separatorBuilder: (context, index) => Column(
          children: [Get.isDarkMode ? dHSeperator : lHSeperator],
        ),
        itemBuilder: (context, index) => SurahJuzTile(
          count: index + 1,
          juz: quranCtlr.juzs[index],
        ),
      );
    });
  }
}
