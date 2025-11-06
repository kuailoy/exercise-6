import 'package:flutter/foundation.dart';
import '../models/timer_model.dart';

class TimerManager with ChangeNotifier {
  final List<TimerModel> timers = [];

  TimerManager() {
    // Initialize multiple independent timers
    timers.add(TimerModel(initialTime: 30));
    timers.add(TimerModel(initialTime: 60));
    timers.add(TimerModel(initialTime: 120));
  }

  // Clean up all timers
  @override
  void dispose() {
    for (final timer in timers) {
      timer.dispose();
    }
    super.dispose();
  }
}