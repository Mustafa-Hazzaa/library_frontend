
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
    required bool available,
    @JsonKey(name: 'published_year')
    required int publicationYear,
    @JsonKey(name: 'avg_rating')
    required String averageRating,
    required String genre,
    @Default('') String author,
    @JsonKey(name: 'image_url')
    String? coverImageUrl,
  }) = _BookModel;

  factory BookModel.fromJson(Map<String, dynamic> json) =>
      _$BookModelFromJson(json);

  Book toEntity() {
    return Book(
      id: id,
      title: title,
      description: description,
      available: available,
      genre: genre,
      author: author,
      coverImageUrl: coverImageUrl,
      publicationYear: publicationYear,
      averageRating: double.parse(averageRating),
    );
  }
}
