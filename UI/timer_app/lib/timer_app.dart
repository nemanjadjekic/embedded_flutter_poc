import 'package:flutter/material.dart';

import 'screens/timer_screen.dart';
import 'theme/app_theme.dart';

class TimerApp extends StatelessWidget {
  const TimerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Embedded Flutter Timer',
      theme: AppTheme.darkTheme,
      home: const TimerScreen(),
    );
  }
}
