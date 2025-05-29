import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:music_app/pages/home_page.dart';
import 'package:music_app/theme/theme_provider.dart';

void main() {
  Get.put(ThemeController()); // Inject ThemeController globally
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
