import 'package:dio/dio.dart';

class AdminOrdersRemoteDataSource {
  const AdminOrdersRemoteDataSource({required this._dio});

  final Dio _dio;

  List<dynamic> _asList(dynamic data) {
    if (data is List) return data;
    if (data is Map && data['data'] is List) return data['data'] as List;
    return const [];
  }

   Future<List<Map<String, dynamic>>> getOrders({
    
    required String status,
    String? deliveryStatus,
  }) async {
    final result = await _dio.get(
      '/admin/orders',
      queryParameters: {
        'status': status,
        'per_page': 40,
        if (deliveryStatus != null) 'delivery_status': deliveryStatus,
      },
    );

    return _asList(result.data)
        .whereType<Map>()
        .map((e) => Map<String, dynamic>.from(e))
        .toList();
  }

  Future<void> approve(int id) async {
    await _dio.patch('/admin/orders/$id/approve');
  }

  Future<void> reject(int id) async {
    await _dio.patch('/admin/orders/$id/reject');
  }

  Future<void> ship(int id) async {
    await _dio.post('/orders/admin/delivery/$id/ship');
  }

  Future<void> deliver(int id) async {
    await _dio.post('/orders/admin/delivery/$id/deliver');
  }
}