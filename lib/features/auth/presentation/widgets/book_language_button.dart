import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/widgets/l10n.dart';
import '../../../profile/presentation/widgets/language_selector.dart';

class BookLanguageButton extends ConsumerWidget {
  const BookLanguageButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final current = ref.watch(localeProvider)?.languageCode ?? 'system';
    final l10n = context.l10n;

    return PopupMenuButton<String>(
      icon: const Icon(Icons.language, size: 22,color: Colors.white),
      tooltip: 'Language',
      initialValue: current,
      onSelected: (value) {
        ref.read(localeProvider.notifier).set(
          value == 'system' ? null : Locale(value),
        );
      },
      itemBuilder: (context) => [
        PopupMenuItem(
          value: 'system',
          child: Text(l10n.languageSystem),
        ),
        PopupMenuItem(
          value: 'en',
          child: Text(l10n.languageEnglish),
        ),
        PopupMenuItem(
          value: 'ar',
          child: Text(l10n.languageArabic),
        ),
      ],
    );
  }
}