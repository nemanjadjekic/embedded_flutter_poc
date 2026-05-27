import 'package:flutter/material.dart';

class TimeBox extends StatelessWidget {
  const TimeBox({
    required this.label,
    required this.value,
    required this.selected,
    super.key,
  });

  final String label;
  final String value;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      width: 170,
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
      decoration: BoxDecoration(
        color: selected
            ? colorScheme.primaryContainer
            : colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: selected ? colorScheme.primary : colorScheme.outline,
          width: selected ? 3 : 1,
        ),
      ),
      child: Column(
        spacing: 12,
        children: [
          Text(label, style: textTheme.titleMedium),
          Text(value, style: textTheme.displayLarge),
        ],
      ),
    );
  }
}
