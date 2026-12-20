import 'package:dio/dio.dart';
import 'package:flutter/rendering.dart';

import 'exceptions/app_exception.dart';

class ErrorMapper {
  static AppException fromDioException(DioException exception) {
    debugPrint('DioException: ${exception.message}');
    switch (exception.type) {
      case DioExceptionType.connectionError:
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return const NetworkException();

      case DioExceptionType.transformTimeout:
        return const UnknownException(
          message: 'Failed to process the server response.',
        );

      case DioExceptionType.badResponse:
        return _mapResponse(exception.response);

      case DioExceptionType.cancel:
        return const UnknownException(message: 'The request was cancelled.');

      case DioExceptionType.badCertificate:
        return const UnknownException(
          message: 'The server certificate could not be verified.',
        );

      case DioExceptionType.unknown:
        return const UnknownException();
    }
  }

  static AppException _mapResponse(Response<dynamic>? response) {
    final status = response?.statusCode;
    final data = response?.data;
    final serverMessage = data is Map ? data['message']?.toString() : null;

    if (status == 422) {
      final raw = data is Map ? data['errors'] : null;
      final fields = <String, String>{
        if (raw is Map)
          for (final e in raw.entries)
            if (e.value is List && (e.value as List).isNotEmpty)
              e.key.toString(): (e.value as List).first.toString(),
      };
      return ValidationException(
        // first field error, so your existing AuthError.message(...) shows it
        message:
            fields.values.firstOrNull ??
            serverMessage ??
            'Some fields are invalid.',
        fieldErrors: fields,
      );
    }

    switch (status) {
      case 401:
      case 403:
        return UnauthorizedException(
          message: serverMessage ?? 'You are not authorized.',
        );
      case 404:
        return const NotFoundException();
      case 500:
      case 502:
      case 503:
      case 504:
        return const ServerException();
      default:
        return const UnknownException();
    }
  }
}
