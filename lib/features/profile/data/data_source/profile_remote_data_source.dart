import 'package:dio/dio.dart';

import '../models/profile_model.dart';
import '../models/wallet_model.dart';

class ProfileRemoteDataSource {
  const ProfileRemoteDataSource({required this._dio});

  final Dio _dio;

  /// بيفتح الغلاف إذا موجود (`user` أو `data`)، وإلا بيرجّع الجسم كما هو.
  Map<String, dynamic> _unwrap(dynamic body, String key) {
    final map = Map<String, dynamic>.from(body as Map);
    final inner = map[key];

    return inner is Map ? Map<String, dynamic>.from(inner) : map;
  }

  Future<ProfileModel> getProfile() async {
    final result = await _dio.get('/profile');

    return ProfileModel.fromJson(_unwrap(result.data, 'user'));
  }

  Future<WalletModel> getWallet() async {
    final result = await _dio.get('/wallet');

    return WalletModel.fromJson(_unwrap(result.data, 'data'));
  }

  Future<ProfileModel> updateAvatar(int avatarIndex) async {
  final result = await _dio.post(
    '/profile/avatar',
    data: {
      'avatar': avatarIndex,
    },
  );

  return ProfileModel.fromJson(
    _unwrap(result.data, 'user'),
  );
}
}