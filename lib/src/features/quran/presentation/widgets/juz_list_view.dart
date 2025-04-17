import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/features/quran/data/models/surah_model.dart';
import 'package:aman_mobile/src/features/quran/presentation/controllers/quran_controller.dart';
import 'package:aman_mobile/src/features/quran/presentation/widgets/ayat_tile.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class JuzListView extends StatelessWidget {
  const JuzListView({
    super.key,
    required this.currentLastIndex,
  });

  final int currentLastIndex;

  @override
  Widget build(BuildContext context) {
    final quranCtlr = Get.find<QuranController>();

    return Obx(() {
      final juzSurahs = quranCtlr.juzSurahs;
      final translatedJuzSurahs = quranCtlr.translatedJuzSurahs;
      final transliteratedJuzSurahs = quranCtlr.transliteratedJuzSurahs;
      final audioJuzSurahs = quranCtlr.audioJuzSurahs;

      // Calculate total ayahs across all surahs in the juz
      int totalAyahs = 0;
      List<int> ayahsPerSurah = [];

      for (var surah in juzSurahs) {
        totalAyahs += surah.ayahs.length;
        ayahsPerSurah.add(surah.ayahs.length);
      }

      // Calculate which surah and ayah to show based on currentLastIndex
      int currentSurahIndex = 0;
      int currentAyahCount = 0;
      // int remainingAyahs = math.min(currentLastIndex, totalAyahs);
      int remainingAyahs = totalAyahs;

      while (remainingAyahs > 0 && currentSurahIndex < juzSurahs.length) {
        if (remainingAyahs >= ayahsPerSurah[currentSurahIndex]) {
          remainingAyahs -= ayahsPerSurah[currentSurahIndex];
          currentSurahIndex++;
        } else {
          currentAyahCount = remainingAyahs;
          break;
        }
      }

      return ListView.builder(
        // shrinkWrap: true,
        // physics: const NeverScrollableScrollPhysics(),
        itemCount: currentSurahIndex + (currentAyahCount > 0 ? 1 : 0),
        itemBuilder: (context, surahIndex) {
          final juzSurah = juzSurahs[surahIndex];
          final translatedJuzSurah = translatedJuzSurahs[surahIndex];
          final transliteratedJuzSurah = transliteratedJuzSurahs[surahIndex];
          final audioJuzSurah = audioJuzSurahs[surahIndex];

          // Calculate how many ayahs to show for this surah
          int ayahsToShow = surahIndex < currentSurahIndex
              ? juzSurah.ayahs.length
              : currentAyahCount;

          return Column(
            children: [
              buildSurahNameCard(juzSurah, context),
              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: ayahsToShow,
                separatorBuilder: (context, index) =>
                    Get.isDarkMode ? dHSeperator : lHSeperator,
                itemBuilder: (context, ayahIndex) {
                  final ayah = juzSurah.ayahs[ayahIndex];
                  final translatedAyah = translatedJuzSurah.ayahs[ayahIndex];
                  final transliteratedAyah =
                      transliteratedJuzSurah.ayahs[ayahIndex];
                  final audioAyah = audioJuzSurah.ayahs[ayahIndex];

                  return AyatTile(
                    surahNo: juzSurah.number,
                    ayahNo: ayahIndex + 1,
                    arText: ayah.text,
                    translatedText: translatedAyah.text,
                    transliteratedText: transliteratedAyah.text,
                    audioArText: audioAyah.text,
                    audio: audioAyah.audio,
                  );
                },
              ),
            ],
          );
        },
      );
    });
  }

  Container buildSurahNameCard(SurahModel juzSurah, BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.all(12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: AppColors.lightGreen.withValues(alpha: 0.4),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                juzSurah.enName,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              vSpace2,
              Text(
                '${juzSurah.enNameTranslation} (${juzSurah.number})',
                style: Theme.of(context)
                    .textTheme
                    .bodyMedium
                    ?.copyWith(color: AppColors.lightGreen),
              ),
            ],
          ),
          Text(
            '${juzSurah.ayahs.length} Ayahs',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }
}
