import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:weather_app/features/weather/presentation/controllers/weather_controller.dart';
import 'package:weather_app/features/weather/presentation/widgets/current_weather_card.dart';
import 'package:weather_app/features/weather/presentation/widgets/forecast_day_card.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final weatherAsync = ref.watch(weatherControllerProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Weather App'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => ref.read(weatherControllerProvider.notifier).refreshWeather(),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () => ref.read(weatherControllerProvider.notifier).refreshWeather(),
        child: weatherAsync.when(
          data: (weatherForecast) => ListView(
            padding: const EdgeInsets.all(16.0),
            children: AnimateList(
              interval: 100.ms,
              effects: [FadeEffect(duration: 300.ms, curve: Curves.easeOut)],
              children: [
                CurrentWeatherCard(weather: weatherForecast.current),
                const SizedBox(height: 24),
                Text(
                  '5-Day Forecast',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 16),
                ...weatherForecast.dailyForecast.map(
                  (day) => Padding(
                    padding: const EdgeInsets.only(bottom: 8.0),
                    child: ForecastDayCard(forecastDay: day),
                  ),
                ),
              ],
            ),
          ),
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (error, stack) => Center(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.error_outline, size: 48, color: Theme.of(context).colorScheme.error),
                  const SizedBox(height: 16),
                  Text(
                    'Failed to load weather: ${error.toString()}',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: Theme.of(context).colorScheme.error,
                        ),
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton.icon(
                    onPressed: () => ref.read(weatherControllerProvider.notifier).refreshWeather(),
                    icon: const Icon(Icons.replay),
                    label: const Text('Retry'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
