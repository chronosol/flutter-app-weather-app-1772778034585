import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:weather_app/core/constants/app_constants.dart';
import 'package:weather_app/features/weather/data/models/weather_model.dart';
import 'package:weather_app/features/weather/domain/entities/weather.dart';
import 'package:weather_app/features/weather/domain/repositories/weather_repository.dart';

class WeatherRepositoryImpl implements WeatherRepository {
  final http.Client client;

  WeatherRepositoryImpl({required this.client});

  static const String _baseUrl = 'https://api.openweathermap.org/data/2.5';

  @override
  Future<Weather> getCurrentWeather(String city) async {
    final response = await client.get(
      Uri.parse('$_baseUrl/weather?q=$city&appid=${AppConstants.apiKey}&units=metric'),
    );

    if (response.statusCode == 200) {
      return WeatherModel.fromMap(json.decode(response.body) as Map<String, dynamic>);
    } else if (response.statusCode == 404) {
      throw Exception('City not found');
    } else {
      throw Exception('Failed to load current weather: ${response.statusCode}');
    }
  }

  @override
  Future<List<ForecastDay>> getForecast(String city) async {
    final response = await client.get(
      Uri.parse('$_baseUrl/forecast?q=$city&appid=${AppConstants.apiKey}&units=metric'),
    );

    if (response.statusCode == 200) {
      final Map<String, dynamic> data = json.decode(response.body) as Map<String, dynamic>;
      final List<dynamic> forecastList = data['list'] as List<dynamic>;

      // Filter for one entry per day (e.g., noon forecast)
      final Map<String, ForecastDayModel> dailyForecasts = {};
      for (var item in forecastList) {
        final forecast = ForecastDayModel.fromMap(item as Map<String, dynamic>);
        final dateKey = '${forecast.date.year}-${forecast.date.month}-${forecast.date.day}';
        if (!dailyForecasts.containsKey(dateKey)) {
          dailyForecasts[dateKey] = forecast;
        } else {
          // Update min/max if a later entry has more extreme temps for the day
          final existing = dailyForecasts[dateKey]!;
          dailyForecasts[dateKey] = ForecastDayModel(
            date: existing.date,
            minTemperature: existing.minTemperature < forecast.minTemperature ? existing.minTemperature : forecast.minTemperature,
            maxTemperature: existing.maxTemperature > forecast.maxTemperature ? existing.maxTemperature : forecast.maxTemperature,
            condition: existing.condition, // Keep the first condition for simplicity
          );
        }
      }
      return dailyForecasts.values.toList().sublist(0, 5); // Get next 5 days
    } else if (response.statusCode == 404) {
      throw Exception('City not found');
    } else {
      throw Exception('Failed to load forecast: ${response.statusCode}');
    }
  }
}
