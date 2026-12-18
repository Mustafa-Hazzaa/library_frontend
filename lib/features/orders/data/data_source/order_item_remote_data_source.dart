import 'package:dio/dio.dart';
import 'package:library_frontend/features/orders/data/models/order_model.dart';

import '../models/create_order_item_model.dart';
import '../models/order_item_model.dart';

class OrderItemRemoteDataSource {
  const OrderItemRemoteDataSource({required this._dio});
  final Dio _dio;

  Future<OrderItemModel> getOrders() async {
    final result = await _dio.get('orders');

    return OrderItemModel.fromJson(result.data);
  }

  Future<OrderItemModel> getPendingOrders() async {
    final result = await _dio.get('orders/pending');

    return OrderItemModel.fromJson(result.data);
  }

  Future<String> cancelOrder(int id) async {
    final result = await _dio.patch('orders/$id/cancel');
    return result.data['message'];
  }

Future<OrderModel> createOrder(
  List<CreateOrderItemModel> orderItems,
) async {
  final result = await _dio.post(
    'orders',
    data: {
      'order_items': orderItems.map((item) => item.toJson()).toList(),
    },
  );

  return OrderModel.fromJson(result.data);
}


}