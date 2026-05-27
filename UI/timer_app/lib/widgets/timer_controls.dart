import 'package:flutter/material.dart';

import '../models/timer_actions.dart';
import 'hold_button.dart';

class TimerControls extends StatelessWidget {
  const TimerControls({
    required this.running,
    required this.actions,
    super.key,
  });

  final bool running;
  final TimerActions actions;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      alignment: WrapAlignment.center,
      spacing: 16,
      runSpacing: 16,
      children: [
        ElevatedButton(
          onPressed: actions.toggleTimer,
          child: Text(running ? 'Pause' : 'Start'),
        ),
        ElevatedButton(
          onPressed: actions.resetTimer,
          child: const Text('Reset'),
        ),
        ElevatedButton(
          onPressed: actions.selectPreviousField,
          child: const Text('← Left'),
        ),
        ElevatedButton(
          onPressed: actions.selectNextField,
          child: const Text('Right →'),
        ),
        HoldButton(
          label: '↑ Up',
          onTap: actions.increaseSelectedField,
          onHoldStart: actions.startIncreaseHold,
          onHoldEnd: actions.stopHoldAction,
        ),
        HoldButton(
          label: '↓ Down',
          onTap: actions.decreaseSelectedField,
          onHoldStart: actions.startDecreaseHold,
          onHoldEnd: actions.stopHoldAction,
        ),
      ],
    );
  }
}
