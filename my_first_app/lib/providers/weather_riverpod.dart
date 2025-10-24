import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/weather_current.dart';
import '../models/weather_forecast.dart';
import '../services/weather_api.dart';

// Weather state class
class WeatherState {
  final WeatherCurrent? current;
  final WeatherForecast? forecast;
  final String? error;
  final bool loading;
  final String? lastCity;
  final bool initialized;

  const WeatherState({
    this.current,
    this.forecast,
    this.error,
    this.loading = false,
    this.lastCity,
    this.initialized = false,
  });

  WeatherState copyWith({
    WeatherCurrent? current,
    WeatherForecast? forecast,
    String? error,
    bool? loading,
    String? lastCity,
    bool? initialized,
  }) {
    return WeatherState(
      current: current ?? this.current,
      forecast: forecast ?? this.forecast,
      error: error ?? this.error,
      loading: loading ?? this.loading,
      lastCity: lastCity ?? this.lastCity,
      initialized: initialized ?? this.initialized,
    );
  }
}

// Weather API provider
final weatherApiProvider = Provider<WeatherApi>((ref) => WeatherApi());

// Weather state notifier
class WeatherNotifier extends StateNotifier<WeatherState> {
  WeatherNotifier(this._api) : super(const WeatherState());

  final WeatherApi _api;

  // Initialize with last saved city
  Future<void> initialize() async {
    // Only initialize if we haven't initialized yet
    if (state.initialized) return;

    state = state.copyWith(loading: true, error: null);

    try {
      final savedCity = await _api.loadLastCity() ?? 'Philippines';
      await _loadWeatherData(savedCity);
      state = state.copyWith(initialized: true);
    } catch (e) {
      state = state.copyWith(error: e.toString(), loading: false);
    }
  }

  // Load weather data for a specific city
  Future<void> loadCity(String city) async {
    state = state.copyWith(loading: true, error: null);
    await _loadWeatherData(city);
  }

  // Private method to load weather data (no state management)
  Future<void> _loadWeatherData(String city) async {
    try {
      // Use optimized method that makes only 2 API calls instead of 4
      final weatherData = await _api.fetchWeatherDataByCity(city);
      await _api.saveLastCity(city);

      state = state.copyWith(
        current: weatherData['current'] as WeatherCurrent,
        forecast: weatherData['forecast'] as WeatherForecast,
        lastCity: city,
        loading: false,
      );
    } catch (e) {
      state = state.copyWith(error: e.toString(), loading: false);
    }
  }

  // Refresh current city data
  Future<void> refresh() async {
    if (state.lastCity != null && state.lastCity!.isNotEmpty) {
      await loadCity(state.lastCity!);
    }
  }

  // Clear error state
  void clearError() {
    state = state.copyWith(error: null);
  }
}

// Weather provider
final weatherProvider = StateNotifierProvider<WeatherNotifier, WeatherState>((
  ref,
) {
  final api = ref.read(weatherApiProvider); // Use read instead of watch
  return WeatherNotifier(api);
});

// Convenience providers for specific state parts
final currentWeatherProvider = Provider<WeatherCurrent?>((ref) {
  return ref.watch(weatherProvider).current;
});

final forecastProvider = Provider<WeatherForecast?>((ref) {
  return ref.watch(weatherProvider).forecast;
});

final weatherLoadingProvider = Provider<bool>((ref) {
  return ref.watch(weatherProvider).loading;
});

final weatherErrorProvider = Provider<String?>((ref) {
  return ref.watch(weatherProvider).error;
});

final lastCityProvider = Provider<String?>((ref) {
  return ref.watch(weatherProvider).lastCity;
});

final weatherInitializedProvider = Provider<bool>((ref) {
  return ref.watch(weatherProvider).initialized;
});
