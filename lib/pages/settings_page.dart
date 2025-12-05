import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/weather_provider.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final isCelsius = context.watch<WeatherProvider>().isCelsius;

    return Scaffold(
      appBar: AppBar(title: const Text("Settings")),
      body: ListView(
        children: [
          SwitchListTile(
            title: const Text("Use Celsius (°C)"),
            subtitle: const Text("Turn off for Fahrenheit (°F)"),
            value: isCelsius,
            onChanged: (val) {
              context.read<WeatherProvider>().toggleUnit();
            },
          ),
        ],
      ),
    );
  }
}