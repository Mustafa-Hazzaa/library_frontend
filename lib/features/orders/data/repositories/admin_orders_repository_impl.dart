import '../../domain/entities/admin_order.dart';
import '../../domain/repositories/admin_orders_repository.dart';
import '../admin_order_mapper.dart';
import '../data_source/admin_orders_remote_data_source.dart';

class AdminOrdersRepositoryImpl implements AdminOrdersRepository {
  const AdminOrdersRepositoryImpl({
    required AdminOrdersRemoteDataSource remoteDataSource,
  }) : _remoteDataSource = remoteDataSource;

  final AdminOrdersRemoteDataSource _remoteDataSource;

@override
Future<List<AdminOrder>> getOrders(
  AdminOrderTab tab, {
  DeliveryFilter delivery = DeliveryFilter.all,
}) async {
  final statuses = switch (tab) {
    AdminOrderTab.pending => ['pending'],
    AdminOrderTab.approved => ['approved', 'active'],
    AdminOrderTab.rejected => ['rejected'],
  };

  final results = await Future.wait(
    statuses.map(
      (status) => _remoteDataSource.getOrders(
        status: status,
        deliveryStatus: delivery.apiValue,
      ),
    ),
  );

  final orders = results
      .expand((list) => list)
      .map(AdminOrderMapper.fromJson)
      .toList();

  orders.sort((a, b) {
    final da = a.orderedAt ?? DateTime.fromMillisecondsSinceEpoch(0);
    final db = b.orderedAt ?? DateTime.fromMillisecondsSinceEpoch(0);
    return db.compareTo(da);
  });

  return orders;
}


  @override
  Future<void> ship(int id) => _remoteDataSource.ship(id);

  @override
  Future<void> deliver(int id) => _remoteDataSource.deliver(id);

  @override
  Future<void> approve(int id) => _remoteDataSource.approve(id);

  @override
  Future<void> reject(int id) => _remoteDataSource.reject(id);


  
}