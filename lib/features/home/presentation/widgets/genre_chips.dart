import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:library_frontend/core/widgets/l10n.dart';
import 'package:library_frontend/features/books/domain/entities/books_filters.dart';
import 'package:library_frontend/features/books/presentation/providers/books_notifier.dart';
import 'package:library_frontend/features/books/presentation/providers/genres_provider.dart';
import 'package:library_frontend/features/home/presentation/widgets/home_section_title.dart';
import 'package:material_ui/material_ui.dart';

class GenreChips extends ConsumerWidget {
  const GenreChips({super.key});
 
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final genres = ref.watch(genresProvider).asData?.value;
    if (genres == null || genres.isEmpty) return const SizedBox.shrink();
 
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          HomeSectionTitle(title: context.l10n.homeGenres),
          SizedBox(
            height: 44,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: genres.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final genre = genres[index];
 
                return ActionChip(
                  label: Text(genre.name),
                  onPressed: () {
                    ref
                        .read(booksProvider.notifier)
                        .applyFilters(BooksFilters(genres: {genre.key}));
                    context.go('/books');
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
 