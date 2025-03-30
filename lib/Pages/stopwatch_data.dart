import 'package:hive/hive.dart';

part 'stopwatch_data.g.dart';

@HiveType(typeId: 0)
class StopwatchData extends HiveObject {
  @HiveField(0)
  String name;

  @HiveField(1)
  int elapsedTimeMicroseconds;

  @HiveField(2)
  bool isRunning;

  @HiveField(3)
  DateTime? startTime;

  StopwatchData({
    required this.name,
    this.elapsedTimeMicroseconds = 0,
    this.isRunning = false,
    this.startTime,
  });

  Duration get elapsedTime {
    if (isRunning && startTime != null) {
      final additionalTime = DateTime.now().difference(startTime!);
      return Duration(microseconds: elapsedTimeMicroseconds) + additionalTime;
    }
    return Duration(microseconds: elapsedTimeMicroseconds);
  }

  void start() {
    if (!isRunning) {
      startTime = DateTime.now();
      isRunning = true;
      save(); // Persist state
    }
  }

  void stop() {
    if (isRunning) {
      elapsedTimeMicroseconds = elapsedTime.inMicroseconds;
      isRunning = false;
      startTime = null;
      save(); // Persist state
    }
  }

  void reset() {
    elapsedTimeMicroseconds = 0;
    isRunning = false;
    startTime = null;
    save(); // Persist state
  }
}
