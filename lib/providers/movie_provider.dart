import 'package:flutter/material.dart';
import 'package:movie_review_app/models/movie_model.dart';
import 'package:movie_review_app/services/api_service.dart';

class MovieProvider with ChangeNotifier {
  final ApiService _apiService = ApiService();

  List<Movie> _movies = []; // Changed from _popularMovies
  bool _isLoading = false;
  String _errorMessage = '';

  // Getters - Updated to match what your UI (home_screen.dart) is calling
  List<Movie> get movies => _movies; 
  bool get isLoading => _isLoading;
  String get errorMessage => _errorMessage;

  // Method - Renamed to loadMovies() to match your main.dart call
  Future<void> loadMovies() async {
    _isLoading = true;
    _errorMessage = '';
    notifyListeners(); 

    try {
      // Ensure getPopularMovies() exists in your api_service.dart
      _movies = await _apiService.getPopularMovies();
    } catch (e) {
      _errorMessage = "Could not fetch movies. Please check your connection.";
      debugPrint("Provider Error: $e");
    } finally {
      _isLoading = false;
      notifyListeners(); 
    }
  }
}