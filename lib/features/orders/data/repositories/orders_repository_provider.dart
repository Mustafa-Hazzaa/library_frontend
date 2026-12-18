import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/network/dio_provider.dart';
import '../../data/repositories/orders_repository_impl.dart';
import '../../domain/repositories/books_repository.dart';
import '../data_source/order_remote_data_source.dart';

part 'orders_repository_provider.g.dart';

@riverpod
OrdersRepository ordersRepository(Ref ref) {
  final dio = ref.watch(dioProvider);

  final remoteDataSource = OrderRemoteDataSource(dio: dio);

  return OrdersRepositoryImpl(
    remoteDataSource: remoteDataSource,
  );
}