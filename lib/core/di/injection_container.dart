

import 'package:coin_live_tracker/core/network/dio_client.dart';
import 'package:get_it/get_it.dart';

final GetIt sl = GetIt.instance;

Future<void> init({String baseUrl = ''}) async {


  if(!sl.isRegistered<DioClient>()){
    sl.registerLazySingleton<DioClient>(() => DioClient(baseUrl: baseUrl));
  }
}
