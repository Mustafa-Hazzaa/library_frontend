import 'package:go_router/go_router.dart';
import 'package:library_frontend/core/widgets/l10n.dart';
import 'package:library_frontend/features/books/domain/entities/book.dart';
import 'package:library_frontend/features/home/presentation/widgets/home_book_cover.dart';
import 'package:library_frontend/features/home/presentation/widgets/home_section_title.dart';
import 'package:material_ui/material_ui.dart';

class RecentBooksRow extends StatelessWidget {
  const RecentBooksRow({super.key, required this.books});
 
  final List<Book> books;
 
  @override
  Widget build(BuildContext context) {
    if (books.isEmpty) return const SizedBox.shrink();
    final text = Theme.of(context).textTheme;
 
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          HomeSectionTitle(
            title: context.l10n.homeRecent,
            onSeeAll: () => context.go('/books'),
          ),
          SizedBox(
            height: 250,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: books.length,
              separatorBuilder: (_, _) => const SizedBox(width: 12),
              itemBuilder: (context, index) {
                final book = books[index];
 
                return InkWell(
                  borderRadius: BorderRadius.circular(8),
                  onTap: () => context.push('/book/${book.id}', extra: book),
                  child: SizedBox(
                    width: 110,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        HomeBookCover(
                          url: book.coverImageUrl,
                          width: 110,
                          height: 160,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          book.title,
                          maxLines: 2,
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
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
 