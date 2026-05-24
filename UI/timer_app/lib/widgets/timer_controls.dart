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
          key: const ValueKey('startPauseButton'),
          onPressed: actions.toggleTimer,
          child: Text(running ? 'Pause' : 'Start'),
        ),
        ElevatedButton(
          key: const ValueKey('resetButton'),
          onPressed: actions.resetTimer,
          child: const Text('Reset'),
        ),
        ElevatedButton(
          key: const ValueKey('leftButton'),
          onPressed: actions.selectPreviousField,
          child: const Text('← Left'),
        ),
        ElevatedButton(
          key: const ValueKey('rightButton'),
          onPressed: actions.selectNextField,
          child: const Text('Right →'),
        ),
        HoldButton(
          key: const ValueKey('upButton'),
          label: '↑ Up',
          onTap: actions.increaseSelectedField,
          onHoldStart: actions.startIncreaseHold,
          onHoldEnd: actions.stopHoldAction,
        ),
        HoldButton(
          key: const ValueKey('downButton'),
          label: '↓ Down',
          onTap: actions.decreaseSelectedField,
          onHoldStart: actions.startDecreaseHold,
          onHoldEnd: actions.stopHoldAction,
        ),
      ],
    );
  }
}
