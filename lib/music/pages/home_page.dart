// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:music_app/components/custom_textfield.dart';
import 'package:music_app/components/drawer.dart';
import 'package:music_app/components/snackbar.dart';
import 'package:music_app/music/controller/playlist.dart';
import 'package:music_app/music/pages/song_page.dart';

class MyHomePage extends StatelessWidget {
  MyHomePage({super.key});

  final PlaylistController playlistController = Get.put(PlaylistController());
  final searchControllerr = TextEditingController();

  void goToSong(int index) {
    playlistController.currentSongIndex.value = index;
    playlistController.play();
    Get.to(() => const SongPage());
  }

  @override
  Widget build(BuildContext context) {
    final songs = playlistController.filteredPlaylist;

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).requestFocus(FocusNode());
      },
      child: Scaffold(
        // floatingActionButton: FloatingActionButton(
        //     shape: RoundedRectangleBorder(
        //       borderRadius: BorderRadius.circular(20),
        //     ),
        //     child: Icon(
        //       Icons.music_note,
        //       color: Colors.white,
        //       size: 40,
        //     ),
        //     onPressed: () {
        //       Get.to(() => SongPage());
        //     }),
        // floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
        backgroundColor: Theme.of(context).colorScheme.background,
        appBar: AppBar(
          title: const Center(child: Text('P L A Y L I S T')),
          actions: [
            GestureDetector(
              onTap: () {
                Get.to(() => SongPage());
              },
              child: const Padding(
                padding: EdgeInsets.all(8.0),
                child: Icon(Icons.queue_music),
              ),
            )
          ],
        ),
        drawer: const MyDrawer(),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: SizedBox(
                    height: 50,
                    child: MyTextField(
                      ontap: () {
                        FocusScope.of(context).requestFocus(FocusNode());

                        playlistController.searchSong(searchControllerr.text);
                      },
                      controller: searchControllerr,
                      hintText: 'Search song',
                      obscureText: false,
                    ),
                  ),
                ),
                ListView.builder(
                  shrinkWrap: true, // important
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: songs.length,
                  itemBuilder: (context, index) {
                    final song = songs[index];
                    playlistController.isLiked(song);

                    return Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Container(
                        padding: const EdgeInsets.all(8.0),
                        decoration: BoxDecoration(
                          color:
                              Theme.of(context).colorScheme.onPrimaryContainer,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: ListTile(
                          leading: Image.asset(song.albumImagepath),
                          title: Text(song.songname),
                          subtitle: Text(song.artistname),
                          trailing: SizedBox(
                            width: 40,
                            height: 40,
                            child: Obx(() {
                              final isLiked = playlistController.isLiked(song);
                              return IconButton(
                                icon: Icon(
                                  Icons.favorite,
                                  color: isLiked ? Colors.red : Colors.grey,
                                ),
                                onPressed: () {
                                  playlistController.toggleLike(song);
                                  SSnackbarUtil.showFadeSnackbar(
                                    context,
                                    isLiked
                                        ? 'Removed from favorites'
                                        : 'Added to favorites',
                                    SnackbarType.success,
                                  );
                                },
                              );
                            }),
                          ),
                          onTap: () => goToSong(index),
                        ),
                      ),
                    );
                  },
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
