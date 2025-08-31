import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:music_app/theme/dark_mode.dart';
import 'package:music_app/theme/light_mode.dart';

class ThemeController extends GetxController {
  final Rx<ThemeData> _themeData = darkMode.obs;

  ThemeData get themeData => _themeData.value;
  bool get isDarkMode => _themeData.value == darkMode;

  void toggleTheme() {
    _themeData.value = isDarkMode ? lightMode : darkMode;
  }

  void setTheme(ThemeData theme) {
    _themeData.value = theme;
  }
}
