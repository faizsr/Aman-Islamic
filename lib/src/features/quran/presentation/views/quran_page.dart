import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/features/quran/presentation/widgets/quran_page_appbar.dart';
import 'package:aman_mobile/src/features/quran/presentation/widgets/quran_surah_juz_tile.dart';
import 'package:flutter/material.dart';

class QuranPage extends StatelessWidget {
  const QuranPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: const QuranPageAppbar(),
        body: TabBarView(
          children: [
            buildSurahList(),
            buildJuzList(),
          ],
        ),
      ),
    );
  }

  ListView buildSurahList() {
    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(12, 16, 16, 16),
      itemCount: 114,
      separatorBuilder: (context, index) => Column(
        children: [vSpace16, separator3, vSpace12],
      ),
      itemBuilder: (context, index) => SurahJuzTile(count: index + 1),
    );
  }

  ListView buildJuzList() {
    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(12, 16, 16, 16),
      itemCount: 30,
      separatorBuilder: (context, index) => Column(
        children: [vSpace16, separator3, vSpace12],
      ),
      itemBuilder: (context, index) => SurahJuzTile(
        count: index + 1,
        isJuz: true,
      ),
    );
  }
}
