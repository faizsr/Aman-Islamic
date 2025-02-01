import 'package:aman_mobile/src/core/router/app_router_constants.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_assets.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/core/utils/constants/app_icons.dart';
import 'package:aman_mobile/src/features/quran/data/models/juz_model.dart';
import 'package:aman_mobile/src/features/quran/data/models/surah_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconify_flutter/iconify_flutter.dart';

class SurahJuzTile extends StatelessWidget {
  final int count;
  final JuzModel? juz;
  final SurahModel? surah;

  const SurahJuzTile({
    super.key,
    required this.count,
    this.juz,
    this.surah,
  });

  @override
  Widget build(BuildContext context) {
    bool isJuz = juz != null;

    return GestureDetector(
      onTap: () {
        Get.toNamed(AppRouterConstants.quranSurah);
      },
      child: Container(
        color: AppColors.transparent,
        child: Row(
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: 45,
                  height: 45,
                  child: Image.asset(
                    AppAssets.quranNumCount,
                    color: AppColors.black,
                  ),
                ),
                Text(
                  '$count',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
            hSpace8,
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  isJuz ? 'Juz $count' : surah!.enName,
                  style: Theme.of(context)
                      .textTheme
                      .labelLarge
                      ?.copyWith(fontFamily: sfPro),
                ),
                vSpace2,
                Text(
                  isJuz ? '${juz!.surahEnName} ${juz!.surah}:${juz!.ayah}' : '${surah!.numberOfAyahs} - Ayahs',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        fontFamily: sfPro,
                        color: AppColors.black.withValues(alpha: 0.8),
                      ),
                ),
              ],
            ),
            const Spacer(),
            if (!isJuz) Text(surah!.arName),
            if (isJuz)
              Iconify(
                AppIcons.arrowRightIos,
                color: AppColors.black,
              ),
          ],
        ),
      ),
    );
  }
}
