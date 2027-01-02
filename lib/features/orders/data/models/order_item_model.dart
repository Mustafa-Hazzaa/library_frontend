import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:library_frontend/features/books/domain/entities/book.dart';

import '../../../books/data/models/book_model.dart';
import '../../domain/entities/order_item.dart';
part 'order_item_model.freezed.dart';
part 'order_item_model.g.dart';

double toDouble(Object value) => double.parse(value.toString());


  @freezed
  abstract class OrderItemModel with _$OrderItemModel{
    const OrderItemModel._();

    const factory OrderItemModel({
      required int id,
      @JsonKey(name: "borrowing_days")
      required int borrowingDays,
      @JsonKey(fromJson: toDouble)
      required double subtotal,
      @JsonKey(name: 'daily_rate', fromJson: toDouble)
      required double dailyRate,
      required String status,
      @JsonKey(name : "borrowed_at")
      String? borrowedAt,
      @JsonKey(name : "due_at")
      String? dueAt,
    @JsonKey(name: "book")
     required BookModel bookModel,
    }) = _OrderItemModel;

    factory OrderItemModel.fromJson(Map<String, dynamic> json) =>
        _$OrderItemModelFromJson(json);

  OrderItem toEntity() {
  return OrderItem(
    id: id,
    borrowingDays: borrowingDays,
    subtotal: subtotal,
    dailyRate: dailyRate,
    status: status,
    dueAt: dueAt ?? "",
    book: bookModel.toEntity(),
  );
}
  }
