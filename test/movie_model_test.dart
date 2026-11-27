import 'package:flutter_test/flutter_test.dart';
import 'package:southsea_cinema/models/movie.dart';

void main() {
  group('Movie model tests', () {
    test('creates Movie instance with given properties', () {
      const movie = Movie(
        id: 'tasm-1',
        title: 'THE AMAZING SPIDER-MAN (2012)',
        synopsis: 'Peter Parker gains spider powers and faces the Lizard.',
        ageRating: '12A',
        screeningTime: 'Friday 20 Nov 2026 19:30',
        ticketPrice: 6.00,
        posterImagePath: 'assets/images/tasm.jpg',
      );

      expect(movie.id, 'tasm-1');
      expect(movie.title, 'THE AMAZING SPIDER-MAN (2012)');
      expect(
        movie.synopsis,
        'Peter Parker gains spider powers and faces the Lizard.',
      );
      expect(movie.ageRating, '12A');
      expect(movie.screeningTime, 'Friday 20 Nov 2026 19:30');
      expect(movie.ticketPrice, 6.00);
      expect(movie.posterImagePath, 'assets/images/tasm.jpg');
    });

    test(
      'formattedPrice returns price prefixed with pound sign and two decimals',
      () {
        const movie = Movie(
          id: 'test-movie',
          title: 'Test Film',
          synopsis: 'Test synopsis',
          ageRating: 'PG',
          screeningTime: 'Sunday 22 Nov 2026 15:00',
          ticketPrice: 7.5,
          posterImagePath: 'assets/images/tasm.jpg',
        );

        expect(movie.formattedPrice, '£7.50');
      },
    );
  });
}
