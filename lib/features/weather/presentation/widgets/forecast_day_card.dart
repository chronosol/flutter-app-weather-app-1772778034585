import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:weather_app/core/constants/app_constants.dart';
import 'package:weather_app/features/weather/domain/entities/weather.dart';

class ForecastDayCard extends StatelessWidget {
  final ForecastDay forecastDay;

  const ForecastDayCard({super.key, required this.forecastDay});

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
        padding: const EdgeInsets.all(AppConstants.spacingMedium),
        child: Row(
          children: [
            Expanded(
              flex: 2,
              child: Text(
                DateFormat('EEE, MMM d').format(forecastDay.date),
                style: textTheme.titleMedium,
              ),
            ),
            Expanded(
              flex: 1,
              child: Image.network(
                _getWeatherIconUrl(forecastDay.condition.icon),
                width: 40,
                height: 40,
                errorBuilder: (context, error, stackTrace) => const Icon(Icons.cloud_off, size: 40),
              ),
            ),
            Expanded(
              flex: 3,
              child: Text(
                forecastDay.condition.description,
                style: textTheme.bodyMedium,
                textAlign: TextAlign.center,
              ),
            ),
            Expanded(
              flex: 2,
              child: Text(
                '${forecastDay.maxTemperature.round()}° / ${forecastDay.minTemperature.round()}°',
                style: textTheme.titleMedium?.copyWith(color: colorScheme.primary),
                textAlign: TextAlign.end,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
