import 'package:flutter/material.dart';

class HoldButton extends StatelessWidget {
  const HoldButton({
    required this.label,
    required this.onTap,
    required this.onHoldStart,
    required this.onHoldEnd,
    super.key,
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
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.primary,
          borderRadius: BorderRadius.circular(4),
        ),
        child: Text(
          label,
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
            color: Theme.of(context).colorScheme.onPrimary,
          ),
        ),
      ),
    );
  }
}
