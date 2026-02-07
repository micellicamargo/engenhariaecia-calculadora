import 'package:flutter_test/flutter_test.dart';
import 'package:calculadora_vazao/app/app.dart';

void main() {
  testWidgets('App builds without crashing', (WidgetTester tester) async {
    await tester.pumpWidget(const ECApp());
    await tester.pumpAndSettle();

    expect(find.byType(ECApp), findsOneWidget);
  });
}
