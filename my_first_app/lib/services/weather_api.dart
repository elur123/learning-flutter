import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../models/weather_current.dart';
import '../models/weather_forecast.dart';

class WeatherApi {
  WeatherApi({http.Client? httpClient})
    : _httpClient = httpClient ?? http.Client();

  // Open-source API endpoints: Open-Meteo
  static const String _geocodingHost = 'geocoding-api.open-meteo.com';
  static const String _forecastHost = 'api.open-meteo.com';

  final http.Client _httpClient;

  Future<WeatherCurrent> fetchCurrentByCity(String cityName) async {
    final coords = await _geocodeCity(cityName);
    final uri = Uri.https(_forecastHost, '/v1/forecast', <String, String>{
      'latitude': coords.latitude.toString(),
      'longitude': coords.longitude.toString(),
      'current': 'temperature_2m,weather_code',
      'timezone': 'auto',
    });
    final response = await _httpClient.get(uri);
    if (response.statusCode != 200) {
      throw Exception('Failed to load weather: HTTP ${response.statusCode}');
    }
    final map = json.decode(response.body) as Map<String, dynamic>;
    final current =
        map['current'] as Map<String, dynamic>? ?? <String, dynamic>{};
    final temp = (current['temperature_2m'] as num?)?.toDouble() ?? 0.0;
    final code = (current['weather_code'] as num?)?.toInt() ?? 0;
    final mapped = _mapWeatherCode(code);
    return WeatherCurrent(
      cityName: coords.name,
      temperatureCelsius: temp,
      description: mapped.description,
      iconCode: mapped.iconCode,
    );
  }

  Future<WeatherForecast> fetchForecastByCity(String cityName) async {
    final coords = await _geocodeCity(cityName);
    final uri = Uri.https(_forecastHost, '/v1/forecast', <String, String>{
      'latitude': coords.latitude.toString(),
      'longitude': coords.longitude.toString(),
      'hourly': 'temperature_2m,weather_code',
      'forecast_days': '2',
      'timezone': 'auto',
    });
    final response = await _httpClient.get(uri);
    if (response.statusCode != 200) {
      throw Exception('Failed to load forecast: HTTP ${response.statusCode}');
    }
    final map = json.decode(response.body) as Map<String, dynamic>;
    final hourly =
        map['hourly'] as Map<String, dynamic>? ?? <String, dynamic>{};
    final times = (hourly['time'] as List?)?.cast<String>() ?? <String>[];
    final temps = (hourly['temperature_2m'] as List?)?.cast<num>() ?? <num>[];
    final codes = (hourly['weather_code'] as List?)?.cast<num>() ?? <num>[];

    final int len = [
      times.length,
      temps.length,
      codes.length,
    ].reduce((a, b) => a < b ? a : b);
    final items = <WeatherForecastItem>[];
    for (int i = 0; i < len && items.length < 16; i += 3) {
      final dateTime = DateTime.parse(times[i]);
      final mapped = _mapWeatherCode(codes[i].toInt());
      items.add(
        WeatherForecastItem(
          time: dateTime,
          temperatureCelsius: temps[i].toDouble(),
          description: mapped.description,
          iconCode: mapped.iconCode,
        ),
      );
    }

    return WeatherForecast(cityName: coords.name, items: items);
  }

  // Optimized method to fetch both current and forecast data with single geocoding call
  Future<Map<String, dynamic>> fetchWeatherDataByCity(String cityName) async {
    final coords = await _geocodeCity(cityName);

    // Single API call that gets both current and forecast data
    final uri = Uri.https(_forecastHost, '/v1/forecast', <String, String>{
      'latitude': coords.latitude.toString(),
      'longitude': coords.longitude.toString(),
      'current': 'temperature_2m,weather_code',
      'hourly': 'temperature_2m,weather_code',
      'forecast_days': '2',
      'timezone': 'auto',
    });

    final response = await _httpClient.get(uri);
    if (response.statusCode != 200) {
      throw Exception(
        'Failed to load weather data: HTTP ${response.statusCode}',
      );
    }

    final map = json.decode(response.body) as Map<String, dynamic>;

    // Parse current weather
    final current =
        map['current'] as Map<String, dynamic>? ?? <String, dynamic>{};
    final temp = (current['temperature_2m'] as num?)?.toDouble() ?? 0.0;
    final code = (current['weather_code'] as num?)?.toInt() ?? 0;
    final mapped = _mapWeatherCode(code);

    final currentWeather = WeatherCurrent(
      cityName: coords.name,
      temperatureCelsius: temp,
      description: mapped.description,
      iconCode: mapped.iconCode,
    );

    // Parse forecast data
    final hourly =
        map['hourly'] as Map<String, dynamic>? ?? <String, dynamic>{};
    final times = (hourly['time'] as List?)?.cast<String>() ?? <String>[];
    final temps = (hourly['temperature_2m'] as List?)?.cast<num>() ?? <num>[];
    final codes = (hourly['weather_code'] as List?)?.cast<num>() ?? <num>[];

    final int len = [
      times.length,
      temps.length,
      codes.length,
    ].reduce((a, b) => a < b ? a : b);
    final items = <WeatherForecastItem>[];
    for (int i = 0; i < len && items.length < 16; i += 3) {
      final dateTime = DateTime.parse(times[i]);
      final mapped = _mapWeatherCode(codes[i].toInt());
      items.add(
        WeatherForecastItem(
          time: dateTime,
          temperatureCelsius: temps[i].toDouble(),
          description: mapped.description,
          iconCode: mapped.iconCode,
        ),
      );
    }

    final forecast = WeatherForecast(cityName: coords.name, items: items);

    return {'current': currentWeather, 'forecast': forecast};
  }

  static const String _lastCityKey = 'last_city_name';

  Future<void> saveLastCity(String cityName) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_lastCityKey, cityName);
  }

  Future<String?> loadLastCity() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_lastCityKey);
  }

  Future<_Coords> _geocodeCity(String cityName) async {
    final uri = Uri.https(_geocodingHost, '/v1/search', <String, String>{
      'name': cityName,
      'count': '1',
    });
    final response = await _httpClient.get(uri);
    if (response.statusCode != 200) {
      throw Exception('Failed to geocode city: HTTP ${response.statusCode}');
    }
    final map = json.decode(response.body) as Map<String, dynamic>;
    final results = (map['results'] as List?) ?? <dynamic>[];
    if (results.isEmpty) {
      throw Exception('City not found');
    }
    final first = results.first as Map<String, dynamic>;
    return _Coords(
      name: (first['name'] as String?) ?? cityName,
      latitude: ((first['latitude'] as num?) ?? 0).toDouble(),
      longitude: ((first['longitude'] as num?) ?? 0).toDouble(),
    );
  }
}

class _Coords {
  const _Coords({
    required this.name,
    required this.latitude,
    required this.longitude,
  });
  final String name;
  final double latitude;
  final double longitude;
}

class _MappedWeather {
  const _MappedWeather(this.description, this.iconCode);
  final String description;
  final String iconCode; // Reuse OWM icon ids for UI compat
}

_MappedWeather _mapWeatherCode(int code) {
  // Mapping based on WMO weather interpretation codes used by Open-Meteo
  if (code == 0) return const _MappedWeather('Clear sky', '01d');
  if (code == 1 || code == 2)
    return const _MappedWeather('Partly cloudy', '02d');
  if (code == 3) return const _MappedWeather('Overcast', '04d');
  if (code == 45 || code == 48) return const _MappedWeather('Fog', '50d');
  if (code == 51 || code == 53 || code == 55)
    return const _MappedWeather('Drizzle', '09d');
  if (code == 56 || code == 57)
    return const _MappedWeather('Freezing drizzle', '13d');
  if (code == 61 || code == 63 || code == 65)
    return const _MappedWeather('Rain', '10d');
  if (code == 66 || code == 67)
    return const _MappedWeather('Freezing rain', '13d');
  if (code == 71 || code == 73 || code == 75)
    return const _MappedWeather('Snow', '13d');
  if (code == 77) return const _MappedWeather('Snow grains', '13d');
  if (code == 80 || code == 81 || code == 82)
    return const _MappedWeather('Rain showers', '09d');
  if (code == 85 || code == 86)
    return const _MappedWeather('Snow showers', '13d');
  if (code == 95) return const _MappedWeather('Thunderstorm', '11d');
  if (code == 96 || code == 99)
    return const _MappedWeather('Thunderstorm with hail', '11d');
  return const _MappedWeather('Unknown', '01d');
}
