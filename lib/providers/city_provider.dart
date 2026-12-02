import "package:flutter_riverpod/flutter_riverpod.dart";

import "../models/city.dart";

class CityNotifier extends Notifier<City> {
  @override
  City build() => cairo;

  void selectCity(City city) {
    state = city;
  }
}

final selectedCityProvider =
    NotifierProvider<CityNotifier, City>(CityNotifier.new);
