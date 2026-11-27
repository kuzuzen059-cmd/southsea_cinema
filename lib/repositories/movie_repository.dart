import 'package:southsea_cinema/models/movie.dart';

class MovieRepository {
  List<Movie> getMovies() {
    return const [
      Movie(
        id: 'tasm-1',
        title: 'THE AMAZING SPIDER-MAN (2012)',
        synopsis:
            'After Peter Parker is bitten by a genetically altered spider, he gains newfound powers and ventures out to save the city from the Lizard.',
        ageRating: '12A',
        screeningTime: 'Friday 20 Nov 2026 19:30',
        ticketPrice: 6.00,
        posterImagePath: 'assets/images/tasm.jpg',
      ),
      Movie(
        id: 'tasm-2',
        title: 'THE AMAZING SPIDER-MAN 2 (2014)',
        synopsis:
            'When New York is put under siege by Oscorp and Electro, Spider-Man must protect the city and the people he loves.',
        ageRating: '12A',
        screeningTime: 'Saturday 21 Nov 2026 20:00',
        ticketPrice: 6.00,
        posterImagePath: 'assets/images/tasm2.jpg',
      ),
    ];
  }

  Movie? getMovieById(String id) {
    for (final movie in getMovies()) {
      if (movie.id == id) {
        return movie;
      }
    }
    return null;
  }
}
