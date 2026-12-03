import 'package:coin_live_tracker/core/usecase/use_case.dart';
import 'package:coin_live_tracker/fetures/weather/domain/usecase/get_initail_wather_usecase.dart';
import 'package:coin_live_tracker/fetures/weather/presentation/bolc/weather/weather_event.dart';
import 'package:coin_live_tracker/fetures/weather/presentation/bolc/weather/weather_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class WeatherBloc extends Bloc<WeatherEvent, WeatherState> {
  final GetInitialWeatherUsecase _getInitialWeatherUsecase;

  WeatherBloc(this._getInitialWeatherUsecase) : super(WeatherInitial()) {
    on<FetchWeatherEvent>(_onFetchWeather);
    on<ChangeTabEvent>(_onChangeTab);
  }

  Future<void> _onFetchWeather(
    FetchWeatherEvent event,
    Emitter<WeatherState> emit,
  ) async {
    emit(WeatherLoading());

    final result = await _getInitialWeatherUsecase(NoParams());

    result.fold(
      (failure) => emit(WeatherError(failure.message)),
      (weather) => emit(WeatherSuccess(weather)),
    );
  }

  void _onChangeTab(ChangeTabEvent event, Emitter<WeatherState> emit) {
    emit(NavigationState(event.index));
  }
}
