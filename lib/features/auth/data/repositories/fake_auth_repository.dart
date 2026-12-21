import 'package:library_frontend/features/auth/domain/entities/user.dart';

import '../../../../core/errors/exceptions/app_exception.dart';
import '../../domain/entities/auth_session.dart';
import '../../domain/entities/auth_types.dart';
import '../../domain/repositories/auth_repository.dart';

class FakeAuthRepositoryImpl implements AuthRepository {
  FakeAuthRepositoryImpl();

  User? _user;
  String? _password;
  bool _codeVerified = false;

  Future<void> _delay() async {
    await Future.delayed(const Duration(milliseconds: 700));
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
    await _delay();

    if (password != passwordConfirmation) {
      throw const UnknownException(
        message: 'Passwords do not match.',
      );
    }

    _user = User(
      id: 1,
      name: name,
      email: email,
      phoneNumber: phoneNumber,
      birthDate: birthDate,
      address: address,

    );

    _password = password;
  }

  @override
  Future<AuthSession> signIn({
    required String id,
    required String password,
  }) async {
    await _delay();

    final user = _user ?? _defaultUser;
    final expectedPassword = _password ?? '12345678';

    if ((id != user.email && id != user.phoneNumber) ||
        password != expectedPassword) {
      throw const UnknownException(
        message: 'Invalid email or password.',
      );
    }

    _user = user;

    return AuthSession(
      role: user.role.name,
      token: 'fake_token',
      user: user,
    );
  }

  @override
  Future<User> getCurrentUser() async {
    await _delay();

    return _user ?? _defaultUser;
  }

  @override
  Future<void> sendResetLink(String email) async {
    await _delay();

    _codeVerified = false;
  }

  @override
  Future<void> verifyCode(String code) async {
    await _delay();

    if (code != '123456') {
      throw const UnknownException(
        message: 'Invalid verification code.',
      );
    }

    _codeVerified = true;
  }

  @override
  Future<void> setNewPassword(String password) async {
    await _delay();

    if (!_codeVerified) {
      throw const UnknownException(
        message: 'Please verify the code first.',
      );
    }

    _password = password;
    _codeVerified = false;
  }

  @override
  Future<AuthSession> signInWithProvider(
    SocialProvider provider,
  ) async {
    await _delay();

    final user = _user ?? _defaultUser;

    _user = user;

    return AuthSession(
      token: 'fake_token',
      user: user,
    );
  }

  User get _defaultUser => User(
        id: 1,
        name: 'Test User',
        email: 'test@gmail.com',
        phoneNumber: '0999999999',
        birthDate: DateTime(2003, 5, 12),
        address: 'Damascus',
      );
}