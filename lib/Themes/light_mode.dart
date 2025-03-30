import 'package:flutter/material.dart';

ThemeData lightMode = ThemeData(
  colorScheme: ColorScheme.light(
    surface: const Color.fromARGB(255, 250, 250, 250),
    tertiary: Colors.white,
    inversePrimary: const Color.fromARGB(255, 30, 30, 30),
    inverseSurface: const Color.fromARGB(255, 37, 37, 37),
    background: const Color.fromARGB(255, 244, 244, 248),
    secondary: Colors.grey.shade400,
    primary: const Color.fromARGB(255, 230, 230, 234),
    error: const Color.fromARGB(255, 0, 8, 255),
  ),
);
