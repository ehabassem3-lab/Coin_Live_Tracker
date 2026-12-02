class WeatherEndpoints {
  WeatherEndpoints._();

  static final queryParameters = {
  'latitude': '30.0444',
  'longitude': '31.2357',
  'current':
      'temperature_2m,relative_humidity_2m,apparent_temperature,is_day,precipitation,weather_code,wind_speed_10m',
  'timezone': 'auto',
};
  static const String baseUrl = 'https://api.weatherapi.com/v1';
 
}