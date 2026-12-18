// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_item_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_OrderItemModel _$OrderItemModelFromJson(Map<String, dynamic> json) =>
    _OrderItemModel(
      id: (json['id'] as num).toInt(),
      borrowingDays: (json['borrowing_days'] as num).toInt(),
      subtotal: (json['subtotal'] as num).toInt(),
      status: json['status'] as String,
      borrowedAt: json['borrowed_at'] as String,
      dueAt: json['due_at'] as String,
      bookModel: BookModel.fromJson(json['book'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$OrderItemModelToJson(_OrderItemModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'borrowing_days': instance.borrowingDays,
      'subtotal': instance.subtotal,
      'status': instance.status,
      'borrowed_at': instance.borrowedAt,
      'due_at': instance.dueAt,
      'book': instance.bookModel,
    };
