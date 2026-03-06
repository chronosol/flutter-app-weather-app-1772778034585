import 'package:weather_app/features/weather/domain/entities/weather.dart';

class WeatherConditionModel extends WeatherCondition {
  const WeatherConditionModel({
    required super.main,
    required super.description,
    required super.icon,
  });

  factory WeatherConditionModel.fromMap(Map<String, dynamic> map) {
    return WeatherConditionModel(
      main: map['main'] as String,
      description: map['description'] as String,
      icon: map['icon'] as String,
    );
  }
}

class WeatherModel extends Weather {
  const WeatherModel({
    required super.city,
    required super.temperature,
    required super.feelsLike,
    required super.minTemperature,
    required super.maxTemperature,
    required super.humidity,
    required super.windSpeed,
    required super.condition,
    required super.timestamp,
  });

  factory WeatherModel.fromMap(Map<String, dynamic> map) {
    final weatherData = map['weather'][0];
    final mainData = map['main'];
    final windData = map['wind'];

    return WeatherModel(
      city: map['name'] as String,
      temperature: (mainData['temp'] as num).toDouble(),
      feelsLike: (mainData['feels_like'] as num).toDouble(),
      minTemperature: (mainData['temp_min'] as num).toDouble(),
      maxTemperature: (mainData['temp_max'] as num).toDouble(),
      humidity: (mainData['humidity'] as num).toInt(),
      windSpeed: (windData['speed'] as num).toDouble(),
      condition: WeatherConditionModel.fromMap(weatherData),
      timestamp: DateTime.fromMillisecondsSinceEpoch((map['dt'] as int) * 1000),
    );
  }
}

class ForecastDayModel extends ForecastDay {
  const ForecastDayModel({
    required super.date,
    required super.minTemperature,
    required super.maxTemperature,
    required super.condition,
  });

  factory ForecastDayModel.fromMap(Map<String, dynamic> map) {
    final weatherData = map['weather'][0];
    final mainData = map['main'];

    return ForecastDayModel(
      date: DateTime.fromMillisecondsSinceEpoch((map['dt'] as int) * 1000),
      minTemperature: (mainData['temp_min'] as num).toDouble(),
      maxTemperature: (mainData['temp_max'] as num).toDouble(),
      condition: WeatherConditionModel.fromMap(weatherData),
    );
  }
}
