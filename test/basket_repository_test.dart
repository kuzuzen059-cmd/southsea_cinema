import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:southsea_cinema/models/basket_item.dart';
import 'package:southsea_cinema/models/movie.dart';
import 'package:southsea_cinema/repositories/basket_repository.dart';
import 'package:southsea_cinema/views/basket_view.dart';
import 'package:southsea_cinema/views/movie_listing.dart';

const Movie testMovie = Movie(
  id: 'phantom',
  title: 'THE PHANTOM OF THE OPERA',
  synopsis: 'Classic horror screening.',
  ageRating: '12A',
  screeningTime: 'Sunday 4 Oct 2026 15:00',
  ticketPrice: 6.00,
  posterImagePath: 'assets/images/tasm.jpg',
);

void main() {
  setUp(() {
    BasketRepository.instance.clear();
  });

  group('BasketView widget tests', () {
    testWidgets('BasketView displays empty message when basket has no items', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(const MaterialApp(home: BasketView()));

      expect(find.text('Your basket is empty'), findsOneWidget);
      expect(find.text('BUY TICKETS'), findsNothing);
    });

    testWidgets(
      'BasketView renders ticket items, totals, and removes item on delete',
      (WidgetTester tester) async {
        BasketRepository.instance.addItem(
          const BasketItem(movie: testMovie, quantity: 2),
        );

        await tester.pumpWidget(const MaterialApp(home: BasketView()));

        expect(find.text('MY ORDER'), findsOneWidget);
        expect(find.text('2 Tickets'), findsOneWidget);
        expect(find.text('£12.00'), findsOneWidget);
        expect(find.text('£4.00'), findsOneWidget);
        expect(find.text('£16.00'), findsOneWidget);
        expect(find.text('BUY TICKETS'), findsOneWidget);

        await tester.tap(find.byIcon(Icons.delete_outline));
        await tester.pump();

        expect(find.text('Your basket is empty'), findsOneWidget);
      },
    );

    testWidgets('Tapping BUY TICKETS clears basket and shows confirmation', (
      WidgetTester tester,
    ) async {
      BasketRepository.instance.addItem(
        const BasketItem(movie: testMovie, quantity: 2),
      );

      await tester.pumpWidget(const MaterialApp(home: BasketView()));

      await tester.tap(find.text('BUY TICKETS'));
      await tester.pump();

      expect(BasketRepository.instance.getItems(), isEmpty);
      expect(find.text('Your basket is empty'), findsOneWidget);
      expect(find.text('Thanks, your tickets are booked'), findsOneWidget);
    });

    testWidgets('MovieListing validates zero tickets and adds valid tickets', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        const MaterialApp(home: MovieListing(movie: testMovie)),
      );

      // Tapping with 0 tickets selected shows validation message
      await tester.ensureVisible(find.text('Add to order'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Add to order'));
      await tester.pump();

      expect(find.text('Please select at least 1 ticket'), findsOneWidget);
      expect(BasketRepository.instance.getItems(), isEmpty);

      // Selecting 3 tickets and tapping Add to order populates BasketRepository
      await tester.ensureVisible(find.byType(DropdownMenu<int>));
      await tester.pumpAndSettle();
      await tester.tap(find.byType(DropdownMenu<int>));
      await tester.pumpAndSettle();
      await tester.tap(find.text('3').last);
      await tester.pumpAndSettle();

      await tester.ensureVisible(find.text('Add to order'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Add to order'));
      await tester.pump();

      expect(BasketRepository.instance.getItems().length, 1);
      expect(BasketRepository.instance.totalItemCount, 3);
      expect(find.text('Added 3 tickets to the order'), findsOneWidget);
    });
  });
}
