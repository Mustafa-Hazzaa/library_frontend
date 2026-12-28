// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_OrderModel _$OrderModelFromJson(Map<String, dynamic> json) => _OrderModel(
  id: (json['id'] as num).toInt(),
  userId: (json['user_id'] as num).toInt(),
  status: json['status'] as String,
  totalAmount: toDouble(json['total_amount'] as Object),
  orderedAt: json['ordered_at'] as String,
  isPaid: json['is_paid'] as bool,
  orderItems: (json['order_items'] as List<dynamic>)
      .map((e) => OrderItemModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  address: json['address'] as String? ?? '-',
  paymentMethod: json['payment_method'] as String? ?? '-',
  deliveryStatus: json['delivery_status'] as String? ?? '-',
);

Map<String, dynamic> _$OrderModelToJson(_OrderModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_id': instance.userId,
      'status': instance.status,
      'total_amount': instance.totalAmount,
      'ordered_at': instance.orderedAt,
      'is_paid': instance.isPaid,
      'order_items': instance.orderItems,
      'address': instance.address,
      'payment_method': instance.paymentMethod,
      'delivery_status': instance.deliveryStatus,
    };
