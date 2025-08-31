import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:music_app/music/pages/home_page.dart';
import 'package:music_app/theme/theme_provider.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:music_app/music/models/song.dart';

void main() async {
  Get.put(ThemeController()); // Inject ThemeController globally
  await Hive.initFlutter();
  Hive.registerAdapter(SongAdapter());
  await Hive.openBox<Song>('likedSongsBox');
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  final ThemeController themeController = Get.find();

  MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() => GetMaterialApp(
          debugShowCheckedModeBanner: false,
          theme: themeController.themeData,
          home: MyHomePage(),
        ));
  }
}
