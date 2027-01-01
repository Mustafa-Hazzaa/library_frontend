import 'package:dio/dio.dart';

class AdminOrdersRemoteDataSource {
  const AdminOrdersRemoteDataSource({required this._dio});

  final Dio _dio;

  static const _pendingPath = '/orders/pending';
  static const _historyPath = '/admin/orders';
  
  List<dynamic> _asList(dynamic data) {
    if (data is List) return data;
    if (data is Map && data['data'] is List) return data['data'] as List;
    return const [];
  }

  Future<List<Map<String, dynamic>>> getOrders({required String status}) async {
    final result = status == 'pending'
        ? await _dio.get(_pendingPath)
        : await _dio.get(_historyPath, queryParameters: {'status': status});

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
}