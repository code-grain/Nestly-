import 'package:flutter_test/flutter_test.dart';
import 'package:nestly/main.dart';

void main() {
  testWidgets('Nestly app smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const NestlyApp());
    expect(find.byType(NestlyApp), findsOneWidget);
  });
}
