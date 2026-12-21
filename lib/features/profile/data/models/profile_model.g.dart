// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ProfileModel _$ProfileModelFromJson(Map<String, dynamic> json) =>
    _ProfileModel(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      email: json['email'] as String,
      phone: json['phone_number'] as String,
      birthDate: DateTime.parse(json['birth_date'] as String),
      address: json['address'] as String,
      avatarIndex: (json['avatar_index'] as num?)?.toInt() ?? 0,
      balance: (json['balance'] as num?)?.toDouble() ?? 0.0,
    );

Map<String, dynamic> _$ProfileModelToJson(_ProfileModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'email': instance.email,
      'phone_number': instance.phone,
      'birth_date': instance.birthDate.toIso8601String(),
      'address': instance.address,
      'avatar_index': instance.avatarIndex,
      'balance': instance.balance,
    };
