
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/book.dart';

part 'book_model.freezed.dart';
part 'book_model.g.dart';

@freezed
abstract class BookModel with _$BookModel {
  const BookModel._();

  const factory BookModel({
    required int id,
    required String title,
    required String description,
    @JsonKey(name: 'available_copies')
    required int availableCopies,
    @JsonKey(name: 'total_copies')
    required int totalCopies,
    required String genre,
    required String author,
  }) = _BookModel;

  factory BookModel.fromJson(Map<String, dynamic> json) =>
      _$BookModelFromJson(json);

  Book toEntity() {
    return Book(
      id: id,
      title: title,
      description: description,
      availableCopies: availableCopies,
      totalCopies: totalCopies,
      genre: genre,
      author: author,
    );
  }
}
