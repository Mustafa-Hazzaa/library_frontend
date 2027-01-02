import '../entities/wallet_user.dart';

abstract class AdminWalletRepository {
 
  Future<WalletUser?> findUserByPhone(String phone);

  Future<void> topUp({
    required int userId,
    required double amount,
    required String idempotencyKey,
  });
}