import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';
import 'package:southsea_cinema/views/settings_view.dart';

void main() {
  setUp(() {
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
  });

  group('SettingsView widget tests', () {
    testWidgets(
        'SettingsView displays profile form fields, switch, and buttons', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(const MaterialApp(home: SettingsView()));
      await tester.pumpAndSettle();

      expect(find.text('My Settings'), findsOneWidget);
      expect(find.byType(TextField), findsNWidgets(3));
      expect(find.byType(Switch), findsOneWidget);
      expect(find.text('Receive news by email'), findsOneWidget);
      expect(find.text('CANCEL'), findsOneWidget);
      expect(find.text('SAVE SETTINGS'), findsOneWidget);
    });

    testWidgets('Entering details, toggling switch, and saving updates state', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(const MaterialApp(home: SettingsView()));
      await tester.pumpAndSettle();

      final Finder addressField = find.byType(TextField).at(0);
      final Finder emailField = find.byType(TextField).at(1);
      final Finder patronField = find.byType(TextField).at(2);

      await tester.enterText(
        addressField,
        'Buckingham Building, Lion Terrace, Portsmouth PO1 3HE',
      );
      await tester.enterText(emailField, 'alex@example.com');
      await tester.enterText(patronField, '1234');

      final Finder switchFinder = find.byType(Switch);
      expect(tester.widget<Switch>(switchFinder).value, isFalse);

      await tester.ensureVisible(switchFinder);
      await tester.pumpAndSettle();
      await tester.tap(switchFinder);
      await tester.pump();
      expect(tester.widget<Switch>(switchFinder).value, isTrue);

      await tester.ensureVisible(find.text('SAVE SETTINGS'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('SAVE SETTINGS'));
      await tester.pumpAndSettle();

      expect(find.text('Settings saved for Patron #1234'), findsOneWidget);
    });

    testWidgets('Tapping CANCEL clears inputs and resets preferences', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(const MaterialApp(home: SettingsView()));
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(TextField).at(1), 'alex@example.com');

      await tester.ensureVisible(find.text('CANCEL'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('CANCEL'));
      await tester.pump();

      final TextField emailWidget = tester.widget<TextField>(
        find.byType(TextField).at(1),
      );
      expect(emailWidget.controller?.text, isEmpty);
    });
  });
}
