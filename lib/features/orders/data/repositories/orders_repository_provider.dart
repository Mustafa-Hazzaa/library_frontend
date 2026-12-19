import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../data/repositories/orders_repository_impl.dart';
import '../../domain/repositories/books_repository.dart';
import '../data_source/order_remote_data_source_provider.dart';

part 'orders_repository_provider.g.dart';

@riverpod
OrdersRepository ordersRepository(Ref ref) {
  final remoteDataSource = ref.watch(orderRemoteDataSourceProvider);
  return OrdersRepositoryImpl(remoteDataSource: remoteDataSource);
}
