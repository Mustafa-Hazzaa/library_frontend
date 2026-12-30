import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../auth/presentation/providers/auth_notifier.dart';
import '../../data/repositories/profile_repository_provider.dart';
import '../../domain/entities/profile.dart';

part 'profile_notifier.g.dart';

@Riverpod(keepAlive: true)
class ProfileNotifier extends _$ProfileNotifier {
  @override
  Future<Profile> build() {
  
    final userId = ref.watch(authProvider.select((s) => s.user?.id));

    if (userId == null) {
      throw StateError('Not signed in');
    }

    return ref.watch(profileRepositoryProvider).getProfile();
  }

  Future<void> updateAvatar(int avatarIndex) async {
    final repository = ref.read(profileRepositoryProvider);

    final updated = await repository.updateAvatar(avatarIndex);

    state = AsyncData(updated);
  }

  void deductBalance(double amount) {
    final current = state.asData?.value;
    if (current == null) return;

    state = AsyncData(
      Profile(
        id: current.id,
        name: current.name,
        email: current.email,
        phone: current.phone,
        birthDate: current.birthDate,
        address: current.address,
        avatarIndex: current.avatarIndex,
        balance: (current.balance ?? 0.0) - amount,
        currency: current.currency,
      ),
    );
  }
}