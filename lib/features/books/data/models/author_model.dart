import 'package:library_frontend/features/books/domain/entities/author.dart';

class AuthorModel {
  const AuthorModel({required this.id, required this.name});

  final int id;
  final String name;

  factory AuthorModel.fromJson(Map<String, dynamic> json) {
    return AuthorModel(
      id: (json['id'] as num).toInt(),
      name: '${json['name'] ?? ''}',
    );
  }

  Author toEntity() => Author(id: id, name: name);
}