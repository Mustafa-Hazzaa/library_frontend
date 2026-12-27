import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/genre.dart';
part 'genre_model.freezed.dart';
part 'genre_model.g.dart';

@freezed
abstract class GenreModel with _$GenreModel {
  const GenreModel._();

  const factory GenreModel({required String key, required String name}) =
      _GenreModel;

  factory GenreModel.fromJson(Map<String, dynamic> json) =>
      _$GenreModelFromJson(json);

  Genre toEntity() {
    return Genre(key: key, name: name);
  }
}
