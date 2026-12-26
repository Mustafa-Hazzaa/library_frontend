import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:library_frontend/core/storage/token_storage.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../features/profile/presentation/widgets/language_selector.dart';

part 'dio_provider.g.dart';

@Riverpod(keepAlive: true)
Dio dio(Ref ref) {
  const String bearerToken =
      '1|Q151SS24IR5fybvoAnbuFKnKP1N9Nof9Ux9P8Unha4adfee2';
  final dio = Dio(
    BaseOptions(
      baseUrl: 'https://forgot-spears-settlement-nine.trycloudflare.com/api',
      connectTimeout: const Duration(seconds: 60),
      receiveTimeout: const Duration(seconds: 60),
      sendTimeout: const Duration(seconds: 60),

      headers: {
        'Accept': 'application/json',
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $bearerToken',
      },
    ),
  );
  final tokens = ref.watch(tokenStorageProvider);
  dio.interceptors.add(
    InterceptorsWrapper(
      onRequest: (options, handler) async {
        final token = await tokens.read();
        if (token != null) {
          options.headers['Authorization'] = 'Bearer $token';
        }

        options.headers['Accept-Language'] =
            ref.read(localeProvider)?.languageCode ??
            PlatformDispatcher.instance.locale.languageCode;
        return handler.next(options);
      },
    ),
  );

  if (kDebugMode) {
    dio.interceptors.add(
      LogInterceptor(
        request: true,
        requestHeader: true,
        requestBody: true,
        responseHeader: false,
        responseBody: true,
        error: true,
      ),
    );
  }

  ref.onDispose(() {
    dio.close();
  });

  return dio;
}
