import 'dart:math' as math;

import 'package:aman_mobile/src/core/utils/constants/app_assets.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/features/quran/presentation/controllers/quran_controller.dart';
import 'package:aman_mobile/src/features/quran/presentation/widgets/ayat_tile.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconify_flutter/iconify_flutter.dart';

class SurahListView extends StatelessWidget {
  const SurahListView({
    super.key,
    required this.currentLastIndex,
  });

  final int currentLastIndex;

  @override
  Widget build(BuildContext context) {
    final quranCtlr = Get.find<QuranController>();

    return Obx(() {
      final surah = quranCtlr.surah.value;
      final translatedSurah = quranCtlr.translatedSurah.value;
      final audioSurah = quranCtlr.audioSurah.value;
      return Column(
        children: [
          if (surah.number != 1 && surah.number != 9) ...[
            vSpace24,
            Iconify(AppAssets.bismillah, size: 28),
            vSpace24,
            separator3,
          ],
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: math.min(currentLastIndex, surah.ayahs.length),
            separatorBuilder: (context, index) => separator3,
            itemBuilder: (context, index) {
              final ayah = surah.ayahs[index];
              final translatedAyah = translatedSurah.ayahs[index];
              final audioAyah = audioSurah.ayahs[index];
              return AyatTile(
                surahNo: surah.number,
                ayahNo: index + 1,
                arText: ayah.text,
                translatedText: translatedAyah.text,
                audioArText: audioAyah.text,
                audio: audioAyah.audio,
              );
            },
          ),
        ],
      );
    });
  }
}
