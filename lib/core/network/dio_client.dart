import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import 'dart:developer' as developer;

class DioClient {
  final Dio _dio;

  DioClient({
    String baseUrl = 'https://app.metar.ws',
    Duration connectTimeout = const Duration(seconds: 10),
    Duration receiveTimeout = const Duration(seconds: 10),
    Duration sendTimeout = const Duration(seconds: 10),
    Map<String, dynamic>? headers,
    bool enableLogging = kDebugMode,

    Dio? dio,
  }) : _dio =
           dio ??
           Dio(
             BaseOptions(
               baseUrl: baseUrl,
               connectTimeout: connectTimeout,
               receiveTimeout: receiveTimeout,
               sendTimeout: sendTimeout,
               responseType: ResponseType.json,
               headers: {
                 Headers.contentTypeHeader: Headers.jsonContentType,
                 Headers.acceptHeader: Headers.jsonContentType,
                 ...?headers,
               },
             ),
           ) {
    if (enableLogging) {
      _dio.interceptors.add(_LogInterceptor());
    }
  }
  Dio get dio => _dio;

  Future<Response<T>> get<T>(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) {
    return _dio.get<T>(
      path,
      data: data,
      queryParameters: queryParameters,
      options: options,
      cancelToken: cancelToken,
    );
  }

  Future<Response<T>> post<T>(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) {
    return _dio.post<T>(
      path,
      data: data,
      queryParameters: queryParameters,
      options: options,
      cancelToken: cancelToken,
    );
  }

  Future<Response<T>> put<T>(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) {
    return _dio.put<T>(
      path,
      data: data,
      queryParameters: queryParameters,
      options: options,
      cancelToken: cancelToken,
    );
  }

  Future<Response<T>> delete<T>(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) {
    return _dio.delete<T>(
      path,
      data: data,
      queryParameters: queryParameters,
      options: options,
      cancelToken: cancelToken,
    );
  }
}

class _LogInterceptor extends Interceptor {
  static const String _logName = 'DioClient';

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    developer.log(
      'REQUEST [ ${options.method} ] => PATH: ${options.uri} \n'
      'Headers: ${options.headers}\n'
      'Data: ${options.data}',
      name: _logName,
    );
    handler.next(options);
  }

  @override
  void onResponse(
    Response<dynamic> response,
    ResponseInterceptorHandler handler,
  ) {
    developer.log(
      'RESPONSE [ ${response.statusCode} ] => PATH: ${response.requestOptions.uri} \n'
      'Data: ${response.data}',
      name: _logName,
    );
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    developer.log(
      'ERROR [ ${err.response?.statusCode} ] => PATH: ${err.requestOptions.uri} \n'
      'Message: ${err.message}\n'
      'Data: ${err.response?.data}',
      name: _logName,
    );
    handler.next(err);
  }
}
