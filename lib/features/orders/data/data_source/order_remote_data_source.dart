import 'package:dio/dio.dart';
import 'package:library_frontend/features/orders/data/models/order_model.dart';

import '../models/create_order_item_model.dart';

class OrderRemoteDataSource {
  const OrderRemoteDataSource({required this._dio});
  final Dio _dio;

Future<List<OrderModel>> getOrders() async {
  final result = await _dio.get('/orders');

  return (result.data as List)
      .map((json) => OrderModel.fromJson(json))
      .toList();
}

Future<void> approveOrder(int id) async {
  await _dio.post('/admin/orders/$id/approve');
}

Future<void> rejectOrder(int id) async {
  await _dio.post('/admin/orders/$id/reject');
}

Future<List<OrderModel>> getPendingOrders() async {
  final result = await _dio.get('/orders/pending');

  return (result.data as List)
      .map((json) => OrderModel.fromJson(json))
      .toList();
}

  Future<String> cancelOrder(int id) async {
    final result = await _dio.patch('/orders/$id/cancel');
    return result.data['message'];
  }

Future<void> createOrder(
  List<CreateOrderItemModel> orderItems, {
  required String address,
  required String paymentMethod,
}) async {
  await _dio.post(
    '/orders',
    data: {
      'address': address,
      'payment_method': paymentMethod,
      'order_items': orderItems.map((item) => item.toJson()).toList(),
    },
  );
}

}