// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_OrderModel _$OrderModelFromJson(Map<String, dynamic> json) => _OrderModel(
  id: (json['id'] as num).toInt(),
  address: json['address'] as String,
  userId: (json['user_id'] as num).toInt(),
  status: json['status'] as String,
  totalAmount: (json['totalAmount'] as num).toDouble(),
  borrowedAt: json['borrowed_at'] as String,
  isPaid: json['is_paid'] as bool,
  dailyRate: (json['dailyRate'] as num).toDouble(),
  orderItems: (json['order_items'] as List<dynamic>)
      .map((e) => OrderItemModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  paymentMethod: json['payment_method'] as String,
  deliveryStatus: json['delivery_status'] as String,
);

Map<String, dynamic> _$OrderModelToJson(_OrderModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'address': instance.address,
      'user_id': instance.userId,
      'status': instance.status,
      'totalAmount': instance.totalAmount,
      'borrowed_at': instance.borrowedAt,
      'is_paid': instance.isPaid,
      'dailyRate': instance.dailyRate,
      'order_items': instance.orderItems,
      'payment_method': instance.paymentMethod,
      'delivery_status': instance.deliveryStatus,
    };
