import 'package:aman_mobile/src/core/navigation/views/bottom_nav_page.dart';
import 'package:aman_mobile/src/features/prayer/presentation/controller/youtube_video_controller.dart';
import 'package:aman_mobile/src/core/utils/constants/app_icons.dart';
import 'package:aman_mobile/src/features/prayer/presentation/views/prayer_page.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';
import 'package:aman_mobile/src/core/common/k_icon_button.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class YoutubeVideoCard extends StatefulWidget {
  final String title;
  final String videoId;
  final bool thumbnail;

  const YoutubeVideoCard({
    super.key,
    required this.title,
    required this.videoId,
    this.thumbnail = false,
  });

  @override
  State<YoutubeVideoCard> createState() => _YoutubeVideoCardState();
}

class _YoutubeVideoCardState extends State<YoutubeVideoCard> {
  final prayerKey = GlobalKey<State<PrayerPage>>();
  final _videoCtlr = Get.find<YoutubeVideoController>();
  YoutubePlayerController? _playerCtlr;

  Future<void> _launchUrl() async {
    if (widget.thumbnail) {
      indexChangeNotifier.value = 1;
      prayerTabIndex.value = 1;
    } else {
      _playerCtlr!.dispose();
      _videoCtlr.disposeValues();
      final url = 'https://www.youtube.com/watch?v=${widget.videoId}';
      final Uri uri = Uri.parse(url);
      if (!await launchUrl(uri, mode: LaunchMode.inAppBrowserView)) {
        throw Exception('Could not launch $url');
      }
    }
  }

  void onPlayPause(bool isPlaying) {
    if (widget.thumbnail) {
    } else {
      if (isPlaying) {
        _videoCtlr.pause(widget.videoId, _playerCtlr!, true);
      } else {
        _videoCtlr.play(widget.videoId, _playerCtlr!);
      }
    }
  }

  @override
  void initState() {
    if (!widget.thumbnail) {
      _playerCtlr = YoutubePlayerController(
        initialVideoId: widget.videoId,
        flags: const YoutubePlayerFlags(
          autoPlay: false,
          isLive: false,
          hideControls: true,
        ),
      );
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: Obx(() {
        final isPlaying = _videoCtlr.isPlaying(widget.videoId).value;
        final hideCtlr = _videoCtlr.hideCtrl(widget.videoId).value;

        return GestureDetector(
          onTap: () {
            if (widget.thumbnail) {
              indexChangeNotifier.value = 1;
              prayerTabIndex.value = 1;
            } else {
              _videoCtlr.pause(widget.videoId, _playerCtlr!);
            }
          },
          child: Stack(
            alignment: Alignment.center,
            children: [
              if (!widget.thumbnail)
                YoutubePlayer(
                  controller: _playerCtlr!,
                  showVideoProgressIndicator: true,
                ),
              if (widget.thumbnail) buildThumbnail(),
              if (!isPlaying)
                Positioned(
                  top: 8,
                  right: 8,
                  child: KIconButton(
                    icon: AppIcons.open,
                    color: AppColors.white,
                    bgColor: AppColors.black.withValues(alpha: 0.3),
                    padding: const EdgeInsets.all(8),
                    onPressed: _launchUrl,
                  ),
                ),
              if (!hideCtlr) ...[
                buildBottomShadow(hideCtlr),
                buildController(context, isPlaying),
              ]
            ],
          ),
        );
      }),
    );
  }

  Positioned buildController(BuildContext context, bool isPlaying) {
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
                widget.title,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: AppColors.white, fontWeight: FontWeight.bold),
              ),
              if (!isPlaying)
                Text(
                  'Click to Watch',
                  style: Theme.of(context)
                      .textTheme
                      .bodyMedium
                      ?.copyWith(color: AppColors.white.withValues(alpha: 0.8)),
                ),
            ],
          ),
          if (!widget.thumbnail)
            KIconButton(
              icon: isPlaying ? AppIcons.pause : AppIcons.play,
              color: AppColors.white,
              padding: const EdgeInsets.all(8),
              onPressed: () => onPlayPause(isPlaying),
            ),
        ],
      ),
    );
  }

  Widget buildThumbnail() {
    return AspectRatio(
      aspectRatio: 16 / 9,
      child: Image.network(
        'https://img.youtube.com/vi/${widget.videoId}/maxresdefault.jpg',
        fit: BoxFit.cover,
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
    if (_playerCtlr != null) _playerCtlr!.dispose();
    _videoCtlr.disposeValues();
    super.dispose();
  }
}
