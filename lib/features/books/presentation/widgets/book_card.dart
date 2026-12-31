import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:material_ui/material_ui.dart';

import '../../domain/entities/book.dart';

class BookCard extends StatelessWidget {
  const BookCard({super.key, required this.book, this.onTap});

  final Book book;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: book.available ? 1 : 0.55,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(8),
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color: const Color(0xFFEAE6DD),
                          borderRadius: BorderRadius.circular(5),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.25),
                              blurRadius: 7,
                              offset: const Offset(4, 4),
                            ),
                          ],
                        ),
                        clipBehavior: Clip.antiAlias,
                        child: Hero(
                          tag: 'book-cover-${book.id}',
                          child: Stack(
                            fit: StackFit.expand,
                            children: [
                              if (book.coverImageUrl != null &&
                                  book.coverImageUrl!.isNotEmpty)
                                CachedNetworkImage(
                                  imageUrl: book.coverImageUrl!,
                                  fit: BoxFit.cover,
                                  placeholder: (_, _) =>
                                      const _CoverPlaceholder(),
                                  errorWidget: (context, url, error) {
                                    debugPrint('Image URL: $url');
                                    debugPrint('Image error: $error');

                                    return const _CoverPlaceholder();
                                  },
                                )
                              else
                                const _CoverPlaceholder(),
                              Positioned(
                                left: 0,
                                top: 0,
                                bottom: 0,
                                width: 11,
                                child: DecoratedBox(
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      colors: [
                                        Colors.black.withValues(alpha: 0.45),
                                        Colors.transparent,
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 10),

                Text(
                  book.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.titleSmall
                      ?.copyWith(fontWeight: FontWeight.w600),
                ),

                const SizedBox(height: 3),

                Text(
                  book.author,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodySmall
                      ?.copyWith(color: Colors.grey.shade600),
                ),

                const SizedBox(height: 6),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _CoverPlaceholder extends StatelessWidget {
  const _CoverPlaceholder();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFEAE6DD),
      child: Center(
        child: Icon(
          Icons.menu_book_rounded,
          size: 38,
          color: Colors.brown.withValues(alpha: 0.35),
        ),
      ),
    );
  }
}