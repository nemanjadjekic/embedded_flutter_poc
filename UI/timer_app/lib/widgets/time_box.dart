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
