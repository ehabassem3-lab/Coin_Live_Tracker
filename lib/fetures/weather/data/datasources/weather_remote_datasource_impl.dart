import 'package:coin_live_tracker/core/error/exception.dart';
import 'package:coin_live_tracker/core/network/dio_client.dart';
import 'package:coin_live_tracker/fetures/weather/data/datasources/weather_endpoints.dart';
import 'package:coin_live_tracker/fetures/weather/data/datasources/weather_remote_datasource.dart';
import 'package:coin_live_tracker/fetures/weather/data/model/weather_response.dart';
import 'package:dio/dio.dart';

class WeatherRemoteDatasourceImpl implements WeatherRemoteDataSource {
  final DioClient dioClient;
  const WeatherRemoteDatasourceImpl(this.dioClient);

  @override
  Future<CurrentWeatherResponse> getWeatherData() async {
    try {
      final response = await dioClient.get<Map<String, dynamic>>(
        '/forecast',
        queryParameters: WeatherEndpoints.queryParameters,
      );

      final rawData = response.data;
      if (rawData == null) {
        throw ServerException(message: 'Failed to load initial weather data.');
      }

      return CurrentWeatherResponse.fromJson(rawData);
    } catch (e) {
      if (e is DioException) {
        final errorMessage = _mapDioErrorMessage(e);
        throw ServerException(
          message: errorMessage,
          statusCode: e.response?.statusCode,
        );
      }
    }
    throw UnimplementedError();
  }

  String _mapDioErrorMessage(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return 'Connection to Weather API timed out. Please try again.';
      case DioExceptionType.connectionError:
        return 'Unable to reach Weather API servers. Check your internet connection.';
      case DioExceptionType.badResponse:
        final status = error.response?.statusCode;
        return 'Weather API returned an error (HTTP $status).';
      default:
        return error.message ?? 'Failed to load initial weather data.';
    }
  }

  @override
  Future<List<CurrentWeatherResponse>> getMultipleWeathers() async {
    try {
      final latitudes = WeatherEndpoints.egyptCities
          .map((city) => city['latitude'])
          .join(',');

      final longitudes = WeatherEndpoints.egyptCities
          .map((city) => city['longitude'])
          .join(',');

      final response = await dioClient.get(
        '/forecast',
        queryParameters: {
          'latitude': latitudes,
          'longitude': longitudes,
          'current': 'temperature_2m,relative_humidity_2m,apparent_temperature,is_day,precipitation,weather_code,wind_speed_10m',
          'timezone': 'auto',
        },
      );
      final rawData = response.data;
      if (rawData == null) {
        throw ServerException(message: 'Failed to load initial weather data.');
      }
      return CurrentWeatherResponse.fromJsonList(rawData);
    } catch (e) {
      if (e is DioException) {
        final errorMessage = _mapDioErrorMessage(e);
        throw ServerException(
          message: errorMessage,
          statusCode: e.response?.statusCode,
        );
      }
    }
    throw UnimplementedError();
  }
}
