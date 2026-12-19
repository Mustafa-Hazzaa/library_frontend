import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/auth_types.dart';
import '../../domain/entities/user.dart';

part 'user_model.freezed.dart';
part 'user_model.g.dart';

@freezed
abstract class UserModel with _$UserModel {
  const UserModel._();

  const factory UserModel({
    required int id,
    required String name,
    required String email,
    @JsonKey(name: 'phone_number') String? phoneNumber,
    String? role,
    @JsonKey(name: 'birth_date') String? birthDate,
    String? address,
    @JsonKey(name: 'created_at') String? createdAt,
    @JsonKey(name: 'updated_at') String? updatedAt,
    @JsonKey(name: 'google_id') String? googleId,
  }) = _UserModel;

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);

  User toEntity() {
    return User(
      id: id,
      name: name,
      email: email,
      phoneNumber: phoneNumber,
      role: MemberType.values.firstWhere(
        (e) => e.name.toLowerCase() == role?.toLowerCase(),
      ),
      birthDate: DateTime.tryParse(birthDate ?? ''),
      address: address,
      createdAt: DateTime.tryParse(createdAt ?? ''),
      updatedAt: DateTime.tryParse(updatedAt ?? ''),
      googleId: googleId,
    );
  }
}