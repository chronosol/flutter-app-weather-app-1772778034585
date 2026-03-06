import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:weather_app/core/constants/app_constants.dart';
import 'package:weather_app/features/weather/data/models/weather_model.dart';
import 'package:weather_app/features/weather/domain/entities/weather.dart';
import 'package:weather_app/features/weather/domain/repositories/weather_repository.dart';

class WeatherRepositoryImpl implements WeatherRepository {
  final Dio _dio;

  WeatherRepositoryImpl(this._dio);

  @override
  Future<WeatherForecast> getWeatherForecast(String city) async {
    try {
      final response = await _dio.get(
        '${AppConstants.weatherApiBaseUrl}/onecall',
        queryParameters: {
          'q': city,
          'appid': AppConstants.weatherApiKey,
          'units': 'metric',
          'exclude': 'minutely,hourly,alerts',
          'lat': _getCityLat(city),
          'lon': _getCityLon(city),
        },
      );

      if (response.statusCode == 200) {
        return WeatherForecastModel.fromJson(response.data as Map<String, dynamic>, city);
      } else {
        throw Exception('Failed to load weather: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw Exception('Network error: ${e.message}');
    } catch (e) {
      throw Exception('Unknown error: $e');
    }
  }

  // Simple hardcoded lat/lon for common cities for demonstration
  // In a real app, you'd use a geocoding API.
  double _getCityLat(String city) {
    switch (city.toLowerCase()) {
      case 'london': return 51.5074;
      case 'new york': return 40.7128;
      case 'paris': return 48.8566;
      case 'tokyo': return 35.6895;
      default: return 0.0; // Fallback, might lead to API error
    }
  }

  double _getCityLon(String city) {
    switch (city.toLowerCase()) {
      case 'london': return -0.1278;
      case 'new york': return -74.0060;
      case 'paris': return 2.3522;
      case 'tokyo': return 139.6917;
      default: return 0.0; // Fallback
    }
  }
}

final dioProvider = Provider<Dio>((ref) => Dio());

final weatherRepositoryProvider = Provider<WeatherRepository>((ref) {
  return WeatherRepositoryImpl(ref.read(dioProvider));
});
