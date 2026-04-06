import 'package:flutter_test/flutter_test.dart';
import 'package:trade_hub/main.dart';

void main() {
  testWidgets('Splash screen shows TradeHub text', (WidgetTester tester) async {
    await tester.pumpWidget(const TradeHubApp());
    expect(find.text('TradeHub'), findsOneWidget);
  });
}
