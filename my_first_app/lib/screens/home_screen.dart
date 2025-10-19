import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/weather_current.dart';
import '../models/weather_forecast.dart';
import '../providers/weather_provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    // Initialize the weather provider
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<WeatherProvider>().initialize();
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
                context.read<WeatherProvider>().loadCity(result);
              }
            },
            icon: const Icon(Icons.search),
          ),
        ],
      ),
      body: Selector<WeatherProvider, bool>(
        selector: (context, provider) => provider.loading,
        builder: (context, loading, child) {
          if (loading) {
            return const Center(child: CircularProgressIndicator());
          }
          return _WeatherContent();
        },
      ),
    );
  }
}

class _WeatherContent extends StatelessWidget {
  const _WeatherContent();

  @override
  Widget build(BuildContext context) {
    return Selector<WeatherProvider, String?>(
      selector: (context, provider) => provider.error,
      builder: (context, error, child) {
        if (error != null) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(error),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () => context.read<WeatherProvider>().clearError(),
                  child: const Text('Dismiss'),
                ),
              ],
            ),
          );
        }
        return _WeatherData();
      },
    );
  }
}

class _WeatherData extends StatelessWidget {
  const _WeatherData();

  @override
  Widget build(BuildContext context) {
    return Selector<WeatherProvider, WeatherCurrent?>(
      selector: (context, provider) => provider.current,
      builder: (context, current, child) {
        if (current == null) {
          return const Center(child: Text('No data'));
        }

        return RefreshIndicator(
          onRefresh: () => context.read<WeatherProvider>().refresh(),
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              _CurrentCard(current: current),
              const SizedBox(height: 16),
              _ForecastSection(),
            ],
          ),
        );
      },
    );
  }
}

class _ForecastSection extends StatelessWidget {
  const _ForecastSection();

  @override
  Widget build(BuildContext context) {
    return Selector<WeatherProvider, WeatherForecast?>(
      selector: (context, provider) => provider.forecast,
      builder: (context, forecast, child) {
        if (forecast == null) {
          return const SizedBox.shrink();
        }
        return _ForecastList(forecast: forecast);
      },
    );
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
