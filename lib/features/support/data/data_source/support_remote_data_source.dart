import 'package:dio/dio.dart';

import '../models/support_conversation_model.dart';
import '../models/support_message_model.dart';
import '../models/support_messages_response_model.dart';

class SupportRemoteDataSource {
  const SupportRemoteDataSource({required this._dio});

  final Dio _dio;

  Future<SupportConversationModel> openConversation() async {
    final result = await _dio.post('/support');

    return SupportConversationModel.fromJson(result.data['conversation']);
  }

  Future<SupportMessagesResponseModel> getMessages(
    int conversationId, {
    int page = 1,
  }) async {
    final result = await _dio.get(
      '/support/$conversationId/messages',
      queryParameters: {'page': page},
    );

    return SupportMessagesResponseModel.fromJson(result.data);
  }

  Future<SupportMessageModel> sendMessage(
    int conversationId,
    String message,
  ) async {
    final result = await _dio.post(
      '/support/$conversationId/messages',
      data: {'message': message},
    );
    final json = Map<String, dynamic>.from(result.data['message']);
    json['is_read'] = true;

    return SupportMessageModel.fromJson(json);
  }

  Future<void> markAsRead(int conversationId) async {
    await _dio.patch('/support/$conversationId/read');
  }

  Future<({List<SupportConversationModel> data, int currentPage, int lastPage})>
  getAdminConversations({int page = 1}) async {
    final result = await _dio.get(
      '/support/conversations',
      queryParameters: {'page': page},
    );

    return (
      data: (result.data['data'] as List)
          .map((json) => SupportConversationModel.fromJson(json))
          .toList(),
      currentPage: result.data['current_page'] as int? ?? page,
      lastPage: result.data['last_page'] as int? ?? page,
    );
  }
}
