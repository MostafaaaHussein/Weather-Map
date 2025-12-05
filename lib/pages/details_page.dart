import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../providers/weather_provider.dart';
import '../models/weather_model.dart';

class DetailsPage extends StatelessWidget {
  const DetailsPage({super.key});

  bool _isNight(Weather weather) {
    final now = DateTime.fromMillisecondsSinceEpoch(weather.localTimeEpoch * 1000);
    final sunrise = DateFormat("h:mm a").parse(weather.sunrise);
    final sunset = DateFormat("h:mm a").parse(weather.sunset);

    // Replace sunrise/sunset with today’s date
    final todaySunrise = DateTime(now.year, now.month, now.day, sunrise.hour, sunrise.minute);
    final todaySunset = DateTime(now.year, now.month, now.day, sunset.hour, sunset.minute);

    return now.isBefore(todaySunrise) || now.isAfter(todaySunset);
  }

  @override
  Widget build(BuildContext context) {
    final weatherProv = context.watch<WeatherProvider>();
    final Weather? weather = weatherProv.weather;

    if (weather == null) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    final bool night = _isNight(weather);
    final bool showCelsius = weatherProv.isCelsius;
    final double temp = showCelsius ? weather.temperatureC : weather.temperatureF;
    final double feels = showCelsius ? weather.feelsLikeC : weather.feelsLikeF;
    final unit = showCelsius ? "°C" : "°F";

    final bgColor1 = night ? const Color(0xFF0F172A) : const Color(0xFF87CEFA);
    final bgColor2 = night ? const Color(0xFF1E293B) : const Color(0xFFE0FFFF);

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: AnimatedContainer(
        duration: const Duration(seconds: 1),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [bgColor1, bgColor2],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Back & Favorite Row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    icon: Icon(
                      Icons.arrow_back,
                      color: night ? Colors.white : Colors.black,
                    ),
                    onPressed: () => Navigator.pop(context),
                  ),
                  IconButton(
                    icon: Icon(
                      weatherProv.isFavorite(weather.city)
                          ? Icons.favorite
                          : Icons.favorite_border,
                      color: Colors.red,
                    ),
                    onPressed: () => weatherProv.toggleFavorite(weather.city),
                  ),
                ],
              ),

              Expanded(
                child: AnimatedOpacity(
                  opacity: 1,
                  duration: const Duration(milliseconds: 800),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Weather Icon
                      Hero(
                        tag: weather.iconUrl,
                        child: Image.network(
                          weather.iconUrl,
                          width: 140,
                          height: 140,
                        ),
                      ),
                      const SizedBox(height: 10),

                      // Temp
                      AnimatedDefaultTextStyle(
                        duration: const Duration(milliseconds: 500),
                        style: TextStyle(
                          fontSize: 64,
                          fontWeight: FontWeight.bold,
                          color: night ? Colors.white : Colors.black,
                        ),
                        child: Text("${temp.toStringAsFixed(1)} $unit"),
                      ),
                      const SizedBox(height: 6),

                      Text(
                        weather.description,
                        style: TextStyle(
                          fontSize: 22,
                          letterSpacing: 1.2,
                          color: night ? Colors.white70 : Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 20),

                      Container(
                        padding: const EdgeInsets.all(20),
                        margin: const EdgeInsets.symmetric(horizontal: 24),
                        decoration: BoxDecoration(
                          color: night
                              ? Colors.white.withOpacity(0.1)
                              : Colors.black.withOpacity(0.05),
                          borderRadius: BorderRadius.circular(18),
                          boxShadow: [
                            BoxShadow(
                              blurRadius: 10,
                              color: night
                                  ? Colors.black.withOpacity(0.6)
                                  : Colors.blue.withOpacity(0.2),
                            )
                          ],
                        ),
                        child: Column(
                          children: [
                            _infoLine("Feels Like", "${feels.toStringAsFixed(1)} $unit", night),
                            _infoLine("Humidity", "${weather.humidity}%", night),
                            _infoLine("Wind Speed", "${weather.windSpeed} km/h", night),
                            _infoLine("Sunrise", weather.sunrise, night),
                            _infoLine("Sunset", weather.sunset, night),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _infoLine(String title, String value, bool night) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 18,
              color: night ? Colors.white : Colors.black,
              fontWeight: FontWeight.w600,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 18,
              color: night ? Colors.white70 : Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}
