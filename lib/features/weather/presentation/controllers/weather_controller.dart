import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import 'package:weather_app/core/constants/app_constants.dart';
import 'package:weather_app/features/weather/data/repositories/weather_repository_impl.dart';
import 'package:weather_app/features/weather/domain/entities/weather.dart';
import 'package:weather_app/features/weather/domain/repositories/weather_repository.dart';

// HTTP Client Provider
final httpClientProvider = Provider<http.Client>((ref) => http.Client());

// Weather Repository Provider
final weatherRepositoryProvider = Provider<WeatherRepository>((ref) {
  return WeatherRepositoryImpl(client: ref.read(httpClientProvider));
});

// Current Weather Controller
class CurrentWeatherController extends AsyncNotifier<Weather> {
  String _city = AppConstants.defaultCity;

  @override
  Future<Weather> build() async {
    return ref.read(weatherRepositoryProvider).getCurrentWeather(_city);
  }

  Future<void> fetchWeather(String city) async {
    if (city.isEmpty) return;
    _city = city;
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
      () => ref.read(weatherRepositoryProvider).getCurrentWeather(_city),
    );
  }

  String get currentCity => _city;
}

final currentWeatherControllerProvider =
    AsyncNotifierProvider<CurrentWeatherController, Weather>(
  CurrentWeatherController.new,
);

// Weather Forecast Controller
class WeatherForecastController extends AsyncNotifier<List<ForecastDay>> {
  String _city = AppConstants.defaultCity;

  @override
  Future<List<ForecastDay>> build() async {
    return ref.read(weatherRepositoryProvider).getForecast(_city);
  }

  Future<void> fetchForecast(String city) async {
    if (city.isEmpty) return;
    _city = city;
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
      () => ref.read(weatherRepositoryProvider).getForecast(_city),
    );
  }

  String get currentCity => _city;
}

final weatherForecastControllerProvider =
    AsyncNotifierProvider<WeatherForecastController, List<ForecastDay>>(
  WeatherForecastController.new,
);
