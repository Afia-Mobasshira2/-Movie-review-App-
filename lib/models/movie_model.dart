class Movie {
  final int id;
  final String title;
  final String posterPath;
  final String releaseDate; // This must match what you call in home_screen.dart
  final double rating;

  Movie({
    required this.id,
    required this.title,
    required this.posterPath,
    required this.releaseDate,
    required this.rating,
  });

  // This factory method converts the JSON from the API into this Movie object
  factory Movie.fromJson(Map<String, dynamic> json) {
    return Movie(
      id: json['id'] ?? 0,
      title: json['title'] ?? 'Unknown Title',
      posterPath: json['poster_path'] ?? '',
      // Note: TMDB API uses 'release_date' (with underscore)
      // We map it to our variable 'releaseDate'
      releaseDate: json['release_date'] ?? '', 
      rating: (json['vote_average'] as num).toDouble(),
    );
  }
}