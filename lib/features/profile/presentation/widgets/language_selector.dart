import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/widgets/l10n.dart';
import '../../../../l10n/generated/app_localizations.dart';

class LanguageSelector extends ConsumerWidget {
  const LanguageSelector({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final current = ref.watch(localeProvider)?.languageCode ?? 'system';
    return SegmentedButton<String>(
      segments: [
        ButtonSegment(value: 'system', label: Text(context.l10n.languageSystem)),
        ButtonSegment(value: 'en', label: Text(context.l10n.languageEnglish)),
        ButtonSegment(value: 'ar', label: Text(context.l10n.languageArabic)),
      ],
      selected: {current},
      onSelectionChanged: (s) => ref
          .read(localeProvider.notifier)
          .set(s.first == 'system' ? null : Locale(s.first)),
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