import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:weather_app/core/constants/app_constants.dart';
import 'package:weather_app/features/weather/presentation/controllers/weather_controller.dart';
import 'package:weather_app/features/weather/presentation/widgets/current_weather_card.dart';
import 'package:weather_app/features/weather/presentation/widgets/forecast_day_card.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  final TextEditingController _cityController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _cityController.text = ref.read(currentWeatherControllerProvider.notifier).currentCity;
    _fetchWeatherData();
  }

  Future<void> _fetchWeatherData() async {
    final city = _cityController.text.trim();
    if (city.isNotEmpty) {
      await ref.read(currentWeatherControllerProvider.notifier).fetchWeather(city);
      await ref.read(weatherForecastControllerProvider.notifier).fetchForecast(city);
    }
  }

  void _showSnackBar(String message, {bool isError = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? Theme.of(context).colorScheme.error : Theme.of(context).colorScheme.primary,
      ),
    );
  }

  @override
  void dispose() {
    _cityController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final currentWeatherData = ref.watch(currentWeatherControllerProvider);
    final forecastData = ref.watch(weatherForecastControllerProvider);

    ref.listen(currentWeatherControllerProvider, (previous, next) {
      next.whenOrNull(
        error: (e, st) => _showSnackBar('Error fetching current weather: ${e.toString()}', isError: true),
      );
    });

    ref.listen(weatherForecastControllerProvider, (previous, next) {
      next.whenOrNull(
        error: (e, st) => _showSnackBar('Error fetching forecast: ${e.toString()}', isError: true),
      );
    });

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppConstants.appName),
      ),
      body: RefreshIndicator(
        onRefresh: _fetchWeatherData,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(AppConstants.spacingMedium),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.only(bottom: AppConstants.spacingMedium),
                child: TextField(
                  controller: _cityController,
                  decoration: InputDecoration(
                    labelText: 'Enter City',
                    hintText: 'e.g., London, New York',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    suffixIcon: IconButton(
                      icon: const Icon(Icons.search),
                      onPressed: _fetchWeatherData,
                    ),
                  ),
                  onSubmitted: (_) => _fetchWeatherData(),
                ),
              ),
              currentWeatherData.when(
                data: (weather) => CurrentWeatherCard(weather: weather),
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (e, st) => _buildErrorWidget(e.toString(), _fetchWeatherData),
              ),
              const SizedBox(height: AppConstants.spacingLarge),
              Text(
                '5-Day Forecast',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: AppConstants.spacingMedium),
              forecastData.when(
                data: (forecast) {
                  if (forecast.isEmpty) {
                    return _buildEmptyState('No forecast data available.');
                  }
                  return ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: forecast.length,
                    separatorBuilder: (context, index) => const SizedBox(height: AppConstants.spacingSmall),
                    itemBuilder: (context, index) {
                      return ForecastDayCard(forecastDay: forecast[index]);
                    },
                  );
                },
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (e, st) => _buildErrorWidget(e.toString(), _fetchWeatherData),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildErrorWidget(String message, VoidCallback onRetry) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: AppConstants.spacingMedium),
      child: Padding(
        padding: const EdgeInsets.all(AppConstants.spacingMedium),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.error_outline, color: Theme.of(context).colorScheme.error, size: 48),
            const SizedBox(height: AppConstants.spacingSmall),
            Text(
              'Error: $message',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: Theme.of(context).colorScheme.error),
            ),
            const SizedBox(height: AppConstants.spacingMedium),
            ElevatedButton(
              onPressed: onRetry,
              child: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState(String message) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: AppConstants.spacingMedium),
      child: Padding(
        padding: const EdgeInsets.all(AppConstants.spacingMedium),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.cloud_off, color: Theme.of(context).colorScheme.onSurfaceVariant, size: 48),
            const SizedBox(height: AppConstants.spacingSmall),
            Text(
              message,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          ],
        ),
      ),
    );
  }
}
