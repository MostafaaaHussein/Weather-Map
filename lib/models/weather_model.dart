class Weather {
  final String city;
  final int localTimeEpoch;
  final double temperatureC;
  final double temperatureF;
  final double feelsLikeC;
  final double feelsLikeF;
  final String description;
  final String iconUrl;
  final int humidity;
  final double windSpeed;
  final String sunrise;
  final String sunset;

  Weather({
    required this.city,
    required this.localTimeEpoch,
    required this.temperatureC,
    required this.temperatureF,
    required this.feelsLikeC,
    required this.feelsLikeF,
    required this.description,
    required this.iconUrl,
    required this.humidity,
    required this.windSpeed,
    required this.sunrise,
    required this.sunset,
  });

  factory Weather.fromJson(Map<String, dynamic> currentJson, Map<String, dynamic> astroJson) {
    return Weather(
      city: currentJson['location']['name'],
      localTimeEpoch: currentJson['location']['localtime_epoch'],
      temperatureC: currentJson['current']['temp_c'].toDouble(),
      temperatureF: currentJson['current']['temp_f'].toDouble(),
      feelsLikeC: currentJson['current']['feelslike_c'].toDouble(),
      feelsLikeF: currentJson['current']['feelslike_f'].toDouble(),
      description: currentJson['current']['condition']['text'],
      iconUrl: "https:${currentJson['current']['condition']['icon']}",
      humidity: currentJson['current']['humidity'],
      windSpeed: currentJson['current']['wind_kph'].toDouble(),
      sunrise: astroJson['astronomy']['astro']['sunrise'],
      sunset: astroJson['astronomy']['astro']['sunset'],
    );
  }
}
