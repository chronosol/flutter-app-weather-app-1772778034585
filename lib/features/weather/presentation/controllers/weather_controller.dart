import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:weather_app/core/constants/app_constants.dart';
import 'package:weather_app/features/weather/domain/entities/weather.dart';
import 'package:weather_app/features/weather/data/repositories/weather_repository_impl.dart';

class WeatherController extends AsyncNotifier<WeatherForecast> {
  String _currentCity = AppConstants.defaultCity;

  @override
  Future<WeatherForecast> build() async {
    return _fetchWeather(_currentCity);
  }

  Future<void> fetchWeatherForCity(String city) async {
    if (_currentCity == city) return; // Avoid refetching same city
    _currentCity = city;
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() => _fetchWeather(city));
  }

  Future<void> refreshWeather() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() => _fetchWeather(_currentCity));
  }

  Future<WeatherForecast> _fetchWeather(String city) async {
    return ref.read(weatherRepositoryProvider).getWeatherForecast(city);
  }
}

final weatherControllerProvider = AsyncNotifierProvider<WeatherController, WeatherForecast>(
  WeatherController.new,
);
