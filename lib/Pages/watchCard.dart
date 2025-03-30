import 'dart:async';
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

class _WatchCardState extends State<WatchCard> with WidgetsBindingObserver {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _startTimerIfNeeded();
  }

  @override
  void dispose() {
    _timer?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  void _startTimerIfNeeded() {
    if (widget.data.isRunning) {
      _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
        if (widget.data is TimerData && widget.data.remainingTime <= 0) {
          widget.data.stop();
          _timer?.cancel();
        }
        setState(() {});
        widget.onStateChanged();
      });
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
                      _timer?.cancel();
                    } else {
                      widget.data.start();
                      _startTimerIfNeeded();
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
                    } else {
                      widget.data.reset();
                    }
                    _timer?.cancel();
                  });
                  widget.onStateChanged();
                },
              ),
              IconButton(
                icon: const Icon(Icons.delete, color: Colors.red),
                onPressed: widget.onDelete,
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
