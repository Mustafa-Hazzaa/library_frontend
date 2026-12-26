import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import '../../l10n/generated/app_localizations.dart';

// 1. Every error the app knows
enum ErrorCode {
  network, server, unauthorized, notFound, tooManyRequests, unknown,
  invalidCredentials, enterName, invalidEmail, weakPassword, enterAllDigits,
  passwordMismatch, missingPhoneNumber, invalidPhoneNumber, invalidBirthDate,
  wrongCode, codeExpired,
}

// 2. What the screens show
class AppError {
  const AppError(this.code, [this.message]);
  const AppError.code(this.code) : message = null;
  const AppError.message(this.message) : code = ErrorCode.unknown;

  final ErrorCode code;
  final String? message;

  String resolve(AppLocalizations l10n) =>
      message ??
      switch (code) {
        ErrorCode.network => l10n.errorNetwork,
        ErrorCode.server => l10n.errorServer,
        ErrorCode.unauthorized => l10n.errorUnauthorized,
        ErrorCode.notFound => l10n.errorNotFound,
        ErrorCode.tooManyRequests => l10n.errorTooManyRequests,
        ErrorCode.unknown => l10n.authErrorGeneric,
        ErrorCode.invalidCredentials => l10n.authErrorInvalidCredentials,
        ErrorCode.enterName => l10n.authErrorEnterName,
        ErrorCode.invalidEmail => l10n.authErrorInvalidEmail,
        ErrorCode.weakPassword => l10n.authErrorWeakPassword,
        ErrorCode.enterAllDigits => l10n.authErrorEnterDigits,
        ErrorCode.passwordMismatch => l10n.authErrorMismatch,
        ErrorCode.missingPhoneNumber => l10n.missingPhoneNumber,
        ErrorCode.invalidPhoneNumber => l10n.invalidPhoneNumber,
        ErrorCode.invalidBirthDate => l10n.authInvalidBirthDate,
        ErrorCode.wrongCode => l10n.wrongCode,
        ErrorCode.codeExpired => l10n.codeExpired,
      };
}

typedef AuthError = AppError;
typedef AuthErrorCode = ErrorCode;

// 3. What the code throws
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
  const ValidationException({String? message, this.fieldErrors = const {}})
      : super(ErrorCode.unknown, message);

  final Map<String, String> fieldErrors;
}

class AuthException extends AppException {
  const AuthException(super.code);
}

// 4. Server and network errors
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

    switch (response?.statusCode) {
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
        );
      case 429:
        return const AppException(ErrorCode.tooManyRequests);
      case 500 || 502 || 503 || 504:
        return const ServerException();
      default:
        return const UnknownException();
    }
  }
}