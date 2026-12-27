class Profile {
  const Profile({
    required this.id,
    required this.name,
    required this.email,
    this.phone,
    this.birthDate,
    this.address,
    this.avatarIndex = 0,
    this.balance,
    this.currency = 'USD',
  });

  final int id;
  final String name;
  final String email;
  final String? phone;
  final DateTime? birthDate;
  final String? address;
  final int avatarIndex;

 
  final double? balance;
  final String currency;
}