import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/network/dio_provider.dart';
import 'notifications_remote_data_source.dart';

part 'notifications_remote_data_source_provider.g.dart';

@riverpod
NotificationsRemoteDataSource notificationsRemoteDataSource(Ref ref) {
  return NotificationsRemoteDataSource(dio: ref.watch(dioProvider));
}
