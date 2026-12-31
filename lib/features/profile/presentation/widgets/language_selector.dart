import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../../app/router/router.dart';
import '../../../../../../core/widgets/l10n.dart';

void closePopups() {
  void closeOnNavigator(NavigatorState? navigator) {
    if (navigator == null) return;

    final popups = <Route>[];

    navigator.popUntil((route) {
      if (route is PopupRoute) {
        popups.add(route);
      }
      return true;
    });

    for (final popup in popups) {
      navigator.removeRoute(popup);
    }
  }

  closeOnNavigator(ordersNavigatorKey.currentState);
}

class LanguageSelector extends ConsumerWidget {
  const LanguageSelector({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final current = ref.watch(localeProvider)?.languageCode ?? 'system';
    return SegmentedButton<String>(
      segments: [
        ButtonSegment(
          value: 'system',
          label: Text(context.l10n.languageSystem),
        ),
        ButtonSegment(value: 'en', label: Text(context.l10n.languageEnglish)),
        ButtonSegment(value: 'ar', label: Text(context.l10n.languageArabic)),
      ],
      selected: {current},
      onSelectionChanged: (s) {
        closePopups();

        ref
            .read(localeProvider.notifier)
            .set(s.first == 'system' ? null : Locale(s.first));
      },
    );
  }
}

class LocaleNotifier extends Notifier<Locale?> {
  @override
  Locale? build() => null;

  void set(Locale? locale) {
    state = locale;
  }
}

final localeProvider = NotifierProvider<LocaleNotifier, Locale?>(
  LocaleNotifier.new,
);
