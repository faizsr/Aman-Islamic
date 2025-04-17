import 'package:aman_mobile/src/core/router/app_router_constants.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/core/utils/constants/app_icons.dart';
import 'package:aman_mobile/src/features/prayer/presentation/views/introduction_page.dart';
import 'package:aman_mobile/src/features/prayer/presentation/widgets/hajj/youtube_video_preview.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconify_flutter/iconify_flutter.dart';

class HajjAndUmmrahView extends StatelessWidget {
  const HajjAndUmmrahView({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: ListView(
        physics: const BouncingScrollPhysics(),
        children: [
          vSpace16,
          YoutubeVideoPreview(
            title: 'Makkah Live',
            videoId: 'pnf7icrlXjc',
          ),
          vSpace16,
          YoutubeVideoPreview(
            title: 'Madina Live',
            videoId: 'rHWSRMcGGBQ',
          ),
          vSpace16,
          buildListTile(
            context: context,
            title: 'Hajj',
            onTap: () {
              Get.toNamed(
                AppRouterConstants.introduction,
                arguments: IntroductionType.hajj,
              );
            },
          ),
          vSpace16,
          buildListTile(
            context: context,
            title: 'Umrah',
            onTap: () {
              Get.toNamed(
                AppRouterConstants.introduction,
                arguments: IntroductionType.umrah,
              );
            },
          ),
        ],
      ),
    );
  }

  Widget buildListTile({
    required BuildContext context,
    required String title,
    void Function()? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColors.transparent,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: AppColors.green.withValues(alpha: 0.2)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: Theme.of(context)
                  .textTheme
                  .bodyMedium
                  ?.copyWith(fontFamily: sfPro),
            ),
            Iconify(AppIcons.arrowRightIos, color: AppColors.black),
          ],
        ),
      ),
    );
  }
}

// YoutubeVideoCard(
//   title: 'Madina Live',
//   videoUrl: 'https://www.youtube.com/watch?v=j_JS9cYi234',
//   thumbnailUrl: 'https://img.youtube.com/vi/j_JS9cYi234/maxresdefault.jpg',
// ),
