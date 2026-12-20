import 'package:library_frontend/features/profile/data/data_source/profile_remote_data_source.dart';
import 'package:library_frontend/features/profile/data/dummy_profiles.dart';
import 'package:library_frontend/features/profile/domain/entities/profile.dart';
import 'package:library_frontend/features/profile/domain/repositories/profile_repository.dart';



class ProfileRepositoryImpl implements ProfileRepository {
  final ProfileRemoteDataSource _remoteDataSource;

  const ProfileRepositoryImpl({
    required ProfileRemoteDataSource remoteDataSource,
  }) : _remoteDataSource = remoteDataSource;

  @override
  Future<Profile> getProfile() async {
   // final result = await _remoteDataSource.getProfile();

    //return result.toEntity();
     return dummyProfiles[1];
  }

  @override
  Future<Profile> updateAvatar(int avatarIndex) async {
   final current = dummyProfiles[1];
  final updated = Profile(
    id: current.id,
    name: current.name,
    email: current.email,
    phone: current.phone,
    birthDate: current.birthDate,
    address: current.address,
    avatarIndex: avatarIndex,
    balance: current.balance,
  );
  dummyProfiles[1] = updated;

  return updated;
  }
}
