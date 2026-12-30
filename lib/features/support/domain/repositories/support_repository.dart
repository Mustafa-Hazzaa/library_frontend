import '../entities/support_conversation.dart';
import '../entities/support_message.dart';

abstract class SupportRepository {
  Future<SupportConversation> openConversation();

  Future<List<SupportMessage>> getMessages(
    int conversationId, {
    int page = 1,
  });

  Future<SupportMessage> sendMessage(
    int conversationId,
    String message,
  );

  Future<void> markAsRead(int conversationId);

  Future<List<SupportConversation>> getAdminConversations();
}