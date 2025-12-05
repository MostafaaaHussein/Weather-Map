import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/weather_model.dart';
import '../services/weather_service.dart';

class WeatherProvider with ChangeNotifier {
  Weather? _weather;
  bool _isLoading = false;
  String _error = '';
  bool _isCelsius = true;
  List<String> _favorites = [];

  Weather? get weather => _weather;
  bool get isLoading => _isLoading;
  String get error => _error;
  bool get isCelsius => _isCelsius;
  List<String> get favorites => _favorites;

  final WeatherService _service = WeatherService();

  WeatherProvider() {
    loadFavorites();
  }

  Future<void> fetchWeather(String city) async {
    _isLoading = true;
    _error = '';
    notifyListeners();

    try {
      _weather = await _service.getWeather(city);
    } catch (e) {
      _error = "Could not fetch weather. Check city name or internet.";
      _weather = null;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void toggleUnit() {
    _isCelsius = !_isCelsius;
    notifyListeners();
  }

  Future<void> toggleFavorite(String city) async {
    if (_favorites.contains(city)) {
      _favorites.remove(city);
    } else {
      _favorites.add(city);
    }
    notifyListeners();
    await _saveFavorites();
  }

  // حفظ في Local Storage
  Future<void> _saveFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setStringList('favorites', _favorites);
  }

  // استرجاع من Local Storage
  Future<void> loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    _favorites = prefs.getStringList('favorites') ?? [];
    notifyListeners();
  }

  bool isFavorite(String city) {
    return _favorites.contains(city);
  }
}