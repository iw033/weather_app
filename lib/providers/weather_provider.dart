import "package:dio/dio.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../models/weather.dart";
import "../repo/weather_repo.dart";
import "city_provider.dart";

final dioProvider = Provider<Dio>((ref) => Dio());

final weatherRepoProvider = Provider<WeatherRepo>((ref) {
  return WeatherRepo(ref.watch(dioProvider));
});

final weatherProvider = FutureProvider<Weather>(
  (ref) {
    final city = ref.watch(selectedCityProvider);
    final repo = ref.watch(weatherRepoProvider);
    return repo.getWeather(city.latitude, city.longitude);
  },
  // Riverpod 3 retries failed providers automatically.
  // null = no auto retry, so the error shows immediately.
  retry: (retryCount, error) => null,
);
