import '../../../../core/constants/enums.dart';

class User {
  const User({
    required this.id,
    required this.name,
    required this.email,
    required this.phoneNumber,
    required this.address,
    required this.birthDate,
    required this.role,
    required this.avatar,
  });

  final int id;
  final String name;
  final String email;
  final String? phoneNumber;
  final String? address;
  final DateTime? birthDate;
  final MemberType role;
  final int avatar;

  bool get needsSetup => phoneNumber == null || birthDate == null;
}
