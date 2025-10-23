import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest_all.dart' as tzdata;
import 'package:workmanager/workmanager.dart';

class NotificationService {
  NotificationService._internal();
  static final NotificationService _instance = NotificationService._internal();
  factory NotificationService() => _instance;

  final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();

  Future<void> init({String? timeZone}) async {
    tzdata.initializeTimeZones();
    if (timeZone != null) {
      try {
        tz.setLocalLocation(tz.getLocation(timeZone));
      } catch (_) {}
    }

    const androidInit = AndroidInitializationSettings('@mipmap/launcher_icon');
    const initSettings = InitializationSettings(android: androidInit);

    await flutterLocalNotificationsPlugin.initialize(initSettings);

    final androidImplementation =
        flutterLocalNotificationsPlugin.resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>();

    await androidImplementation?.requestNotificationsPermission();
    await androidImplementation?.requestExactAlarmsPermission();

    const androidChannel = AndroidNotificationChannel(
      'timer_channel_id',
      'Timer Notifications',
      description: 'Notifications for timers',
      importance: Importance.max,
      playSound: true,
      sound: RawResourceAndroidNotificationSound('alarm'),
    );

    await androidImplementation?.createNotificationChannel(androidChannel);
  }

  Future<void> showInstant({
    required int id,
    required String title,
    required String body,
  }) async {
    final androidDetails = AndroidNotificationDetails(
      'timer_channel_id',
      'Timer Notifications',
      channelDescription: 'Notifications for timers',
      importance: Importance.max,
      priority: Priority.high,
      playSound: true,
      sound: RawResourceAndroidNotificationSound('alarm'),
    );
    final platform = NotificationDetails(android: androidDetails);

    await flutterLocalNotificationsPlugin.show(id, title, body, platform);
  }

  Future<void> scheduleNotification({
    required int id,
    required String title,
    required String body,
    required Duration after,
  }) async {
    await Workmanager().registerOneOffTask(
      id.toString(), // unique ID
      "timerTask", // 👈 must match the check in callbackDispatcher
      initialDelay: after,
      inputData: {
        "id": id,
        "title": title,
        "body": body,
      },
    );
  }

  Future<void> cancel(int id) => flutterLocalNotificationsPlugin.cancel(id);
  Future<void> cancelAll() => flutterLocalNotificationsPlugin.cancelAll();
}
