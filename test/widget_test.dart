import 'package:flutter_test/flutter_test.dart';
import 'package:noor/main.dart';

void main() {
  testWidgets('Noor app smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const NoorApp());
    await tester.pumpAndSettle();
    expect(find.text('Noor'), findsOneWidget);
  });
}
