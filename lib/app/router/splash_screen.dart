import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/constants/enums.dart';
import '../../core/widgets/l10n.dart';
import '../../features/auth/presentation/providers/auth_notifier.dart';

class SplashScreen extends ConsumerWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final offline = ref.watch(authProvider).status == AuthStatus.offline;

    return Scaffold(
      body: Center(
        child: offline
            ? FilledButton(
                onPressed: () =>
                    ref.read(authProvider.notifier).restoreSession(),
                child: Text(context.l10n.retry),
              )
            : const CircularProgressIndicator(),
      ),
    );
  }
}