import '../../domain/entities/profile.dart';
import '../../domain/repositories/profile_repository.dart';
import '../data_source/profile_local_data_source.dart';
import '../data_source/profile_remote_data_source.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  const ProfileRepositoryImpl({
    required ProfileRemoteDataSource remoteDataSource,
    ProfileLocalDataSource localDataSource = const ProfileLocalDataSource(),
  })  : _remoteDataSource = remoteDataSource,
        _localDataSource = localDataSource;

  final ProfileRemoteDataSource _remoteDataSource;
  final ProfileLocalDataSource _localDataSource;

  Future<Profile> _load({int? saveAvatar}) async {
    final model = await _remoteDataSource.getProfile();

    if (saveAvatar != null) {
      await _localDataSource.saveAvatarIndex(model.id, saveAvatar);
    }
    final avatarIndex =
        saveAvatar ?? await _localDataSource.getAvatarIndex(model.id);

    
    double? balance;
    var currency = 'USD';
    try {
      final wallet = await _remoteDataSource.getWallet();
      balance = wallet.available;
      currency = wallet.currency;
    } catch (_) {}

    return model.toEntity(
      avatarIndex: avatarIndex,
      balance: balance,
      currency: currency,
    );
  }

  @override
  Future<Profile> getProfile() => _load();

  @override
  Future<Profile> updateAvatar(int avatarIndex) =>
      _load(saveAvatar: avatarIndex);
}