import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

import 'package:timer_app/timer_app.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('changes selected time fields with cyclic limits', (
    tester,
  ) async {
    await tester.pumpWidget(const TimerApp());
    await tester.pumpAndSettle();

    final rightButton = find.byKey(const ValueKey('rightButton'));

    final leftButton = find.byKey(const ValueKey('leftButton'));

    final upButton = find.byKey(const ValueKey('upButton'));

    final downButton = find.byKey(const ValueKey('downButton'));

    await tester.tap(upButton);
    await tester.pumpAndSettle();

    expect(find.text('11'), findsOneWidget);

    await tester.tap(downButton);
    await tester.pumpAndSettle();

    expect(find.text('10'), findsOneWidget);

    await tester.tap(rightButton);
    await tester.pumpAndSettle();

    await tester.tap(downButton);
    await tester.pumpAndSettle();

    expect(find.text('59'), findsOneWidget);

    await tester.tap(leftButton);
    await tester.pumpAndSettle();

    await tester.tap(downButton);
    await tester.pumpAndSettle();

    expect(find.text('09'), findsOneWidget);
  });
}
