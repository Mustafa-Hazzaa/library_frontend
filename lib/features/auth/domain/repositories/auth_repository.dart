import '../entities/auth_session.dart';
import '../entities/auth_types.dart';

abstract class AuthRepository {
  Future<AuthSession> signIn({required String id, required String password});

  Future<void> register({
    required String name,
    required String email,
    required String password,
    required MemberType type,
  });

  Future<void> sendResetLink(String email);

  Future<void> verifyCode(String code);

  Future<void> setNewPassword(String password);


  Future<AuthSession> signInWithProvider(SocialProvider provider);
}
