import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:southsea_cinema/main.dart';
import 'package:southsea_cinema/models/movie.dart';
import 'package:southsea_cinema/views/home_view.dart';
import 'package:southsea_cinema/views/movie_listing.dart';

void main() {
  group('App smoke tests', () {
    testWidgets('App displays HomeView as home', (WidgetTester tester) async {
      await tester.pumpWidget(const SouthseaCinemaApp());

      expect(find.byType(HomeView), findsOneWidget);
      expect(find.text('Southsea Cinema'), findsOneWidget);
    });

    testWidgets('Displays movie cards with titles and BOOK NOW buttons', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(const SouthseaCinemaApp());

      expect(find.text('THE AMAZING SPIDER-MAN (2012) (12A)'), findsOneWidget);
      expect(
        find.text('THE AMAZING SPIDER-MAN 2 (2014) (12A)'),
        findsOneWidget,
      );
      expect(find.text('BOOK NOW'), findsNWidgets(2));
    });

    testWidgets(
      'Tapping BOOK NOW navigates to MovieListing and updates order feedback',
      (WidgetTester tester) async {
        await tester.pumpWidget(const SouthseaCinemaApp());

        // Tap the first film's BOOK NOW button and wait for navigation to finish
        await tester.tap(find.text('BOOK NOW').first);
        await tester.pumpAndSettle();

        // Verify MovieListing displays the selected film's details
        expect(find.byType(MovieListing), findsOneWidget);
        expect(
          find.text('THE AMAZING SPIDER-MAN (2012) (12A)'),
          findsOneWidget,
        );
        expect(find.text('Tickets (£6.00 each)'), findsOneWidget);

        // Select 2 tickets from the dropdown
        await tester.tap(find.byType(DropdownMenu<int>));
        await tester.pumpAndSettle();
        await tester.tap(find.text('2').last);
        await tester.pumpAndSettle();

        // Scroll Add to order into the 800x600 test viewport and tap it
        await tester.ensureVisible(find.text('Add to order'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Add to order'));
        await tester.pump();

        // Verify booking feedback updates on screen
        expect(find.text('Added 2 tickets to the order'), findsOneWidget);
      },
    );
  });

  group('Isolated MovieListing tests', () {
    testWidgets('MovieListing renders passed Movie details in isolation', (
      WidgetTester tester,
    ) async {
      const testMovie = Movie(
        id: 'isolated-test',
        title: 'TEST MOVIE',
        synopsis: 'Isolated widget test synopsis.',
        ageRating: '15',
        screeningTime: 'Sunday 22 Nov 2026 18:00',
        ticketPrice: 6.00,
        posterImagePath: 'assets/images/tasm.jpg',
      );

      await tester.pumpWidget(
        const MaterialApp(home: MovieListing(movie: testMovie)),
      );

      expect(find.text('TEST MOVIE (15)'), findsOneWidget);
      expect(find.text('Tickets (£6.00 each)'), findsOneWidget);
      expect(find.text('Add to order'), findsOneWidget);
    });
  });
}
