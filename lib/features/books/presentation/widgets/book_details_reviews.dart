import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/widgets/l10n.dart';
import '../../../auth/presentation/providers/auth_notifier.dart';

import '../../domain/entities/book.dart';
import '../../data/repositories/books_repository_provider.dart';

import '../providers/book_details_provider.dart';
import '../providers/book_reviews_provider.dart';
import '../screens/reviews_screen.dart';

import 'review_card.dart';
import 'review_actions_sheet.dart';
import 'submit_review.dart';

class BookDetailsReviews extends ConsumerWidget {
  const BookDetailsReviews({
    super.key,
    required this.book,
  });

  final Book book;

<<<<<<< HEAD
  Future<void> _deleteReview(WidgetRef ref, int reviewId) async {
  final repository = ref.read(booksRepositoryProvider);

  await repository.deleteReview(reviewId: reviewId);
=======
  Future<void> _deleteReview(
    WidgetRef ref,
    int reviewId,
  ) async {
    final repository = ref.read(booksRepositoryProvider);

    await repository.deleteReview(reviewId: reviewId,bookId: book.id);
>>>>>>> 42c6dc40a48021d1935c895da82ca63c5dfe9a20

  ref.invalidate(bookReviewsProvider(book.id));
  ref.invalidate(bookDetailsProvider(book.id));
  }

  Future<void> _writeReview(
    BuildContext context,
    WidgetRef ref,
  ) async {
    await submitReview(
      context,
      ref,
      bookId: book.id,
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);

    final currentUserId = ref.watch(
      authProvider.select((state) => state.user?.id),
    );

    final reviewsAsync = ref.watch(
      bookReviewsProvider(book.id),
    );

    return reviewsAsync.when(
      loading: () => const SizedBox(
        height: 180,
        child: Center(
          child: CircularProgressIndicator(),
        ),
      ),
      error: (error, stackTrace) => SizedBox(
        height: 150,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(context.l10n.couldNotLoadReviews),
              TextButton(
                onPressed: () {
                  ref.invalidate(
                    bookReviewsProvider(book.id),
                  );
                },
                child: Text(context.l10n.retry),
              ),
            ],
          ),
        ),
      ),
      data: (reviews) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(
                20, 28, 20, 12,
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      context.l10n.customerReviews,
                      style: theme.textTheme.titleLarge,
                    ),
                  ),
                  if (reviews.isNotEmpty)
                    TextButton(
                      onPressed: () =>
                          openReviewsPage(context, book),
                      child: Text(context.l10n.seeAll),
                    ),
                ],
              ),
            ),

            if (reviews.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 16,
                ),
                child: Center(
                  child: FilledButton.icon(
                    onPressed: () =>
                        _writeReview(context, ref),
                    icon: const Icon(
                      Icons.rate_review_outlined,
                    ),
                    label: const Text(
                      'Be the first to comment',
                    ),
                  ),
                ),
              )
            else
              CarouselSlider(
                options: CarouselOptions(
                  height: 175,
                  viewportFraction: 0.85,
                  enlargeCenterPage: true,
                  enlargeFactor: 0.15,
                  enableInfiniteScroll: reviews.length > 1,
                  autoPlay: reviews.length > 1,
                  autoPlayInterval: const Duration(seconds: 5),
                  autoPlayAnimationDuration:
                      const Duration(milliseconds: 800),
                ),
                items: reviews.map((review) {
                  final isMine = currentUserId != null &&
                      currentUserId == review.userId;

                  return Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 4,
                    ),
                    child: ReviewCard(
                      review: review,
                      fullText: false,
                      onTap: () =>
                          openReviewsPage(context, book),
                      onLongPress: isMine
                          ? () => showReviewActions(
                              context,
                              review,
                              currentUserId: currentUserId,
                              onDelete: () => _deleteReview(
                                ref,
                                review.id,
                              ),
                            )
                          : null,
                    ),
                  );
                }).toList(),
              ),
<<<<<<< HEAD
              items: reviews.map((review) {
                final isMine =
                    currentUserId != null && currentUserId == review.userId;

                return Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 4,
                  ),
                  child: ReviewCard(
                    review: review,
                    fullText: false,
                    onTap: () => openReviewsPage(context, book),
                    onLongPress: isMine
                        ? () => showReviewActions(
                            context,
                            review,
                            currentUserId: currentUserId,
                            onDelete: () => _deleteReview(ref, review.id),
                          )
                        : null,
                  ),
                );
              }).toList(),
            );
          },
        ),
      ],
=======
          ],
        );
      },
>>>>>>> 42c6dc40a48021d1935c895da82ca63c5dfe9a20
    );
  }
}