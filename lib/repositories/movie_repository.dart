import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:southsea_cinema/models/movie.dart';

class MovieRepository {
  List<Movie> _movies = [];

  Future<List<Movie>> loadMoviesFromAsset([
    String assetPath = 'assets/data/movies.json',
  ]) async {
    final String jsonString = await rootBundle.loadString(assetPath);
    final List<dynamic> jsonList = jsonDecode(jsonString) as List<dynamic>;
    _movies = jsonList
        .map(
          (dynamic item) => Movie.fromJson(item as Map<String, dynamic>),
        )
        .toList();
    return List<Movie>.unmodifiable(_movies);
  }

  List<Movie> getMovies() {
    return List<Movie>.unmodifiable(_movies);
  }

  Movie? getMovieById(String id) {
    for (final Movie movie in _movies) {
      if (movie.id == id) {
        return movie;
      }
    }
    return null;
  }
}
