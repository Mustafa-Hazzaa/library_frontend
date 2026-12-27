
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:library_frontend/core/storage/token_storage.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'dio_provider.g.dart';


@Riverpod(keepAlive: true)
Dio dio(Ref ref) {
  const String bearerToken = '65|mm8rcCknurLSEwcrvHO8z2Qb2wf2GWMsz9pd4bZW4a82f12b';
  final dio = Dio(
    BaseOptions(
     baseUrl: 'https://calvin-boring-southern-attraction.trycloudflare.com/api',
      connectTimeout: const Duration(seconds: 60),
      receiveTimeout: const Duration(seconds: 60),
      sendTimeout: const Duration(seconds: 60),

      headers: {
        'Accept': 'application/json',
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $bearerToken',
        'Accept-language': 'ar',
      },
    ),
  );
  final tokens = ref.watch(tokenStorageProvider);
  dio.interceptors.add(InterceptorsWrapper(
    onRequest: (options, handler) async{
        final token = await tokens.read();
        if (token != null) {
          options.headers['Authorization'] = 'Bearer $token';
        }
      return handler.next(options);
    },
  ));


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
