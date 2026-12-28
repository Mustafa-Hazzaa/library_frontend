 import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:library_frontend/features/cart/domain/entities/cart_order.dart';
import '../../domain/entities/order.dart';
import 'order_item_model.dart';
part 'order_model.freezed.dart';
part 'order_model.g.dart';

@freezed
  abstract class OrderModel with _$OrderModel{
    const OrderModel._();

    const factory OrderModel({
      required int id,
      required String address,
      @JsonKey(name: "user_id")
      required int userId,
      required String status,
      required double totalAmount,
      @JsonKey(name : "borrowed_at")
      required String borrowedAt,
      @JsonKey(name : "is_paid")
      required bool isPaid,
      required double dailyRate,
      @JsonKey(name: 'order_items')
      required List<OrderItemModel> orderItems,
      @JsonKey(name: 'payment_method')
      required String paymentMethod,
      @JsonKey(name: 'delivery_status')
      required String deliveryStatus,
    }) = _OrderModel;

    factory OrderModel.fromJson(Map<String, dynamic> json) =>
        _$OrderModelFromJson(json);

    Order toEntity() {
      return Order(
        id: id,
        userId: userId,
        status: status,
        borrowedAt: borrowedAt,
        dailyRate: dailyRate,
        totalAmount: totalAmount,
        address: address,
        isPaid: isPaid,
        items: orderItems.map((item) => item.toEntity()).toList(),
        paymentMethod: paymentMethod,
        deliveryStatus: deliveryStatus,
      );
  }
  }
