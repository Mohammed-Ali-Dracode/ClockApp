import 'package:clock_app/Pages/notification_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';
import 'package:clock_app/Pages/stopwatch_data.dart';
import 'package:clock_app/Pages/splash.dart';
import 'package:clock_app/Pages/timer_data.dart';
import 'package:clock_app/Themes/dark_mode.dart';
import 'package:clock_app/Themes/light_mode.dart';
import 'package:clock_app/Themes/theme_provider.dart';
import 'package:timezone/data/latest_all.dart' as tzdata;
import 'package:workmanager/workmanager.dart';

const String timerTask = "timerTask";

@pragma('vm:entry-point') // 👈 VERY IMPORTANT
void callbackDispatcher() {
  Workmanager().executeTask((task, inputData) async {
    if (task == "timerTask" && inputData != null) {
      final id = int.tryParse(inputData["id"].toString()) ?? 0;
      final title = inputData["title"] ?? "Timer Finished";
      final body = inputData["body"] ?? "Your timer is over!";

      await NotificationService().showInstant(
        id: id,
        title: title,
        body: body,
      );
    }

    return Future.value(true);
  });
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  tzdata.initializeTimeZones();

  await NotificationService().init(timeZone: 'Africa/Cairo');

  await Workmanager().initialize(
    callbackDispatcher, // 👈 this must be the same function above
    isInDebugMode: false, // set to false in release
  );

  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  await Hive.initFlutter();
  Hive.registerAdapter(StopwatchDataAdapter());
  Hive.registerAdapter(TimerDataAdapter());
  await Hive.openBox<StopwatchData>('stopwatches');
  await Hive.openBox<TimerData>('timers');

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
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
    final themeData = themeProvider.isDarkMode ? darkMode : lightMode;

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const SplashScreen(),
      theme: themeData,
    );
  }
}
