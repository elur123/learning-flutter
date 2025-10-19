import 'package:flutter/material.dart';
import '../models/weather_current.dart';
import '../models/weather_forecast.dart';
import '../services/weather_api.dart';

class WeatherProvider extends ChangeNotifier {
  final WeatherApi _api = WeatherApi();

  WeatherCurrent? _current;
  WeatherForecast? _forecast;
  String? _error;
  bool _loading = false;
  String? _lastCity;

  // Getters
  WeatherCurrent? get current => _current;
  WeatherForecast? get forecast => _forecast;
  String? get error => _error;
  bool get loading => _loading;
  String? get lastCity => _lastCity;

  // Initialize with last saved city
  Future<void> initialize() async {
    _setLoading(true);
    _clearError();

    try {
      final savedCity = await _api.loadLastCity() ?? 'Philippines';
      await loadCity(savedCity);
    } catch (e) {
      _setError(e.toString());
    } finally {
      _setLoading(false);
    }
  }

  // Load weather data for a specific city
  Future<void> loadCity(String city) async {
    _setLoading(true);
    _clearError();

    try {
      final current = await _api.fetchCurrentByCity(city);
      final forecast = await _api.fetchForecastByCity(city);
      await _api.saveLastCity(city);

      _current = current;
      _forecast = forecast;
      _lastCity = city;

      notifyListeners();
    } catch (e) {
      _setError(e.toString());
    } finally {
      _setLoading(false);
    }
  }

  // Refresh current city data
  Future<void> refresh() async {
    if (_lastCity != null && _lastCity!.isNotEmpty) {
      await loadCity(_lastCity!);
    }
  }

  // Clear error state
  void clearError() {
    _clearError();
    notifyListeners();
  }

  // Private methods
  void _setLoading(bool loading) {
    _loading = loading;
    notifyListeners();
  }

  void _setError(String error) {
    _error = error;
    notifyListeners();
  }

  void _clearError() {
    _error = null;
  }
}
