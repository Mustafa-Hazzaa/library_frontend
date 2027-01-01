import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/network/dio_provider.dart';
import '../domain/repositories/admin_orders_repository.dart';
import 'data_source/admin_orders_remote_data_source.dart';
import 'repositories/admin_orders_repository_impl.dart';

part 'admin_orders_providers.g.dart';

@riverpod
AdminOrdersRemoteDataSource adminOrdersRemoteDataSource(Ref ref) {
  return AdminOrdersRemoteDataSource(dio: ref.watch(dioProvider));
}

@riverpod
AdminOrdersRepository adminOrdersRepository(Ref ref) {
  return AdminOrdersRepositoryImpl(
    remoteDataSource: ref.watch(adminOrdersRemoteDataSourceProvider),
  );
}