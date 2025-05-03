import 'package:aman_mobile/src/features/quran/presentation/controllers/quran_controller.dart';
import 'package:aman_mobile/src/features/quran/presentation/widgets/quran_page_appbar.dart';
import 'package:aman_mobile/src/features/quran/presentation/widgets/quran_surah_juz_tile.dart';
import 'package:aman_mobile/src/core/common/k_circular_loading.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class QuranPage extends StatelessWidget {
  const QuranPage({super.key});

  @override
  Widget build(BuildContext context) {
    final quranCtlr = Get.find<QuranController>();
    final separator = Divider(
      height: 1,
      color: Theme.of(context).colorScheme.outline,
    );

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: const QuranPageAppbar(),
        body: TabBarView(
          children: [
            buildSurahList(separator, quranCtlr),
            buildJuzList(separator, quranCtlr),
          ],
        ),
      ),
    );
  }

  Widget buildSurahList(Widget separator, QuranController quranCtlr) {
    return Obx(() {
      if (quranCtlr.isLoading.value) {
        return const KCircularLoading();
      }
      return ListView.separated(
        padding: const EdgeInsets.fromLTRB(12, 2, 12, 2),
        itemCount: quranCtlr.surahs.length,
        separatorBuilder: (context, index) => separator,
        itemBuilder: (context, index) => SurahJuzTile(
          count: index + 1,
          surah: quranCtlr.surahs[index],
        ),
      );
    });
  }

  Widget buildJuzList(Widget separator, QuranController quranCtlr) {
    return Obx(() {
      if (quranCtlr.isLoading.value) {
        return const KCircularLoading();
      }
      return ListView.separated(
        padding: const EdgeInsets.fromLTRB(12, 2, 12, 2),
        itemCount: quranCtlr.juzs.length,
        separatorBuilder: (context, index) => separator,
        itemBuilder: (context, index) => SurahJuzTile(
          count: index + 1,
          juz: quranCtlr.juzs[index],
        ),
      );
    });
  }
}
