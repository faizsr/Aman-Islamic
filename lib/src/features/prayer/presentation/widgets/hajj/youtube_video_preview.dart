import 'package:aman_mobile/src/core/common/network_image_with_loader.dart';
import 'package:aman_mobile/src/features/prayer/presentation/controller/youtube_video_controller.dart';
import 'package:aman_mobile/src/core/utils/constants/app_icons.dart';
import 'package:aman_mobile/src/features/prayer/presentation/widgets/hajj/youtube_video_card.dart';
import 'package:aman_mobile/src/core/common/k_icon_button.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class YoutubeVideoPreview extends StatelessWidget {
  final String title;
  final String videoId;

  const YoutubeVideoPreview({
    super.key,
    required this.title,
    required this.videoId,
  });

  void openPlayer() {
    Get.dialog(
      transitionCurve: Curves.ease,
      Dialog(
        alignment: Alignment.center,
        insetPadding: EdgeInsets.fromLTRB(12, 0, 12, 0),
        child: YoutubeVideoCard(
          autoPlay: true,
          title: title,
          videoId: videoId,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final videoCtlr = Get.put(YoutubeVideoController());
    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: GestureDetector(
        onTap: () => openPlayer(),
        child: Stack(
          alignment: Alignment.center,
          children: [
            buildThumbnail(),
            Positioned(
              top: 8,
              right: 8,
              child: KIconButton(
                icon: AppIcons.open,
                color: AppColors.white,
                bgColor: AppColors.black.withValues(alpha: 0.3),
                padding: const EdgeInsets.all(8),
                onPressed: () => videoCtlr.launchYoutube(videoId),
              ),
            ),
            buildBottomShadow(),
            buildController(context),
          ],
        ),
      ),
    );
  }

  Positioned buildController(BuildContext context) {
    return Positioned(
      left: 16,
      right: 8,
      bottom: 12,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: AppColors.white, fontWeight: FontWeight.bold),
              ),
              Text(
                'Click to Watch',
                style: Theme.of(context)
                    .textTheme
                    .bodyMedium
                    ?.copyWith(color: AppColors.white.withValues(alpha: 0.8)),
              ),
            ],
          ),
          KIconButton(
            icon: AppIcons.play,
            color: AppColors.white,
            padding: const EdgeInsets.all(8),
            onPressed: () => openPlayer(),
          ),
        ],
      ),
    );
  }

  Widget buildThumbnail() {
    return AspectRatio(
      aspectRatio: 16 / 9,
      child: NetworkImageWithLoader(
        'https://img.youtube.com/vi/$videoId/maxresdefault.jpg',
        fit: BoxFit.cover,
      ),
    );
  }

  Positioned buildBottomShadow() {
    return Positioned(
      left: 0,
      right: 0,
      bottom: 0,
      child: AnimatedContainer(
        height: 70,
        duration: const Duration(milliseconds: 300),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [AppColors.transparent, AppColors.darkGreen],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
      ),
    );
  }
}
