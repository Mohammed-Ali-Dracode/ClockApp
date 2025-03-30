import 'package:flutter/material.dart';

ThemeData darkMode = ThemeData(
  colorScheme: ColorScheme.dark(
    surface: const Color.fromARGB(255, 30, 30, 30),
    tertiary: const Color.fromARGB(255, 25, 25, 25),
    inversePrimary: const Color.fromARGB(255, 250, 250, 250),
    inverseSurface: const Color.fromARGB(255, 243, 243, 243),
    background: const Color.fromARGB(255, 36, 36, 36),
    secondary: Colors.grey.shade700,
    primary: const Color.fromARGB(255, 50, 50, 50),
    error: const Color.fromARGB(255, 0, 8, 255),
  ),
);
