import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/support_conversation.dart';

part 'support_conversation_model.freezed.dart';
part 'support_conversation_model.g.dart';

@freezed
abstract class SupportConversationModel
    with _$SupportConversationModel {
  const SupportConversationModel._();

  const factory SupportConversationModel({
    required int id,
    @JsonKey(name: 'user_id') required int userId,
    required String status,
    @JsonKey(name: 'created_at') DateTime? createdAt,
    @JsonKey(name: 'updated_at') DateTime? updatedAt,
  }) = _SupportConversationModel;

  factory SupportConversationModel.fromJson(
    Map<String, dynamic> json,
  ) => _$SupportConversationModelFromJson(json);

  SupportConversation toEntity() => SupportConversation(
    id: id,
    userId: userId,
    status: status,
    createdAt: createdAt,
    updatedAt: updatedAt,
  );
}