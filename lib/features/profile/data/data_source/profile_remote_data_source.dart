import 'package:dio/dio.dart';

import '../models/profile_model.dart';

class ProfileRemoteDataSource {
  const ProfileRemoteDataSource({required Dio dio}) : _dio = dio;

  final Dio _dio;

  Future<ProfileModel> getProfile() async {
    final result = await _dio.get('/profile');

    final data = result.data is Map<String, dynamic> &&
            (result.data as Map<String, dynamic>)['data'] is Map<String, dynamic>
        ? (result.data as Map<String, dynamic>)['data'] as Map<String, dynamic>
        : result.data as Map<String, dynamic>;

    return ProfileModel.fromJson(data);
  }

  Future<ProfileModel> updateAvatar(int avatarIndex) async {
    final result = await _dio.patch(
      'profile',
      data: {
        'avatar_index': avatarIndex,
      },
    );

    final data = result.data is Map<String, dynamic> &&
            (result.data as Map<String, dynamic>)['data'] is Map<String, dynamic>
        ? (result.data as Map<String, dynamic>)['data'] as Map<String, dynamic>
        : result.data as Map<String, dynamic>;

    return ProfileModel.fromJson(data);
  }
}
