import 'package:audioplayers/audioplayers.dart';
import 'package:get/get.dart';
import 'package:music_app/models/song.dart';

class PlaylistController extends GetxController {
  final List<Song> playlist = [
    Song(
      songname: "Narisawna",
      artistname: "Tribal Rain ",
      albumImagepath: "assets/images/l.jpg",
      audioPath: "audio/narisauna.mp3",
    ),
    Song(
      songname: "Try Again",
      artistname: "Jaehyun",
      albumImagepath: "assets/images/jaehyun.jpg",
      audioPath: "audio/Tryagain.mp3",
    ),
    Song(
      songname: "Jiunu nai hola",
      artistname: "Tribal Rain ",
      albumImagepath: "assets/images/tribal.jpg",
      audioPath: "audio/jiunu.m4a",
    ),

//new
    Song(
      songname: "Timi ra ma",
      artistname: "Bartika Eam Rai ",
      albumImagepath: "assets/images/bartika.jpg",
      audioPath: "audio/timirama.m4a",
    ),

    //
    Song(
      songname: "Bhanai",
      artistname: "Tribal Rain ",
      albumImagepath: "assets/images/tribal.jpg",
      audioPath: "audio/bahanai.m4a",
    ),
    Song(
      songname: "Kaalpanik",
      artistname: "Bartika Eam Rai ",
      albumImagepath: "assets/images/bartika.jpg",
      audioPath: "audio/kalpanik.m4a",
    ),
    Song(
      songname: "Saddhai Sadhai",
      artistname: "Mantra",
      albumImagepath: "assets/images/mantra.jpg",
      audioPath: "audio/saddai.mp3",
    ),
    Song(
      songname: "Everything",
      artistname: "The Black Skirts",
      albumImagepath: "assets/images/every.jpg",
      audioPath: "audio/black.mp3",
    ),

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
  ];

  final AudioPlayer _audioPlayer = AudioPlayer();

  var currentSongIndex = RxnInt(); // Nullable Rx<int>
  var isPlaying = false.obs;
  var currentDuration = Duration.zero.obs;
  var totalDuration = Duration.zero.obs;

  @override
  void onInit() {
    super.onInit();
    currentSongIndex.value = 0;

    _listenToDuration();
  }

  void play() async {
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
    if (currentSongIndex.value != null) {
      if (currentSongIndex.value! < playlist.length - 1) {
        currentSongIndex.value = currentSongIndex.value! + 1;
      } else {
        currentSongIndex.value = 0;
      }
      play();
    }
  }

  void playPreviousSong() async {
    if (currentDuration.value.inSeconds > 2) {
      seek(Duration.zero);
    } else {
      if (currentSongIndex.value! > 0) {
        currentSongIndex.value = currentSongIndex.value! - 1;
      } else {
        currentSongIndex.value = playlist.length - 1;
      }
      play();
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
