import '../entities/paginated_result.dart';
import '../entities/support_conversation.dart';
import '../entities/support_message.dart';

abstract class SupportRepository {
  Future<SupportConversation> openConversation();

  Future<PaginatedResult<SupportMessage>> getMessages(
    int conversationId, {
    int page = 1,
  });

  Future<SupportMessage> sendMessage(
    int conversationId,
    String message,
  );

  Future<void> markAsRead(int conversationId);

  Future<PaginatedResult<SupportConversation>> getAdminConversations({
    int page = 1,
  });
}