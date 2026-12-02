import "package:dio/dio.dart";
import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../models/city.dart";
import "../providers/city_provider.dart";
import "../providers/weather_provider.dart";

class WeatherScreen extends ConsumerWidget {
  const WeatherScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedCity = ref.watch(selectedCityProvider);
    final weatherAsync = ref.watch(weatherProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Live Weather"),
        actions: [
          IconButton(
            tooltip: "Refresh",
            icon: const Icon(Icons.refresh),
            onPressed: () => ref.invalidate(weatherProvider),
          ),
        ],
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              DropdownButton<City>(
                value: selectedCity,
                items: [
                  for (final city in cities)
                    DropdownMenuItem(value: city, child: Text(city.name)),
                ],
                onChanged: (city) {
                  if (city != null) {
                    ref.read(selectedCityProvider.notifier).selectCity(city);
                  }
                },
              ),
              const SizedBox(height: 32),
              weatherAsync.when(
                loading: () => const CircularProgressIndicator(),
                error: (error, stack) => Column(
                  children: [
                    Text(
                      _friendlyError(error),
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: Colors.red, fontSize: 16),
                    ),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      onPressed: () => ref.invalidate(weatherProvider),
                      child: const Text("Try again"),
                    ),
                  ],
                ),
                data: (weather) => Column(
                  children: [
                    Text(
                      selectedCity.name,
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    _temperatureIcon(weather.temperature),
                    const SizedBox(height: 12),
                    Text(
                      "${weather.temperature} °C",
                      style: const TextStyle(fontSize: 40),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      "Wind: ${weather.windSpeed} km/h",
                      style: const TextStyle(fontSize: 20),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _temperatureIcon(double temp) {
    if (temp >= 30) {
      return const Icon(Icons.wb_sunny, size: 64, color: Colors.orange);
    } else if (temp >= 18) {
      return const Icon(Icons.cloud, size: 64, color: Colors.blueGrey);
    }
    return const Icon(Icons.ac_unit, size: 64, color: Colors.lightBlue);
  }

  String _friendlyError(Object error) {
    if (error is DioException &&
        (error.type == DioExceptionType.connectionError ||
            error.type == DioExceptionType.connectionTimeout)) {
      return "No internet connection.\nPlease check your network.";
    }
    return "Something went wrong. Please try again.";
  }
}
