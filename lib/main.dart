import 'package:flutter/material.dart';
import 'package:weather_app/screens/weather_screen.dart'; // Use package import for better stability

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Weather App',
      theme: ThemeData(
        brightness: Brightness.light,

        useMaterial3: true,
        // primarySwatch is replaced by colorScheme in Material 3
      ),
      // Ensure the class inside weather_screen.dart is named WeatherScreen
      home: const WeatherScreen(),
    );
  }
}
