import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/weather_current.dart';
import '../models/weather_forecast.dart';
import '../providers/weather_riverpod.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  @override
  void initState() {
    super.initState();
    // Initialize the weather provider only if not already initialized
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final notifier = ref.read(weatherProvider.notifier);
      final initialized = ref.read(weatherInitializedProvider);
      if (!initialized) {
        notifier.initialize();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Weather'),
        actions: [
          IconButton(
            onPressed: () async {
              final result = await Navigator.of(context).pushNamed('/search');
              if (result is String && result.isNotEmpty) {
                ref.read(weatherProvider.notifier).loadCity(result);
              }
            },
            icon: const Icon(Icons.search),
          ),
        ],
      ),
      body: Consumer(
        builder: (context, ref, child) {
          final loading = ref.watch(weatherLoadingProvider);
          if (loading) {
            return const Center(child: CircularProgressIndicator());
          }
          return const _WeatherContent();
        },
      ),
    );
  }
}

class _WeatherContent extends ConsumerWidget {
  const _WeatherContent();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final error = ref.watch(weatherErrorProvider);

    if (error != null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(error),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => ref.read(weatherProvider.notifier).clearError(),
              child: const Text('Dismiss'),
            ),
          ],
        ),
      );
    }
    return const _WeatherData();
  }
}

class _WeatherData extends ConsumerWidget {
  const _WeatherData();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final current = ref.watch(currentWeatherProvider);

    if (current == null) {
      return const Center(child: Text('No data'));
    }

    return RefreshIndicator(
      onRefresh: () => ref.read(weatherProvider.notifier).refresh(),
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _CurrentCard(current: current),
          const SizedBox(height: 16),
          const _ForecastSection(),
        ],
      ),
    );
  }
}

class _ForecastSection extends ConsumerWidget {
  const _ForecastSection();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final forecast = ref.watch(forecastProvider);

    if (forecast == null) {
      return const SizedBox.shrink();
    }
    return _ForecastList(forecast: forecast);
  }
}

class _CurrentCard extends StatelessWidget {
  const _CurrentCard({required this.current});

  final WeatherCurrent current;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              current.cityName,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Image.network(
                  'https://openweathermap.org/img/wn/${current.iconCode}@2x.png',
                  width: 64,
                  height: 64,
                ),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${current.temperatureCelsius.toStringAsFixed(1)}°C',
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    Text(current.description),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ForecastList extends StatelessWidget {
  const _ForecastList({required this.forecast});

  final WeatherForecast forecast;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                'Forecast',
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
            ...forecast.items.map(
              (item) => ListTile(
                leading: Image.network(
                  'https://openweathermap.org/img/wn/${item.iconCode}.png',
                ),
                title: Text('${item.temperatureCelsius.toStringAsFixed(1)}°C'),
                subtitle: Text(item.description),
                trailing: Text(
                  TimeOfDay.fromDateTime(item.time).format(context),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
