import 'package:aman_mobile/src/core/router/app_router_constants.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/core/utils/constants/app_icons.dart';
import 'package:aman_mobile/src/features/hadith/data/models/hadith_chapter_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconify_flutter/iconify_flutter.dart';

class HadithChapterTile extends StatelessWidget {
  const HadithChapterTile({
    super.key,
    required this.chapter,
  });

  final HadithChapterModel chapter;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Get.toNamed(
        AppRouterConstants.hadiths,
        arguments: {'chapter': chapter},
      ),
      child: Container(
        color: AppColors.transparent,
        padding: const EdgeInsets.fromLTRB(16, 16, 12, 16),
        child: Row(
          children: [
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.teal.withValues(alpha: 0.3),
              ),
              alignment: Alignment.center,
              child: Text(
                chapter.chapterNo,
                style: Theme.of(context).textTheme.labelSmall,
              ),
            ),
            hSpace12,
            Expanded(child: Text(chapter.chapterEn)),
            hSpace12,
            Iconify(
              AppIcons.arrowRightIos,
              color: Colors.black,
            )
          ],
        ),
      ),
    );
  }
}
