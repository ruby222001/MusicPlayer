// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:music_app/components/neu_box.dart';
import 'package:music_app/components/snackbar.dart';
import 'package:music_app/music/controller/playlist.dart';

class SongPage extends StatelessWidget {
  const SongPage({super.key});

  // Convert time to mm:ss
  String formatTime(Duration duration) {
    String twoDigitSeconds =
        duration.inSeconds.remainder(60).toString().padLeft(2, '0');
    return "${duration.inMinutes}:$twoDigitSeconds";
  }

  @override
  Widget build(BuildContext context) {
    final PlaylistController controller = Get.put(PlaylistController());

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.background,
        title: Text('P L A Y L I S T'),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.menu),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(left: 25, right: 25, bottom: 25),
          child: Obx(() {
            final playlist = controller.playlist;
            final index = controller.currentSongIndex.value ?? 0;
            final currentSong = playlist[index];

            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(height: 20),

                // Song display box
                NeuBox(
                  child: Column(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.asset(currentSong.albumImagepath),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(15.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  currentSong.songname,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 20,
                                  ),
                                ),
                                Text(currentSong.artistname),
                              ],
                            ),
                            Obx(() {
                              final isLiked = controller.isLiked(currentSong);
                              return IconButton(
                                icon: Icon(
                                  Icons.favorite,
                                  color: isLiked ? Colors.red : Colors.grey,
                                  size: 30,
                                ),
                                onPressed: () {
                                  controller.toggleLike(currentSong);

                                  // Optional: show snackbar
                                  SSnackbarUtil.showFadeSnackbar(
                                      context,
                                      isLiked
                                          ? 'Removed from favorites'
                                          : 'Added to favorites',
                                      SnackbarType.success);
                                },
                              );
                            }),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 25),

                // Song Duration Display
                Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 25.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(formatTime(controller.currentDuration.value)),

                          // Shuffle button
                          GestureDetector(
                            onTap: () {
                              controller.toggleShuffle();
                            },
                            child: Obx(() {
                              return Icon(
                                Icons.shuffle,
                                color: controller.isShuffle.value
                                    ? Colors.green
                                    : Colors.grey,
                              );
                            }),
                          ),

                          const SizedBox(width: 20),

                          // Repeat button
                          GestureDetector(
                            onTap: () {
                              controller.cycleRepeatMode();
                            },
                            child: Obx(() {
                              Color color;
                              switch (controller.repeatMode.value) {
                                case RepeatMode.off:
                                  color = Colors.grey;
                                  break;
                                case RepeatMode.all:
                                  color = Colors.blue;
                                  break;
                                case RepeatMode.one:
                                  color = Colors.green;
                                  break;
                              }
                              return Icon(
                                Icons.repeat,
                                color: color,
                              );
                            }),
                          ),

                          Text(formatTime(controller.totalDuration.value)),
                        ],
                      ),
                    ),
                    SliderTheme(
                      data: SliderTheme.of(context).copyWith(
                        thumbShape:
                            const RoundSliderThumbShape(enabledThumbRadius: 0),
                      ),
                      child: Slider(
                        min: 0,
                        max:
                            controller.totalDuration.value.inSeconds.toDouble(),
                        value: controller.currentDuration.value.inSeconds
                            .toDouble()
                            .clamp(
                                0,
                                controller.totalDuration.value.inSeconds
                                    .toDouble()),
                        activeColor: Colors.green,
                        onChanged: (double value) {},
                        onChangeEnd: (double value) {
                          controller.seek(Duration(seconds: value.toInt()));
                        },
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 25),

                // Controls
                Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: controller.playPreviousSong,
                        child: const NeuBox(child: Icon(Icons.skip_previous)),
                      ),
                    ),
                    const SizedBox(width: 20),
                    Expanded(
                      child: GestureDetector(
                        onTap: controller.pauseOrResume,
                        child: NeuBox(
                          child: Obx(() => Icon(
                                controller.isPlaying.value
                                    ? Icons.pause
                                    : Icons.play_arrow,
                              )),
                        ),
                      ),
                    ),
                    const SizedBox(width: 20),
                    Expanded(
                      child: GestureDetector(
                        onTap: controller.playNextSong,
                        child: const NeuBox(child: Icon(Icons.skip_next)),
                      ),
                    ),
                  ],
                )
              ],
            );
          }),
        ),
      ),
    );
  }
}
