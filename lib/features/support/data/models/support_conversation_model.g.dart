// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'support_conversation_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SupportConversationModel _$SupportConversationModelFromJson(
  Map<String, dynamic> json,
) => _SupportConversationModel(
  id: (json['id'] as num).toInt(),
  userId: (json['user_id'] as num).toInt(),
  status: json['status'] as String,
  createdAt: json['created_at'] == null
      ? null
      : DateTime.parse(json['created_at'] as String),
  updatedAt: json['updated_at'] == null
      ? null
      : DateTime.parse(json['updated_at'] as String),
);

Map<String, dynamic> _$SupportConversationModelToJson(
  _SupportConversationModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'user_id': instance.userId,
  'status': instance.status,
  'created_at': instance.createdAt?.toIso8601String(),
  'updated_at': instance.updatedAt?.toIso8601String(),
};
