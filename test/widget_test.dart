import 'package:flutter_test/flutter_test.dart';
import 'package:project/main.dart';

void main() {
  testWidgets('GreenPoint screen loads successfully', (
    WidgetTester tester,
  ) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify that our GreenPoint screen is loaded.
    expect(find.text('GreenPoint'), findsOneWidget);
    expect(find.text('Mr. G'), findsOneWidget);
  });
}
