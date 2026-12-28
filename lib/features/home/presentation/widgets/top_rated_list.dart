import 'package:go_router/go_router.dart';
import 'package:library_frontend/core/widgets/l10n.dart';
import 'package:library_frontend/features/books/domain/entities/book.dart';
import 'package:library_frontend/features/home/presentation/widgets/home_book_cover.dart';
import 'package:library_frontend/features/home/presentation/widgets/home_section_title.dart';
import 'package:material_ui/material_ui.dart';

class TopRatedList extends StatelessWidget {
  const TopRatedList({super.key, required this.books});
 
  final List<Book> books;
 
  @override
  Widget build(BuildContext context) {
    if (books.isEmpty) return const SizedBox.shrink();
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
 
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        HomeSectionTitle(
          title: context.l10n.homeTopRated,
          onSeeAll: () => context.go('/books'),
        ),
        for (final book in books)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Material(
              color: colors.surfaceContainerHigh,
              borderRadius: BorderRadius.circular(16),
              child: InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: () => context.push('/book/${book.id}', extra: book),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    children: [
                      HomeBookCover(
                        url: book.coverImageUrl,
                        width: 40,
                        height: 56,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              book.title,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: text.bodyMedium
                                  ?.copyWith(fontWeight: FontWeight.w600),
                            ),
                            Text(
                              book.author,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: text.bodySmall,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      Icon(Icons.star_rounded, size: 18, color: colors.tertiary),
                      const SizedBox(width: 4),
                      Text(book.averageRating.toStringAsFixed(1)),
                    ],
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
 