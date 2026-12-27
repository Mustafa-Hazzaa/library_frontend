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
    @JsonKey(name: 'phone_number') String? phone,
    @JsonKey(name: 'birth_date') DateTime? birthDate,
    String? address,
  }) = _ProfileModel;

  factory ProfileModel.fromJson(Map<String, dynamic> json) =>
      _$ProfileModelFromJson(json);

  Profile toEntity({
    int avatarIndex = 0,
    double? balance,
    String currency = 'USD',
  }) {
    return Profile(
      id: id,
      name: name,
      email: email,
      phone: phone,
      birthDate: birthDate,
      address: address,
      avatarIndex: avatarIndex,
      balance: balance,
      currency: currency,
    );
  }
}