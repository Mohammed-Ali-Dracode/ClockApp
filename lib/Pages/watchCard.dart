import 'dart:async';
import 'package:clock_app/Pages/notification_service.dart';
import 'package:flutter/material.dart';
import 'package:clock_app/Pages/timer_data.dart';

class WatchCard extends StatefulWidget {
  final dynamic data;
  final VoidCallback onStateChanged;
  final VoidCallback onDelete;

  const WatchCard({
    Key? key,
    required this.data,
    required this.onStateChanged,
    required this.onDelete,
  }) : super(key: key);

  @override
  State<WatchCard> createState() => _WatchCardState();
}

class _WatchCardState extends State<WatchCard> {
  Timer? _uiTimer; // just for UI refresh

  @override
  void initState() {
    super.initState();
    _startUITimerIfNeeded();
  }

  @override
  void dispose() {
    _uiTimer?.cancel();
    super.dispose();
  }

  Future<void> _scheduleEndNotification(int durationInSeconds) async {
    final id = widget.data.hashCode;
    final title = "⏰ Timer Finished";
    final body = widget.data.name.isNotEmpty
        ? widget.data.name
        : "Your timer is complete!";

    await NotificationService().scheduleNotification(
      id: id,
      title: title,
      body: body,
      after: Duration(seconds: durationInSeconds),
    );
  }

  /// UI ticking (does not affect actual timer logic)
  void _startUITimerIfNeeded() {
    _uiTimer?.cancel();
    if (widget.data.isRunning) {
      _uiTimer = Timer.periodic(const Duration(seconds: 1), (_) {
        setState(() {});
        widget.onStateChanged();
      });

      if (widget.data is TimerData) {
        // Schedule native notification for when it should finish
        _scheduleEndNotification(widget.data.remainingTime);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Card(
        color: Theme.of(context).colorScheme.background,
        margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
        child: ListTile(
          title: Text(
            widget.data.name,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          subtitle: Text(
            widget.data is TimerData
                ? (widget.data.remainingTime <= 0
                    ? "Completed"
                    : _formatDuration(
                        Duration(seconds: widget.data.remainingTime)))
                : _formatDuration(widget.data.elapsedTime),
            style: const TextStyle(fontSize: 16),
          ),
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                icon: Icon(
                  widget.data.isRunning ? Icons.pause : Icons.play_arrow,
                  color: Colors.blue,
                ),
                onPressed: () {
                  setState(() {
                    if (widget.data.isRunning) {
                      widget.data.stop();
                      _uiTimer?.cancel();
                      NotificationService().cancel(widget.data.hashCode);
                    } else {
                      widget.data.start();
                      _startUITimerIfNeeded();
                    }
                  });
                  widget.onStateChanged();
                },
              ),
              IconButton(
                icon: const Icon(Icons.replay, color: Colors.orange),
                onPressed: () {
                  setState(() {
                    if (widget.data is TimerData) {
                      widget.data.reset();
                      widget.data.remainingTime = widget.data.initialDuration;
                      NotificationService().cancel(widget.data.hashCode);
                    } else {
                      widget.data.reset();
                    }
                    _uiTimer?.cancel();
                  });
                  widget.onStateChanged();
                },
              ),
              IconButton(
                icon: const Icon(Icons.delete, color: Colors.red),
                onPressed: () {
                  NotificationService().cancel(widget.data.hashCode);
                  widget.onDelete();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final hours = twoDigits(duration.inHours);
    final minutes = twoDigits(duration.inMinutes.remainder(60));
    final seconds = twoDigits(duration.inSeconds.remainder(60));
    return "$hours:$minutes:$seconds";
  }
}
