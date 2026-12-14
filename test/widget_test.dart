import 'package:flutter_test/flutter_test.dart';
import 'package:opsoknas_app/main.dart';

void main() {
  testWidgets('Opsoknas app renders the home page', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const OpsoknasApp());

    expect(find.text('Opsoknas'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Klean'), findsOneWidget);
    expect(find.text('Derleng'), findsOneWidget);
    expect(find.text('Tenh'), findsOneWidget);
  });
}
