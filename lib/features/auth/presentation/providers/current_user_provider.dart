import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../data/repositories/auth_repository_provider.dart';
import '../../domain/entities/user.dart';

part 'current_user_provider.g.dart';

@Riverpod(keepAlive: true)
class CurrentUser extends _$CurrentUser {
  @override
  User? build() => null;

  void setUser(User user) {
    state = user;
  }

  Future<User> getUser() async {
    final currentUser = state;

    if (currentUser != null) {
      return currentUser;
    }

    final repository = ref.read(authRepositoryProvider);

    final user = await repository.getCurrentUser();

    state = user;

    return user;
  }

  void clear() {
    state = null;
  }
}