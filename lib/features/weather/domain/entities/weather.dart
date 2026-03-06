import 'package:equatable/equatable.dart';

class Weather extends Equatable {
  final String city;
  final double temperature;
  final String condition;
  final String iconCode;
  final double feelsLike;
  final int humidity;
  final double windSpeed;

  const Weather({
    required this.city,
    required this.temperature,
    required this.condition,
    required this.iconCode,
    required this.feelsLike,
    required this.humidity,
    required this.windSpeed,
  });

  @override
  List<Object?> get props => [city, temperature, condition, iconCode, feelsLike, humidity, windSpeed];
}

class ForecastDay extends Equatable {
  final DateTime date;
  final double minTemperature;
  final double maxTemperature;
  final String condition;
  final String iconCode;

  const ForecastDay({
    required this.date,
    required this.minTemperature,
    required this.maxTemperature,
    required this.condition,
    required this.iconCode,
  });

  @override
  List<Object?> get props => [date, minTemperature, maxTemperature, condition, iconCode];
}

class WeatherForecast extends Equatable {
  final Weather current;
  final List<ForecastDay> dailyForecast;

  const WeatherForecast({
    required this.current,
    required this.dailyForecast,
  });

  @override
  List<Object?> get props => [current, dailyForecast];
}
