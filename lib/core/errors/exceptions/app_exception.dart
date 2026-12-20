
abstract class AppException implements Exception {
  const AppException({
    required this.message,
  });

  final String message;
}

class NetworkException extends AppException {
  const NetworkException({
    super.message = 'No internet connection.',
  });
}

class ServerException extends AppException {
  const ServerException({
    super.message = 'A server error occurred.',
  });
}

class UnauthorizedException extends AppException {
  const UnauthorizedException({
    super.message = 'You are not authorized.',
  });
}

class NotFoundException extends AppException {
  const NotFoundException({
    super.message = 'The requested resource was not found.',
  });
}

class UnknownException extends AppException {
  const UnknownException({
    super.message = 'An unexpected error occurred.',
  });
}

class ValidationException extends AppException {
  const ValidationException({
    super.message = 'Some fields are invalid.',
    this.fieldErrors = const {},
  });
  final Map<String, String> fieldErrors;
}
