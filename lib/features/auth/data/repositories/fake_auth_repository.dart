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
    birthDate: DateTime(2003, 5, 12),
    address: 'Damascus',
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

    // Type "admin" in the id field to test the admin flow
    final role = id.toLowerCase().contains('admin')
        ? MemberType.admin
        : MemberType.student;

    return AuthSession(role: role.name, user: _fakeUser);
  }

  @override
  Future<void> register({
    required String name,
    required String email,
    required String password,
    required String passwordConfirmation,
    required String phoneNumber,
    required DateTime birthDate,
    String? address,
  }) async {
    await _wait();

    if (name.isEmpty) throw AuthException(AuthErrorCode.enterName);
    if (!email.contains('@')) throw AuthException(AuthErrorCode.invalidEmail);
    if (password.length < 8) throw AuthException(AuthErrorCode.weakPassword);
    if (password != passwordConfirmation) {
      throw AuthException(AuthErrorCode.passwordMismatch);
    }
  }

  @override
  Future<void> sendResetLink(String email) async {
    await _wait();
    if (!email.contains('@')) throw AuthException(AuthErrorCode.invalidEmail);
  }

  @override
  Future<void> verifyCode(String code) async {
    await _wait();
    if (code.length != 6) throw AuthException(AuthErrorCode.enterAllDigits);
  }

  @override
  Future<void> setNewPassword(String password) async {
    await _wait();
    if (password.length < 8) throw AuthException(AuthErrorCode.weakPassword);
  }

  @override
  Future<AuthSession> signInWithProvider(SocialProvider provider) async {
    await _wait();
    return AuthSession(role: MemberType.student.name, user: _fakeUser);
  }

  @override
  Future<User> getCurrentUser() {
    // TODO: implement getCurrentUser
    throw UnimplementedError();
  }
}