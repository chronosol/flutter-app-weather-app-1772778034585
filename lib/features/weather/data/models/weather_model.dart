import 'package:weather_app/features/weather/domain/entities/weather.dart';

class WeatherModel extends Weather {
  const WeatherModel({
    required super.city,
    required super.temperature,
    required super.condition,
    required super.iconCode,
    required super.feelsLike,
    required super.humidity,
    required super.windSpeed,
  });

  factory WeatherModel.fromJson(Map<String, dynamic> json, String city) {
    return WeatherModel(
      city: city,
      temperature: (json['main']['temp'] as num).toDouble(),
      condition: json['weather'][0]['description'] as String,
      iconCode: json['weather'][0]['icon'] as String,
      feelsLike: (json['main']['feels_like'] as num).toDouble(),
      humidity: (json['main']['humidity'] as num).toInt(),
      windSpeed: (json['wind']['speed'] as num).toDouble(),
    );
  }
}

class ForecastDayModel extends ForecastDay {
  const ForecastDayModel({
    required super.date,
    required super.minTemperature,
    required super.maxTemperature,
    required super.condition,
    required super.iconCode,
  });

  factory ForecastDayModel.fromJson(Map<String, dynamic> json) {
    return ForecastDayModel(
      date: DateTime.fromMillisecondsSinceEpoch((json['dt'] as int) * 1000),
      minTemperature: (json['temp']['min'] as num).toDouble(),
      maxTemperature: (json['temp']['max'] as num).toDouble(),
      condition: json['weather'][0]['description'] as String,
      iconCode: json['weather'][0]['icon'] as String,
    );
  }
}

class WeatherForecastModel extends WeatherForecast {
  const WeatherForecastModel({
    required super.current,
    required super.dailyForecast,
  });

  factory WeatherForecastModel.fromJson(Map<String, dynamic> json, String city) {
    final currentWeatherData = json['current'] as Map<String, dynamic>;
    final dailyForecastData = json['daily'] as List<dynamic>;

    final current = WeatherModel(
      city: city,
      temperature: (currentWeatherData['temp'] as num).toDouble(),
      condition: currentWeatherData['weather'][0]['description'] as String,
      iconCode: currentWeatherData['weather'][0]['icon'] as String,
      feelsLike: (currentWeatherData['feels_like'] as num).toDouble(),
      humidity: (currentWeatherData['humidity'] as num).toInt(),
      windSpeed: (currentWeatherData['wind_speed'] as num).toDouble(),
    );

    final dailyForecast = dailyForecastData
        .skip(1) // Skip current day
        .take(5) // Take next 5 days
        .map((e) => ForecastDayModel.fromJson(e as Map<String, dynamic>))
        .toList();

    return WeatherForecastModel(
      current: current,
      dailyForecast: dailyForecast,
    );
  }
}
