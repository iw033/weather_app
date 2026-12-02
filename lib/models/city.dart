class City {
  final String name;
  final double latitude;
  final double longitude;

  const City({
    required this.name,
    required this.latitude,
    required this.longitude,
  });
}

const cairo = City(name: "Cairo", latitude: 30.04, longitude: 31.24);

const List<City> cities = [
  cairo,
  City(name: "Amman", latitude: 31.95, longitude: 35.93),
  City(name: "Riyadh", latitude: 24.71, longitude: 46.68),
  City(name: "Dubai", latitude: 25.20, longitude: 55.27),
  City(name: "London", latitude: 51.51, longitude: -0.13),
];
