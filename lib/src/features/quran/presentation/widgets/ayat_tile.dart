import 'package:aman_mobile/src/core/common/k_icon_button.dart';
import 'package:aman_mobile/src/core/helper/responsive_helper.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_assets.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/core/utils/constants/app_icons.dart';
import 'package:aman_mobile/src/features/quran/data/data_sources/utils/quran_meta_data.dart';
import 'package:aman_mobile/src/features/quran/data/models/quran_settings_model.dart';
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
    this.transliteratedText = '',
    this.audio = '',
  });

  final int surahNo;
  final int ayahNo;
  final String arText;
  final String audioArText;
  final String translatedText;
  final String transliteratedText;
  final String audio;

  @override
  Widget build(BuildContext context) {
    final audioCtlr = Get.find<AudioController>();
    final quranCtlr = Get.find<QuranController>();
    double w = ResponsiveHelper.getWidth(context);

    return Obx(() {
      bool isPlaying1 = audioCtlr.currentAyah.value == audioArText;
      bool isPlaying2 = audioCtlr.isPlaying.value;
      Color color = isPlaying1 && isPlaying2
          ? AppColors.teal
          : Theme.of(context).primaryColor;
      String icon = isPlaying1 && isPlaying2 ? AppIcons.pause : AppIcons.play;

      QuranSettings quranSettings = quranCtlr.quranSettings.value;
      String layout = quranSettings.layout;
      String translatedTextDir = quranSettings.translatedTextDir;
      double translatedFontSize = quranSettings.translatedTextFontSize;
      double transliteratedFontSize = quranSettings.enTextFontSize;
      double arFontSize = quranSettings.arTextFontSize;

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
                    child: buildArText(context: context, fontSize: arFontSize),
                  ),
                  if (layout == 'with_transliteration' || layout == 'all') ...[
                    vSpace16,
                    buildSubTitle(context, 'TRANSLITERATED'),
                    vSpace8,
                    Align(
                      alignment: Alignment.centerLeft,
                      child: SizedBox(
                        width: w / 1.4,
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            transliteratedText,
                            style: TextStyle(fontSize: transliteratedFontSize),
                          ),
                        ),
                      ),
                    ),
                  ],
                  if (layout == 'with_translation' || layout == 'all') ...[
                    vSpace16,
                    buildSubTitle(context, 'TRANSLATED'),
                    vSpace8,
                    Align(
                      alignment: Alignment.centerLeft,
                      child: SizedBox(
                        width: w / 1.4,
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            translatedText,
                            textDirection: translatedTextDir == 'rtl'
                                ? TextDirection.rtl
                                : TextDirection.ltr,
                            style: TextStyle(fontSize: translatedFontSize),
                          ),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
            if (audio.isNotEmpty)
              Padding(
                padding: const EdgeInsets.fromLTRB(4, 8, 4, 8),
                child: Row(
                  children: [
                    KIconButton(
                      icon: icon,
                      iconSize: 22,
                      color: Theme.of(context).textTheme.labelLarge!.color,
                      onPressed: () {
                        audioCtlr.playAudio(arText, audio, ayahNo - 1);
                      },
                    ),
                    const Spacer(),
                    // KIconButton(icon: AppIcons.addFavorite),
                    // KIconButton(icon: AppIcons.repeat),
                  ],
                ),
              ),
            if (audio.isEmpty) vSpace16,
          ],
        ),
      );
    });
  }

  Align buildSubTitle(BuildContext context, String text) {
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

  RichText buildArText({
    required BuildContext context,
    required double fontSize,
  }) {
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
              fontSize: fontSize,
              height: 1.5,
              color: Theme.of(context).textTheme.labelLarge!.color,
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
                    width: 32,
                    height: 32,
                    color: Theme.of(context).textTheme.labelLarge!.color,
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
