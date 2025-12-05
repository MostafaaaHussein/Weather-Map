// This is a basic Flutter widget test for the Weather App.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:weathermap/main.dart';
import 'package:weathermap/providers/weather_provider.dart';

void main() {
  testWidgets('Weather App smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => WeatherProvider()),
        ],
        child: const MyApp(),
      ),
    );

    // Verify that the home page loads with the search field
    expect(find.text('Weather App'), findsOneWidget);
    expect(find.text('Enter City Name'), findsOneWidget);
    expect(find.byIcon(Icons.cloud), findsOneWidget);
  });
}
