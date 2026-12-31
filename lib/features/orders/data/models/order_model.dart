import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:library_frontend/features/cart/domain/entities/cart_order.dart';

import '../../domain/entities/order.dart';
import 'order_item_model.dart';
part 'order_model.freezed.dart';
part 'order_model.g.dart';

@freezed
abstract class OrderModel with _$OrderModel {
  const OrderModel._();

  const factory OrderModel({
    required int id,
    @JsonKey(name: "user_id") required int userId,
    required String status,
    @JsonKey(name: 'total_amount', fromJson: toDouble)
    required double totalAmount,
    @JsonKey(name: 'ordered_at') required String orderedAt,
    @JsonKey(name: "is_paid") required bool isPaid,
    @JsonKey(name: 'order_items') required List<OrderItemModel> orderItems,
    @Default('-') String address,
    @JsonKey(name: 'payment_method') @Default('-') String paymentMethod,
    @JsonKey(name: 'delivery_status') @Default('-') String deliveryStatus,
  }) = _OrderModel;

  factory OrderModel.fromJson(Map<String, dynamic> json) =>
      _$OrderModelFromJson(json);

  Order toEntity() {
    return Order(
      id: id,
      userId: userId,
      status: status,
      orderedAt: orderedAt,
      totalAmount: totalAmount,
      address: address,
      isPaid: isPaid,
      items: orderItems.map((item) => item.toEntity()).toList(),
      paymentMethod: paymentMethod,
      deliveryStatus: deliveryStatus,
    );
  }
}
