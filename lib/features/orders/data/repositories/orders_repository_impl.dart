

import 'package:dio/dio.dart';

import '../../../../core/errors/error_mapper.dart';
import '../../domain/entities/create_order_item.dart';
import '../../domain/entities/order.dart';
import '../../domain/repositories/books_repository.dart';
import '../data_source/order_remote_data_source.dart';
import '../models/create_order_item_model.dart';

class OrdersRepositoryImpl implements OrdersRepository {
  final OrderRemoteDataSource _remoteDataSource;

  const OrdersRepositoryImpl({
    required this._remoteDataSource,
  });

  Future<T> _guard<T>(Future<T> Function() job) async {
    try {
      return await job();
    } on DioException catch (e) {
      throw ErrorMapper.fromDioException(e);
    }
  }

  @override
  Future<List<Order>> getOrders() => _guard(() async {
    final result = await _remoteDataSource.getOrders();
    return result.map((order) => order.toEntity()).toList();
  });

  @override
  Future<List<Order>> getPendingOrders() => _guard(() async {
    final result = await _remoteDataSource.getPendingOrders();
    return result.map((order) => order.toEntity()).toList();
  });

  @override
  Future<String> cancelOrder(int id) =>
      _guard(() => _remoteDataSource.cancelOrder(id));

@override
Future<void> createOrder(
  List<CreateOrderItem> orderItems, {
  required String address,
  required String paymentMethod,
}) =>
    _guard(() async {
      final models =
          orderItems.map(CreateOrderItemModel.fromEntity).toList();

      await _remoteDataSource.createOrder(
        models,
        address: address,
        paymentMethod: paymentMethod,
      );
    });
}
