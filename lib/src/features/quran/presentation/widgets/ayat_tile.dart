import 'package:aman_mobile/src/core/common/k_icon_button.dart';
import 'package:aman_mobile/src/core/helper/responsive_helper.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_assets.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/core/utils/constants/app_icons.dart';
import 'package:aman_mobile/src/features/quran/data/data_sources/utils/quran_meta_data.dart';
import 'package:aman_mobile/src/features/quran/presentation/controllers/audio_controller.dart';
import 'package:aman_mobile/src/features/quran/presentation/controllers/quran_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AyatTile extends StatelessWidget {
  const AyatTile({
    super.key,
    this.surahNo = 1,
    this.ayahNo = 1,
    this.audioArText = '',
    required this.arText,
    this.translatedText = '',
    this.audio = '',
  });

  final int surahNo;
  final int ayahNo;
  final String arText;
  final String audioArText;
  final String translatedText;
  final String audio;

  @override
  Widget build(BuildContext context) {
    final audioCtlr = Get.find<AudioController>();
    final quranCtlr = Get.find<QuranController>();
    double w = ResponsiveHelper.getWidth(context);

    return Obx(() {
      bool isPlaying1 = audioCtlr.currentAyah.value == audioArText;
      bool isPlaying2 = audioCtlr.isPlaying.value;
      Color color = isPlaying1 && isPlaying2 ? AppColors.teal : AppColors.white;
      String icon = isPlaying1 && isPlaying2 ? AppIcons.pause : AppIcons.play;
      bool isTranslatedLayout = quranCtlr.isTranslatedLayout.value;

      return AnimatedContainer(
        duration: const Duration(milliseconds: 400),
        color: color,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
              child: Column(
                children: [
                  Align(
                    alignment: Alignment.centerRight,
                    child: buildArText(),
                  ),
                  if (!isTranslatedLayout) vSpace8,
                  if (isTranslatedLayout) ...[
                    vSpace12,
                    buildSubTitle(context),
                    vSpace8,
                    Align(
                      alignment: Alignment.centerLeft,
                      child: SizedBox(
                        width: w / 1.4,
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            translatedText,
                            textDirection:
                                quranCtlr.selectedLangTextDir.value == 'rtl'
                                    ? TextDirection.rtl
                                    : TextDirection.ltr,
                            style: TextStyle(
                              fontSize: quranCtlr.selectedLangFontSize.value,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ]
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(4, 8, 4, 8),
              child: Row(
                children: [
                  KIconButton(
                    icon: icon,
                    color: AppColors.black,
                    iconSize: 22,
                    onPressed: () {
                      audioCtlr.playAudio(arText, audio, ayahNo - 1);
                    },
                  ),
                  const Spacer(),
                  // KIconButton(icon: AppIcons.addFavorite),
                  // KIconButton(icon: AppIcons.repeat),
                ],
              ),
            )
          ],
        ),
      );
    });
  }

  Align buildSubTitle(BuildContext context) {
    String text = 'TRANSLATED';
    final quranCtlr = Get.find<QuranController>();
    if (quranCtlr.selectedTextRecitor.value == 'en.uthmani') {
      text = 'TRANSLITERATION';
    }
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        text,
        style: Theme.of(context)
            .textTheme
            .bodySmall
            ?.copyWith(color: AppColors.lightGreen),
      ),
    );
  }

  RichText buildArText() {
    String? newText;
    if (surahNo != 1 && ayahNo == 1 && arText.contains(bismillahAr)) {
      newText = arText.replaceAll(bismillahAr, '');
    }
    return RichText(
      textDirection: TextDirection.rtl,
      text: TextSpan(
        children: [
          TextSpan(
            text: newText ?? arText,
            style: TextStyle(
              fontSize: 22,
              color: AppColors.black,
              height: 1.5,
            ),
          ),
          WidgetSpan(
            alignment: PlaceholderAlignment.middle,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(4, 0, 4, 0),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Image.asset(
                    AppAssets.quranNumCount,
                    color: AppColors.black,
                    width: 32,
                    height: 32,
                  ),
                  Text(
                    '$ayahNo',
                    style: const TextStyle(fontSize: 10),
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
