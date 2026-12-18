

import '../../domain/entities/create_order_item.dart';
import '../../domain/entities/order.dart';
import '../../domain/repositories/books_repository.dart';
import '../data_source/order_remote_data_source.dart';
import '../models/create_order_item_model.dart';
import '../models/order_item_model.dart';

class OrdersRepositoryImpl implements OrdersRepository {
  final OrderRemoteDataSource _remoteDataSource;

  const OrdersRepositoryImpl({
    required OrderRemoteDataSource remoteDataSource,
  }) : _remoteDataSource = remoteDataSource;

  @override
  Future<List<Order>> getOrders() async {
    final result = await _remoteDataSource.getOrders();

    return result.map((order) => order.toEntity()).toList();
  }

  @override
  Future<List<Order>> getPendingOrders() async {
    final result = await _remoteDataSource.getPendingOrders();

    return result.map((order) => order.toEntity()).toList();
  }

  @override
  Future<String> cancelOrder(int id) {
    return _remoteDataSource.cancelOrder(id);
  }

  @override
  Future<Order> createOrder(List<CreateOrderItem> orderItems) async {
    final models = orderItems
        .map((item) => CreateOrderItemModel.fromEntity(item))
        .toList();

    final result = await _remoteDataSource.createOrder(models);

    return result.toEntity();
  }
}