import 'package:aman_mobile/src/core/helper/responsive_helper.dart';
import 'package:aman_mobile/src/core/utils/constants/app_assets.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/features/quran/presentation/controllers/quran_controller.dart';
import 'package:aman_mobile/src/features/quran/presentation/widgets/ayat_tile.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SurahListView extends StatelessWidget {
  const SurahListView({
    super.key,
    this.audio = true,
  });

  final bool audio;

  @override
  Widget build(BuildContext context) {
    final quranCtlr = Get.find<QuranController>();

    return Obx(() {
      final surah = quranCtlr.surah.value;
      final translatedSurah = quranCtlr.translatedSurah.value;
      final transliteratedSurah = quranCtlr.transliteratedSurah.value;
      final audioSurah = quranCtlr.audioSurah.value;
      return ListView.separated(
        itemCount: surah.ayahs.length,
        separatorBuilder: (context, index) =>
            Get.isDarkMode ? dHSeperator : lHSeperator,
        itemBuilder: (context, index) {
          final ayah = surah.ayahs[index];
          final translatedAyah = translatedSurah.ayahs[index];
          final transliteratedAyah = transliteratedSurah.ayahs[index];
          final audioAyah = audioSurah.ayahs[index];
          return Column(
            children: [
              if (surah.number != 1 && surah.number != 9 && index == 0) ...[
                vSpace24,
                buildBismillahText(context),
                vSpace24,
                Get.isDarkMode ? dHSeperator : lHSeperator,
              ],
              AyatTile(
                surahNo: surah.number,
                ayahNo: index + 1,
                arText: ayah.text,
                translatedText: translatedAyah.text,
                transliteratedText: transliteratedAyah.text,
                audioArText: audio ? audioAyah.text : '',
                audio: audio ? audioAyah.audio : '',
              ),
            ],
          );
        },
      );
    });
  }

  SvgPicture buildBismillahText(BuildContext context) {
    double w = ResponsiveHelper.getWidth(context);
    return SvgPicture.asset(
      width: w / 1.5,
      AppAssets.bismillah,
      theme: SvgTheme(
        currentColor: Theme.of(context).textTheme.labelLarge!.color!,
      ),
    );
  }
}
