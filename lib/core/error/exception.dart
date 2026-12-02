
class ServerException implements Exception {
  const ServerException( {required this.message, this.statusCode});

  final String message;
  final int? statusCode;

  @override
  String toString() =>
      'ServerException(statusCode: $statusCode, message: $message)';
}

class CacheException implements Exception {
  const CacheException({required this.message});

  final String message;

  @override
  String toString() => 'CacheException(message: $message)';
}


class RealtimeException implements Exception {
  const RealtimeException({required this.message});

  final String message;

  @override
  String toString() => 'RealtimeException(message: $message)';
}