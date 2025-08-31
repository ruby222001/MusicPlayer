import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:music_app/music/controller/playlist.dart';

class LikedSongsPage extends StatelessWidget {
  final PlaylistController likedController = Get.find();

   LikedSongsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Liked Songs")),
      body: Obx(() {
        if (likedController.likedSongs.isEmpty) {
          return const Center(child: Text("No liked songs yet."));
        }
        return ListView.builder(
          itemCount: likedController.likedSongs.length,
          itemBuilder: (context, index) {
            final song = likedController.likedSongs[index];
            return ListTile(
              leading: Image.asset(song.albumImagepath),
              title: Text(song.songname),
              subtitle: Text(song.artistname),
            );
          },
        );
      }),
    );
  }
}
