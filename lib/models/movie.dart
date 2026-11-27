class Movie {
  final String id;
  final String title;
  final String synopsis;
  final String age;
  final String runtime;
  final double ticketPrice;
  final String posterPath;

  String get formattedPrice => '£${ticketPrice.toStringAsFixed(2)}';

  const Movie(
      {required this.id,
      required this.title,
      required this.synopsis,
      required this.age,
      required this.runtime,
      required this.ticketPrice,
      required this.posterPath});

  factory Movie.fromJson(Map<String, dynamic> json) {
  final String id = json['id'] as String;
  final String title = json['title'] as String;
  final String synopsis = json['synopsis'] as String;
  final String age = json['age'] as String;
  final String runtime = json['runtime'] as String;
  final double ticketPrice = (json['ticketPrice'] as num).toDouble();
  final String posterPath = json['posterPath'] as String;

  return Movie(
      id: id,
      title: title,
      synopsis: synopsis,
      age: age,
      runtime: runtime,
      ticketPrice: ticketPrice,
      posterPath: posterPath,
    );
  }

   Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{
      'id': id,
      'title': title,
      'synopsis': synopsis,
      'age': age,
      'runtime': runtime,
      'ticketPrice': ticketPrice,
      'posterPath': posterPath,
    };
    return data;
  }




}
