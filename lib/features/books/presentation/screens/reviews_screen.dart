import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/widgets/l10n.dart';
import '../../data/repositories/books_repository_provider.dart';
import '../../domain/entities/book.dart';
import '../providers/book_reviews_provider.dart';
import '../widgets/rating_summary.dart';
import '../widgets/review_card.dart';
import '../widgets/write_review_sheet.dart';

Future<void> openReviewsPage(
  BuildContext context,
  Book book,
) {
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

  Future<void> _writeReview() async {
    final input = await openWriteReviewSheet(context);

    if (input == null || !mounted) return;

    setState(() => _submitting = true);

    try {
      final repository = ref.read(booksRepositoryProvider);

      await repository.createReview(
        bookId: widget.book.id,
        rating: input.rating,
        comment: input.comment,
      );

      ref.invalidate(bookReviewsProvider(widget.book.id));

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Review submitted successfully'),
        ),
      );
    } catch (error) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(error.toString()),
        ),
      );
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
    final book = widget.book;

    final reviewsAsync = ref.watch(
      bookReviewsProvider(book.id),
    );

    return Scaffold(
      backgroundColor: colors.surface,
      appBar: AppBar(
        title: Text(l10n.customerReviews),
      ),
      body: reviewsAsync.when(
        loading: () => const Center(
          child: CircularProgressIndicator(),
        ),
        error: (error, stackTrace) => Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(l10n.couldNotLoadReviews),
              TextButton(
                onPressed: () {
                  ref.invalidate(
                    bookReviewsProvider(book.id),
                  );
                },
                child: Text(l10n.retry),
              ),
            ],
          ),
        ),
        data: (reviews) {
          if (reviews.isEmpty) {
            return Center(
              child: Text(l10n.noReviewsYet),
            );
          }

          final breakdown = <int, int>{};

          for (final review in reviews) {
            breakdown.update(
              review.rating,
              (count) => count + 1,
              ifAbsent: () => 1,
            );
          }

          return ListView.separated(
            padding: const EdgeInsets.all(20),
            itemCount: reviews.length + 1,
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
                  ),
                );
              }

              return ReviewCard(
                review: reviews[index - 1],
                fullText: true,
              );
            },
          );
        },
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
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
            label: const Text('Write a review'),
          ),
        ),
      ),
    );
  }
}