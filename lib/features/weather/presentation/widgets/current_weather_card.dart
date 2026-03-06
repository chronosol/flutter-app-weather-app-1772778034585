import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:weather_app/core/constants/app_constants.dart';
import 'package:weather_app/features/weather/domain/entities/weather.dart';

class CurrentWeatherCard extends StatelessWidget {
  final Weather weather;

  const CurrentWeatherCard({super.key, required this.weather});

  String _getWeatherIconUrl(String iconCode) {
    return 'https://openweathermap.org/img/wn/$iconCode@2x.png';
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(AppConstants.spacingLarge),
        child: Column(
          children: [
            Text(
              weather.city,
              style: textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
            Text(
              DateFormat('EEEE, MMMM d, yyyy').format(weather.timestamp),
              style: textTheme.bodyMedium?.copyWith(color: colorScheme.onSurfaceVariant),
            ),
            const SizedBox(height: AppConstants.spacingMedium),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.network(
                  _getWeatherIconUrl(weather.condition.icon),
                  width: 80,
                  height: 80,
                  errorBuilder: (context, error, stackTrace) => const Icon(Icons.cloud_off, size: 80),
                ),
                const SizedBox(width: AppConstants.spacingSmall),
                Text(
                  '${weather.temperature.round()}°C',
                  style: textTheme.displayLarge?.copyWith(fontWeight: FontWeight.bold),
                ),
              ],
            ),
            Text(
              weather.condition.description.toUpperCase(),
              style: textTheme.titleMedium?.copyWith(color: colorScheme.primary),
            ),
            const SizedBox(height: AppConstants.spacingMedium),
            Wrap(
              alignment: WrapAlignment.center,
              spacing: AppConstants.spacingMedium,
              runSpacing: AppConstants.spacingSmall,
              children: [
                _buildWeatherDetail(context, 'Feels like', '${weather.feelsLike.round()}°C'),
                _buildWeatherDetail(context, 'Min Temp', '${weather.minTemperature.round()}°C'),
                _buildWeatherDetail(context, 'Max Temp', '${weather.maxTemperature.round()}°C'),
                _buildWeatherDetail(context, 'Humidity', '${weather.humidity}%'),
                _buildWeatherDetail(context, 'Wind', '${weather.windSpeed.round()} m/s'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildWeatherDetail(BuildContext context, String label, String value) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    return Column(
      children: [
        Text(label, style: textTheme.labelMedium?.copyWith(color: colorScheme.onSurfaceVariant)),
        Text(value, style: textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.bold)),
      ],
    );
  }
}
