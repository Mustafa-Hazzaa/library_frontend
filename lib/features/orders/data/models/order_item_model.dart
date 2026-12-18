import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../books/data/models/book_model.dart';
part 'order_item_model.freezed.dart';
part 'order_item_model.g.dart';


  @freezed
  abstract class OrderItemModel with _$OrderItemModel{
    const OrderItemModel._();

    const factory OrderItemModel({
      required int id,
      @JsonKey(name: "borrowing_days")
      required int borrowingDays,
      required int subtotal,
      required String status,
      @JsonKey(name : "borrowed_at")
      required String borrowedAt,
      @JsonKey(name : "due_at")
      required String dueAt,
      @jsonKey(name: "book")
      required BookModel bookModel,
    }) = _OrderItemModel;

    factory OrderItemModel.fromJson(Map<String, dynamic> json) =>
        _$OrderItemModelFromJson(json);

    OrderItem toEntity() {
      return OrderItem(
        id: id,
        borrowingDays: borrowingDays,
        subtotal: subtotal,
        status: status,
        borrowedAt: borrowedAt,
        dueAt: dueAt,
        book: bookModel.toEntity(),
      );
  }
  }
