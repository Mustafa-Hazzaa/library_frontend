import 'package:shared_preferences/shared_preferences.dart';


class ProfileLocalDataSource {
  const ProfileLocalDataSource();

  String _key(int userId) => 'avatar_index_$userId';

  Future<int> getAvatarIndex(int userId) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_key(userId)) ?? 0;
  }

  Future<void> saveAvatarIndex(int userId, int index) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_key(userId), index);
  }
}