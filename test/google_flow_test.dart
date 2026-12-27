import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:library_frontend/core/constants/enums.dart';
import 'package:library_frontend/features/auth/presentation/providers/auth_controller.dart';
import 'package:library_frontend/features/auth/presentation/providers/auth_notifier.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('Google: sign up once, then log straight in', () async {
    FlutterSecureStorage.setMockInitialValues({});
    final container = ProviderContainer();
    addTearDown(container.dispose);

    container.read(authProvider);
    await Future<void>.delayed(const Duration(milliseconds: 100));
    final auth = container.read(authControllerProvider.notifier);

    // First time: the profile page is needed.
    final first = await auth.signInWithGoogle();
    expect(first.needsRegistration, isTrue);

    expect(
      await auth.completeProfile('0933333333', DateTime(2004), 'Damascus'),
      isNull,
    );
    expect((await auth.verifyCode('123456')).error, isNull);
    expect(container.read(authProvider).status, AuthStatus.authenticated);
    expect(container.read(authProvider).user!.needsSetup, isFalse);

    // Second time: straight in.
    await container.read(authProvider.notifier).endSession();
    final second = await auth.signInWithGoogle();
    expect(second.needsRegistration, isFalse);
    expect(second.error, isNull);
    expect(container.read(authProvider).status, AuthStatus.authenticated);
  });
}
