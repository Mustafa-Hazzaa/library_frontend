import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../data/repositories/profile_repository_provider.dart';
import '../../domain/entities/profile.dart';

part 'profile_notifier.g.dart';

@Riverpod(keepAlive: true)
class ProfileNotifier extends _$ProfileNotifier {
  @override
  Future<Profile> build() {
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
  final currentBalance = current.balance ?? 0.0;
  state = AsyncData(
    Profile(
      id: current.id,
      name: current.name,
      email: current.email,
      balance: currentBalance - amount,
    ),
  );
}



}