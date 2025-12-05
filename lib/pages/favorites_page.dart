import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/weather_provider.dart';

class FavoritesPage extends StatelessWidget {
  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final favorites = context.watch<WeatherProvider>().favorites;

    return Scaffold(
      appBar: AppBar(title: const Text("Favorites")),
      body: favorites.isEmpty
          ? const Center(child: Text("No favorites yet."))
          : ListView.builder(
        itemCount: favorites.length,
        itemBuilder: (context, index) {
          final city = favorites[index];
          return ListTile(
            title: Text(city),
            leading: const Icon(Icons.location_city),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () async {
              // عند الضغط، نحمل بيانات المدينة ونروح للتفاصيل
              await context.read<WeatherProvider>().fetchWeather(city);
              if (context.mounted) {
                Navigator.pushNamed(context, '/details');
              }
            },
          );
        },
      ),
    );
  }
}