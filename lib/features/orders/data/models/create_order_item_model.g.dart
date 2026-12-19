// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_order_item_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CreateOrderItemModel _$CreateOrderItemModelFromJson(
  Map<String, dynamic> json,
) => _CreateOrderItemModel(
  bookId: (json['book_id'] as num).toInt(),
  borrowingDays: (json['borrowing_days'] as num).toInt(),
);

Map<String, dynamic> _$CreateOrderItemModelToJson(
  _CreateOrderItemModel instance,
) => <String, dynamic>{
  'book_id': instance.bookId,
  'borrowing_days': instance.borrowingDays,
};
