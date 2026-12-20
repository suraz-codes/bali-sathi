import 'package:flutter_test/flutter_test.dart';

import 'package:bali_sathi/main.dart';

void main() {
  testWidgets('Language selection screen shows buttons and bottom message', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const BaliSathiApp());

    expect(find.text('Bali Sathi'), findsOneWidget);
    expect(find.text('Lamahi, Dang'), findsOneWidget);
    expect(find.text('नेपाली'), findsOneWidget);
    expect(find.text('थारु'), findsOneWidget);
    expect(find.text('English'), findsOneWidget);

    await tester.tap(find.text('नेपाली'));
    await tester.pump();
    expect(find.text('You selected Nepali'), findsOneWidget);

    await tester.tap(find.text('थारु'));
    await tester.pump();
    expect(find.text('You selected Tharu'), findsOneWidget);

    await tester.tap(find.text('English'));
    await tester.pump();
    expect(find.text('You selected English'), findsOneWidget);
  });
}
