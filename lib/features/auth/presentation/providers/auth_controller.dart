import 'package:library_frontend/features/auth/domain/entities/user.dart';
import 'package:library_frontend/features/auth/presentation/providers/auth_notifier.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/constants/enums.dart';
import '../../../../core/errors/exceptions/app_exception.dart';
import '../../../../core/storage/token_storage.dart';
import '../../data/repositories/auth_repository_provider.dart';
import '../../domain/exceptions/auth_exception.dart';
import '../../domain/repositories/auth_repository.dart';
import 'auth_result.dart';

part 'auth_controller.g.dart';

@Riverpod(keepAlive: true)
class AuthController extends _$AuthController {
  @override
  bool build() => false;

  String? _registeredPhoneNumber;

  String? get registeredPhoneNumber => _registeredPhoneNumber;

  Future<AuthResult> _run(
    Future<User?> Function(AuthRepository repository) job,
  ) async {
    state = true;
    try {
      final user = await job(ref.read(authRepositoryProvider));
      return AuthResult(user: user);
    } on AuthException catch (e) {
      return AuthResult(error: AuthError.code(e.code));
    } on AppException catch (e) {
      return AuthResult(error: AuthError.message(e.message));
    } catch (_) {
      return const AuthResult(error: AuthError.message(null));
    } finally {
      state = false;
    }
  }

  Future<User> _startSession(AuthRepository r, String token) async {
    final storage = ref.read(tokenStorageProvider);
    await storage.save(token);
    try {
      final user = await r.getCurrentUser();
      ref.read(authProvider.notifier).startSession(user);
      return user;
    } catch (_) {
      await storage.clear();
      rethrow;
    }
  }

  Future<AuthResult> signIn({
    required String phoneNumber,
    required String password,
  }) {
    // TODO: implement getCurrentSession
    throw UnimplementedError();

    // {
    //   return _run((repository) async {
    //     final session = await repository.signIn(
    //       phoneNumber: phoneNumber,
    //       password: password,
    //     );

    //     ref.read(currentUserProvider.notifier).setUser(
    //       session.user,
    //     );

    //     ref.read(authProvider.notifier).startSession(
    //       session,
    //     );

    //     return session;
    //   });
  }

  Future<AuthResult> signInWithGoogle() => _run((r) async {
    final token = await r.signInWithGoogle();
    return token == null ? null : _startSession(r, token);
  });

  Future<AuthError?> register({
    required String name,
    required String email,
    required String password,
    required String passwordConfirmation,
    required String phoneNumber,
    required DateTime birthDate,
    String? address,
  }) async {
    final result = await _run((r) async {
      _registeredPhoneNumber = await r.register(
        name: name,
        email: email,
        password: password,
        passwordConfirmation: passwordConfirmation,
        phoneNumber: phoneNumber,
        birthDate: birthDate,
        address: address,
      );

      return null;
    });

    return result.error;
  }

  Future<AuthError?> sendResetLink(String email) async {
    final result = await _run((r) async {
      await r.sendResetLink(email);
      return null;
    });
    return result.error;
  }

  Future<AuthError?> verifyCode(String otp) async {
    final result = await _run((r) async {
      final phoneNumber = _registeredPhoneNumber;

      if (phoneNumber == null) {
        throw AuthException(AuthErrorCode.missingPhoneNumber);
      }

      final token = await r.verifyCode(otp, phoneNumber);
      final user = await _startSession(r, token);
      _registeredPhoneNumber = null;
      return user;
    });

    return result.error;
  }

  Future<AuthError?> setNewPassword(String password) async {
    final result = await _run((r) async {
      await r.setNewPassword(password);
      return null;
    });
    return result.error;
  }

  Future<AuthError?> completeProfile(String phone, DateTime birthDate,String address) async {
    final result = await _run((r) async {
      await r.completeProfile(phone, birthDate,address);
      final user = await r.getCurrentUser();
      ref.read(authProvider.notifier).startSession(user);
      return user;
    });
    return result.error;
  }
}
