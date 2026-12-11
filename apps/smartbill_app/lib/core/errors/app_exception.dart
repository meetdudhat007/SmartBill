sealed class AppException implements Exception {
  const AppException(this.message, {this.code = 'APP_ERROR'});

  final String message;
  final String code;

  @override
  String toString() => '$code: $message';
}

class NetworkException extends AppException {
  const NetworkException(
    super.message, {
    super.code = 'NETWORK_ERROR',
    this.isOffline = false,
  });

  final bool isOffline;
}

class UnauthorizedException extends AppException {
  const UnauthorizedException(
    super.message, {
    super.code = 'UNAUTHORIZED',
  });
}

class ValidationException extends AppException {
  const ValidationException(
    super.message, {
    super.code = 'VALIDATION_ERROR',
  });
}

class ApiException extends AppException {
  const ApiException(
    super.message, {
    super.code = 'API_ERROR',
    this.statusCode,
  });

  final int? statusCode;
}

class LocalDatabaseException extends AppException {
  const LocalDatabaseException(
    super.message, {
    super.code = 'LOCAL_DB_ERROR',
  });
}
