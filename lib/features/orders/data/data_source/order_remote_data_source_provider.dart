import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/network/dio_provider.dart';
import 'order_remote_data_source.dart';

part 'order_remote_data_source_provider.g.dart';

@riverpod
OrderRemoteDataSource orderRemoteDataSource(Ref ref) {
  final dio = ref.watch(dioProvider);

  return OrderRemoteDataSource(dio: dio);
}