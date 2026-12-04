import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:southsea_cinema/main.dart';
import 'package:southsea_cinema/views/basket_view.dart';
import 'package:southsea_cinema/views/settings_view.dart';

void main() {
  group('NavDrawer navigation tests', () {
    testWidgets('NavDrawer navigates to My Basket and My Settings', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(const SouthseaCinemaApp());

      // Wait briefly to prevent timeout when running the test in isolation
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 50)),
      );

      await tester.pumpAndSettle();

      // Open drawer on HomeView and tap My Basket
      await tester.tap(find.byIcon(Icons.menu));
      await tester.pumpAndSettle();

      expect(find.text('Home'), findsOneWidget);
      expect(find.text('My Basket'), findsOneWidget);
      expect(find.text('My Settings'), findsOneWidget);

      await tester.tap(find.text('My Basket'));
      await tester.pumpAndSettle();

      expect(find.byType(BasketView), findsOneWidget);

      // Open drawer on BasketView and tap My Settings
      await tester.tap(find.byIcon(Icons.menu).last);
      await tester.pumpAndSettle();

      await tester.tap(find.text('My Settings').last);
      await tester.pumpAndSettle();

      expect(find.byType(SettingsView), findsOneWidget);
    });
  });
}
