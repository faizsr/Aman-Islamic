import 'package:aman_mobile/src/features/prayer/presentation/controller/youtube_video_controller.dart';
import 'package:aman_mobile/src/core/utils/constants/app_icons.dart';
import 'package:aman_mobile/src/features/prayer/presentation/views/prayer_page.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';
import 'package:aman_mobile/src/core/common/k_icon_button.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class YoutubeVideoCard extends StatefulWidget {
  final String title;
  final String videoId;
  final bool autoPlay;

  const YoutubeVideoCard({
    super.key,
    required this.title,
    required this.videoId,
    this.autoPlay = false,
  });

  @override
  State<YoutubeVideoCard> createState() => _YoutubeVideoCardState();
}

class _YoutubeVideoCardState extends State<YoutubeVideoCard> {
  final prayerKey = GlobalKey<State<PrayerPage>>();
  final _videoCtlr = Get.find<YoutubeVideoController>();
  late YoutubePlayerController _playerCtlr;

  void onPlayPause(bool isPlaying) {
    if (isPlaying) {
      _videoCtlr.pause(widget.videoId, _playerCtlr, true);
    } else {
      _videoCtlr.play(widget.videoId, _playerCtlr);
    }
  }

  @override
  void initState() {
    _playerCtlr = YoutubePlayerController(
      initialVideoId: widget.videoId,
      flags: YoutubePlayerFlags(
        autoPlay: widget.autoPlay,
        isLive: false,
        hideControls: true,
      ),
    );
    _videoCtlr.play(widget.videoId, _playerCtlr);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: Obx(() {
        final isPlaying = _videoCtlr.isPlaying.value;
        final hideCtlr = _videoCtlr.hideCtlr.value;

        return GestureDetector(
          onTap: () => _videoCtlr.pause(widget.videoId, _playerCtlr),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Stack(
                alignment: Alignment.center,
                children: [
                  YoutubePlayer(
                    controller: _playerCtlr,
                    showVideoProgressIndicator: true,
                  ),
                  if (!isPlaying)
                    Positioned(
                      top: 8,
                      right: 8,
                      child: KIconButton(
                        icon: AppIcons.open,
                        color: AppColors.white,
                        bgColor: AppColors.black.withValues(alpha: 0.3),
                        padding: const EdgeInsets.all(8),
                        onPressed: () =>
                            _videoCtlr.launchYoutube(widget.videoId),
                      ),
                    ),
                  if (!hideCtlr) ...[
                    buildBottomShadow(hideCtlr),
                    buildController(context, isPlaying),
                  ],
                ],
              ),
              Container(
                height: 32,
                color: AppColors.green,
                padding: EdgeInsets.fromLTRB(12, 0, 4, 0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      widget.title,
                      style: Theme.of(context).textTheme.labelLarge?.copyWith(
                        color: AppColors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    KIconButton(
                      icon: AppIcons.close,
                      color: AppColors.white,
                      padding: EdgeInsets.zero,
                      iconSize: 26,
                      onPressed: () => Get.back(),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      }),
    );
  }

  Widget buildController(BuildContext context, bool isPlaying) {
    return Align(
      child: KIconButton(
        icon: isPlaying ? AppIcons.pause : AppIcons.play,
        color: AppColors.white,
        iconSize: 20,
        padding: const EdgeInsets.all(16),
        bgColor: AppColors.white.withValues(alpha: 0.2),
        onPressed: () => onPlayPause(isPlaying),
      ),
    );
  }

  Positioned buildBottomShadow(bool hideCtlr) {
    return Positioned(
      left: 0,
      right: 0,
      bottom: 0,
      child: AnimatedContainer(
        height: !hideCtlr ? 70 : 0,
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

  @override
  void dispose() {
    _playerCtlr.dispose();
    _videoCtlr.disposeValues();
    super.dispose();
  }
}
