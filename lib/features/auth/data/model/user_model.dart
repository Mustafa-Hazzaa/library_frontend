import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:library_frontend/features/auth/domain/entities/auth_types.dart';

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
    required String? address,
    String? role,
    @JsonKey(name: 'phone_number') required String phoneNumber,
    @JsonKey(name: 'birth_date') required DateTime birthDate,
  }) = _UserModel;

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);

  User toEntity() {
    return User(
      id: id,
      name: name,
      email: email,
      address: address,
      phoneNumber: phoneNumber,
      birthDate: birthDate,
      role:
          MemberType.values.asNameMap()[role?.trim().toLowerCase()] ??
          MemberType.user,
    );
  }
}
