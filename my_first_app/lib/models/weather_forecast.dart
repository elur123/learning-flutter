class WeatherForecastItem {
  final DateTime time;
  final double temperatureCelsius;
  final String description;
  final String iconCode;

  const WeatherForecastItem({
    required this.time,
    required this.temperatureCelsius,
    required this.description,
    required this.iconCode,
  });

  factory WeatherForecastItem.fromOpenWeatherMapJson(
    Map<String, dynamic> json,
  ) {
    final main = json['main'] as Map<String, dynamic>? ?? <String, dynamic>{};
    final weather = (json['weather'] as List).isNotEmpty
        ? json['weather'][0] as Map<String, dynamic>
        : <String, dynamic>{};
    return WeatherForecastItem(
      time: DateTime.fromMillisecondsSinceEpoch(
        ((json['dt'] as num?) ?? 0).toInt() * 1000,
        isUtc: true,
      ).toLocal(),
      temperatureCelsius: ((main['temp'] as num?) ?? 0).toDouble(),
      description: (weather['description'] as String?) ?? '',
      iconCode: (weather['icon'] as String?) ?? '',
    );
  }
}

class WeatherForecast {
  final String cityName;
  final List<WeatherForecastItem> items;

  const WeatherForecast({required this.cityName, required this.items});

  factory WeatherForecast.fromOpenWeatherMapJson(Map<String, dynamic> json) {
    final city = json['city'] as Map<String, dynamic>? ?? <String, dynamic>{};
    final list = (json['list'] as List?) ?? <dynamic>[];
    return WeatherForecast(
      cityName: (city['name'] as String?) ?? '',
      items: list
          .whereType<Map<String, dynamic>>()
          .map((e) => WeatherForecastItem.fromOpenWeatherMapJson(e))
          .toList(),
    );
  }
}
