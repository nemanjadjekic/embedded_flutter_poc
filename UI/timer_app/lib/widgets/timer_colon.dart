import 'package:flutter/material.dart';

class TimerColon extends StatelessWidget {
  const TimerColon({super.key});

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
