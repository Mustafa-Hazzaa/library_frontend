import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/review.dart';

part 'review_model.freezed.dart';
part 'review_model.g.dart';

@freezed
abstract class ReviewModel with _$ReviewModel {
  const ReviewModel._();

  const factory ReviewModel({
    required int id,
    @JsonKey(name: 'book_id') required int bookId,
    @JsonKey(name: 'user_id') required int userId,
    @JsonKey(name: 'user_name') required String userName,
    required int rating,
    required String? comment,
    @JsonKey(name: 'created_at') required DateTime? createdAt,
    @JsonKey(name: 'user_avatar') int? userAvatar,
  }) = _ReviewModel;

  factory ReviewModel.fromJson(Map<String, dynamic> json) =>
      _$ReviewModelFromJson(json);

  Review toEntity() {
    return Review(
      id: id,
      bookId: bookId,
      userId: userId,
      userName: userName,
      rating: rating,
      comment: comment,
      createdAt: createdAt,
      avatarIndex: userAvatar,
    );
  }
}