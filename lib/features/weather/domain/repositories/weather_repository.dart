import 'package:weather_app/features/weather/domain/entities/weather.dart';

abstract class WeatherRepository {
  Future<WeatherForecast> getWeatherForecast(String city);
}
