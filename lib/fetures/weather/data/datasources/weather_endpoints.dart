class WeatherEndpoints {
  WeatherEndpoints._();
  static final List<Map<String, dynamic>> egyptCities = [
    {'name': 'Cairo', 'latitude': 30.0444, 'longitude': 31.2358},
    {'name': 'Alexandria', 'latitude': 31.1975, 'longitude': 29.8925},
    {'name': 'Giza', 'latitude': 29.9870, 'longitude': 31.2118},
    {'name': 'Shubra El Kheima', 'latitude': 30.1286, 'longitude': 31.2422},
    {'name': 'Port Said', 'latitude': 31.2625, 'longitude': 32.3061},
    {'name': 'Suez', 'latitude': 29.9667, 'longitude': 32.5333},
    {'name': 'Tanta', 'latitude': 30.7800, 'longitude': 31.0000},
    {'name': 'Mansoura', 'latitude': 31.0400, 'longitude': 31.3800},
    {'name': 'Zagazig', 'latitude': 30.5800, 'longitude': 31.4800},
    {'name': 'Ismailia', 'latitude': 30.5900, 'longitude': 32.2600},
    {'name': 'Damietta', 'latitude': 31.4100, 'longitude': 31.8100},
    {'name': 'Marsa Matrouh', 'latitude': 31.3500, 'longitude': 27.2400},
    {'name': 'Hurghada', 'latitude': 27.1800, 'longitude': 33.8100},
    {'name': 'Sharm El Sheikh', 'latitude': 27.9700, 'longitude': 34.4000},
    {'name': 'Aswan', 'latitude': 24.0900, 'longitude': 32.8900},
    {'name': 'Luxor', 'latitude': 25.6900, 'longitude': 32.6600},
    {'name': 'Qena', 'latitude': 26.1500, 'longitude': 32.7200},
    {'name': 'Assiut', 'latitude': 27.1800, 'longitude': 31.1800},
    {'name': 'Fayoum', 'latitude': 29.3100, 'longitude': 30.8400},
    {'name': 'Minya', 'latitude': 28.0900, 'longitude': 30.7600},
  ];

  static final queryParameters = {
    'latitude': '30.0444',
    'longitude': '31.2357',
    'current': 'temperature_2m,relative_humidity_2m,apparent_temperature,is_day,precipitation,weather_code,wind_speed_10m',
    'timezone': 'auto',
  };
  static const String baseUrl = 'https://api.weatherapi.com/v1';
}
