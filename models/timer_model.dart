import 'dart:async';
import 'package:flutter/foundation.dart';

// Timer status enumeration
enum TimerStatus { running, paused, stopped }

class TimerModel with ChangeNotifier {
  int remainingTime;
  final int initialTime;
  TimerStatus _status = TimerStatus.stopped;
  Timer? _timer;

  TimerModel({required this.initialTime}) : remainingTime = initialTime;

  // Status getters
  TimerStatus get status => _status;
  bool get isRunning => _status == TimerStatus.running;
  bool get isPaused => _status == TimerStatus.paused;
  bool get isStopped => _status == TimerStatus.stopped;

  // Progress calculation (0.0 to 1.0)
  double get progress {
    if (initialTime == 0) return 0.0;
    return (initialTime - remainingTime) / initialTime;
  }

  // Start the timer
  void start() {
    if (_status == TimerStatus.running) return;

    _timer?.cancel();
    _status = TimerStatus.running;

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (remainingTime > 0) {
        remainingTime--;
        notifyListeners();
      } else {
        // Automatically stop when time reaches zero
        stop();
      }
    });

    notifyListeners();
  }

  // Pause the timer
  void pause() {
    if (_status != TimerStatus.running) return;

    _timer?.cancel();
    _status = TimerStatus.paused;
    notifyListeners();
  }

  // Stop the timer (reset to initial state)
  void stop() {
    _timer?.cancel();
    _status = TimerStatus.stopped;
    remainingTime = initialTime;
    notifyListeners();
  }

  // Toggle between pause and resume
  void togglePauseResume() {
    if (_status == TimerStatus.running) {
      pause();
    } else if (_status == TimerStatus.paused) {
      start();
    }
  }

  // Clean up resources
  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}