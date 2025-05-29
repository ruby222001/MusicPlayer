import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:music_app/components/drawer.dart';
import 'package:music_app/models/playlist.dart';
import 'package:music_app/pages/song_page.dart';

class MyHomePage extends StatelessWidget {
  MyHomePage({super.key});

  final PlaylistController playlistController = Get.put(PlaylistController());

  void goToSong(int index) {
    playlistController.currentSongIndex.value = index;
    playlistController.play();
    Get.to(() => const SongPage());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Theme.of(context).colorScheme.background,
        appBar: AppBar(
          title: const Center(child: Text('P L A Y L I S T')),
          actions: [
            GestureDetector(
                onTap: () {
                  Get.to(() => SongPage());
                },
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Icon(Icons.queue_music),
                ))
          ],
        ),
        drawer: const MyDrawer(),
        body: ListView.builder(
          itemCount: playlistController.playlist.length,
          itemBuilder: (context, index) {
            final song = playlistController.playlist[index];
            return Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                padding: const EdgeInsets.all(8.0),
                decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.onPrimaryContainer,
                    borderRadius: BorderRadius.circular(12)),
                child: ListTile(
                  title: Text(song.songname),
                  leading: Image.asset(song.albumImagepath),
                  subtitle: Text(song.artistname),
                  onTap: () => goToSong(index),
                ),
              ),
            );
          },
        ));
  }
}
