import 'package:weather_app/features/weather/domain/entities/weather.dart';

abstract class WeatherRepository {
  Future<Weather> getCurrentWeather(String city);
  Future<List<ForecastDay>> getForecast(String city);
}
