import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:weather_app/core/constants/app_constants.dart';
import 'package:weather_app/features/weather/domain/entities/weather.dart';

class ForecastDayCard extends StatelessWidget {
  final ForecastDay forecastDay;

  const ForecastDayCard({super.key, required this.forecastDay});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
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
              child: CachedNetworkImage(
                imageUrl: '${AppConstants.weatherIconBaseUrl}${forecastDay.iconCode}@2x.png',
                width: 40,
                height: 40,
                placeholder: (context, url) => const SizedBox(width: 40, height: 40, child: CircularProgressIndicator.adaptive(strokeWidth: 2)),
                errorWidget: (context, url, error) => Icon(Icons.error, color: colorScheme.error, size: 40),
              ),
            ),
            Expanded(
              flex: 3,
              child: Text(
                forecastDay.condition,
                style: textTheme.bodyMedium,
                textAlign: TextAlign.center,
              ),
            ),
            Expanded(
              flex: 2,
              child: Text(
                '${forecastDay.maxTemperature.round()}° / ${forecastDay.minTemperature.round()}°',
                style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                textAlign: TextAlign.right,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
