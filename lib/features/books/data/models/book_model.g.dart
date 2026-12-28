// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'book_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BookModel _$BookModelFromJson(Map<String, dynamic> json) => _BookModel(
  id: (json['id'] as num).toInt(),
  title: json['title'] as String,
  description: json['description'] as String,
  available: json['available'] as bool,
  publicationYear: (json['published_year'] as num).toInt(),
  averageRating: json['avg_rating'] as String,
  genre: json['genre'] as String,
  author: json['author'] as String? ?? '',
  coverImageUrl: json['image_url'] as String?,
);

Map<String, dynamic> _$BookModelToJson(_BookModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'available': instance.available,
      'published_year': instance.publicationYear,
      'avg_rating': instance.averageRating,
      'genre': instance.genre,
      'author': instance.author,
      'image_url': instance.coverImageUrl,
    };
