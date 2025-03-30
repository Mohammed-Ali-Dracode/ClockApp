import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';
import 'package:clock_app/Pages/stopwatch_data.dart';
import 'package:clock_app/Pages/splash.dart';
import 'package:clock_app/Pages/timer_data.dart';
import 'package:clock_app/Themes/dark_mode.dart';
import 'package:clock_app/Themes/light_mode.dart';
import 'package:clock_app/Themes/theme_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();
  Hive.registerAdapter(StopwatchDataAdapter());
  Hive.registerAdapter(TimerDataAdapter());

  await Hive.openBox<StopwatchData>('stopwatches');
  await Hive.openBox<TimerData>('timers');

  final themeProvider = ThemeProvider();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (context) => themeProvider,
        ),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    ThemeData themeData = themeProvider.isDarkMode ? darkMode : lightMode;

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const SplashScreen(),
      theme: themeData,
    );
  }
}
