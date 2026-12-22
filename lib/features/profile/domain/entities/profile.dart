class Profile {
  const Profile({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.birthDate,
    required this.address,
    required this.avatarIndex,
    required this.balance,
  });

  final int id;
  final String name;
  final String email;
  final String phone;
  final DateTime birthDate;
  final String address;
  final int avatarIndex;
  final double balance;

  Profile copyWith({double? balance}) => Profile(
      id: id, name: name, email: email, phone: phone,
      birthDate: birthDate, address: address,
      avatarIndex: avatarIndex, balance: balance ?? this.balance,
    );
}