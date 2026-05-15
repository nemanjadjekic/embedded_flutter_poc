
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:timer_app/main.dart';

void main() {
  testWidgets('Timer app shows initial paused state', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const TimerApp());

    expect(find.text('Embedded Flutter Timer'), findsOneWidget);
    expect(find.text('00:00'), findsOneWidget);
    expect(find.text('PAUSED'), findsOneWidget);
    expect(find.text('SPACE → Start/Pause\nR → Reset'), findsOneWidget);
  });

  testWidgets('Space key starts the timer', (WidgetTester tester) async {
    await tester.pumpWidget(const TimerApp());

    await tester.sendKeyEvent(LogicalKeyboardKey.space);
    await tester.pump();

    expect(find.text('RUNNING'), findsOneWidget);
  });

  testWidgets('Timer increments after one second', (WidgetTester tester) async {
    await tester.pumpWidget(const TimerApp());

    await tester.sendKeyEvent(LogicalKeyboardKey.space);
    await tester.pump();

    await tester.pump(const Duration(seconds: 1));

    expect(find.text('00:01'), findsOneWidget);
  });

  testWidgets('Space key pauses the timer', (WidgetTester tester) async {
    await tester.pumpWidget(const TimerApp());

    await tester.sendKeyEvent(LogicalKeyboardKey.space);
    await tester.pump();

    expect(find.text('RUNNING'), findsOneWidget);

    await tester.sendKeyEvent(LogicalKeyboardKey.space);
    await tester.pump();

    expect(find.text('PAUSED'), findsOneWidget);
  });

  testWidgets('R key resets the timer', (WidgetTester tester) async {
    await tester.pumpWidget(const TimerApp());

    await tester.sendKeyEvent(LogicalKeyboardKey.space);
    await tester.pump();

    await tester.pump(const Duration(seconds: 3));

    expect(find.text('00:03'), findsOneWidget);

    await tester.sendKeyEvent(LogicalKeyboardKey.keyR);
    await tester.pump();

    expect(find.text('00:00'), findsOneWidget);
    expect(find.text('PAUSED'), findsOneWidget);
  });
}
