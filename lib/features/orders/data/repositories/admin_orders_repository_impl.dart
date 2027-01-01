import '../../domain/entities/admin_order.dart';
import '../../domain/repositories/admin_orders_repository.dart';
import '../admin_order_mapper.dart';
import '../data_source/admin_orders_remote_data_source.dart';

class AdminOrdersRepositoryImpl implements AdminOrdersRepository {
  const AdminOrdersRepositoryImpl({
    required AdminOrdersRemoteDataSource remoteDataSource,
  }) : _remoteDataSource = remoteDataSource;

  final AdminOrdersRemoteDataSource _remoteDataSource;

  static const _statusesByTab = {
    AdminOrderTab.pending: {'pending'},
    AdminOrderTab.approved: {'approved', 'active', 'completed'},
    AdminOrderTab.rejected: {'rejected'},
  };

  @override
  Future<List<AdminOrder>> getOrders(AdminOrderTab tab) async {
       final raw = await _remoteDataSource.getOrders(
      status: switch (tab) {
        AdminOrderTab.pending => 'pending',
        AdminOrderTab.approved => 'approved',
        AdminOrderTab.rejected => 'rejected',
      },
    );

    final wanted = _statusesByTab[tab]!;
    final orders = raw
        .map(AdminOrderMapper.fromJson)
        .where((order) => wanted.contains(order.status))
        .toList();

    orders.sort((a, b) {
      final da = a.orderedAt ?? DateTime.fromMillisecondsSinceEpoch(0);
      final db = b.orderedAt ?? DateTime.fromMillisecondsSinceEpoch(0);
      return db.compareTo(da);
    });

    return orders;
  }

  @override
  Future<void> approve(int id) => _remoteDataSource.approve(id);

  @override
  Future<void> reject(int id) => _remoteDataSource.reject(id);
}