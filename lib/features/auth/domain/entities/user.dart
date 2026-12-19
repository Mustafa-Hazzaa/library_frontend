import 'package:library_frontend/features/auth/domain/entities/auth_types.dart';

class User {
  const User({
    required this.id,
    required this.name,
    required this.email,
    required this.phoneNumber,
    required this.role,
    required this.birthDate,
    required this.address,
    required this.createdAt,
    required this.updatedAt,
    this.googleId,
  });

  final int id;
  final String name;
  final String email;
  final String? phoneNumber;
  final MemberType role;
  final DateTime? birthDate;
  final String? address;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final String? googleId;
}