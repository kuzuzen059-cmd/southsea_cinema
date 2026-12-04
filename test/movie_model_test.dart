import 'package:flutter_test/flutter_test.dart';
import 'package:southsea_cinema/models/movie.dart';

void main() {
  group('Movie model tests', () {
    test('constructor assigns all properties correctly', () {
      const movie = Movie(
        id: 'test-1',
        title: 'Test Movie',
        synopsis: 'A test synopsis.',
        ageRating: '12A',
        screeningTime: 'Friday 20 Nov 2026 19:30',
        ticketPrice: 6.50,
        posterImagePath: 'assets/images/tasm.jpg',
      );

      expect(movie.id, 'test-1');
      expect(movie.title, 'Test Movie');
      expect(movie.synopsis, 'A test synopsis.');
      expect(movie.ageRating, '12A');
      expect(movie.screeningTime, 'Friday 20 Nov 2026 19:30');
      expect(movie.ticketPrice, 6.50);
      expect(movie.posterImagePath, 'assets/images/tasm.jpg');
    });

    test('formattedPrice formats whole-pound and pence prices to two decimals',
        () {
      const wholePoundMovie = Movie(
        id: 'whole',
        title: 'Whole Pound Film',
        synopsis: 'Test synopsis',
        ageRating: 'PG',
        screeningTime: 'Sunday 22 Nov 2026 15:00',
        ticketPrice: 6.0,
        posterImagePath: 'assets/images/tasm.jpg',
      );

      const penceMovie = Movie(
        id: 'pence',
        title: 'Pence Film',
        synopsis: 'Test synopsis',
        ageRating: 'PG',
        screeningTime: 'Sunday 22 Nov 2026 15:00',
        ticketPrice: 7.5,
        posterImagePath: 'assets/images/tasm.jpg',
      );

      expect(wholePoundMovie.formattedPrice, '£6.00');
      expect(penceMovie.formattedPrice, '£7.50');
    });

    test('fromJson parses all fields and handles whole-number prices', () {
      final Map<String, dynamic> json = <String, dynamic>{
        'id': 'json-film',
        'title': 'JSON Film',
        'synopsis': 'Loaded from JSON.',
        'ageRating': '15',
        'screeningTime': 'Saturday 21 Nov 2026 20:00',
        'ticketPrice': 6,
        'posterImagePath': 'assets/images/tasm.jpg',
      };

      final Movie movie = Movie.fromJson(json);

      expect(movie.id, 'json-film');
      expect(movie.title, 'JSON Film');
      expect(movie.synopsis, 'Loaded from JSON.');
      expect(movie.ageRating, '15');
      expect(movie.screeningTime, 'Saturday 21 Nov 2026 20:00');
      expect(movie.ticketPrice, 6.0);
      expect(movie.formattedPrice, '£6.00');
      expect(movie.posterImagePath, 'assets/images/tasm.jpg');
    });

    test('toJson serialises all fields accurately', () {
      const movie = Movie(
        id: 'serialise-film',
        title: 'Serialise Film',
        synopsis: 'Converted to map.',
        ageRating: '12A',
        screeningTime: 'Sunday 22 Nov 2026 18:00',
        ticketPrice: 8.50,
        posterImagePath: 'assets/images/tasm2.jpg',
      );

      final Map<String, dynamic> json = movie.toJson();

      expect(json['id'], 'serialise-film');
      expect(json['title'], 'Serialise Film');
      expect(json['synopsis'], 'Converted to map.');
      expect(json['ageRating'], '12A');
      expect(json['screeningTime'], 'Sunday 22 Nov 2026 18:00');
      expect(json['ticketPrice'], 8.50);
      expect(json['posterImagePath'], 'assets/images/tasm2.jpg');
    });
  });
}
