// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'support_messages_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SupportMessagesResponseModel _$SupportMessagesResponseModelFromJson(
  Map<String, dynamic> json,
) => _SupportMessagesResponseModel(
  data: (json['data'] as List<dynamic>)
      .map((e) => SupportMessageModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  currentPage: (json['current_page'] as num).toInt(),
  lastPage: (json['last_page'] as num).toInt(),
  perPage: (json['per_page'] as num).toInt(),
  total: (json['total'] as num).toInt(),
);

Map<String, dynamic> _$SupportMessagesResponseModelToJson(
  _SupportMessagesResponseModel instance,
) => <String, dynamic>{
  'data': instance.data,
  'current_page': instance.currentPage,
  'last_page': instance.lastPage,
  'per_page': instance.perPage,
  'total': instance.total,
};
