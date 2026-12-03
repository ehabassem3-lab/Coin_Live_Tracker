import 'package:coin_live_tracker/core/utils/api_state.dart';
import 'package:coin_live_tracker/fetures/weather/domain/entities/current_weather.dart';

sealed class WeatherState extends Result<CurrentWeatherEntity> {
  WeatherState();
}

class WeatherInitial extends WeatherState {}

class WeatherLoading extends WeatherState {}

class WeatherSuccess extends WeatherState {
  final CurrentWeatherEntity data;

  WeatherSuccess(this.data);
}

class WeatherError extends WeatherState {
  final String message;

  WeatherError(this.message);
}

class NavigationState extends WeatherState {
  final int selectedIndex;

  NavigationState(this.selectedIndex);
}
