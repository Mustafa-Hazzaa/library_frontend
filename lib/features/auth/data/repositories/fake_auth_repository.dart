import '../../domain/entities/auth_session.dart';
import '../../domain/entities/auth_types.dart';
import '../../domain/entities/user.dart';
import '../../domain/exceptions/auth_exception.dart';
import '../../domain/repositories/auth_repository.dart';

class FakeAuthRepository implements AuthRepository {
  Future<void> _wait() =>
      Future<void>.delayed(const Duration(milliseconds: 700));

  User get _fakeUser => User(
    id: 1,
    name: 'Test User',
    email: 'test@gmail.com',
    phoneNumber: '0999999999',
    role: MemberType.student,
    birthDate: DateTime(2003, 5, 12),
    address: 'Damascus',
    createdAt: DateTime(2026, 1, 1),
    updatedAt: DateTime(2026, 1, 1),
    googleId: null,
  );

  @override
  Future<AuthSession> signIn({
    required String id,
    required String password,
  }) async {
    await _wait();

    if (id.isEmpty || password.length < 6) {
      throw AuthException(AuthErrorCode.invalidCredentials);
    }

    return AuthSession(
      role: _fakeUser.role.name,
      user: _fakeUser,
    );
  }

  @override
  Future<void> register({
    required String name,
    required String email,
    required String password,
    required MemberType type,
  }) async {
    await _wait();

    if (name.isEmpty) throw AuthException(AuthErrorCode.enterName);
    if (!email.contains('@')) throw AuthException(AuthErrorCode.invalidEmail);
    if (password.length < 8) throw AuthException(AuthErrorCode.weakPassword);
  }

  @override
  Future<void> sendResetLink(String email) async {
    await _wait();

    if (!email.contains('@')) {
      throw AuthException(AuthErrorCode.invalidEmail);
    }
  }

  @override
  Future<void> verifyCode(String code) async {
    await _wait();

    if (code.length != 6) {
      throw AuthException(AuthErrorCode.enterAllDigits);
    }
  }

  @override
  Future<void> setNewPassword(String password) async {
    await _wait();

    if (password.length < 8) {
      throw AuthException(AuthErrorCode.weakPassword);
    }
  }

  @override
  Future<AuthSession> signInWithProvider(
    SocialProvider provider,
  ) async {
    await _wait();

    return AuthSession(
      role: _fakeUser.role.name,
      user: _fakeUser,
    );
  }
}