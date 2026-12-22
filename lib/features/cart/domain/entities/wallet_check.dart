class WalletCheck {
  const WalletCheck({required this.balance, required this.total});
 
  final double balance;
  final double total;
 
  bool get isEnough => balance >= total;

  double get remaining => balance - total;
  
  double get missing => total - balance;
}
 