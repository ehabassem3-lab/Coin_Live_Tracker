class CurrentWeatherResponse {
  final double latitude;
  final double longitude;
  final String timezone;
  final CurrentWeather current;
  final CurrentUnits currentUnits;

  const CurrentWeatherResponse({
    required this.latitude,
    required this.longitude,
    required this.timezone,
    required this.current,
    required this.currentUnits,
  });

  factory CurrentWeatherResponse.fromJson(Map<String, dynamic> json) {
    return CurrentWeatherResponse(
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      timezone: json['timezone'] as String,
      current: CurrentWeather.fromJson(json['current'] as Map<String, dynamic>),
      currentUnits: CurrentUnits.fromJson(
        json['current_units'] as Map<String, dynamic>,
      ),
    );
  }

  Map<String, dynamic> toJson() => {
    'latitude': latitude,
    'longitude': longitude,
    'timezone': timezone,
    'current': current.toJson(),
    'current_units': currentUnits.toJson(),
  };
  static List<CurrentWeatherResponse> fromJsonList(List<dynamic> jsonList) {
    return jsonList
        .map(
          (json) =>
              CurrentWeatherResponse.fromJson(json as Map<String, dynamic>),
        )
        .toList();
  }
}

class CurrentWeather {
  final String time;
  final double temperature2m;
  final int relativeHumidity2m;
  final double apparentTemperature;
  final bool isDay;
  final double precipitation;
  final int weatherCode;
  final double windSpeed10m;

  const CurrentWeather({
    required this.time,
    required this.temperature2m,
    required this.relativeHumidity2m,
    required this.apparentTemperature,
    required this.isDay,
    required this.precipitation,
    required this.weatherCode,
    required this.windSpeed10m,
  });

  factory CurrentWeather.fromJson(Map<String, dynamic> json) {
    final rawIsDay = json['is_day'];
    final parsedIsDay = rawIsDay is bool ? rawIsDay : (rawIsDay as num) == 1;

    return CurrentWeather(
      time: json['time'] as String,
      temperature2m: (json['temperature_2m'] as num).toDouble(),
      relativeHumidity2m: (json['relative_humidity_2m'] as num).toInt(),
      apparentTemperature: (json['apparent_temperature'] as num).toDouble(),
      isDay: parsedIsDay,
      precipitation: (json['precipitation'] as num).toDouble(),
      weatherCode: (json['weather_code'] as num).toInt(),
      windSpeed10m: (json['wind_speed_10m'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() => {
    'time': time,
    'temperature_2m': temperature2m,
    'relative_humidity_2m': relativeHumidity2m,
    'apparent_temperature': apparentTemperature,
    'is_day': isDay ? 1 : 0,
    'precipitation': precipitation,
    'weather_code': weatherCode,
    'wind_speed_10m': windSpeed10m,
  };
}

class CurrentUnits {
  final String temperature2m;
  final String relativeHumidity2m;
  final String apparentTemperature;
  final String windSpeed10m;

  const CurrentUnits({
    required this.temperature2m,
    required this.relativeHumidity2m,
    required this.apparentTemperature,
    required this.windSpeed10m,
  });

  factory CurrentUnits.fromJson(Map<String, dynamic> json) {
    return CurrentUnits(
      temperature2m: json['temperature_2m'] as String,
      relativeHumidity2m: json['relative_humidity_2m'] as String,
      apparentTemperature: json['apparent_temperature'] as String,
      windSpeed10m: json['wind_speed_10m'] as String,
    );
  }

  Map<String, dynamic> toJson() => {
    'temperature_2m': temperature2m,
    'relative_humidity_2m': relativeHumidity2m,
    'apparent_temperature': apparentTemperature,
    'wind_speed_10m': windSpeed10m,
  };
}
