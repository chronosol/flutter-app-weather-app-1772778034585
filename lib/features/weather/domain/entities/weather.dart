import 'package:equatable/equatable.dart';

class WeatherCondition extends Equatable {
  final String main;
  final String description;
  final String icon;

  const WeatherCondition({
    required this.main,
    required this.description,
    required this.icon,
  });

  @override
  List<Object?> get props => [main, description, icon];
}

class Weather extends Equatable {
  final String city;
  final double temperature;
  final double feelsLike;
  final double minTemperature;
  final double maxTemperature;
  final int humidity;
  final double windSpeed;
  final WeatherCondition condition;
  final DateTime timestamp;

  const Weather({
    required this.city,
    required this.temperature,
    required this.feelsLike,
    required this.minTemperature,
    required this.maxTemperature,
    required this.humidity,
    required this.windSpeed,
    required this.condition,
    required this.timestamp,
  });

  @override
  List<Object?> get props => [
        city,
        temperature,
        feelsLike,
        minTemperature,
        maxTemperature,
        humidity,
        windSpeed,
        condition,
        timestamp,
      ];
}

class ForecastDay extends Equatable {
  final DateTime date;
  final double minTemperature;
  final double maxTemperature;
  final WeatherCondition condition;

  const ForecastDay({
    required this.date,
    required this.minTemperature,
    required this.maxTemperature,
    required this.condition,
  });

  @override
  List<Object?> get props => [date, minTemperature, maxTemperature, condition];
}
