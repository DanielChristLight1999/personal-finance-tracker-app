import 'package:flutter_test/flutter_test.dart';
import 'package:frontend/main.dart';

void main() {
  testWidgets('App renders without crashing', (WidgetTester tester) async {
    await tester.pumpWidget(const FinanceTrackerApp());
    expect(find.text('Finance Tracker'), findsOneWidget);
  });
}
