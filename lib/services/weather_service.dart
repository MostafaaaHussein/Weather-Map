import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/weather_model.dart';

class WeatherService {
  final String apiKey = 'f61fec8df611443e8ba185147250412';
  final String baseUrl = 'https://api.weatherapi.com/v1';

  Future<Weather> getWeather(String city) async {
    // 1 — Current weather
    final currentUrl = Uri.parse('$baseUrl/current.json?key=$apiKey&q=$city');
    final currentResponse = await http.get(currentUrl);

    // 2 — Sunrise Sunset (Astronomy)
    final astroUrl = Uri.parse('$baseUrl/astronomy.json?key=$apiKey&q=$city');
    final astroResponse = await http.get(astroUrl);

    if (currentResponse.statusCode == 200 && astroResponse.statusCode == 200) {
      final currentJson = jsonDecode(currentResponse.body);
      final astroJson = jsonDecode(astroResponse.body);
      return Weather.fromJson(currentJson, astroJson);
    } else {
      throw Exception('Failed to load weather');
    }
  }
}
