import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:library_frontend/app/theme.dart';
import 'package:material_ui/material_ui.dart';

import '../features/auth/presentation/widgets/book_enter_overlay.dart';
import '../features/profile/presentation/widgets/language_selector.dart';
import 'package:library_frontend/l10n/app_localizations.dart';
import 'router/router_provider.dart';

class App extends ConsumerWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp.router(
      routerConfig: ref.watch(routerProvider),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      locale: ref.watch(localeProvider),
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.light,
      debugShowCheckedModeBanner: false,
      builder: (context, child) => Stack(
        children: [
          child ?? const SizedBox.shrink(),
          const BookEnterOverlay(),
        ],
      ),
    );
  }
}