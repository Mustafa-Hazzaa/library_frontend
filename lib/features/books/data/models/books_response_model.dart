
import 'package:freezed_annotation/freezed_annotation.dart';
import 'book_model.dart';
part 'books_response_model.freezed.dart';
part 'books_response_model.g.dart';

@freezed
abstract class BooksResponseModel with _$BooksResponseModel {
  const factory BooksResponseModel({
    required List<BookModel> data,
    required BooksPaginationLinksModel links,
    required BooksPaginationMetaModel meta,
  }) = _BooksResponseModel;

  factory BooksResponseModel.fromJson(Map<String, dynamic> json) =>
      _$BooksResponseModelFromJson(json);
}

@freezed
abstract class BooksPaginationLinksModel
    with _$BooksPaginationLinksModel {
  const factory BooksPaginationLinksModel({
    String? first,
    String? last,
    String? prev,
    String? next,
  }) = _BooksPaginationLinksModel;

  factory BooksPaginationLinksModel.fromJson(
    Map<String, dynamic> json,
  ) =>
      _$BooksPaginationLinksModelFromJson(json);
}

@freezed
abstract class BooksPaginationMetaModel
    with _$BooksPaginationMetaModel {
  const factory BooksPaginationMetaModel({
    @JsonKey(name: 'current_page')
    required int currentPage,

    int? from,

    @JsonKey(name: 'last_page')
    required int lastPage,

    @Default([])
    List<BooksPaginationMetaLinkModel> links,

    required String path,

    @JsonKey(name: 'per_page')
    required int perPage,

    int? to,

    required int total,
  }) = _BooksPaginationMetaModel;

  factory BooksPaginationMetaModel.fromJson(
    Map<String, dynamic> json,
  ) =>
      _$BooksPaginationMetaModelFromJson(json);
}

@freezed
abstract class BooksPaginationMetaLinkModel
    with _$BooksPaginationMetaLinkModel {
  const factory BooksPaginationMetaLinkModel({
    String? url,
    required String label,
    int? page,
    required bool active,
  }) = _BooksPaginationMetaLinkModel;

  factory BooksPaginationMetaLinkModel.fromJson(
    Map<String, dynamic> json,
  ) =>
      _$BooksPaginationMetaLinkModelFromJson(json);
}
