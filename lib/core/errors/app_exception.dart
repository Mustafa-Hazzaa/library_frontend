import 'error_code.dart';

class AppException implements Exception {
  const AppException(this.code, [this.message]);

  final ErrorCode code;
  final String? message;
}

class NetworkException extends AppException {
  const NetworkException() : super(ErrorCode.network);
}

class ServerException extends AppException {
  const ServerException() : super(ErrorCode.server);
}

class NotFoundException extends AppException {
  const NotFoundException() : super(ErrorCode.notFound);
}

class UnauthorizedException extends AppException {
  const UnauthorizedException({String? message})
      : super(ErrorCode.unauthorized, message);
}

class UnknownException extends AppException {
  const UnknownException({String? message})
      : super(ErrorCode.unknown, message);
}

class ValidationException extends AppException {
  const ValidationException({
    String? message,
    this.fieldErrors = const {},
    ErrorCode code = ErrorCode.invalidData,
  }) : super(code, message);

  final Map<String, String> fieldErrors;
}

class AuthException extends AppException {
  const AuthException(super.code);
}
