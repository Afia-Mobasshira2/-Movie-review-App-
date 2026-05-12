import 'package:flutter/material.dart';
import 'package:movie_review_app/models/movie_model.dart';
import 'package:movie_review_app/services/api_service.dart';


class MovieProvider with ChangeNotifier {
  final ApiService _apiService = ApiService();

  List<Movie> _popularMovies = [];
  bool _isLoading = false;
  String _errorMessage = '';

  // Getters to access data from the UI
  List<Movie> get popularMovies => _popularMovies;
  bool get isLoading => _isLoading;
  String get errorMessage => _errorMessage;

  // Method to fetch data and notify the UI
  Future<void> fetchMovies() async {
    _isLoading = true;
    _errorMessage = '';
    notifyListeners(); // Tells UI to show a loading spinner

    try {
      _popularMovies = await _apiService.getPopularMovies();
    } catch (e) {
      _errorMessage = "Could not fetch movies. Please check your connection.";
    } finally {
      _isLoading = false;
      notifyListeners(); // Tells UI to show the list or the error
    }
  }
}