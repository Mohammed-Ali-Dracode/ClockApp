import 'package:hive/hive.dart';

part 'timer_data.g.dart';

@HiveType(typeId: 1)
class TimerData extends HiveObject {
  @HiveField(0)
  String name;

  @HiveField(1)
  int durationInSeconds; // Current duration

  @HiveField(2)
  bool isRunning;

  @HiveField(3)
  DateTime? startTime;

  @HiveField(4)
  int? initialDurationInSeconds; // Make it nullable

  TimerData({
    required this.name,
    required this.durationInSeconds,
    this.isRunning = false,
    this.startTime,
  }) : initialDurationInSeconds = null {
    this.initialDurationInSeconds = initialDurationInSeconds ??
        durationInSeconds; // Use existing value or current duration
  }

  int get remainingTime {
    if (isRunning && startTime != null) {
      final elapsedTime = DateTime.now().difference(startTime!).inSeconds;
      final remaining = durationInSeconds - elapsedTime;
      return remaining > 0 ? remaining : 0; // Ensure no negative values
    }
    return durationInSeconds > 0 ? durationInSeconds : 0;
  }

  void start() {
    if (!isRunning) {
      startTime = DateTime.now();
      isRunning = true;
      save();
    }
  }

  void stop() {
    if (isRunning) {
      durationInSeconds = remainingTime;
      isRunning = false;
      startTime = null;
      save();
    }
  }

  void reset() {
    durationInSeconds = initialDurationInSeconds ??
        durationInSeconds; // Fallback to current duration if null
    isRunning = false;
    startTime = null;
    save();
  }
}
