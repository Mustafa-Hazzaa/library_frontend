import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/support_conversation.dart';

part 'support_conversation_model.freezed.dart';
part 'support_conversation_model.g.dart';

Object? _readUsername(Map json, String key) {
  return json[key]?['name'];
}

@freezed
abstract class SupportConversationModel
    with _$SupportConversationModel {
  const SupportConversationModel._();

  const factory SupportConversationModel({
    required int id,
    @JsonKey(name: 'user_id') required int userId,
    @JsonKey(name: 'user', readValue: _readUsername)
    String? username,
    required String status,
    @JsonKey(name: 'created_at') DateTime? createdAt,
    @JsonKey(name: 'updated_at') DateTime? updatedAt,
    @JsonKey(name: 'unread_count') @Default(0) int unreadCount,
  }) = _SupportConversationModel;

  factory SupportConversationModel.fromJson(
    Map<String, dynamic> json,
  ) => _$SupportConversationModelFromJson(json);

  SupportConversation toEntity() => SupportConversation(
    id: id,
    userId: userId,
    username: username,
    status: status,
    createdAt: createdAt,
    updatedAt: updatedAt,
    unreadCount: unreadCount,
  );
}