import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/support_message.dart';

part 'support_message_model.freezed.dart';
part 'support_message_model.g.dart';

@freezed
abstract class SupportMessageModel with _$SupportMessageModel {
  const SupportMessageModel._();

  const factory SupportMessageModel({
    required int id,
    @JsonKey(name: 'conversation_id') required int conversationId,
    @JsonKey(name: 'sender_id') required int senderId,
    required String message,
    @JsonKey(name: 'is_read', defaultValue: false) @Default(false) bool isRead,
    @JsonKey(name: 'created_at') DateTime? createdAt,
    @JsonKey(name: 'updated_at') DateTime? updatedAt,
  }) = _SupportMessageModel;

  factory SupportMessageModel.fromJson(Map<String, dynamic> json) =>
      _$SupportMessageModelFromJson(json);

  SupportMessage toEntity() => SupportMessage(
    id: id,
    conversationId: conversationId,
    senderId: senderId,
    message: message,
    isRead: isRead,
    createdAt: createdAt,
    updatedAt: updatedAt,
  );
}
