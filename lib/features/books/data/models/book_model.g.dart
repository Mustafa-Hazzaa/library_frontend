// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'book_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BookModel _$BookModelFromJson(Map<String, dynamic> json) => _BookModel(
  id: (json['id'] as num).toInt(),
  title: json['title'] as String,
  description: json['description'] as String,
  availableCopies: (json['available_copies'] as num).toInt(),
  totalCopies: (json['total_copies'] as num).toInt(),
  genre: json['genre'] as String,
  author: json['author'] as String,
);

Map<String, dynamic> _$BookModelToJson(_BookModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'available_copies': instance.availableCopies,
      'total_copies': instance.totalCopies,
      'genre': instance.genre,
      'author': instance.author,
    };
