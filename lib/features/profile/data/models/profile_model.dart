import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/profile.dart';

part 'profile_model.freezed.dart';
part 'profile_model.g.dart';

@freezed
abstract class ProfileModel with _$ProfileModel {
  const ProfileModel._();

  const factory ProfileModel({
    required int id,
    required String name,
    required String email,
    @JsonKey(name: 'phone_number') required String phone,
    @JsonKey(name: 'birth_date') required DateTime birthDate,
    required String address,
    @JsonKey(name: 'avatar_index') @Default(0) int avatarIndex,
    @Default(0.0) double balance,
  }) = _ProfileModel;

  factory ProfileModel.fromJson(Map<String, dynamic> json) =>
      _$ProfileModelFromJson(json);

  Profile toEntity() {
    return Profile(
      id: id,
      name: name,
      email: email,
      phone: phone,
      birthDate: birthDate,
      address: address,
      avatarIndex: avatarIndex,
      balance: balance,
    );
  }
}