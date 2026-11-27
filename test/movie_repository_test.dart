import 'package:flutter_test/flutter_test.dart';
import 'package:southsea_cinema/models/movie.dart';
import 'package:southsea_cinema/repositories/movie_repository.dart';

void main() {
  group('MovieRepository unit tests', () {
    test('getMovies returns two movies', () {
      final MovieRepository repository = MovieRepository();
      final List<Movie> movies = repository.getMovies();

      expect(movies.length, 2);
    });

    test('getMovies contains valid Spider-Man films', () {
      final MovieRepository repository = MovieRepository();
      final List<Movie> movies = repository.getMovies();

      final Movie firstMovie = movies[0];
      expect(firstMovie.id, 'tasm-1');
      expect(firstMovie.title, 'THE AMAZING SPIDER-MAN (2012)');
      expect(firstMovie.ticketPrice, 6.00);
      expect(firstMovie.posterImagePath, isNotEmpty);

      final Movie secondMovie = movies[1];
      expect(secondMovie.id, 'tasm-2');
      expect(secondMovie.title, 'THE AMAZING SPIDER-MAN 2 (2014)');
      expect(secondMovie.ticketPrice, 6.00);
      expect(secondMovie.posterImagePath, isNotEmpty);
    });

    test('getMovieById returns matching movie when id exists', () {
      final MovieRepository repository = MovieRepository();
      final Movie? movie = repository.getMovieById('tasm-1');

      expect(movie, isNotNull);
      expect(movie?.title, 'THE AMAZING SPIDER-MAN (2012)');
      expect(movie?.ticketPrice, 6.00);
    });

    test('getMovieById returns null when id does not exist', () {
      final MovieRepository repository = MovieRepository();
      final Movie? movie = repository.getMovieById('non-existent');

      expect(movie, isNull);
    });
  });
}
