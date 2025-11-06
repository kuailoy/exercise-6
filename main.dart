import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/timer_manage.dart';
import 'widgets/count_down.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => TimerManager(),
      child: const TabBarApp(),
    ),
  );
}

class TabBarApp extends StatelessWidget {
  const TabBarApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Consumer<TimerManager>(
        builder: (context, timerManager, child) {
          return DefaultTabController(
            length: timerManager.timers.length,
            child: Scaffold(
              appBar: AppBar(
                title: const Text('Multi Timer'),
                bottom: const TabBar(
                  tabs: <Widget>[
                    Tab(child: Text("Timer 1")),
                    Tab(child: Text("Timer 2")),
                    Tab(child: Text("Timer 3")),
                  ],
                ),
              ),
              body: TabBarView(
                children: timerManager.timers.map((timer) {
                  return CountdownTimer(timer: timer);
                }).toList(),
              ),
            ),
          );
        },
      ),
    );
  }
}