import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

import 'package:timer_app/timer_app.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('starts, pauses and resets the timer', (tester) async {
    await tester.pumpWidget(const TimerApp());
    await tester.pumpAndSettle();

    final startPauseButton = find.byKey(const ValueKey('startPauseButton'));

    final resetButton = find.byKey(const ValueKey('resetButton'));

    await tester.tap(startPauseButton);
    await tester.pump();

    expect(find.text('RUNNING'), findsOneWidget);
    expect(find.text('Pause'), findsOneWidget);

    await tester.pump(const Duration(seconds: 2));

    expect(find.text('09'), findsOneWidget);
    expect(find.text('58'), findsOneWidget);

    await tester.tap(startPauseButton);
    await tester.pump();

    expect(find.text('PAUSED'), findsOneWidget);
    expect(find.text('Start'), findsOneWidget);

    await tester.tap(resetButton);
    await tester.pumpAndSettle();

    expect(find.text('10'), findsOneWidget);
    expect(find.text('PAUSED'), findsOneWidget);
  });
}
