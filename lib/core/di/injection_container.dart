import 'package:coin_live_tracker/core/network/dio_client.dart';
import 'package:coin_live_tracker/fetures/weather/data/datasources/weather_remote_datasource.dart';
import 'package:coin_live_tracker/fetures/weather/data/datasources/weather_remote_datasource_impl.dart';
import 'package:coin_live_tracker/fetures/weather/data/repositories/weather_repository_impl.dart';
import 'package:coin_live_tracker/fetures/weather/domain/repositories/weather_repository.dart';
import 'package:coin_live_tracker/fetures/weather/domain/usecase/get_initail_wather_usecase.dart';
import 'package:coin_live_tracker/fetures/weather/presentation/bolc/weather/weather_bloc.dart';
import 'package:get_it/get_it.dart';

final GetIt sl = GetIt.instance;

Future<void> init({String baseUrl = 'https://api.open-meteo.com/v1'}) async {
  if (!sl.isRegistered<GetInitialWeatherUsecase>()) {
    sl.registerLazySingleton<GetInitialWeatherUsecase>(
      () => GetInitialWeatherUsecase(sl()),
    );
  }
  if (!sl.isRegistered<WeatherRepository>()) {
    sl.registerLazySingleton<WeatherRepository>(
      () => WeatherRepositoryImpl(sl()),
    );
  }
  if (!sl.isRegistered<WeatherRemoteDataSource>()) {
    sl.registerLazySingleton<WeatherRemoteDataSource>(
      () => WeatherRemoteDatasourceImpl(sl()),
    );
  }
  if (!sl.isRegistered<WeatherBloc>()) {
    sl.registerFactory<WeatherBloc>(() => WeatherBloc(sl()));
  }
  if (!sl.isRegistered<DioClient>()) {
    sl.registerLazySingleton<DioClient>(() => DioClient(baseUrl: baseUrl));
  }
}
