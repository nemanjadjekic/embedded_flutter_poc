import 'dart:async';

import 'package:flutter/material.dart';

import '../models/selected_field.dart';
import '../models/timer_actions.dart';
import '../widgets/timer_controls.dart';
import '../widgets/timer_display.dart';
import '../widgets/timer_instructions.dart';

class TimerScreen extends StatefulWidget {
  const TimerScreen({super.key});

  @override
  State<TimerScreen> createState() => _TimerScreenState();
}

class _TimerScreenState extends State<TimerScreen> implements TimerActions {
  static const int defaultHours = 0;
  static const int defaultMinutes = 10;
  static const int defaultSeconds = 0;

  Timer? _timer;
  Timer? _holdTimer;

  int _hours = defaultHours;
  int _minutes = defaultMinutes;
  int _seconds = defaultSeconds;

  bool _running = false;
  SelectedField _selectedField = SelectedField.minutes;

  int get _totalSeconds {
    return (_hours * 3600) + (_minutes * 60) + _seconds;
  }

  void _setFromTotalSeconds(int totalSeconds) {
    _hours = totalSeconds ~/ 3600;
    _minutes = (totalSeconds % 3600) ~/ 60;
    _seconds = totalSeconds % 60;
  }

  @override
  void toggleTimer() {
    if (_running) {
      _timer?.cancel();
      _timer = null;

      setState(() {
        _running = false;
      });

      return;
    }

    if (_totalSeconds == 0) {
      return;
    }

    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (_totalSeconds <= 1) {
        _timer?.cancel();
        _timer = null;

        setState(() {
          _hours = 0;
          _minutes = 0;
          _seconds = 0;
          _running = false;
        });

        return;
      }

      setState(() {
        _setFromTotalSeconds(_totalSeconds - 1);
      });
    });

    setState(() {
      _running = true;
    });
  }

  @override
  void resetTimer() {
    _timer?.cancel();
    _timer = null;

    setState(() {
      _hours = defaultHours;
      _minutes = defaultMinutes;
      _seconds = defaultSeconds;
      _running = false;
      _selectedField = SelectedField.minutes;
    });
  }

  @override
  void selectPreviousField() {
    if (_running) {
      return;
    }

    setState(() {
      if (_selectedField == SelectedField.hours) {
        _selectedField = SelectedField.seconds;
      } else if (_selectedField == SelectedField.minutes) {
        _selectedField = SelectedField.hours;
      } else {
        _selectedField = SelectedField.minutes;
      }
    });
  }

  @override
  void selectNextField() {
    if (_running) {
      return;
    }

    setState(() {
      if (_selectedField == SelectedField.hours) {
        _selectedField = SelectedField.minutes;
      } else if (_selectedField == SelectedField.minutes) {
        _selectedField = SelectedField.seconds;
      } else {
        _selectedField = SelectedField.hours;
      }
    });
  }

  @override
  void increaseSelectedField() {
    if (_running) {
      return;
    }

    setState(() {
      if (_selectedField == SelectedField.hours) {
        _hours = (_hours + 1) % 24;
      } else if (_selectedField == SelectedField.minutes) {
        _minutes = (_minutes + 1) % 60;
      } else {
        _seconds = (_seconds + 1) % 60;
      }
    });
  }

  @override
  void decreaseSelectedField() {
    if (_running) {
      return;
    }

    setState(() {
      if (_selectedField == SelectedField.hours) {
        _hours = _hours == 0 ? 23 : _hours - 1;
      } else if (_selectedField == SelectedField.minutes) {
        _minutes = _minutes == 0 ? 59 : _minutes - 1;
      } else {
        _seconds = _seconds == 0 ? 59 : _seconds - 1;
      }
    });
  }

  void _startHoldAction(VoidCallback action) {
    if (_running) {
      return;
    }

    action();

    _holdTimer?.cancel();
    _holdTimer = Timer.periodic(const Duration(milliseconds: 150), (_) {
      action();
    });
  }

  @override
  void startIncreaseHold() {
    _startHoldAction(increaseSelectedField);
  }

  @override
  void startDecreaseHold() {
    _startHoldAction(decreaseSelectedField);
  }

  @override
  void stopHoldAction() {
    _holdTimer?.cancel();
    _holdTimer = null;
  }

  @override
  void dispose() {
    _timer?.cancel();
    _holdTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'Embedded Flutter Timer',
                style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 32),
              TimerDisplay(
                hours: _hours,
                minutes: _minutes,
                seconds: _seconds,
                selectedField: _selectedField,
              ),
              const SizedBox(height: 32),
              Text(
                _running ? 'RUNNING' : 'PAUSED',
                style: TextStyle(
                  fontSize: 28,
                  color: _running ? Colors.green : Colors.orange,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 32),
              TimerControls(running: _running, actions: this),
              const SizedBox(height: 32),
              const TimerInstructions(),
            ],
          ),
        ),
      ),
    );
  }
}
