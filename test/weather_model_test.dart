import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';
// Adjust this import to match your actual project structure
import 'package:weather_app/models/weather.dart';

void main() {
  group('Weather Model Test', () {
    test('should return a valid Weather model from Manila JSON', () {
      // 1. Arrange: Create a realistic Manila sample from OpenWeatherMap (Metric)
      const manilaJsonString = '''
      {
        "coord": { "lon": 120.9822, "lat": 14.6042 },
        "weather": [
          {
            "id": 803,
            "main": "Clouds",
            "description": "broken clouds",
            "icon": "04d"
          }
        ],
        "base": "stations",
        "main": {
          "temp": 31.5,
          "feels_like": 35.2,
          "temp_min": 30.0,
          "temp_max": 33.0,
          "pressure": 1008,
          "humidity": 62
        },
        "visibility": 10000,
        "wind": { "speed": 4.12, "deg": 100 },
        "clouds": { "all": 75 },
        "dt": 1704960000,
        "sys": {
          "type": 2,
          "id": 2008206,
          "country": "PH",
          "sunrise": 1704925500,
          "sunset": 1704966600
        },
        "timezone": 28800,
        "id": 1701668,
        "name": "Manila",
        "cod": 200
      }
      ''';

      final Map<String, dynamic> jsonMap = jsonDecode(manilaJsonString);

      // 2. Act: Call the fromJson method
      final weather = Weather.fromJson(jsonMap);

      // 3. Assert: Check if the fields are mapped correctly
      // Note: Adjust property names (e.g., cityName, temperature) to match your model
      expect(weather.city, 'Manila');
      expect(weather.temperature, 31.5);
      expect(weather.description, 'Clouds');
    });
  });
}
