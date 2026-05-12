import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:movie_review_app/models/movie_model.dart';

class ApiService {
  // Replace with your actual TMDB API Key
  final String _apiKey = "YOUR_TMDB_API_KEY_HERE";
  final String _baseUrl = "https://api.themoviedb.org/3";

  Future<List<Movie>> getPopularMovies() async {
    final url = Uri.parse("$_baseUrl/movie/popular?api_key=$_apiKey");

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        final List<dynamic> results = data['results'];

        return results.map((json) => Movie.fromJson(json)).toList();
      } else {
        throw Exception("Failed to load movies: ${response.statusCode}");
      }
    } catch (e) {
      throw Exception("Error fetching movies: $e");
    }
  }
}