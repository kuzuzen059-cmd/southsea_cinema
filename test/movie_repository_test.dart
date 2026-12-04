import 'package:flutter_test/flutter_test.dart';
import 'package:southsea_cinema/models/movie.dart';
import 'package:southsea_cinema/repositories/movie_repository.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('MovieRepository tests', () {
    test('loadMoviesFromAsset reads every film from assets/data/movies.json',
        () async {
      final MovieRepository repository = MovieRepository();

      final List<Movie> movies = await repository.loadMoviesFromAsset();

      expect(movies.length, 2);
      expect(movies[0].title, 'THE AMAZING SPIDER-MAN (2012)');
      expect(movies[1].title, 'THE AMAZING SPIDER-MAN 2 (2014)');
      expect(repository.getMovies().length, 2);
    });

    test('getMovieById returns matching movie or null when missing', () async {
      final MovieRepository repository = MovieRepository();
      await repository.loadMoviesFromAsset();

      final Movie? found = repository.getMovieById('tasm');
      final Movie? missing = repository.getMovieById('non-existent');

      expect(found, isNotNull);
      expect(found?.title, 'THE AMAZING SPIDER-MAN (2012)');
      expect(missing, isNull);
    });
  });
}
