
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
        return _mapStatusCode(exception.response?.statusCode);

      case DioExceptionType.cancel:
        return const UnknownException(
          message: 'The request was cancelled.',
        );

      case DioExceptionType.badCertificate:
        return const UnknownException(
          message: 'The server certificate could not be verified.',
        );

      case DioExceptionType.unknown:
        return const UnknownException();
    }
  }

  static AppException _mapStatusCode(int? statusCode) {
    switch (statusCode) {
      case 401:
      case 403:
        return const UnauthorizedException();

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
