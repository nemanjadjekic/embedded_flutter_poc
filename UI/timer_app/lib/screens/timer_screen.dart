import 'dart:async';

import 'package:flutter/material.dart';

import '../models/selected_field.dart';
import '../models/timer_actions.dart';
import '../models/timer_value.dart';
import '../widgets/timer_controls.dart';
import '../widgets/timer_display.dart';
import '../widgets/timer_instructions.dart';

class TimerScreen extends StatefulWidget {
  const TimerScreen({super.key});

  @override
  State<TimerScreen> createState() => _TimerScreenState();
}

class _TimerScreenState extends State<TimerScreen> implements TimerActions {
  Timer? _timer;
  Timer? _holdTimer;

  TimerValue _time = TimerValue.defaultValue();

  bool _running = false;
  SelectedField _selectedField = SelectedField.minutes;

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

    if (_time.isZero) {
      return;
    }

    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (_time.totalSeconds <= 1) {
        _timer?.cancel();
        _timer = null;

        setState(() {
          _time = TimerValue.zero();
          _running = false;
        });

        return;
      }

      setState(() {
        _time = _time.tickDown();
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
      _time = TimerValue.defaultValue();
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
      _time = _time.increase(_selectedField);
    });
  }

  @override
  void decreaseSelectedField() {
    if (_running) {
      return;
    }

    setState(() {
      _time = _time.decrease(_selectedField);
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
                hours: _time.hours,
                minutes: _time.minutes,
                seconds: _time.seconds,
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
