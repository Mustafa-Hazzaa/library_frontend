import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:library_frontend/core/widgets/l10n.dart';
import 'package:material_ui/material_ui.dart';

import '../../domain/entities/books_filters.dart';
import '../../domain/entities/genre.dart';
import '../providers/genres_provider.dart';

class ActiveFilters extends ConsumerWidget {
  const ActiveFilters({
    super.key,
    required this.filters,
    required this.onChanged,
  });

  final BooksFilters filters;
  final ValueChanged<BooksFilters> onChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!filters.isActive) return const SizedBox.shrink();
    final genres = ref.watch(genresProvider).value ?? const <Genre>[];
    final names = <String, String>{for (final g in genres) g.key: g.name};

    final scheme = Theme.of(context).colorScheme;

    Widget chip({
      required String label,
      required VoidCallback onRemove,
      IconData? icon,
    }) {
      return Padding(
        padding: const EdgeInsets.only(right: 8),
        child: InputChip(
          avatar: icon == null
              ? null
              : Icon(icon, size: 16, color: scheme.primary),
          label: Text(label),
          labelStyle: const TextStyle(fontWeight: FontWeight.w600),
          deleteIcon: const Icon(Icons.close, size: 16),
          onDeleted: onRemove,
          backgroundColor: scheme.secondaryContainer,
          side: BorderSide.none,
          shape: const StadiumBorder(),
        ),
      );
    }

    return SizedBox(
      height: 44,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        children: [
          for (final genre in filters.genres)
            chip(
              label: names[genre] ?? genre,
              onRemove: () => onChanged(
                filters.copyWith(genres: {...filters.genres}..remove(genre)),
              ),
            ),
          if (filters.favoritesOnly)
            chip(
              label: context.l10n.favoriteBooks,
              icon: Icons.favorite_rounded,
              onRemove: () => onChanged(filters.copyWith(favoritesOnly: false)),
            ),
          if (filters.minRating > 0)
            chip(
              label: '${filters.minRating.toStringAsFixed(1)}+',
              icon: Icons.star_rounded,
              onRemove: () => onChanged(filters.copyWith(minRating: 0)),
            ),
        ],
      ),
    );
  }
}
