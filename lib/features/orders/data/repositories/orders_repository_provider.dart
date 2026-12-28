import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../data/repositories/orders_repository_impl.dart';
import '../../domain/repositories/books_repository.dart';
import '../data_source/order_remote_data_source_provider.dart';
import '../../../cart/presentation/providers/cart_provider.dart';
import 'fake_orders_repository.dart';

part 'orders_repository_provider.g.dart';

const useFakeOrders = false;

@riverpod
OrdersRepository ordersRepository(Ref ref) {
  ref.keepAlive(); 
  if (useFakeOrders) {
    return FakeOrdersRepository(
      (id) => ref.read(cartProvider).firstWhere((b) => b.id == id),
    );
  }
  final remoteDataSource = ref.watch(orderRemoteDataSourceProvider);
  return OrdersRepositoryImpl(remoteDataSource: remoteDataSource);
}
