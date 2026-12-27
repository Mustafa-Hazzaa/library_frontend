import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/widgets/l10n.dart';

import '../../domain/entities/book.dart';
import '../providers/book_recommendations_provider.dart';
import 'book_details_header.dart';

class BookDetailsRecommendations extends ConsumerWidget {
  const BookDetailsRecommendations({
    super.key,
    required this.book,
  });

  final Book book;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);

    final recommendationsAsync = ref.watch(
      bookRecommendationsProvider(book.id),
    );

    return recommendationsAsync.when(
      loading: () => const SizedBox(
        height: 230,
        child: Center(child: CircularProgressIndicator()),
      ),
      error: (error, stackTrace) => SizedBox(
        height: 150,
        child: Center(
          child: TextButton.icon(
            onPressed: () {
              ref.invalidate(
                bookRecommendationsProvider(book.id),
              );
            },
            icon: const Icon(Icons.refresh),
            label: Text(context.l10n.retry),
          ),
        ),
      ),
      data: (recommendations) {
        if (recommendations.isEmpty) {
          return const SizedBox.shrink();
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(
                20, 28, 20, 12,
              ),
              child: Text(
                context.l10n.youMayAlsoLike,
                style: theme.textTheme.titleLarge,
              ),
            ),
            CarouselSlider(
              options: CarouselOptions(
                height: 230,
                viewportFraction: 0.45,
                enlargeCenterPage: false,
                enableInfiniteScroll: recommendations.length > 1,
                autoPlay: recommendations.length > 1,
                autoPlayInterval: const Duration(seconds: 4),
                autoPlayAnimationDuration:
                    const Duration(milliseconds: 800),
              ),
              items: recommendations.map((recommendedBook) {
                return Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: SizedBox(
                            width: double.infinity,
                            child: BookCoverImage(
                              url: recommendedBook.coverImageUrl,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        recommendedBook.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.titleSmall,
                      ),
                      Text(
                        recommendedBook.author,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: AppcColors.cerulean,
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ],
        );
      },
    );
  }
}