import '../../domain/entities/wallet_user.dart';
import '../../domain/repositories/admin_wallet_repository.dart';
import '../data_source/admin_wallet_remote_data_source.dart';

class AdminWalletRepositoryImpl implements AdminWalletRepository {
  const AdminWalletRepositoryImpl({
    required AdminWalletRemoteDataSource remoteDataSource,
  }) : _remoteDataSource = remoteDataSource;

  final AdminWalletRemoteDataSource _remoteDataSource;

  String _digits(String value) => value.replaceAll(RegExp(r'[^0-9]'), '');

  String _tail(String digits) =>
      digits.length > 9 ? digits.substring(digits.length - 9) : digits;

  @override
  Future<WalletUser?> findUserByPhone(String phone) async {
    final wanted = _tail(_digits(phone));
    if (wanted.isEmpty) return null;

    final rows = await _remoteDataSource.searchWallets(wanted);

    for (final row in rows) {
      final user = row['user'];
      if (user is! Map) continue;

      final userPhone = '${user['phone_number'] ?? ''}';
      if (_tail(_digits(userPhone)) != wanted) continue;

      return WalletUser(
        id: int.tryParse('${user['id']}') ?? 0,
        name: '${user['name'] ?? ''}',
        phone: userPhone,
      );
    }

    return null;
  }

  @override
  Future<void> topUp({
    required int userId,
    required double amount,
    required String idempotencyKey,
  }) {
    return _remoteDataSource.topUp(
      userId: userId,
      amount: amount.toStringAsFixed(2),
      idempotencyKey: idempotencyKey,
    );
  }
}