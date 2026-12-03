abstract class WeatherEvent {}

class FetchWeatherEvent extends WeatherEvent {}

class ChangeTabEvent extends WeatherEvent {
  final int index;

  ChangeTabEvent(this.index);
}
