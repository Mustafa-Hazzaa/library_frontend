import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/widgets/l10n.dart';
import '../../../auth/presentation/providers/auth_notifier.dart';
import '../../data/repositories/books_repository_provider.dart';
import '../../domain/entities/book.dart';
<<<<<<< HEAD
import '../widgets/submit_review.dart';
=======
import '../providers/book_details_provider.dart';
>>>>>>> 42c6dc40a48021d1935c895da82ca63c5dfe9a20
import '../providers/book_reviews_provider.dart';
import '../widgets/submit_review.dart';
import '../widgets/rating_summary.dart';
import '../widgets/review_actions_sheet.dart';
import '../widgets/review_card.dart';

Future<void> openReviewsPage(BuildContext context, Book book) {
  return Navigator.of(context).push(
    MaterialPageRoute<void>(
      builder: (_) => ReviewsPage(book: book),
    ),
  );
}

class ReviewsPage extends ConsumerStatefulWidget {
  const ReviewsPage({
    super.key,
    required this.book,
  });

  final Book book;

  @override
  ConsumerState<ReviewsPage> createState() => _ReviewsPageState();
}

class _ReviewsPageState extends ConsumerState<ReviewsPage> {
  bool _submitting = false;
  int? _selectedStar;

  Future<void> _refreshReviews() async {
    await Future.wait([
      ref.refresh(bookDetailsProvider(widget.book.id).future),
      ref.refresh(bookReviewsProvider(widget.book.id).future),
    ]);
  }

  Future<void> _deleteReview(int reviewId) async {
    final repository = ref.read(booksRepositoryProvider);

    await repository.deleteReview(
      reviewId: reviewId,
      bookId: widget.book.id,
    );

    if (!mounted) return;

    ref.invalidate(bookReviewsProvider(widget.book.id));
    ref.invalidate(bookDetailsProvider(widget.book.id));
  }

  Future<void> _writeReview() async {
    if (_submitting) return;

    setState(() => _submitting = true);

    try {
      final success = await submitReview(
        context,
        ref,
        bookId: widget.book.id,
      );

      if (!mounted) return;

      if (success) {
        setState(() => _selectedStar = null);

        ref.invalidate(bookDetailsProvider(widget.book.id));
      }
    } finally {
      if (mounted) {
        setState(() => _submitting = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final l10n = context.l10n;

    final bookAsync = ref.watch(
      bookDetailsProvider(widget.book.id),
    );

    final book = bookAsync.value ?? widget.book;

    final currentUserId = ref.watch(
      authProvider.select((state) => state.user?.id),
    );

    final reviewsAsync = ref.watch(
      bookReviewsProvider(book.id),
    );

    return Scaffold(
      backgroundColor: colors.surface,
      appBar: AppBar(
        title: Text(l10n.customerReviews),
      ),
      body: RefreshIndicator(
        onRefresh: _refreshReviews,
        child: reviewsAsync.when(
          loading: () => const Center(
            child: CircularProgressIndicator(),
          ),
          error: (error, stackTrace) => ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            children: [
              SizedBox(
                height: 300,
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(l10n.couldNotLoadReviews),
                      TextButton(
                        onPressed: _refreshReviews,
                        child: Text(l10n.retry),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          data: (reviews) {
            if (reviews.isEmpty) {
              return ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                children: [
                  SizedBox(
                    height: 300,
                    child: Center(
                      child: Text(l10n.noReviewsYet),
                    ),
                  ),
                ],
              );
            }

            final filteredReviews = _selectedStar == null
                ? reviews
                : reviews
                    .where((r) => r.rating == _selectedStar)
                    .toList();

            final sortedReviews = [
              ...filteredReviews.where(
                (review) =>
                    currentUserId != null &&
                    review.userId == currentUserId,
              ),
              ...filteredReviews.where(
                (review) =>
                    currentUserId == null ||
                    review.userId != currentUserId,
              ),
            ];

            final breakdown = <int, int>{};

            for (final review in reviews) {
              breakdown.update(
                review.rating,
                (count) => count + 1,
                ifAbsent: () => 1,
              );
            }

            return ListView.separated(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.all(20),
              itemCount: sortedReviews.length + 1,
              separatorBuilder: (_, _) =>
                  const SizedBox(height: 12),
              itemBuilder: (context, index) {
                if (index == 0) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: RatingSummary(
                      rating: book.averageRating,
                      reviewCount: reviews.length,
                      breakdown: breakdown,
                      selectedStar: _selectedStar,
                      onStarSelected: (star) {
                        setState(() {
                          _selectedStar =
                              _selectedStar == star ? null : star;
                        });
                      },
                    ),
                  );
                }

                final review = sortedReviews[index - 1];

                final isMine = currentUserId != null &&
                    currentUserId == review.userId;

                return ReviewCard(
                  review: review,
                  fullText: true,
                  onLongPress: isMine
                      ? () => showReviewActions(
                            context,
                            review,
                            currentUserId: currentUserId,
                            onDelete: () => _deleteReview(review.id),
                          )
                      : null,
                );
              },
            );
          },
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Align(
            alignment: Alignment.center,
            heightFactor: 1,
            child: FilledButton.icon(
              onPressed: _submitting ? null : _writeReview,
              icon: _submitting
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                      ),
                    )
                  : const Icon(Icons.rate_review_outlined),
              label: Text(
                l10n.writeReview,
                style: Theme.of(context)
                    .textTheme
                    .titleMedium
                    ?.copyWith(
                      fontWeight: FontWeight.w500,
                      color: Colors.white,
                    ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}