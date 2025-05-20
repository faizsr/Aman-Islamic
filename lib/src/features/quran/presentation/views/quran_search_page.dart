import 'package:aman_mobile/src/core/common/custom_appbar.dart';
import 'package:aman_mobile/src/core/common/k_circular_loading.dart';
import 'package:aman_mobile/src/core/common/k_search_field.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/features/quran/presentation/controllers/quran_controller.dart';
import 'package:aman_mobile/src/features/quran/presentation/widgets/quran_surah_juz_tile.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class QuranSearchPage extends StatefulWidget {
  const QuranSearchPage({super.key});

  @override
  State<QuranSearchPage> createState() => _QuranSearchPageState();
}

class _QuranSearchPageState extends State<QuranSearchPage> {
  final searchCtlr = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final quranCtlr = Get.find<QuranController>();
    final separator = Divider(
      height: 1,
      color: Theme.of(context).colorScheme.outline,
    );

    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        appBar: CustomAppbar(
          title: '',
          border: false,
          bgColor: Theme.of(context).primaryColor,
        ),
        body: ListView(
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(16, 0, 16, 20),
              child: KSearchField(
                controller: searchCtlr,
                onChanged: quranCtlr.searchSurah,
              ),
            ),
            separator,
            Obx(() {
              if (quranCtlr.isLoading.value) {
                return Padding(
                  padding: EdgeInsets.only(top: 24),
                  child: const KCircularLoading(),
                );
              }
              if (quranCtlr.searchQuery.value.isEmpty) {
                return Padding(
                  padding: EdgeInsets.only(top: 24),
                  child: Center(
                    child: Text(
                      'Search by Surah name or number',
                      style: TextStyle(color: AppColors.teal),
                    ),
                  ),
                );
              }
              if (quranCtlr.surahSearchResults.isEmpty) {
                return Padding(
                  padding: EdgeInsets.only(top: 24),
                  child: Center(
                    child: Text(
                      'No Surah Found',
                      style: TextStyle(color: AppColors.teal),
                    ),
                  ),
                );
              }
              return ListView.separated(
                padding: const EdgeInsets.fromLTRB(12, 2, 12, 2),
                itemCount: quranCtlr.surahSearchResults.length,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                separatorBuilder: (context, index) => separator,
                itemBuilder: (context, index) => SurahJuzTile(
                  count: quranCtlr.surahSearchResults[index].number,
                  surah: quranCtlr.surahSearchResults[index],
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
