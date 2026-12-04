import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';
import 'package:southsea_cinema/views/basket_view.dart';
import 'package:southsea_cinema/views/settings_view.dart';
import 'package:southsea_cinema/widgets/nav_drawer.dart';

void main() {
  setUp(() {
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
  });

  group('NavDrawer navigation tests', () {
    testWidgets('NavDrawer navigates to My Basket and My Settings', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          initialRoute: '/',
          routes: <String, WidgetBuilder>{
            '/': (BuildContext context) => Scaffold(
                  appBar: AppBar(title: const Text('Southsea Cinema')),
                  drawer: const NavDrawer(),
                  body: const SizedBox.shrink(),
                ),
            '/basket': (BuildContext context) => const BasketView(),
            '/settings': (BuildContext context) => const SettingsView(),
          },
        ),
      );

      // Open drawer on Home route and tap My Basket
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
