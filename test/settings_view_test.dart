import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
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

    testWidgets('SettingsView pre-fills saved settings on open', (
      WidgetTester tester,
    ) async {
      SharedPreferencesAsyncPlatform.instance =
          InMemorySharedPreferencesAsync.withData(<String, Object>{
        SettingsView.addressKey: 'Portsmouth Guildhall, PO1 2AJ',
        SettingsView.emailKey: 'abdul.kadir@portsmouthcc.gov.uk',
        SettingsView.patronNumberKey: '1042',
        SettingsView.receiveNewsKey: true,
      });

      await tester.pumpWidget(const MaterialApp(home: SettingsView()));
      await tester.pumpAndSettle();

      expect(find.text('Portsmouth Guildhall, PO1 2AJ'), findsOneWidget);
      expect(find.text('abdul.kadir@portsmouthcc.gov.uk'), findsOneWidget);
      expect(find.text('1042'), findsOneWidget);

      final Switch switchWidget = tester.widget<Switch>(find.byType(Switch));
      expect(switchWidget.value, isTrue);
    });

    testWidgets(
      'Entering details, toggling switch, and saving persists and reloads state',
      (WidgetTester tester) async {
        await tester.pumpWidget(const MaterialApp(home: SettingsView()));
        await tester.pumpAndSettle();

        final Finder addressField = find.byType(TextField).at(0);
        final Finder emailField = find.byType(TextField).at(1);
        final Finder patronField = find.byType(TextField).at(2);

        await tester.enterText(addressField, 'Guildhall, PO1 2AJ');
        await tester.enterText(
          emailField,
          'gerald.vernon-jackson@portsmouthcc.gov.uk',
        );
        await tester.enterText(patronField, '2048');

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

        expect(find.text('Settings saved for Patron #2048'), findsOneWidget);

        // Verify values were written to SharedPreferencesAsync
        final SharedPreferencesAsync prefs = SharedPreferencesAsync();
        expect(
          await prefs.getString(SettingsView.addressKey),
          'Guildhall, PO1 2AJ',
        );
        expect(
          await prefs.getString(SettingsView.emailKey),
          'gerald.vernon-jackson@portsmouthcc.gov.uk',
        );
        expect(await prefs.getString(SettingsView.patronNumberKey), '2048');
        expect(await prefs.getBool(SettingsView.receiveNewsKey), isTrue);

        // Unmount and recreate SettingsView to verify saved profile reloads
        await tester.pumpWidget(const SizedBox.shrink());
        await tester.pumpWidget(const MaterialApp(home: SettingsView()));
        await tester.pumpAndSettle();

        expect(find.text('Guildhall, PO1 2AJ'), findsOneWidget);
        expect(
          find.text('gerald.vernon-jackson@portsmouthcc.gov.uk'),
          findsOneWidget,
        );
        expect(find.text('2048'), findsOneWidget);

        final Switch reopenedSwitch = tester.widget<Switch>(
          find.byType(Switch),
        );
        expect(reopenedSwitch.value, isTrue);
      },
    );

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
