import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import 'app_exception.dart';
import 'error_code.dart';

/// Turns Dio errors into app errors.
class ErrorMapper {
  static AppException fromDioException(DioException e) {
    debugPrint('DioException: ${e.message}');

    return switch (e.type) {
      DioExceptionType.connectionError ||
      DioExceptionType.connectionTimeout ||
      DioExceptionType.sendTimeout ||
      DioExceptionType.receiveTimeout => const NetworkException(),
      DioExceptionType.badResponse => _fromResponse(e.response),
      _ => const UnknownException(),
    };
  }

  static AppException _fromResponse(Response<dynamic>? response) {
    final data = response?.data;
    final message = data is Map ? data['message']?.toString() : null;

    final status = response?.statusCode;
    final path = response?.requestOptions.path ?? '';

    // No server message below: the app's own translated text is shown.
    if ((path.endsWith('login') && status == 404) ||
        (path.endsWith('forgot-password') &&
            (status == 404 || status == 422))) {
      return const AppException(ErrorCode.accountNotFound);
    }
    if (path.endsWith('login') && (status == 401 || status == 422)) {
      return const AppException(ErrorCode.invalidCredentials);
    }
    // verify-otp, verify-reset-otp, google/verify-phone
    if (path.contains('verify-') &&
        const [400, 401, 404, 410, 422].contains(status)) {
      return const AppException(ErrorCode.wrongCode);
    }

    switch (status) {
      case 401 || 403:
        return UnauthorizedException(message: message);
      case 404:
        return const NotFoundException();
      case 422:
        final raw = data is Map ? data['errors'] : null;
        final fields = <String, String>{
          if (raw is Map)
            for (final e in raw.entries)
              if (e.value is List && (e.value as List).isNotEmpty)
                e.key.toString(): (e.value as List).first.toString(),
        };
        return ValidationException(
          message: fields.values.firstOrNull ?? message,
          fieldErrors: fields,
          code: fields.containsKey('phone_number')
              ? ErrorCode.phoneRejected
              : fields.containsKey('email')
              ? ErrorCode.emailRejected
              : ErrorCode.invalidData,
        );
      case 429:
        return const AppException(ErrorCode.tooManyRequests);
      case 500 || 502 || 503 || 504:
        return const ServerException();
      case 409:
        if (path.contains('/reviews') &&
            message == 'User has already reviewed this book.') {
          return const AppException(ErrorCode.alreadyReviewed);
        }
        if (path.contains('/auth/google') && message == 'Email already exists.') {
          return const AppException(ErrorCode.emailRejected);
        } 

        return UnknownException(message: message);

      case 400:
        return UnknownException(message: message);
      default:
        return const UnknownException();
    }
  }
}
