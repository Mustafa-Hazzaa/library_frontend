class WalletModel {
  const WalletModel({required this.available, required this.currency});

 
  final double available;
  final String currency;

  factory WalletModel.fromJson(Map<String, dynamic> json) {
    double number(dynamic value) => double.tryParse('${value ?? 0}') ?? 0;

    return WalletModel(
      available: number(json['available'] ?? json['balance']),
      currency: '${json['currency'] ?? 'USD'}',
    );
  }
}