import 'package:dio/dio.dart';

import '../models/support_conversation_model.dart';
import '../models/support_message_model.dart';

class SupportRemoteDataSource {
  const SupportRemoteDataSource({required this._dio});

  final Dio _dio;

  Future<SupportConversationModel> openConversation() async {
    final result = await _dio.post('/support');

    return SupportConversationModel.fromJson(result.data['conversation']);
  }

  Future<List<SupportMessageModel>> getMessages(
    int conversationId, {
    int page = 1,
  }) async {
    final result = await _dio.get(
      '/support/$conversationId/messages',
      queryParameters: {'page': page},
    );

    return (result.data['data'] as List)
        .map((json) => SupportMessageModel.fromJson(json))
        .toList();
  }

  Future<SupportMessageModel> sendMessage(
    int conversationId,
    String message,
  ) async {
    final result = await _dio.post(
      '/support/$conversationId/messages',
      data: {'message': message},
    );

    return SupportMessageModel.fromJson(result.data['message']);
  }

  Future<void> markAsRead(int conversationId) async {
    await _dio.patch('/support/$conversationId/read');
  }

  Future<List<SupportConversationModel>> getAdminConversations() async {
    final result = await _dio.get('/support/conversations');

    return (result.data['data'] as List)
        .map((json) => SupportConversationModel.fromJson(json))
        .toList();
  }
}
