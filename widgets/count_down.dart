import 'package:flutter/material.dart';
import '../../models/timer_model.dart';

class CountdownTimer extends StatefulWidget {
  final TimerModel timer;

  const CountdownTimer({
    super.key,
    required this.timer,
  });

  @override
  State<CountdownTimer> createState() => _CountdownTimerState();
}

class _CountdownTimerState extends State<CountdownTimer> {
  @override
  void initState() {
    super.initState();
    widget.timer.addListener(_onTimerChanged);
  }

  void _onTimerChanged() {
    setState(() {});
  }

  @override
  void dispose() {
    widget.timer.removeListener(_onTimerChanged);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Time display
          Text(
            _formatTime(widget.timer.remainingTime),
            style: const TextStyle(
              fontSize: 48,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),

          // Progress bar
          _buildProgressBar(),
          const SizedBox(height: 20),

          // Status indicator
          _buildStatusIndicator(),
          const SizedBox(height: 30),

          // Control buttons
          _buildControlButtons(),
        ],
      ),
    );
  }

  // Progress bar widget
  Widget _buildProgressBar() {
    return SizedBox(
      width: 200,
      height: 8,
      child: LinearProgressIndicator(
        value: widget.timer.progress,
        backgroundColor: Colors.grey[300],
        valueColor: AlwaysStoppedAnimation<Color>(
          _getProgressColor(widget.timer.status),
        ),
      ),
    );
  }

  // Status indicator
  Widget _buildStatusIndicator() {
    return Text(
      _getStatusText(widget.timer.status),
      style: TextStyle(
        fontSize: 16,
        color: _getStatusColor(widget.timer.status),
        fontWeight: FontWeight.w500,
      ),
    );
  }

  // Control buttons
  Widget _buildControlButtons() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Start/Pause button
        ElevatedButton(
          onPressed: () {
            if (widget.timer.isRunning) {
              widget.timer.pause();
            } else if (widget.timer.isPaused) {
              widget.timer.start();
            } else {
              widget.timer.start();
            }
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: _getMainButtonColor(widget.timer.status),
            foregroundColor: Colors.white,
            minimumSize: const Size(100, 48),
          ),
          child: Text(_getMainButtonText(widget.timer.status)),
        ),
        const SizedBox(width: 16),

        // Stop button (only show when timer is active)
        if (widget.timer.isRunning || widget.timer.isPaused)
          ElevatedButton(
            onPressed: widget.timer.stop,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
              minimumSize: const Size(80, 48),
            ),
            child: const Text('Stop'),
          ),
      ],
    );
  }

  // Format time as MM:SS
  String _formatTime(int seconds) {
    final minutes = (seconds ~/ 60).toString().padLeft(2, '0');
    final secs = (seconds % 60).toString().padLeft(2, '0');
    return '$minutes:$secs';
  }

  // Helper methods for UI states
  String _getStatusText(TimerStatus status) {
    switch (status) {
      case TimerStatus.running:
        return 'Running';
      case TimerStatus.paused:
        return 'Paused';
      case TimerStatus.stopped:
        return 'Ready';
    }
  }

  Color _getStatusColor(TimerStatus status) {
    switch (status) {
      case TimerStatus.running:
        return Colors.green;
      case TimerStatus.paused:
        return Colors.orange;
      case TimerStatus.stopped:
        return Colors.grey;
    }
  }

  Color _getProgressColor(TimerStatus status) {
    switch (status) {
      case TimerStatus.running:
        return Colors.blue;
      case TimerStatus.paused:
        return Colors.orange;
      case TimerStatus.stopped:
        return Colors.grey;
    }
  }

  String _getMainButtonText(TimerStatus status) {
    switch (status) {
      case TimerStatus.running:
        return 'Pause';
      case TimerStatus.paused:
        return 'Resume';
      case TimerStatus.stopped:
        return 'Start';
    }
  }

  Color _getMainButtonColor(TimerStatus status) {
    switch (status) {
      case TimerStatus.running:
        return Colors.orange;
      case TimerStatus.paused:
        return Colors.green;
      case TimerStatus.stopped:
        return Colors.blue;
    }
  }
}