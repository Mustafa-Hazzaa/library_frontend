import 'package:dio/dio.dart';

class AdminWalletRemoteDataSource {
  const AdminWalletRemoteDataSource({required this._dio});

  final Dio _dio;

  Future<List<Map<String, dynamic>>> searchWallets(String query) async {
    final result = await _dio.get(
      '/admin/wallets',
      queryParameters: {'q': query, 'per_page': 20},
    );

    final data = result.data;
    final list = data is List
        ? data
        : (data is Map && data['data'] is List ? data['data'] as List : const []);

    return list
        .whereType<Map>()
        .map((e) => Map<String, dynamic>.from(e))
        .toList();
  }

  Future<void> topUp({
    required int userId,
    required String amount,
    required String idempotencyKey,
  }) async {
    await _dio.post(
      '/admin/wallets/$userId/topup',
     
      data: {'amount': amount, 'idempotency_key': idempotencyKey},
      options: Options(headers: {'Idempotency-Key': idempotencyKey}),
    );
  }
}