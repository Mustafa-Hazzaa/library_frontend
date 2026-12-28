import 'package:freezed_annotation/freezed_annotation.dart';

part 'support_message.freezed.dart';

@freezed
abstract class SupportMessage with _$SupportMessage {
  const factory SupportMessage({
    required int id,
    required int conversationId,
    required int senderId,
    required String message,
    required bool isRead,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _SupportMessage;
}