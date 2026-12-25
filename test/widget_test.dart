import 'package:flutter_test/flutter_test.dart';

import 'package:bali_sathi/main.dart';

void main() {
  testWidgets('Language selection navigates to Home and placeholder screens', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const BaliSathiApp());

    // Language selection screen renders.
    expect(find.text('Bali Sathi'), findsOneWidget);
    expect(find.text('Lamahi, Dang'), findsOneWidget);
    expect(find.text('नेपाली'), findsOneWidget);
    expect(find.text('थारु'), findsOneWidget);
    expect(find.text('English'), findsOneWidget);

    // Tap Nepali -> Home screen.
    await tester.tap(find.text('नेपाली'));
    await tester.pumpAndSettle();
    expect(find.text('नमस्ते किसान साथी!'), findsOneWidget);
    expect(find.text('गोलभेडाको फोटो खिच्नुस्'), findsOneWidget);
    expect(find.text('रोग थाहा पाउनुस्'), findsOneWidget);
    expect(find.text('ग्यालरीबाट फोटो छान्नुस्'), findsOneWidget);

    // Tap camera button -> Placeholder screen.
    await tester.tap(find.text('गोलभेडाको फोटो खिच्नुस्'));
    await tester.pumpAndSettle();
    expect(find.text('Photo khichne page chadai aaudai cha'), findsOneWidget);

    // Tap Back -> returns to Home screen.
    await tester.tap(find.text('Back'));
    await tester.pumpAndSettle();
    expect(find.text('गोलभेडाको फोटो खिच्नुस्'), findsOneWidget);

    // Tap gallery button -> Placeholder screen.
    await tester.tap(find.text('ग्यालरीबाट फोटो छान्नुस्'));
    await tester.pumpAndSettle();
    expect(find.text('Photo khichne page chadai aaudai cha'), findsOneWidget);

    // Tap Back -> returns to Home screen.
    await tester.tap(find.text('Back'));
    await tester.pumpAndSettle();

    // Tap top-right language button -> returns to Language screen.
    await tester.tap(find.text('नेपाली'));
    await tester.pumpAndSettle();
    expect(find.text('Lamahi, Dang'), findsOneWidget);

    // Tap Tharu -> Home screen in Tharu.
    await tester.tap(find.text('थारु'));
    await tester.pumpAndSettle();
    expect(find.text('राम राम किसान संगहारी!'), findsOneWidget);
    expect(find.text('टमाटर के फोटो खिचो'), findsOneWidget);
    expect(find.text('रोग पत्ता लगाओ'), findsOneWidget);
    expect(find.text('ग्यालरी से फोटो छानो'), findsOneWidget);

    // Switch back to Language screen.
    await tester.tap(find.text('थारु'));
    await tester.pumpAndSettle();

    // Tap English -> Home screen in English.
    await tester.tap(find.text('English'));
    await tester.pumpAndSettle();
    expect(find.text('Hello, Farmer Friend!'), findsOneWidget);
    expect(find.text('Take Tomato Photo'), findsOneWidget);
    expect(find.text('Find disease'), findsOneWidget);
    expect(find.text('Choose from Gallery'), findsOneWidget);
  });
}
