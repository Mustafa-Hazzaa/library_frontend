import 'package:flutter/foundation.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:go_router/go_router.dart';
import 'package:library_frontend/features/auth/presentation/providers/auth_notifier.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../core/constants/enums.dart';
import 'router.dart';

part 'router_provider.g.dart';

@Riverpod(keepAlive: true)
GoRouter router(Ref ref) {
  final refresh = ValueNotifier<int>(0);
  ref.listen(authProvider, (_, next) {
    refresh.value++;
    if (next.status != AuthStatus.unknown) FlutterNativeSplash.remove();
  });
  ref.onDispose(refresh.dispose);

  return createRouter(refresh: refresh, readAuth: () => ref.read(authProvider));
}
