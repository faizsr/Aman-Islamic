import 'package:aman_mobile/src/core/router/app_router_constants.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_assets.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/features/hadith/data/models/hadith_book_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HadithBookTile extends StatelessWidget {
  final HadithBookModel hadithBook;
  final String coverImage;

  const HadithBookTile({
    super.key,
    required this.hadithBook,
    required this.coverImage,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Get.toNamed(
        AppRouterConstants.hadithChapters,
        arguments: hadithBook,
      ),
      child: Stack(
        children: [
          Positioned(
            left: 100,
            right: -140,
            top: -120,
            child: Transform.rotate(
              angle: 1.2,
              child: Opacity(
                opacity: 0.6,
                child: Image.asset(AppAssets.artBoard2),
              ),
            ),
          ),
          Container(
            height: 120,
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.teal.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Container(
                  width: 75,
                  decoration: BoxDecoration(
                    color: AppColors.teal.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                    image: DecorationImage(
                      image: AssetImage(coverImage),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                hSpace12,
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        hadithBook.bookName,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      vSpace2,
                      Text(
                        'Written By: ${hadithBook.writerName}',
                        style: TextStyle(
                          fontSize: 12,
                          color: Theme.of(context)
                              .textTheme
                              .labelLarge!
                              .color!
                              .withValues(alpha: 0.7),
                        ),
                      ),
                      const Spacer(),
                      Text(
                        'Chapters: ${hadithBook.chaptersCount}',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            fontFamily: sfPro,
                            color: Theme.of(context)
                                .textTheme
                                .labelLarge!
                                .color!
                                .withValues(alpha: 0.5)),
                      )
                    ],
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
