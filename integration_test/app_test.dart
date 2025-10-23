import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:flutter_testing/main.dart' as app;

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('Counter increments smoke test', (WidgetTester tester) async {
    // Start the app
    app.main();
    await tester.pumpAndSettle();
    int number = 0;
    for (var i = 0; i < 15; i++) {
      // Verify the counter starts at 0
      expect(find.text('${number}'), findsOneWidget);
      expect(find.text('${number + 1}'), findsNothing);

      // Tap the '+' icon and trigger a frame
      await tester.tap(find.byIcon(Icons.add));
      await tester.pumpAndSettle();

      // Verify the counter increments to 1
      expect(find.text('${number}'), findsNothing);
      expect(find.text('${number + 1}'), findsOneWidget);
      number++;
    }
    expect(find.text('${number}'), findsOneWidget);
    expect(find.text('0'), findsNothing);

    // Reset the counter to 0
    await tester.tap(find.byIcon(Icons.exposure_zero));
    await tester.pumpAndSettle();
    // Verify the counter resets to 0
    expect(find.text('0'), findsOneWidget);
    expect(find.text('${number}'), findsNothing);
  });
}