import 'dart:async';
import 'package:flutter/material.dart';

enum TimerState { idle, running, paused }

class TimerProvider extends ChangeNotifier {
  Timer? _timer;

  DateTime? _startTime;
  Duration _elapsedBeforePause = Duration.zero;

  TimerState _state = TimerState.idle;

  TimerState get state => _state;

  bool get isRunning => _state == TimerState.running;
  bool get isPaused => _state == TimerState.paused;
  bool get isIdle => _state == TimerState.idle;

  Duration get elapsed {
    if (_state == TimerState.running && _startTime != null) {
      return _elapsedBeforePause + DateTime.now().difference(_startTime!);
    }

    return _elapsedBeforePause;
  }

  String get formattedTime {
    final totalSeconds = elapsed.inSeconds;

    final minutes = (totalSeconds ~/ 60).toString().padLeft(2, '0');

    final seconds = (totalSeconds % 60).toString().padLeft(2, '0');

    return '$minutes:$seconds';
  }

  void toggle() {
    if (isRunning) {
      _pause();
    } else {
      _start();
    }
  }

  void _start() {
    _startTime = DateTime.now();
    _state = TimerState.running;

    _timer?.cancel();

    _timer = Timer.periodic(
      const Duration(seconds: 1),
      (_) => notifyListeners(),
    );

    notifyListeners();
  }

  void _pause() {
    if (_startTime != null) {
      _elapsedBeforePause += DateTime.now().difference(_startTime!);
    }

    _timer?.cancel();
    _startTime = null;

    _state = TimerState.paused;
    notifyListeners();
  }

  void reset() {
    _timer?.cancel();

    _startTime = null;
    _elapsedBeforePause = Duration.zero;

    _state = TimerState.idle;
    notifyListeners();
  }
}
