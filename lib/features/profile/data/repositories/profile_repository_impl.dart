import 'package:library_frontend/features/profile/data/data_source/profile_remote_data_source.dart';
import 'package:library_frontend/features/profile/domain/entities/profile.dart';
import 'package:library_frontend/features/profile/domain/repositories/profile_repository.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  const ProfileRepositoryImpl({
    required ProfileRemoteDataSource remoteDataSource,
  }) : _remoteDataSource = remoteDataSource;

  final ProfileRemoteDataSource _remoteDataSource;

  Future<Profile> _load({int? newAvatar}) async {
    final model = newAvatar == null
        ? await _remoteDataSource.getProfile()
        : await _remoteDataSource.updateAvatar(newAvatar);

    double? balance;
    var currency = 'USD';

    try {
      final wallet = await _remoteDataSource.getWallet();
      balance = wallet.available;
      currency = wallet.currency;
    } catch (_) {}

   return model.toEntity(
  balance: balance,
  currency: currency,
  );
  }

  @override
  Future<Profile> getProfile() => _load();

  @override
  Future<Profile> updateAvatar(int avatarIndex) =>
      _load(newAvatar: avatarIndex);
}