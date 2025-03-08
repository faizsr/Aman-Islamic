import 'dart:developer';

import 'package:aman_mobile/src/features/quran/data/models/surah_model.dart';
import 'package:get/get.dart';
import 'package:just_audio/just_audio.dart';

class AudioController extends GetxController {
  AudioPlayer player = AudioPlayer();
  Rx<Stream<int?>> currentPositionStream = Rx(Stream.value(-1));
  RxList<LoopingAudioSource> playList = <LoopingAudioSource>[].obs;
  final List<String> _playList = <String>[];

  RxInt currentPosition = RxInt(-1);
  RxString currentAyah = RxString('');
  RxBool isPlaying = RxBool(false);

  RxBool isLoading = RxBool(false);

  Future<void> createPlayList({
    SurahModel? audioSurah,
    List<SurahModel>? audioJuzSurahs,
  }) async {
    isLoading(true);
    // Initialize audio player
    player = AudioPlayer();
    currentPositionStream.value = player.currentIndexStream;
    // Adding all audios to playlist
    if (playList.isNotEmpty) {
      playList.clear();
      _playList.clear();
    }
    // Surah Playlist
    if (audioSurah != null) {
      for (var ayah in audioSurah.ayahs) {
        playList.add(LoopingAudioSource(
          count: 1,
          child: AudioSource.uri(
            Uri.parse(ayah.audio),
            tag: [ayah.text, ayah.audio],
          ),
        ));
        _playList.add(ayah.audio);
      }
    }
    // Juz Playlist
    else if (audioJuzSurahs != null) {
      for (var surah in audioJuzSurahs) {
        for (var ayah in surah.ayahs) {
          playList.add(LoopingAudioSource(
            count: 1,
            child: AudioSource.uri(
              Uri.parse(ayah.audio),
              tag: [ayah.text, ayah.audio],
            ),
          ));
          _playList.add(ayah.audio);
        }
      }
    }
    // Setting up source to audio player
    final source = ConcatenatingAudioSource(children: playList);
    try {
      await player.setAudioSource(source);
    } catch (e) {
      log('Error in setting audio source: $e');
    }
    isLoading(false);
    log('PlayList Completed');
    log('Playlist 1: $_playList');
  }

  // To update looping the audio of the playlist
  void updatePlaylist(int index, int count) {
    final existingAudio = playList[index].child;
    playList[index] = LoopingAudioSource(child: existingAudio, count: count);
  }

  Future<void> playAudio(String ayahArText, String ayahAudio, int position,
      [bool isMainController = false]) async {
    log('Playlist: ${_playList.length} ${playList.length}');
    log('Ayah: $ayahArText $ayahAudio $position');
    currentAyah.value = ayahArText;
    final currentAudio = player.sequenceState?.currentSource?.tag[1];
    // Pausing if same audio is playing again
    if (player.playing && currentAudio == ayahAudio) {
      await player.pause();
      // To disable playlist to start from beginning
      int tempPosition = currentPosition.value;
      currentPosition.value = -1;
      if (isMainController) currentPosition.value = tempPosition;
    } else {
      // Continuing from position
      player.playingStream.listen(
        (event) => isPlaying.value = event,
      );
      player.currentIndexStream.listen(
        (event) {
          currentPosition.value = event ?? -1;
        },
      );
      player.sequenceStateStream.listen(
        (event) {
          currentAyah.value = event?.currentSource?.tag[0];
        },
      );
      // When page is initial
      if (isMainController && position == -1) {
        position = 0;
      }
      await playFromPosition(position, ayahAudio);
    }
  }

  Future<void> playFromPosition(int position, String ayahAudio) async {
    log('Position: $position ${_playList.length} ${playList.length}');
    log('Playlist from position function: $_playList');
    try {
      // Seek to specific position in playlist (0-based index)
      int index = _playList.indexWhere((element) => element == ayahAudio);
      log('Index from playing: $index');
      await player.seek(Duration.zero, index: index);
      await player.play();
    } catch (e) {
      log('Error playing from position: $e');
    }
  }

  // New method: Play next audio
  Future<void> playNextAudio() async {
    try {
      if (!player.hasNext) {
        log('No next audio available');
        return;
      }

      await player.seekToNext();
      if (!player.playing) {
        await player.play();
      }

      log('Playing next audio');
    } catch (e) {
      log('Error playing next audio: $e');
    }
  }

  // New method: Play previous audio
  Future<void> playPreviousAudio() async {
    try {
      if (!player.hasPrevious) {
        log('No previous audio available');
        return;
      }

      await player.seekToPrevious();
      if (!player.playing) {
        await player.play();
      }

      log('Playing previous audio');
    } catch (e) {
      log('Error playing previous audio: $e');
    }
  }

  Future<void> stopAudio() async {
    await player.stop();
    currentPosition.value = -1;
  }

  Future<void> disposePlayer() async {
    await player.stop();
    await player.dispose();
    currentPosition.value = -1;
  }
}
