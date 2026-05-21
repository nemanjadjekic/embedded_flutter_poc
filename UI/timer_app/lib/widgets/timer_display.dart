import 'package:flutter/material.dart';

import '../models/selected_field.dart';
import 'time_box.dart';
import 'timer_colon.dart';

class TimerDisplay extends StatelessWidget {
  const TimerDisplay({
    required this.hours,
    required this.minutes,
    required this.seconds,
    required this.selectedField,
    super.key,
  });

  final int hours;
  final int minutes;
  final int seconds;
  final SelectedField selectedField;

  String _twoDigits(int value) {
    return value.toString().padLeft(2, '0');
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        TimeBox(
          label: 'HOURS',
          value: _twoDigits(hours),
          selected: selectedField == SelectedField.hours,
        ),
        const TimerColon(),
        TimeBox(
          label: 'MINUTES',
          value: _twoDigits(minutes),
          selected: selectedField == SelectedField.minutes,
        ),
        const TimerColon(),
        TimeBox(
          label: 'SECONDS',
          value: _twoDigits(seconds),
          selected: selectedField == SelectedField.seconds,
        ),
      ],
    );
  }
}
