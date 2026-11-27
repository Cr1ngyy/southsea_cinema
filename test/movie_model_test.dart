import 'package:flutter_test/flutter_test.dart';
import 'package:southsea_cinema/models/movie.dart';

void main() {
  group('Movie model tests', () {
    test('creates Movie instance wiht given properties', () {
      const movie = Movie(
          id: 'seven',
          title: 'Seven',
          synopsis:
              'Crime thriller, 2 detectives find themselves tracking down a genuis serial killer',
          age: '15',
          runtime: '2hrs',
          ticketPrice: 5,
          posterPath: 'assets/images/sinners.jpeg');

      expect(movie.id, 'seven');
      expect(movie.title, 'Seven');
      expect(movie.synopsis,
          'Crime thriller, 2 detectives find themselves tracking down a genuis serial killer');
      expect(movie.age, '15');
      expect(movie.runtime, '2hrs');
      expect(movie.ticketPrice, 5);
      expect(movie.posterPath, 'assets/images/sinners.jpeg');
    });

    test('formattedPrice returns price formatted correctly', () {
      const movie = Movie(
          id: 'seven',
          title: 'Seven',
          synopsis:
              'Crime thriller, 2 detectives find themselves tracking down a genuis serial killer',
          age: '15',
          runtime: '2hrs',
          ticketPrice: 5,
          posterPath: 'assets/images/sinners.jpeg');

      expect(movie.formattedPrice, '£5.00');
    });

    test('fromJson creates a Movie with all properties', () {
  final Map<String, dynamic> json = {
    'id': 'sinners',
    'title': 'Sinners',
    'synopsis': 'Vampire thriller',
    'age': '15',
    'runtime': '2hrs 0m',
    'ticketPrice': 7.50,
    'posterPath': 'assets/images/sinners.jpg',
  };

  final Movie movie = Movie.fromJson(json);

  expect(movie.id, 'sinners');
  expect(movie.title, 'Sinners');
  expect(movie.synopsis, 'Vampire thriller');
  expect(movie.age, '15');
  expect(movie.runtime, '2hrs 0m');
  expect(movie.ticketPrice, 7.50);
  expect(movie.posterPath, 'assets/images/sinners.jpg');
});

test('toJson returns all Movie properties', () {
  const Movie movie = Movie(
    id: 'sinners',
    title: 'Sinners',
    synopsis: 'Vampire thriller',
    age: '15',
    runtime: '2hrs 0m',
    ticketPrice: 7.50,
    posterPath: 'assets/images/sinners.jpg',
  );

  final Map<String, dynamic> json = movie.toJson();

  expect(json['id'], 'sinners');
  expect(json['title'], 'Sinners');
  expect(json['synopsis'], 'Vampire thriller');
  expect(json['age'], '15');
  expect(json['runtime'], '2hrs 0m');
  expect(json['ticketPrice'], 7.50);
  expect(json['posterPath'], 'assets/images/sinners.jpg');
});

test('fromJson converts whole-number prices into doubles', () {
  final Map<String, dynamic> json = {
    'id': 'walle',
    'title': 'Wall-E',
    'synopsis': 'Robotic adventure',
    'age': 'PG',
    'runtime': '1hrs 30m',
    'ticketPrice': 5,
    'posterPath': 'assets/images/walle.jpg',
  };

  final Movie movie = Movie.fromJson(json);

  expect(movie.ticketPrice, 5.0);
  expect(movie.ticketPrice, isA<double>());
});
  });
}
