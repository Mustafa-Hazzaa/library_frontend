import 'package:freezed_annotation/freezed_annotation.dart';

part 'support_conversation.freezed.dart';

@freezed
abstract class SupportConversation with _$SupportConversation {
  const factory SupportConversation({
    required int id,
    required int userId,
    required String status,
    DateTime? createdAt,
    DateTime? updatedAt,
    required int unreadCount,
    required String username,
  }) = _SupportConversation;
}