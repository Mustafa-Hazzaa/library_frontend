import '../../domain/entities/genre.dart';

class GenreModel {
  const GenreModel({required this.key, required this.name});

  final String key;
  final String name;

  factory GenreModel.fromJson(Map<String, dynamic> json) {
    return GenreModel(
      key: '${json['key'] ?? json['name'] ?? ''}',
      name: '${json['name'] ?? json['key'] ?? ''}',
    );
  }

  Genre toEntity() => Genre(key: key, name: name);
}