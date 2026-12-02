import 'package:coin_live_tracker/core/error/failure.dart';
import 'package:coin_live_tracker/core/usecase/use_case.dart';
import 'package:coin_live_tracker/fetures/weather/domain/entities/current_weather.dart';
import 'package:coin_live_tracker/fetures/weather/domain/repositories/weather_repository.dart';
import 'package:dartz/dartz.dart';

class GetInitialWeatherUsecase
    implements UseCase<CurrentWeatherEntity, NoParams> {
  final WeatherRepository _repository;

  GetInitialWeatherUsecase(this._repository);

  @override
  Future<Either<Failure, CurrentWeatherEntity>> call(NoParams params) async {
    return await _repository.getInitialWeatherData();
  }
}
