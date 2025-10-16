import 'package:flutter/material.dart';

import '../models/weather_current.dart';
import '../models/weather_forecast.dart';
import '../services/weather_api.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final WeatherApi _api = WeatherApi();
  WeatherCurrent? _current;
  WeatherForecast? _forecast;
  String? _error;
  bool _loading = false;

  @override
  void initState() {
    super.initState();
    _loadInitial();
  }

  Future<void> _loadInitial() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final lastCity = await _api.loadLastCity() ?? 'Philippines';
      await _loadCity(lastCity);
    } catch (e) {
      setState(() {
        _error = e.toString();
      });
    } finally {
      if (mounted) {
        setState(() {
          _loading = false;
        });
      }
    }
  }

  Future<void> _loadCity(String city) async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final current = await _api.fetchCurrentByCity(city);
      final forecast = await _api.fetchForecastByCity(city);
      await _api.saveLastCity(city);
      setState(() {
        _current = current;
        _forecast = forecast;
      });
    } catch (e) {
      setState(() {
        _error = e.toString();
      });
    } finally {
      setState(() {
        _loading = false;
      });
    }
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
                await _loadCity(result);
              }
            },
            icon: const Icon(Icons.search),
          ),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _error != null
          ? Center(child: Text(_error!))
          : _current == null
          ? const Center(child: Text('No data'))
          : RefreshIndicator(
              onRefresh: () async {
                final city = _current!.cityName;
                if (city.isNotEmpty) await _loadCity(city);
              },
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  _CurrentCard(current: _current!),
                  const SizedBox(height: 16),
                  if (_forecast != null) _ForecastList(forecast: _forecast!),
                ],
              ),
            ),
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
