import 'package:flutter/material.dart';

class TimerInstructions extends StatelessWidget {
  const TimerInstructions({super.key});

  @override
  Widget build(BuildContext context) {
    return const Text(
      'Start/Pause → starts or pauses the timer\n'
      'Reset → returns timer to 00:10:00\n'
      'Left/Right → selects hours, minutes or seconds\n'
      'Up/Down → changes selected value\n'
      'Hold Up/Down → changes value continuously',
      textAlign: TextAlign.center,
      style: TextStyle(fontSize: 20),
    );
  }
}
