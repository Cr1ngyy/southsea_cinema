import 'package:southsea_cinema/models/movie.dart';
import 'dart:convert';
import 'package:flutter/services.dart';

class MovieRepository {
  List<Movie>? _cachedMovies;
  List<Movie> getMovies() {
    final List<Movie>? cachedMovies = _cachedMovies;
    if (cachedMovies != null) {
      return cachedMovies;
    }

    return const [
      Movie(
          id: 'sinners',
          title: 'Sinners',
          synopsis: 'Vampire thriller set in 1920s Louisana',
          age: '15',
          runtime: '2hrs 0m',
          ticketPrice: 7.5,
          posterPath: 'assets/images/sinners.jpg'),
      Movie(
          id: 'walle',
          title: 'Wall-e',
          synopsis: 'Robotic Adventure set in the far future',
          age: 'PG',
          runtime: '1hrs 30m',
          ticketPrice: 5,
          posterPath: 'assets/images/walle.jpg')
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


  Future<List<Movie>> loadMoviesFromAsset({
    String assetPath = 'assets/data/movies.json',
  }) async {
    final String jsonString = await rootBundle.loadString(assetPath);
    final dynamic decodedData = jsonDecode(jsonString);
    final List<dynamic> jsonList = decodedData as List<dynamic>;
    final List<Movie> loadedMovies = [];

    for (final dynamic item in jsonList) {
      final Map<String, dynamic> itemMap = item as Map<String, dynamic>;
      final Movie movie = Movie.fromJson(itemMap);
      loadedMovies.add(movie);
    }

    _cachedMovies = loadedMovies;
    return loadedMovies;
  }
}
