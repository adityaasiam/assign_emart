/// Base exception class for all custom exceptions
abstract class AppException implements Exception {
  final String message;
  final int? code;

  const AppException({
    required this.message,
    this.code,
  });

  @override
  String toString() => 'AppException: $message';
}

/// Server exception - when API returns an error
class ServerException extends AppException {
  const ServerException({
    required super.message,
    super.code,
  });
}

/// Network exception - when there's no internet connection
class NetworkException extends AppException {
  const NetworkException({
    required super.message,
    super.code,
  });
}

/// Cache exception - when local storage operations fail
class CacheException extends AppException {
  const CacheException({
    required super.message,
    super.code,
  });
}

/// Authentication exception - when login/register fails
class AuthException extends AppException {
  const AuthException({
    required super.message,
    super.code,
  });
}

/// Validation exception - when input validation fails
class ValidationException extends AppException {
  const ValidationException({
    required super.message,
    super.code,
  });
}

