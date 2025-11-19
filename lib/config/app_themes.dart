import 'package:flutter/material.dart';

class AppThemes {
  static final lightTheme = ThemeData.light().copyWith(
    primaryColor: Colors.blue,
    scaffoldBackgroundColor: Colors.white
  );

  static final darkTheme = ThemeData.dark().copyWith(
    primaryColor: Colors.purple,
    scaffoldBackgroundColor: Colors.black
  );

  static void printDebug() {
    print("DEBUG: Themes Loaded - Light & Dark");
  }
}