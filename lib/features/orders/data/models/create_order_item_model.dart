import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/create_order_item.dart';

part 'create_order_item_model.freezed.dart';
part 'create_order_item_model.g.dart';

@freezed
abstract class CreateOrderItemModel with _$CreateOrderItemModel {
  const CreateOrderItemModel._();

  const factory CreateOrderItemModel({
    @JsonKey(name: 'book_id')
    required int bookId,

    @JsonKey(name: 'borrowing_days')
    required int borrowingDays,

    
  }) = _CreateOrderItemModel;

  factory CreateOrderItemModel.fromJson(Map<String, dynamic> json) =>
      _$CreateOrderItemModelFromJson(json);

  factory CreateOrderItemModel.fromEntity(CreateOrderItem entity) {
    return CreateOrderItemModel(
      bookId: entity.bookId,
      borrowingDays: entity.borrowingDays,
    );
  }
}