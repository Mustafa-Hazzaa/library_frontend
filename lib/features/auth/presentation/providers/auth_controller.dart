import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/errors/error_mapper.dart';
import '../../../../core/errors/exceptions/app_exception.dart';
import '../../../../core/storage/token_storage.dart';
import '../../data/repositories/auth_repository_provider.dart';
import '../../domain/entities/auth_session.dart';
import '../../domain/entities/auth_types.dart';
import '../../domain/exceptions/auth_exception.dart';
import '../../domain/repositories/auth_repository.dart';
import 'auth_result.dart';
import 'current_user_provider.dart';

part 'auth_controller.g.dart';


@Riverpod(keepAlive: true)
class AuthController extends _$AuthController {
  @override
  bool build() => false;

  Future<AuthResult> _run(
    Future<AuthSession?> Function(AuthRepository repository) job,
  ) async {
    state = true;
    try {
      final session = await job(ref.read(authRepositoryProvider));
      return AuthResult(session: session);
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

  Future<AuthResult> signIn({required String id, required String password}) =>
      _run((r) => r.signIn(id: id, password: password));

  Future<AuthResult> signInWithProvider(SocialProvider provider) =>
      _run((r) => r.signInWithProvider(provider));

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
    final user = await r.register(
      name: name,
      email: email,
      password: password,
      passwordConfirmation: passwordConfirmation,
      phoneNumber: phoneNumber,
      birthDate: birthDate,
      address: address,
    );

    ref.read(currentUserProvider.notifier).setUser(user);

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

Future<AuthError?> verifyCode(
  String otp,
  String phoneNumber,
) async {
  try {
    state = true;

    final token = await ref
        .read(authRepositoryProvider)
        .verifyCode(otp, phoneNumber);

    await ref.read(tokenStorageProvider).save(token);

    final user = await ref.read(currentUserProvider);

    await ref.read(tokenStorageProvider).saveRole(user.role.name);

    ref.read(currentUserProvider.notifier).setUser(user);

    return null;
  } catch (e) {
    return ErrorMapper.fromException(e);
  } finally {
    state = false;
  }
}

  Future<AuthError?> setNewPassword(String password) async {
    final result = await _run((r) async {
      await r.setNewPassword(password);
      return null;
    });
    return result.error;
  }
}
