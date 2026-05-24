import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

import 'package:timer_app/timer_app.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('shows initial timer state', (tester) async {
    await tester.pumpWidget(const TimerApp());
    await tester.pumpAndSettle();

    expect(find.text('Embedded Flutter Timer'), findsOneWidget);
    expect(find.text('10'), findsOneWidget);
    expect(find.text('00'), findsNWidgets(2));
    expect(find.text('PAUSED'), findsOneWidget);
    expect(find.text('Start'), findsOneWidget);
    expect(find.text('Reset'), findsOneWidget);
    expect(find.text('Right →'), findsOneWidget);
    expect(find.text('← Left'), findsOneWidget);
    expect(find.text('↑ Up'), findsOneWidget);
    expect(find.text('↓ Down'), findsOneWidget);
  });
}
