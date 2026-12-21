import '../entities/auth_session.dart';
import '../entities/auth_types.dart';
import '../entities/user.dart';

abstract class AuthRepository {
  Future<AuthSession> signIn({required String id, required String password});

Future<void> register({
  required String name,
  required String email,
  required String password,
  required String passwordConfirmation,
  required String phoneNumber,
  required DateTime birthDate,
  String? address,
});

  Future<void> sendResetLink(String email);

  Future<void> verifyCode(String code);

  Future<void> setNewPassword(String password);

  Future<User> getCurrentUser();

  Future<AuthSession> signInWithProvider(SocialProvider provider);
}
