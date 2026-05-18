import 'dart:async';

import 'package:flutter/material.dart';

void main() {
  runApp(const TimerApp());
}

class TimerApp extends StatelessWidget {
  const TimerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Embedded Flutter Timer',
      theme: ThemeData.dark(),
      home: const TimerScreen(),
    );
  }
}

enum SelectedField { hours, minutes, seconds }

class TimerScreen extends StatefulWidget {
  const TimerScreen({super.key});

  @override
  State<TimerScreen> createState() => _TimerScreenState();
}

class _TimerScreenState extends State<TimerScreen> {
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

  void _toggleTimer() {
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

  void _resetTimer() {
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

  void _selectPreviousField() {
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

  void _selectNextField() {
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

  void _increaseSelectedField() {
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

  void _decreaseSelectedField() {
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

  void _stopHoldAction() {
    _holdTimer?.cancel();
    _holdTimer = null;
  }

  String _twoDigits(int value) {
    return value.toString().padLeft(2, '0');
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
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _TimeBox(
                    label: 'HOURS',
                    value: _twoDigits(_hours),
                    selected: _selectedField == SelectedField.hours,
                  ),
                  const _Colon(),
                  _TimeBox(
                    label: 'MINUTES',
                    value: _twoDigits(_minutes),
                    selected: _selectedField == SelectedField.minutes,
                  ),
                  const _Colon(),
                  _TimeBox(
                    label: 'SECONDS',
                    value: _twoDigits(_seconds),
                    selected: _selectedField == SelectedField.seconds,
                  ),
                ],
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
              Wrap(
                alignment: WrapAlignment.center,
                spacing: 16,
                runSpacing: 16,
                children: [
                  ElevatedButton(
                    onPressed: _toggleTimer,
                    child: Text(_running ? 'Pause' : 'Start'),
                  ),
                  ElevatedButton(
                    onPressed: _resetTimer,
                    child: const Text('Reset'),
                  ),
                  ElevatedButton(
                    onPressed: _selectPreviousField,
                    child: const Text('← Left'),
                  ),
                  ElevatedButton(
                    onPressed: _selectNextField,
                    child: const Text('Right →'),
                  ),
                  _HoldButton(
                    label: '↑ Up',
                    onTap: _increaseSelectedField,
                    onHoldStart: () => _startHoldAction(_increaseSelectedField),
                    onHoldEnd: _stopHoldAction,
                  ),
                  _HoldButton(
                    label: '↓ Down',
                    onTap: _decreaseSelectedField,
                    onHoldStart: () => _startHoldAction(_decreaseSelectedField),
                    onHoldEnd: _stopHoldAction,
                  ),
                ],
              ),
              const SizedBox(height: 32),
              const Text(
                'Start/Pause → starts or pauses the timer\n'
                'Reset → returns timer to 00:10:00\n'
                'Left/Right → selects hours, minutes or seconds\n'
                'Up/Down → changes selected value\n'
                'Hold Up/Down → changes value continuously',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 20),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HoldButton extends StatelessWidget {
  const _HoldButton({
    required this.label,
    required this.onTap,
    required this.onHoldStart,
    required this.onHoldEnd,
  });

  final String label;
  final VoidCallback onTap;
  final VoidCallback onHoldStart;
  final VoidCallback onHoldEnd;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      onLongPressStart: (_) {
        onHoldStart();
      },
      onLongPressEnd: (_) {
        onHoldEnd();
      },
      onLongPressCancel: onHoldEnd,
      child: ElevatedButton(onPressed: null, child: Text(label)),
    );
  }
}

class _TimeBox extends StatelessWidget {
  const _TimeBox({
    required this.label,
    required this.value,
    required this.selected,
  });

  final String label;
  final String value;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 170,
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
      decoration: BoxDecoration(
        color: selected ? Colors.blueGrey : Colors.black26,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: selected ? Colors.lightBlueAccent : Colors.white24,
          width: selected ? 3 : 1,
        ),
      ),
      child: Column(
        children: [
          Text(label, style: const TextStyle(fontSize: 16, letterSpacing: 1.5)),
          const SizedBox(height: 12),
          Text(
            value,
            style: const TextStyle(fontSize: 72, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}

class _Colon extends StatelessWidget {
  const _Colon();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 14),
      child: Text(
        ':',
        style: TextStyle(fontSize: 72, fontWeight: FontWeight.bold),
      ),
    );
  }
}
