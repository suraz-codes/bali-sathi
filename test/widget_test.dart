import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:bali_sathi/main.dart';

void main() {
  testWidgets('Language selection navigates to Home in all languages', (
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

  testWidgets('Photo preview screen shows image, back button, and no text', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (context) => Scaffold(
            body: ElevatedButton(
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => const PhotoPreviewScreen(
                      imagePath: 'nonexistent.jpg',
                    ),
                  ),
                );
              },
              child: const Text('Open'),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();

    expect(find.byType(Image), findsOneWidget);
    expect(find.byType(BackButton), findsOneWidget);
    expect(find.byType(Text), findsNothing);

    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    expect(find.text('Open'), findsOneWidget);
  });
}
