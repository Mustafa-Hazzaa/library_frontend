import 'package:dio/dio.dart';

import '../models/notification_model.dart';

class NotificationsRemoteDataSource {
  const NotificationsRemoteDataSource({required this._dio});
  final Dio _dio;

  Future<List<NotificationModel>> getNotifications() async {
    final result = await _dio.get('/notifications');

    return (result.data as List)
        .map((json) => NotificationModel.fromJson(json))
        .toList();
  }

  Future<int> getUnreadCount() async {
    final result = await _dio.get('/notifications/unread');

    return result.data['unread_count'] as int;
  }

  Future<void> markAsRead(String id) async {
    await _dio.post('/notifications/$id');
  }

  Future<void> markAllAsRead() async {
    await _dio.post('/notifications/read');
  }
}
