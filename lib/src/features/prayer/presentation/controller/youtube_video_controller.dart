import 'dart:developer';

import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class YoutubeVideoController extends GetxController {
  RxBool isPlaying = RxBool(false);
  RxBool hideCtlr = RxBool(false);

  void play(String videoId, YoutubePlayerController playerCtlr) {
    playerCtlr.play();
    isPlaying.value = true;
    hideCtlr.value = true;
  }

  void pause(
    String videoId,
    YoutubePlayerController playerCtlr, [
    bool pause = false,
  ]) {
    if (pause) {
      playerCtlr.pause();
      isPlaying.value = false;
    } else {
      if (isPlaying.value) {
        hideCtlr.value = !hideCtlr.value;
      }
    }
  }

  Future<void> launchYoutube(String videoId) async {
    final url = 'https://www.youtube.com/watch?v=$videoId';
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.inAppBrowserView)) {
      log('Could not launch $url');
    }
  }

  void disposeValues() {
    isPlaying(false);
    hideCtlr(false);
  }
}
