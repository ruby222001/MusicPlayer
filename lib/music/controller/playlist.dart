import 'dart:math';

import 'package:audioplayers/audioplayers.dart';
import 'package:get/get.dart';
import 'package:music_app/music/models/song.dart';
import 'package:hive_flutter/hive_flutter.dart';

enum RepeatMode { off, one, all }

class PlaylistController extends GetxController {
  var filteredPlaylist = <Song>[].obs;
  var likedSongs = <Song>[].obs;
  late Box<Song> likedSongsBox;
  final List<Song> playlist = [
    Song(
      id: 1,
      songname: "Narisawna",
      artistname: "Tribal Rain",
      albumImagepath: "assets/images/l.jpg",
      audioPath: "audio/narisauna.mp3",
    ),
    Song(
      id: 2,
      songname: "Try Again",
      artistname: "Jaehyun",
      albumImagepath: "assets/images/jaehyun.jpg",
      audioPath: "audio/Tryagain.mp3",
    ),
    Song(
      id: 3,
      songname: "Jiunu nai hola",
      artistname: "Tribal Rain",
      albumImagepath: "assets/images/tribal.jpg",
      audioPath: "audio/jiunu.m4a",
    ),
    Song(
      id: 4,
      songname: "Timi ra ma",
      artistname: "Bartika Eam Rai",
      albumImagepath: "assets/images/bartika.jpg",
      audioPath: "audio/timirama.m4a",
    ),
    Song(
      id: 5,
      songname: "Bhanai",
      artistname: "Tribal Rain",
      albumImagepath: "assets/images/tribal.jpg",
      audioPath: "audio/bahanai.m4a",
    ),
    Song(
      id: 6,
      songname: "Kaalpanik",
      artistname: "Bartika Eam Rai",
      albumImagepath: "assets/images/bartika.jpg",
      audioPath: "audio/kalpanik.m4a",
    ),
    Song(
      id: 7,
      songname: "Saddhai Sadhai",
      artistname: "Mantra",
      albumImagepath: "assets/images/mantra.jpg",
      audioPath: "audio/saddai.mp3",
    ),
    Song(
      id: 8,
      songname: "Everything",
      artistname: "The Black Skirts",
      albumImagepath: "assets/images/every.jpg",
      audioPath: "audio/black.mp3",
    ),
  ];

  @override
  void onInit() {
    super.onInit();
    filteredPlaylist.assignAll(playlist);
    currentSongIndex.value = 0;
    _listenToDuration();
    likedSongsBox = Hive.box<Song>('likedSongsBox');
    likedSongs.assignAll(likedSongsBox.values.toList());
  }

//toggle like
  void toggleLike(Song song) {
    if (likedSongs.any((s) => s.id == song.id)) {
      likedSongs.removeWhere((s) => s.id == song.id);
      likedSongsBox.delete(song.id); // remove from Hive
    } else {
      likedSongs.add(song);
      likedSongsBox.put(song.id, song); // save to Hive
    }
  }

//isliked

  bool isLiked(Song song) {
    return likedSongs.any((s) => s.id == song.id);
  }

  //search song
  void searchSong(String query) {
    if (query.isEmpty) {
      filteredPlaylist.assignAll(playlist);
    } else {
      final results = playlist.where((song) {
        return song.songname.toLowerCase().contains(query.toLowerCase());
      }).toList();

      // if no results, show all again
      if (results.isEmpty) {
        filteredPlaylist.assignAll(playlist);
      } else {
        filteredPlaylist.assignAll(results);
      }
    }
  }

  //
  // Song(
  //   songname: "lana del rey playlist",
  //   artistname: "Twice",
  //   albumImagepath: "assets/images/twice_cry.jpg",
  //   audioPath: "audio/up.m4a",
  // ),
  // Song(
  //   songname: "If You",
  //   artistname: "Jimin",
  //   albumImagepath: "assets/images/jimin.jpg",
  //   audioPath: "audio/ifu.mp3",
  // ),    Song(
  //   songname: "lana del rey playlist",
  //   artistname: "Twice",
  //   albumImagepath: "assets/images/twice_cry.jpg",
  //   audioPath: "audio/lana.mp3",
  // ),
  // Song(
  //   songname: "If You",
  //   artistname: "Jimin",
  //   albumImagepath: "assets/images/jimin.jpg",
  //   audioPath: "audio/ifu.mp3",
  // ),
  // //everglow
  // Song(
  //   songname: "Try Again",
  //   artistname: "Jaehyun",
  //   albumImagepath: "assets/images/jaehyun.jpg",
  //   audioPath: "audio/ladida.m4a",
  // ),
  // Song(
  //   songname: "lana del rey playlist",
  //   artistname: "Twice",
  //   albumImagepath: "assets/images/twice_cry.jpg",
  //   audioPath: "audio/dundun.m4a",
  // ),
  // Song(
  //   songname: "If You",
  //   artistname: "Jimin",
  //   albumImagepath: "assets/images/jimin.jpg",
  //   audioPath: "audio/adios.m4a",
  // ),
  // //
  // Song(
  //   songname: "Cry for me",
  //   artistname: "Twice",
  //   albumImagepath: "assets/images/twice_cry.jpg",
  //   audioPath: "audio/cryforme.mp3",
  // ),
  // Song(
  //   songname: "Like crazy",
  //   artistname: "Jimin",
  //   albumImagepath: "assets/images/jimin.jpg",
  //   audioPath: "audio/likecrazy.mp3",
  // ),
  // Song(
  //   songname: "Try Again",
  //   artistname: "Jaehyun",
  //   albumImagepath: "assets/images/jaehyun.jpg",
  //   audioPath: "audio/saveme.m4a",
  // ),

  final AudioPlayer _audioPlayer = AudioPlayer();

  var currentSongIndex = RxnInt();
  var isPlaying = false.obs;
  var currentDuration = Duration.zero.obs;
  var totalDuration = Duration.zero.obs;

  var isShuffle = false.obs; // shuffle on/off
  var repeatMode = RepeatMode.off.obs; // repeat mode

  void play() async {
    if (currentSongIndex.value == null) return;
    final String path = playlist[currentSongIndex.value!].audioPath;
    await _audioPlayer.stop();
    await _audioPlayer.play(AssetSource(path));
    isPlaying.value = true;
  }

  void pause() async {
    await _audioPlayer.pause();
    isPlaying.value = false;
  }

  void resume() async {
    await _audioPlayer.resume();
    isPlaying.value = true;
  }

  void pauseOrResume() async {
    isPlaying.value ? pause() : resume();
  }

  void seek(Duration position) async {
    await _audioPlayer.seek(position);
  }

  void playNextSong() {
    if (currentSongIndex.value == null) return;

    if (repeatMode.value == RepeatMode.one) {
      // repeat the same song
      play();
      return;
    }

    if (isShuffle.value) {
      currentSongIndex.value = _getRandomSongIndex();
    } else {
      if (currentSongIndex.value! < playlist.length - 1) {
        currentSongIndex.value = currentSongIndex.value! + 1;
      } else {
        if (repeatMode.value == RepeatMode.all) {
          currentSongIndex.value = 0;
        } else {
          // stop at the last song
          isPlaying.value = false;
          return;
        }
      }
    }

    play();
  }

  void playPreviousSong() async {
    if (currentSongIndex.value == null) return;

    if (currentDuration.value.inSeconds > 2) {
      seek(Duration.zero);
    } else {
      if (isShuffle.value) {
        currentSongIndex.value = _getRandomSongIndex();
      } else {
        if (currentSongIndex.value! > 0) {
          currentSongIndex.value = currentSongIndex.value! - 1;
        } else {
          if (repeatMode.value == RepeatMode.all) {
            currentSongIndex.value = playlist.length - 1;
          } else {
            isPlaying.value = false;
            return;
          }
        }
      }
      play();
    }
  }

  int _getRandomSongIndex() {
    final rand = Random();
    int newIndex = rand.nextInt(playlist.length);
    // prevent repeating the same song immediately
    if (playlist.length > 1 && newIndex == currentSongIndex.value) {
      return _getRandomSongIndex();
    }
    return newIndex;
  }

  void toggleShuffle() {
    isShuffle.value = !isShuffle.value;
  }

  void cycleRepeatMode() {
    // off -> all -> one -> off
    switch (repeatMode.value) {
      case RepeatMode.off:
        repeatMode.value = RepeatMode.all;
        break;
      case RepeatMode.all:
        repeatMode.value = RepeatMode.one;
        break;
      case RepeatMode.one:
        repeatMode.value = RepeatMode.off;
        break;
    }
  }

  void _listenToDuration() {
    _audioPlayer.onDurationChanged.listen((newDuration) {
      totalDuration.value = newDuration;
    });

    _audioPlayer.onPositionChanged.listen((newPosition) {
      currentDuration.value = newPosition;
    });

    _audioPlayer.onPlayerComplete.listen((event) {
      playNextSong();
    });
  }
}
