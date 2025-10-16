class WeatherCurrent {
  final String cityName;
  final double temperatureCelsius;
  final String description;
  final String iconCode;

  const WeatherCurrent({
    required this.cityName,
    required this.temperatureCelsius,
    required this.description,
    required this.iconCode,
  });

  factory WeatherCurrent.fromOpenWeatherMapJson(Map<String, dynamic> json) {
    final weather = (json['weather'] as List).isNotEmpty
        ? json['weather'][0] as Map<String, dynamic>
        : <String, dynamic>{};
    final main = json['main'] as Map<String, dynamic>? ?? <String, dynamic>{};
    return WeatherCurrent(
      cityName: (json['name'] as String?) ?? '',
      temperatureCelsius: ((main['temp'] as num?) ?? 0).toDouble(),
      description: (weather['description'] as String?) ?? '',
      iconCode: (weather['icon'] as String?) ?? '',
    );
  }
}
