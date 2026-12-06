
import 'package:flutter_test/flutter_test.dart';
import 'package:valorant_clash/main.dart';

void main() {
  testWidgets('Counter increments smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const ValorantClash());

   expect(find.text('VALORANT CLASH'), findsOneWidget);
  });
}