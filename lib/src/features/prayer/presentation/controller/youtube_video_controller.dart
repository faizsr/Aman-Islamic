import 'dart:developer';

import 'package:get/get.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class YoutubeVideoController extends GetxController {
  final Map<String, RxBool> isPlayingMap = <String, RxBool>{};
  final Map<String, RxBool> hideCtrlMap = <String, RxBool>{};

  RxBool isPlaying(String videoId) {
    isPlayingMap.putIfAbsent(videoId, () => RxBool(false));
    return isPlayingMap[videoId]!;
  }

  RxBool hideCtrl(String videoId) {
    hideCtrlMap.putIfAbsent(videoId, () => RxBool(false));
    return hideCtrlMap[videoId]!;
  }

  void play(String videoId, YoutubePlayerController playerCtlr) {
    for (final id in isPlayingMap.keys) {
      if (id != videoId && isPlayingMap[id]!.value) {
        isPlayingMap[id]?.value = false;
      }
    }

    playerCtlr.play();
    isPlaying(videoId).value = true;
    hideCtrl(videoId).value = true;

    log('ON PLAY'); 
    log('Is Play Map: $isPlayingMap');
    log('Hide Map: $hideCtrlMap');
  }

  void pause(String videoId, YoutubePlayerController playerCtlr,
      [bool pause = false]) {
    if (pause) {
      playerCtlr.pause();
      isPlaying(videoId).value = false;
    } else {
      if (isPlaying(videoId).value) {
        hideCtrl(videoId).value = (!hideCtrl(videoId).value);
      }
    }
    log('ON PAUSE');
    log('Is Play Map: $isPlayingMap');
    log('Hide Map: $hideCtrlMap');
  }

  void disposeValues() {
    isPlayingMap.clear();
    hideCtrlMap.clear();
  }
}
