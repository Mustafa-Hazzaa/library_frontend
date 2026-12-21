
import '../../domain/entities/auth_session.dart';
import '../../domain/entities/auth_types.dart';
import '../../domain/entities/user.dart';
import '../../domain/exceptions/auth_exception.dart';
import '../../domain/repositories/auth_repository.dart';

class FakeAuthRepository implements AuthRepository {
  User? _currentUser;

  Future<void> _wait() =>
      Future<void>.delayed(const Duration(milliseconds: 700));

  User get _fakeUser => const User(
        id: 1,
        name: 'Test User',
        email: 'test@gmail.com',
        phoneNumber: '0999999999',
        birthDate: null,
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

    final role = id.toLowerCase().contains('admin')
        ? MemberType.admin
        : MemberType.student;

    _currentUser = _fakeUser;

    return AuthSession(
      role: role.name,
      token: 'fake_token',
      user: _currentUser!,
    );
  }

  @override
  Future<User> register({
    required String name,
    required String email,
    required String password,
    required String passwordConfirmation,
    required String phoneNumber,
    required DateTime birthDate,
    String? address,
  }) async {
    await _wait();

    if (name.isEmpty) {
      throw AuthException(AuthErrorCode.enterName);
    }

    if (!email.contains('@')) {
      throw AuthException(AuthErrorCode.invalidEmail);
    }

    if (password.length < 8) {
      throw AuthException(AuthErrorCode.weakPassword);
    }

    if (password != passwordConfirmation) {
      throw AuthException(AuthErrorCode.passwordMismatch);
    }

    // Create the unverified user.
    _currentUser = User(
      id: 1,
      name: name,
      email: email,
      phoneNumber: phoneNumber,
      birthDate: birthDate,
      address: address,
    );

    return _currentUser!;
  }

  @override
  Future<void> sendResetLink(String email) async {
    await _wait();

    if (!email.contains('@')) {
      throw AuthException(AuthErrorCode.invalidEmail);
    }
  }

@override
Future<String> verifyCode(String otp, String phoneNumber) async {
  await _wait();

  if (otp.length != 6) {
    throw AuthException(AuthErrorCode.enterAllDigits);
  }

  return 'fake_token';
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

    _currentUser = _fakeUser;

    return AuthSession(
      role: MemberType.student.name,
      token: 'fake_social_token',
      user: _currentUser!,
    );
  }

  @override
  Future<User> getCurrentUser() async {
    await _wait();

    return _currentUser ?? _fakeUser;
  }
}
