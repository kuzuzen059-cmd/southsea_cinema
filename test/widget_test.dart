import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:southsea_cinema/main.dart';
import 'package:southsea_cinema/models/movie.dart';
import 'package:southsea_cinema/repositories/basket_repository.dart';
import 'package:southsea_cinema/repositories/movie_repository.dart';
import 'package:southsea_cinema/views/home_view.dart';
import 'package:southsea_cinema/views/movie_listing.dart';

class _FailingMovieRepository extends MovieRepository {
  @override
  Future<List<Movie>> loadMoviesFromAsset([
    String assetPath = 'assets/data/movies.json',
  ]) async {
    throw Exception('Simulated asset load failure');
  }
}

Future<void> _waitForMoviesToLoad(WidgetTester tester) async {
  for (var i = 0; i < 100; i++) {
    // Real time passes here so asset file I/O can finish.
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 50)),
    );

    await tester.pump();

    if (find.byType(CircularProgressIndicator).evaluate().isEmpty) {
      return;
    }
  }

  fail('Movies did not finish loading (spinner still visible).');
}

void main() {
  setUp(() {
    BasketRepository.instance.clear();
    rootBundle.evict('assets/data/movies.json');
  });

  group('App smoke tests', () {
    testWidgets(
      'App shows loading indicator then displays HomeView with movies',
      (WidgetTester tester) async {
        await tester.pumpWidget(const SouthseaCinemaApp());

        expect(find.byType(HomeView), findsOneWidget);
        expect(find.byType(CircularProgressIndicator), findsOneWidget);

        await _waitForMoviesToLoad(tester);

        expect(find.byType(CircularProgressIndicator), findsNothing);
        expect(find.text('Southsea Cinema'), findsOneWidget);

        expect(
          find.text('THE AMAZING SPIDER-MAN (2012) (12A)'),
          findsOneWidget,
        );

        expect(
          find.text('THE AMAZING SPIDER-MAN 2 (2014) (12A)'),
          findsOneWidget,
        );

        expect(find.text('BOOK NOW'), findsNWidgets(2));
      },
    );

    testWidgets(
      'HomeView displays error message when asset loading fails',
      (WidgetTester tester) async {
        await tester.pumpWidget(
          MaterialApp(
            home: HomeView(repository: _FailingMovieRepository()),
          ),
        );

        await tester.pumpAndSettle();

        expect(
          find.text('Failed to load movies. Please try again later.'),
          findsOneWidget,
        );
      },
    );

    testWidgets(
      'Tapping BOOK NOW navigates to MovieListing, updates feedback, and opens second film with fresh state',
      (WidgetTester tester) async {
        await tester.pumpWidget(const SouthseaCinemaApp());

        await _waitForMoviesToLoad(tester);

        // Bounded pumping avoids timeouts from a blinking dropdown cursor.
        Future<void> settle() async {
          await tester.pump();
          await tester.pump(const Duration(milliseconds: 600));
        }

        // 1. Open first film.
        await tester.tap(find.text('BOOK NOW').first);
        await settle();

        expect(find.byType(MovieListing), findsOneWidget);

        expect(
          find.text('THE AMAZING SPIDER-MAN (2012) (12A)'),
          findsOneWidget,
        );

        expect(find.text('Tickets (£6.00 each)'), findsOneWidget);

        // 2. Select 2 tickets and add to order.
        await tester.tap(find.byType(DropdownMenu<int>));
        await settle();

        await tester.tap(find.text('2').last);
        await settle();

        // Remove focus so the cursor stops blinking.
        FocusManager.instance.primaryFocus?.unfocus();
        await settle();

        await tester.ensureVisible(find.text('Add to order'));
        await settle();

        await tester.tap(find.text('Add to order'));
        await tester.pump();

        expect(
          find.text('Added 2 tickets to the order'),
          findsOneWidget,
        );

        // 3. Navigate back to HomeView.
        final NavigatorState navigator = tester.state(
          find.byType(Navigator),
        );

        navigator.pop();
        await settle();

        expect(find.byType(HomeView), findsOneWidget);

        // 4. Open second film.
        await tester.ensureVisible(find.text('BOOK NOW').last);
        await settle();

        await tester.tap(find.text('BOOK NOW').last);
        await settle();

        // 5. Verify second film details and fresh booking state.
        expect(find.byType(MovieListing), findsOneWidget);

        expect(
          find.text('THE AMAZING SPIDER-MAN 2 (2014) (12A)'),
          findsOneWidget,
        );

        expect(
          find.text('Saturday 21 Nov 2026 20:00'),
          findsOneWidget,
        );

        expect(find.text('Tickets (£6.00 each)'), findsOneWidget);

        expect(
          find.text('Added 2 tickets to the order'),
          findsNothing,
        );
      },
    );
  });

  group('Isolated MovieListing tests', () {
    testWidgets(
      'MovieListing renders passed Movie details in isolation',
      (WidgetTester tester) async {
        const testMovie = Movie(
          id: 'isolated-test',
          title: 'TEST MOVIE',
          synopsis: 'Isolated widget test synopsis.',
          ageRating: '15',
          screeningTime: 'Sunday 22 Nov 2026 18:00',
          ticketPrice: 7.50,
          posterImagePath: 'assets/images/tasm.jpg',
        );

        await tester.pumpWidget(
          const MaterialApp(
            home: MovieListing(movie: testMovie),
          ),
        );

        expect(find.text('TEST MOVIE (15)'), findsOneWidget);
        expect(find.text('Tickets (£7.50 each)'), findsOneWidget);
        expect(find.text('Add to order'), findsOneWidget);
      },
    );
  });
}
