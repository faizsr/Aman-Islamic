import 'dart:developer';

import 'package:aman_mobile/src/core/common/k_circular_loading.dart';
import 'package:aman_mobile/src/core/common/k_icon_button.dart';
import 'package:aman_mobile/src/core/helper/responsive_helper.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/styles/app_textstyles.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/core/utils/constants/app_icons.dart';
import 'package:aman_mobile/src/features/quran/data/data_sources/utils/quran_meta_data.dart';
import 'package:aman_mobile/src/features/quran/presentation/controllers/audio_controller.dart';
import 'package:aman_mobile/src/features/quran/presentation/controllers/quran_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconify_flutter/iconify_flutter.dart';

class AudioRecitorsWidget extends StatelessWidget {
  const AudioRecitorsWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final recitorImgList = QuranData.settingsData['audioRecitorImages'];
    final recitorNameList = QuranData.settingsData['audioRecitorNames'];
    final recitorIdentifierList =
        QuranData.settingsData['audioRecitorIdentifiers'];

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 4, 8, 4),
          child: Row(
            children: [
              Text(
                'Audio',
                style: AppTextstyles.subTitleLg.copyWith(
                  color: Theme.of(context).textTheme.labelLarge!.color,
                ),
              ),
              const Spacer(),
              KIconButton(
                icon: AppIcons.close,
                iconSize: 30,
                color: Theme.of(context).textTheme.labelLarge!.color,
                onPressed: () => Get.back(),
              )
            ],
          ),
        ),
        Get.isDarkMode ? dHSeperator : lHSeperator,
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: Text(
            'Recitors',
            style: AppTextstyles.subTitlemd.copyWith(
              color: Theme.of(context).textTheme.labelLarge!.color,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
          child: Row(
            spacing: 16,
            children: List.generate(
              5,
              (index) => buildRecitorCard(
                context,
                recitorImgList[index],
                recitorNameList[index],
                recitorIdentifierList[index],
                index,
              ),
            ),
          ),
        )
      ],
    );
  }

  Widget buildRecitorCard(
    BuildContext context,
    String img,
    String name,
    String identifier,
    int index,
  ) {
    final quranCtlr = Get.find<QuranController>();
    final audioCtlr = Get.find<AudioController>();
    double w = ResponsiveHelper.getWidth(context);

    return Obx(() {
      final selectedRecitor = quranCtlr.quranSettings.value.audioRecitor;
      final recitorList = quranCtlr.quranRecitorList;

      return GestureDetector(
        onTap: recitorList.contains(identifier)
            ? () async {
                await quranCtlr.selectAudio(identifier, name);
                audioCtlr.stopAudio();
                if (quranCtlr.isJuz.value) {
                  audioCtlr.createPlayList(
                    audioJuzSurahs: quranCtlr.audioJuzSurahs,
                  );
                } else {
                  audioCtlr.createPlayList(
                    audioSurah: quranCtlr.audioSurah.value,
                  );
                }
              }
            : null,
        child: Column(
          children: [
            Stack(
              children: [
                Container(
                  height: 140,
                  width: w / 3,
                  decoration: BoxDecoration(
                    color: AppColors.green.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.asset(
                      img,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                if (!recitorList.contains(identifier))
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: KIconButton(
                      icon: AppIcons.download,
                      iconSize: 20,
                      padding: EdgeInsets.all(6),
                      bgColor: AppColors.white,
                      onPressed: () {
                        quranCtlr.downloadAudio(identifier);
                      },
                    ),
                  ),
                if (quranCtlr.downloadingRecitor.contains(identifier))
                  GestureDetector(
                    onTap: () {
                      quranCtlr.cancelDownload(identifier);
                      log('Cancel Download');
                    },
                    child: Container(
                      height: 32,
                      width: 32,
                      margin: EdgeInsets.all(8),
                      padding: EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        shape: BoxShape.circle,
                      ),
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          KCircularLoading(),
                          Iconify(AppIcons.close,
                              color: AppColors.black, size: 20),
                        ],
                      ),
                    ),
                  ),
                if (identifier == selectedRecitor)
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: KIconButton(
                      icon: AppIcons.check,
                      iconSize: 20,
                      padding: EdgeInsets.all(6),
                      bgColor: AppColors.white,
                    ),
                  )
              ],
            ),
            vSpace8,
            Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
              ),
              width: w / 3,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(),
                  ),
                  vSpace4,
                  Text(
                    'Arabic',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Theme.of(context)
                            .textTheme
                            .labelLarge!
                            .color!
                            .withValues(alpha: 0.6)),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    });
  }
}
